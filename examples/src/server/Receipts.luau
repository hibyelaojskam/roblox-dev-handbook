--!strict
-- Grants developer products exactly once, and only acknowledges after a save.
--
-- The purchase ID is stored in the same record as the items it bought, so a crash
-- can never keep one without the other.

local PlayerData = require(script.Parent.PlayerData)

-- A grant must not yield and must not error halfway through its changes.
export type Products = { [number]: (data: { [string]: any }) -> () }
export type Receipt = { PlayerId: number, ProductId: number, PurchaseId: string }

local KEEP = 200

local Receipts = {}

local function trim(receipts: { [string]: number })
	local ids = {}
	for id in receipts do
		table.insert(ids, id)
	end
	if #ids <= KEEP then
		return
	end
	table.sort(ids, function(a, b)
		return receipts[a] > receipts[b] -- newest first
	end)
	for index = KEEP + 1, #ids do
		receipts[ids[index]] = nil
	end
end

-- Returns true only when it is safe to tell Roblox the purchase was granted.
function Receipts.process(
	playerData: PlayerData.PlayerData,
	products: Products,
	receipt: Receipt
): boolean
	local grant = products[receipt.ProductId]
	if not grant then
		warn(`[Receipts] no grant for product {receipt.ProductId}`)
		return false
	end
	local profile = playerData:get(receipt.PlayerId)
	if not profile then
		return false -- not loaded or not here: Roblox sends the receipt again later
	end

	local receipts = profile.data.receipts
	local id = tostring(receipt.PurchaseId)
	if not receipts[id] then
		grant(profile.data)
		receipts[id] = os.time()
		trim(receipts)
	end
	return playerData:save(profile) == "saved"
end

return Receipts
