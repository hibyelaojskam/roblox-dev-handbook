# 3. Luau essentials

Luau is Roblox's version of Lua. These habits prevent most beginner bugs.

## Habits worth having

- Start scripts with `--!strict` so Studio warns you about mistakes before you press Play.
- Use `local` for every variable.
- Use `task.wait`, `task.spawn` and `task.delay`, not the older `wait`, `spawn` and `delay`.
- Return early instead of nesting `if` inside `if`.
- Name things for what they are: `coinReward`, not `x2`.

## Waiting for things

The client may run before everything has arrived:

```lua
local remotes = game:GetService("ReplicatedStorage"):WaitForChild("Remotes")
```

Use `WaitForChild` in client code for anything the server creates or the map streams in. Use `FindFirstChild` when it's fine for something to be missing.

## Calls that can fail

Anything ending in `Async` talks to a service and can fail. Wrap it:

```lua
local ok, result = pcall(function()
	return store:GetAsync(key)
end)
if not ok then
	warn("Load failed:", result)
end
```

"The call failed" and "there was no data" are different answers. Mixing them up is how saves get [wiped](06-saving-data.md).

## Clean up after yourself

- Call `Destroy()` on things you're finished with. Setting `Parent = nil` can leave connections running and memory in use.
- Disconnect events you no longer need.
- Clear per-player tables when the player leaves.

## Smooth movement at any frame rate

```lua
-- Wrong: faster on a 120 fps screen than on a 30 fps phone
value = value + (goal - value) * 0.1

-- Right: the same speed everywhere
value = value + (goal - value) * (1 - math.exp(-12 * deltaTime))
```

Learn more in the [Luau documentation](https://luau.org).
