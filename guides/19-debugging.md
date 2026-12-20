# 19. Debugging

## A method that works

1. **Reproduce it.** Find the exact steps. If you can't repeat it, you can't prove it's fixed.
2. **Read the first red error**, not the last. Later ones are often caused by it.
3. **Find the side.** Is it wrong on the server, the client or both?
4. **Halve the problem.** Turn off half the suspects, then repeat.
5. **Change one thing**, then test.
6. **Repeat the original steps** to confirm the fix.

If it only breaks in the live game, suspect permissions, real data, lag or several players at once.

## Symptom table

| Symptom | Likely cause | Fix |
|---|---|---|
| `attempt to index nil` | Something hadn't loaded, or the name is wrong | `WaitForChild` on the client, and check spelling |
| Works in Studio, not live | Asset ownership or missing permissions | Check who owns the asset |
| Animation plays only for you | Uploaded by a different owner | Publish it under the game's owner |
| Sound is silent | The audio is private | Use audio the game may use |
| Held item is invisible | Connected while far away | Position it first, or use `Weld` with `C0` |
| Reward is given twice | `Touched` fired repeatedly | Add a "taken" check |
| Items duplicate after hopping servers | No session lock | [Saving data](06-saving-data.md) |
| "Save is open elsewhere" on your second Studio test | The last test never released its claim | Use a fake store or a test key in Studio |
| Some products never arrive | Two scripts set `ProcessReceipt` | Keep one |
| Clicks land slightly too high or low | Top bar offset | Check `IgnoreGuiInset` |
| Surfaces flicker | Two faces in the same place | Move one slightly |
| Memory keeps rising | Connections or objects never cleaned up | `Destroy()` and disconnect |
| Parts missing on the client | Streaming hasn't sent them | `WaitForChild`, or handle them being absent |

## Test without risk

Pass services in as arguments and you can swap them for fakes. The example [FakeStore](../examples/src/server/FakeStore.luau) can fail on demand, which is how the [tests](../examples/tests/RunTests.luau) check what happens during an outage.

Test the unhappy paths: leaving halfway through, clicking twice, joining late, and losing connection.
