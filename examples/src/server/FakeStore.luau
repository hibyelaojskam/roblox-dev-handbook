--!strict
-- An in-memory stand-in for a data store, so tests and Studio never touch real saves.

local HttpService = game:GetService("HttpService")

local FakeStore = {}
FakeStore.__index = FakeStore

function FakeStore.new()
	return setmetatable({ values = {} :: { [string]: string }, failNext = 0 }, FakeStore)
end

type FakeStore = typeof(FakeStore.new())

-- JSON in and out, like the real service, so shared references can't hide bugs.
function FakeStore.UpdateAsync(self: FakeStore, key: string, transform: (any) -> any): any
	task.wait()
	if self.failNext > 0 then
		self.failNext -= 1
		error("simulated outage")
	end
	local stored = self.values[key]
	local updated = transform(if stored then HttpService:JSONDecode(stored) else nil)
	if updated == nil then
		return nil
	end
	self.values[key] = HttpService:JSONEncode(updated)
	return HttpService:JSONDecode(self.values[key])
end

return FakeStore
