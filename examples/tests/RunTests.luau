--!strict
-- In Studio's command bar: require(game.ServerStorage.Tests.RunTests)()

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local ServerScriptService = game:GetService("ServerScriptService")

local Server = ServerScriptService.Server
local FakeStore = require(Server.FakeStore)
local PlayerData = require(Server.PlayerData)
local Receipts = require(Server.Receipts)
local RemoteGuard = require(Server.RemoteGuard)
local Odds = require(ReplicatedStorage.Shared.Odds)

local TEMPLATE = { coins = 100, receipts = {} }

local function open(store: any, clock: { time: number }?)
	return PlayerData.new(store, {
		template = TEMPLATE,
		leaseSeconds = 60,
		attempts = 2,
		retryDelay = 0,
		now = if clock then function()
			return clock.time
		end else nil,
	})
end

local tests: { [string]: () -> () } = {}

tests["a new player gets the template and keeps changes after rejoining"] = function()
	local store = FakeStore.new()
	local server = open(store)
	local _, profile = server:load(1)
	assert(profile and profile.data.coins == 100)
	profile.data.coins = 250
	assert(server:release(profile) == "saved")
	local _, again = open(store):load(1)
	assert(again and again.data.coins == 250)
	assert(TEMPLATE.coins == 100)
end

tests["a second server is locked out until release"] = function()
	local store = FakeStore.new()
	local first = open(store)
	local _, profile = first:load(1)
	assert(profile)
	local result, blocked = open(store):load(1)
	assert(result == "locked" and blocked == nil)
	first:release(profile)
	assert(open(store):load(1) == "ready")
end

tests["a crashed server's lock expires, and its late save is refused"] = function()
	local store, clock = FakeStore.new(), { time = 0 }
	local crashed, healthy = open(store, clock), open(store, clock)
	local _, stale = crashed:load(1)
	assert(stale)
	clock.time = 61
	local _, fresh = healthy:load(1)
	assert(fresh)
	fresh.data.coins = 999
	assert(healthy:save(fresh) == "saved")
	stale.data.coins = 1
	assert(crashed:save(stale) == "lost")
	healthy:release(fresh)
	local _, final = healthy:load(1)
	assert(final and final.data.coins == 999)
end

tests["an outage never produces blank data"] = function()
	local store = FakeStore.new()
	store.failNext = 2
	local result, profile = open(store):load(1)
	assert(result == "failed" and profile == nil)
end

tests["a receipt is granted once, even when the first save fails"] = function()
	local store = FakeStore.new()
	local server = open(store)
	local _, profile = server:load(1)
	assert(profile)
	local products = {
		[7] = function(data: any)
			data.coins += 500
		end,
	}
	local receipt = { PlayerId = 1, ProductId = 7, PurchaseId = "abc" }
	store.failNext = 1
	assert(Receipts.process(server, products, receipt) == false)
	assert(Receipts.process(server, products, receipt) == true)
	assert(Receipts.process(server, products, receipt) == true)
	assert(profile.data.coins == 600)
end

tests["unknown products and absent players are not acknowledged"] = function()
	local server = open(FakeStore.new())
	assert(not Receipts.process(server, {}, { PlayerId = 1, ProductId = 7, PurchaseId = "a" }))
	local products = { [7] = function() end }
	assert(not Receipts.process(server, products, { PlayerId = 1, ProductId = 7, PurchaseId = "a" }))
end

tests["the limiter allows a burst, then refills"] = function()
	local time = 0
	local limiter = RemoteGuard.limiter(2, 3, function()
		return time
	end)
	for _ = 1, 3 do
		assert(limiter.allow("a"))
	end
	assert(not limiter.allow("a"))
	assert(limiter.allow("b"))
	time = 0.5
	assert(limiter.allow("a") and not limiter.allow("a"))
end

tests["bad arguments are rejected"] = function()
	assert(RemoteGuard.isInteger(5, 1, 10))
	for _, bad in { 0 / 0, math.huge, -1, 1.5, "5", {} } :: { any } do
		assert(not RemoteGuard.isInteger(bad, 1, 10))
	end
	assert(RemoteGuard.isShortString("Rope", 20))
	assert(not RemoteGuard.isShortString(string.rep("x", 21), 20))
end

tests["displayed odds total 100 and match real rolls"] = function()
	local eggs = {
		{ id = "Cat", weight = 60 },
		{ id = "Dog", weight = 30 },
		{ id = "Dragon", weight = 10, lucky = true },
	}
	local random, rolls = Random.new(1), 100_000
	local counts = { Cat = 0, Dog = 0, Dragon = 0 } :: { [string]: number }
	for _ = 1, rolls do
		counts[Odds.roll(eggs, 2, random)] += 1
	end
	local sum = 0
	for _, chance in Odds.percentages(eggs, 2) do
		sum += chance.percent
		assert(math.abs(counts[chance.id] / rolls * 100 - chance.percent) < 1)
	end
	assert(math.abs(sum - 100) < 1e-9)
end

return function(): string
	local passed, failures = 0, {}
	for name, test in tests do
		local ok, message = pcall(test)
		if ok then
			passed += 1
		else
			table.insert(failures, `FAIL {name}: {message}`)
		end
	end
	local summary = `{passed} passed, {#failures} failed`
	print(summary)
	for _, failure in failures do
		warn(failure)
	end
	return summary .. "\n" .. table.concat(failures, "\n")
end
