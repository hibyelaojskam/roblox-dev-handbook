--!strict
-- Puts a rate limit and an argument check in front of a RemoteEvent handler.

local Players = game:GetService("Players")

local RemoteGuard = {}

-- Token bucket: `burst` calls at once, refilled at `perSecond`.
function RemoteGuard.limiter(perSecond: number, burst: number, clock: (() -> number)?)
	local now = clock or os.clock
	local buckets: { [any]: { tokens: number, at: number } } = {}
	local limiter = {}

	function limiter.allow(key: any): boolean
		local time = now()
		local bucket = buckets[key]
		if not bucket then
			bucket = { tokens = burst, at = time }
			buckets[key] = bucket
		end
		bucket.tokens = math.min(burst, bucket.tokens + (time - bucket.at) * perSecond)
		bucket.at = time
		if bucket.tokens < 1 then
			return false
		end
		bucket.tokens -= 1
		return true
	end

	function limiter.forget(key: any)
		buckets[key] = nil
	end

	return limiter
end

-- NaN fails every comparison, so the range test rejects it along with infinity.
function RemoteGuard.isNumber(value: any, min: number, max: number): boolean
	return type(value) == "number" and value >= min and value <= max
end

function RemoteGuard.isInteger(value: any, min: number, max: number): boolean
	return RemoteGuard.isNumber(value, min, max) and value % 1 == 0
end

function RemoteGuard.isShortString(value: any, maxBytes: number): boolean
	return type(value) == "string" and #value > 0 and #value <= maxBytes
end

type Options = {
	perSecond: number,
	burst: number,
	check: (...any) -> boolean, -- arguments from the client, without the player
}

function RemoteGuard.connect(remote: RemoteEvent, options: Options, handler: (Player, ...any) -> ())
	local limiter = RemoteGuard.limiter(options.perSecond, options.burst)
	Players.PlayerRemoving:Connect(limiter.forget)
	return remote.OnServerEvent:Connect(function(player, ...)
		-- Rate first: it is the cheapest test, so spam costs almost nothing.
		if limiter.allow(player) and options.check(...) then
			handler(player, ...)
		end
	end)
end

return RemoteGuard
