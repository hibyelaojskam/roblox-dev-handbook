# 2. Working in Studio

## Keep your work safe

- **Saving isn't publishing.** Save to Roblox stores your work. Publish is what updates the game.
- **Use version history** to undo a bad day. Note the version number before a big change.
- **Back up before replacing.** Move the old map into a clearly named folder in `ServerStorage`, check the new one in a playtest, then delete the backup. Anything left in the place still adds to its size.
- **Check which window you're in.** With several places open, it's easy to edit the wrong game.

## Test like a player

| Mode | Use it for |
|---|---|
| Play | Normal testing with a character |
| Run | Server behaviour with no player |
| Server and clients | Anything with two or more players |
| Device emulator | Phone and tablet layouts |

Switch between the client and server views during a playtest. If something is right on one and missing on the other, you've found which side the bug is on.

Changes made during a playtest disappear when you stop, so copy anything you want to keep.

## Working with others

- Turn on **Team Create**, and agree who owns which part of the game.
- Don't rebuild an interface or map someone else is editing.
- If a group owns the game, upload assets **to the group**. See [why that matters](lessons-from-real-games.md#group-games-and-personal-uploads).

## Keeping code in files

[Rojo](https://rojo.space) syncs scripts from files into Studio, which gives you Git history and your own editor. It's worth it for teams and long projects. For a first game, working directly in Studio is fine.
