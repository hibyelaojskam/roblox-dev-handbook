# 4. Project structure

## Where things go

| Place | What belongs there | Can players see it? |
|---|---|---|
| `ServerScriptService` | Game rules, saving, purchases | No |
| `ServerStorage` | Maps and items not in use yet | No |
| `ReplicatedStorage` | Shared modules, item info, remotes | Yes |
| `StarterPlayerScripts` | Input, camera, effects | Yes |
| `StarterGui` | Interface | Yes |

Anything players can see, they can also copy and read. Keep secrets and unreleased content on the server.

## A layout that scales

- **Few scripts, many modules.** One server script starts everything, and ModuleScripts do the work.
- **One owner per job.** Only one module changes coins, only one saves data, and only one handles receipts.
- **Config in one place.** Keep prices, speeds, drop rates and asset IDs in a config module, so balancing never means searching through code.

```text
ReplicatedStorage
  Shared
    Config        prices, items, asset IDs
ServerScriptService
  Server
    Main          starts everything
    PlayerData    the only code that saves
    Receipts      the only code that grants purchases
StarterPlayerScripts
  Client          input, camera, effects
```

## Config you can't break by accident

Check it when the server starts, so mistakes appear in Studio and not in a live game:

```lua
for id, item in Config.Items do
	assert(item.price > 0, id .. " needs a price")
end
```

See the [examples](../examples/README.md) for a small project that follows this layout.
