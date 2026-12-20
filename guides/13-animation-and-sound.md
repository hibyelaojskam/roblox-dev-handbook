# 13. Animation and sound

## Animation

- Play animations through the character's `Animator`.
- Set the priority: `Idle`, `Movement`, then `Action`. An attack set to `Idle` is hidden by walking.
- Load tracks once and reuse them. Loading one on every click uses memory and adds a delay.
- Preload important ones with `ContentProvider:PreloadAsync`, so the first attack isn't late.
- **If it plays for you but nobody else,** check who owns it. It needs to belong to the game's owner, or the game needs permission to use it.

To make movement feel strong, add a short wind-up, a fast action and a slower recovery.

## Sound

Roblox's newer [audio objects](https://create.roblox.com/docs/audio/objects) connect an `AudioPlayer` to an output with a `Wire`. They suit new projects. The older `Sound` object still works, so there's no need to rewrite a finished game.

- **Check that every sound loads in the live game.** Many audio files are private, and a private one simply stays silent.
- Vary the pitch slightly on sounds that repeat, such as footsteps and hits.
- Limit how many copies of one sound can play at once.
- Give music and effects separate volume settings.
- Use audio you made, licensed or found in the Creator Store.

## Feedback for one action

A good hit, catch or purchase usually has three parts, all starting in the same instant:

1. something moves
2. something sounds
3. a number or an icon changes

If an action feels weak, check the timing before you add more effects.
