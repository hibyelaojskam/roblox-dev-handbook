--!strict
-- Session-locked saves. Two servers can never write the same player's data at once.
--
-- Each record holds the data plus a session: a random token and an expiry time.
-- A server must claim the session to load, and every save checks the token first.

local HttpService = game:GetService("HttpService")

export type Profile = {
	userId: number,
	token: string,
	data: { [string]: any },
	state: "active" | "released" | "lost",
	saving: boolean,
}
export type LoadResult = "ready" | "locked" | "failed"
export type SaveResult = "saved" | "released" | "lost" | "failed"

type Options = {
	template: { [string]: any }, -- defaults for new players and newly added fields
	leaseSeconds: number?, -- must be longer than your autosave interval
	attempts: number?,
	retryDelay: number?,
	now: (() -> number)?,
}

local PlayerData = {}
PlayerData.__index = PlayerData

local function copy(value: any): any
	if type(value) ~= "table" then
		return value
	end
	local result = {}
	for key, item in value do
		result[key] = copy(item)
	end
	return result
end

function PlayerData.new(store: any, options: Options)
	return setmetatable({
		store = store,
		template = options.template,
		lease = options.leaseSeconds or 180,
		attempts = options.attempts or 6,
		retryDelay = options.retryDelay or 2,
		now = options.now or os.time,
		profiles = {} :: { [number]: Profile },
	}, PlayerData)
end

export type PlayerData = typeof(PlayerData.new(nil, { template = {} }))

-- A fixed prefix plus the user ID. Roblox's automated data deletion relies on this shape.
function PlayerData.key(userId: number): string
	return `User_{userId}`
end

function PlayerData.load(self: PlayerData, userId: number): (LoadResult, Profile?)
	local token = HttpService:GenerateGUID(false)
	local outcome: LoadResult = "failed"

	for attempt = 1, self.attempts do
		local ok, record = pcall(function()
			return self.store:UpdateAsync(PlayerData.key(userId), function(old: any)
				-- This function may run more than once and must never yield.
				outcome = "failed"
				local current = old or {}
				local session = current.session
				if session and session.token ~= token and session.expires > self.now() then
					outcome = "locked"
					return nil -- nil cancels the write
				end
				current.session = { token = token, expires = self.now() + self.lease }
				outcome = "ready"
				return current, { userId }
			end)
		end)

		if ok and outcome == "ready" then
			local data = record.data or {}
			for field, default in self.template do
				if data[field] == nil then
					data[field] = copy(default)
				end
			end
			local profile: Profile = {
				userId = userId,
				token = token,
				data = data,
				state = "active",
				saving = false,
			}
			self.profiles[userId] = profile
			return "ready", profile
		end

		if not ok then
			outcome = "failed"
			warn(`[PlayerData] load attempt {attempt} for {userId}: {record}`)
		end
		if attempt < self.attempts then
			task.wait(self.retryDelay)
		end
	end

	-- The caller must not let this player play on blank data.
	return outcome, nil
end

function PlayerData.get(self: PlayerData, userId: number): Profile?
	local profile = self.profiles[userId]
	return if profile and profile.state == "active" then profile else nil
end

function PlayerData.save(self: PlayerData, profile: Profile, release: boolean?): SaveResult
	while profile.saving do
		task.wait() -- one write at a time, in order
	end
	if profile.state ~= "active" then
		return profile.state :: SaveResult
	end
	profile.saving = true

	local snapshot = copy(profile.data) -- gameplay may change the data while we yield
	local result: SaveResult = "failed"
	local ok, message = pcall(function()
		self.store:UpdateAsync(PlayerData.key(profile.userId), function(old: any)
			result = "failed"
			if not old or not old.session or old.session.token ~= profile.token then
				result = "lost" -- another server owns this player now
				return nil
			end
			old.data = snapshot
			old.session = if release
				then nil
				else { token = profile.token, expires = self.now() + self.lease }
			result = "saved"
			return old, { profile.userId }
		end)
	end)
	if not ok then
		result = "failed"
		warn(`[PlayerData] save for {profile.userId}: {message}`)
	end

	if result == "lost" then
		profile.state = "lost"
	elseif result == "saved" and release then
		profile.state = "released"
	end
	if profile.state ~= "active" and self.profiles[profile.userId] == profile then
		self.profiles[profile.userId] = nil
	end
	profile.saving = false
	return result
end

-- Final save when a player leaves. Retries, because there is no later autosave.
function PlayerData.release(self: PlayerData, profile: Profile): SaveResult
	local result: SaveResult = "failed"
	for attempt = 1, self.attempts do
		result = self:save(profile, true)
		if result ~= "failed" then
			break
		end
		task.wait(self.retryDelay)
	end
	return result
end

return PlayerData
