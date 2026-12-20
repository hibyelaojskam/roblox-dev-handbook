--!strict
-- One table drives both the roll and the odds you show, so they can never disagree.

export type Entry = { id: string, weight: number, lucky: boolean? }
export type Chance = { id: string, percent: number }

local Odds = {}

-- Luck multiplies only the entries marked `lucky`.
local function weightOf(entry: Entry, luck: number): number
	return if entry.lucky then entry.weight * luck else entry.weight
end

local function totalWeight(entries: { Entry }, luck: number): number
	local total = 0
	for _, entry in entries do
		total += weightOf(entry, luck)
	end
	assert(total > 0, "the table needs at least one entry with weight")
	return total
end

-- What to display before the player pays. Call it again whenever luck changes.
function Odds.percentages(entries: { Entry }, luck: number): { Chance }
	local total = totalWeight(entries, luck)
	local chances: { Chance } = {}
	for _, entry in entries do
		table.insert(chances, { id = entry.id, percent = weightOf(entry, luck) / total * 100 })
	end
	return chances
end

-- Server only. Never accept a roll result from a client.
function Odds.roll(entries: { Entry }, luck: number, random: Random): string
	local remaining = random:NextNumber() * totalWeight(entries, luck)
	local last = ""
	for _, entry in entries do
		local weight = weightOf(entry, luck)
		if weight > 0 then
			last = entry.id
			if remaining < weight then
				return entry.id
			end
			remaining -= weight
		end
	end
	return last -- only reached through floating-point rounding
end

return Odds
