# 15. The first minute

Many new players decide within a minute. Roblox [measures](https://create.roblox.com/docs/discovery) how many leave in the first 60 seconds and between 61 and 180 seconds, and it affects how often your game is recommended.

## Targets

These are rules of thumb. Replace them with your own data as soon as you have it.

| Moment | Aim for |
|---|---|
| Joining to having control | 10 seconds |
| First useful action | 20 seconds |
| First reward | Under 60 seconds |
| Core loop completed | 3 times in 5 minutes |

## How to teach

- **Teach by doing.** One goal, one arrow, one short line.
- Keep instructions to about eight words: "Cast your line into the pond."
- Teach the core loop only. Explain trading, pets and rebirths when they first matter.
- Make the first attempt almost impossible to fail.
- If a step needs coins, make sure the player has enough.
- Show a hint after 6 to 10 seconds without progress.
- Let people skip it, and resume where they left off if they rejoin.

## Leave out

- Long cutscenes
- A wall of welcome text
- Shop, daily reward and group pop-ups before the first reward

## Wait until they're really there

`PlayerAdded` can fire long before someone can play, and mobile players may be watching an ad while the game loads. Start tutorials and timers when `Player.Presence` becomes `Connected`. See the [Player reference](https://create.roblox.com/docs/reference/engine/classes/Player).

## Measure it

Log each step as a funnel with `AnalyticsService`. The step with the biggest drop is the one to fix next.
