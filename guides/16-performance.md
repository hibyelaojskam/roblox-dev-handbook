# 16. Performance

Measure first. Guessing usually means fixing the wrong thing.

## Test on a real phone

A gaming computer hides every problem. Use an ordinary phone that's a few years old, and stand in the busiest part of the map with other players around.

## Find the cause

| Symptom | Look at |
|---|---|
| Low frame rate in one view | Number of different meshes, transparency, lights |
| Regular stutters | Scripts that loop over everything |
| Gets worse over time | Memory: things created and never destroyed |
| Phones crash | Large textures and too many unique ones |
| Everyone lags together | Server scripts and physics |

Press **F9** for the developer console. Use the MicroProfiler (**Ctrl+F6**, or **Cmd+F6** on Mac) to see what's filling each frame.

## Fixes that usually pay off

- **Reuse meshes and materials.** Copies of one mesh draw far more cheaply than many different ones. This often matters more than triangle count.
- **Anchor anything that doesn't move.**
- **Reduce overlapping transparency**, such as leaves, smoke and glass.
- **Turn off shadows** on small decorations.
- **Use smaller textures.** A coin doesn't need 1024 px.
- **Turn on StreamingEnabled** for large maps. Client code must then cope with parts that haven't arrived.
- **Play effects on the client.** The server sends "explosion here", and each device draws it.

## Script habits

- React to events instead of checking every frame.
- Don't create and destroy hundreds of objects a second. Reuse them.
- Use one loop for a hundred coins, not a hundred scripts.
- Disconnect events and clear tables when players leave.

Measure again after each change. If a fix made no difference, undo it.

More: [Roblox's performance guides](https://create.roblox.com/docs/performance-optimization).
