# Examples

A small server you can read in one sitting.

| File | What it shows | Guide |
|---|---|---|
| [PlayerData](src/server/PlayerData.luau) | Session-locked saves that refuse stale writes | [Saving data](../guides/06-saving-data.md) |
| [Receipts](src/server/Receipts.luau) | Purchases granted once and saved before they're confirmed | [Selling items](../guides/07-selling-items.md) |
| [RemoteGuard](src/server/RemoteGuard.luau) | Rate limits and argument checks | [Secure remotes](../guides/05-secure-remotes.md) |
| [Odds](src/shared/Odds.luau) | One table for both the roll and the displayed odds | [Random rewards](../guides/08-random-rewards.md) |
| [Main](src/server/Main.server.luau) | How the pieces connect | [Project structure](../guides/04-project-structure.md) |
| [FakeStore](src/server/FakeStore.luau) | An in-memory store for tests and Studio | [Debugging](../guides/19-debugging.md) |

## Run it

With [Rojo](https://rojo.space), run `rojo serve` in this folder and connect from Studio. Without Rojo, create the same folders in Studio and paste the files in:

- `src/server` → `ServerScriptService.Server` (`Main` is a Script, the rest are ModuleScripts)
- `src/shared` → `ReplicatedStorage.Shared`
- `tests` → `ServerStorage.Tests`

Run the tests from the command bar:

```lua
require(game.ServerStorage.Tests.RunTests)()
```

The yellow "simulated outage" warnings are expected. Some tests cause failures on purpose.

## What was tested

- All 9 tests passed in Studio, in both Edit and Play mode.
- In a playtest, invalid requests did nothing, and 30 rapid purchase requests bought only the one upgrade the player could afford.

**Not tested:** live data stores, a real Robux purchase, and the Rojo project file. In Studio, `Main` uses the fake store, so test in a private published game before you rely on it.

## Before you use it in a game

- Replace product ID `0` in `Main`.
- Change the data store name and the template to suit your game.
- For a larger game, compare it with [ProfileStore](https://github.com/MadStudioRoblox/ProfileStore), a widely used library for the same job.
