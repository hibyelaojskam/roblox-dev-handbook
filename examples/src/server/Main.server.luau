--!strict
-- Wires the modules together: loading, saving, one shop remote and receipts.

local DataStoreService = game:GetService("DataStoreService")
local MarketplaceService = game:GetService("MarketplaceService")
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")

local FakeStore = require(script.Parent.FakeStore)
local PlayerData = require(script.Parent.PlayerData)
local Receipts = require(script.Parent.Receipts)
local RemoteGuard = require(script.Parent.RemoteGuard)

local AUTOSAVE_SECONDS = 60
local MAX_LEVEL = 10

-- Replace 0 with your developer product's ID.
local PRODUCTS: Receipts.Products = {
	[0] = function(data)
		data.coins += 500
	end,
}

-- Studio plays on a fake store, so a test can never damage a real save.
local store = if RunService:IsStudio()
	then FakeStore.new()
	else DataStoreService:GetDataStore("PlayerData")

local playerData = PlayerData.new(store, {
	template = { coins = 100, ropeLevel = 0, receipts = {} },
	leaseSeconds = AUTOSAVE_SECONDS * 3,
})

local function show(player: Player, data: { [string]: any })
	player:SetAttribute("Coins", data.coins)
	player:SetAttribute("RopeLevel", data.ropeLevel)
end

local function onPlayerAdded(player: Player)
	local result, profile = playerData:load(player.UserId)
	if not profile then
		player:Kick(
			if result == "locked"
				then "Your save is still open on another server. Please rejoin in a few minutes."
				else "Your save couldn't load, so we stopped to protect it. Please rejoin."
		)
		return
	end
	if not player.Parent then
		playerData:release(profile) -- they left while loading
		return
	end
	show(player, profile.data)
end

Players.PlayerAdded:Connect(onPlayerAdded)
for _, player in Players:GetPlayers() do
	task.spawn(onPlayerAdded, player)
end

Players.PlayerRemoving:Connect(function(player)
	local profile = playerData:get(player.UserId)
	if profile then
		playerData:release(profile)
	end
end)

task.spawn(function()
	while true do
		task.wait(AUTOSAVE_SECONDS)
		for _, player in Players:GetPlayers() do
			local profile = playerData:get(player.UserId)
			if profile then
				task.spawn(function()
					if playerData:save(profile) == "lost" then
						player:Kick("Your save was opened on another server.")
					end
				end)
			end
		end
	end
end)

-- Save everyone in parallel: one at a time can run past the shutdown limit.
game:BindToClose(function()
	local pending = 0
	for _, profile in playerData.profiles do
		pending += 1
		task.spawn(function()
			playerData:release(profile)
			pending -= 1
		end)
	end
	while pending > 0 do
		task.wait()
	end
end)

-- The client only says "I want this". The server owns the price, balance and level.
local buyUpgrade = Instance.new("RemoteEvent")
buyUpgrade.Name = "BuyUpgrade"
buyUpgrade.Parent = ReplicatedStorage

RemoteGuard.connect(buyUpgrade, {
	perSecond = 4,
	burst = 4,
	check = function(upgradeId)
		return upgradeId == "Rope"
	end,
}, function(player)
	local profile = playerData:get(player.UserId)
	if not profile then
		return
	end
	local data = profile.data
	local price = math.floor(50 * 1.5 ^ data.ropeLevel)
	if data.ropeLevel >= MAX_LEVEL or data.coins < price then
		return
	end
	data.coins -= price
	data.ropeLevel += 1
	show(player, data)
end)

-- Only one script in the whole game may set this callback.
MarketplaceService.ProcessReceipt = function(receipt)
	local ok, granted = pcall(Receipts.process, playerData, PRODUCTS, receipt)
	if not ok then
		warn(`[Receipts] {granted}`)
	end
	if not (ok and granted) then
		return Enum.ProductPurchaseDecision.NotProcessedYet
	end
	local player = Players:GetPlayerByUserId(receipt.PlayerId)
	local profile = playerData:get(receipt.PlayerId)
	if player and profile then
		show(player, profile.data)
	end
	return Enum.ProductPurchaseDecision.PurchaseGranted
end
