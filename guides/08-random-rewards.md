# 8. Random rewards

Eggs, crates, spins and rolls are popular, and Roblox has strict rules for them.

## When the rules apply

It counts as a **paid random item** if the player can pay for the roll with Robux, **or with currency they can buy with Robux**. Coins that can be earned *and* bought still count. So do luck boosts, pity systems, re-rolls and paid shop refreshes.

## What you must do

- **Show every outcome and its percentage** before the purchase. "Rare" or "Legendary" alone isn't enough.
- **Make the percentages total 100%.** If you round, keep enough decimals and say that they're rounded.
- **Use a labelled button**, such as "Details", if the list needs a pop-up. An "i" icon on its own doesn't count.
- **Update the odds** while a luck boost is active, and explain the boost in numbers before selling it.
- **Check each player** on the server with `PolicyService:GetPolicyInfoForPlayerAsync`. If `ArePaidRandomItemsRestricted` is true, hide the item, block it or offer another route.
- **Allow trading of paid items** only when `IsPaidItemTradingAllowed` is true.

If the policy check fails, treat the player as restricted.

Read the [full policy](https://create.roblox.com/docs/production/monetization/paid-random-items) before you ship. It's longer than this summary, and it changes.

## Keep the odds honest in code

Use the same table for the roll and the display. Two copies will drift apart the first time you rebalance.

[Odds](../examples/src/shared/Odds.luau) calculates both from one list, and its test compares 100,000 rolls with the displayed numbers.

```lua
local eggs = {
	{ id = "Cat", weight = 60 },
	{ id = "Dog", weight = 30 },
	{ id = "Dragon", weight = 10, lucky = true },
}
```

With 2x luck, the Dragon goes from 10% to about 18.2%, not 20%, because the total weight grows too. That's why you should display the calculated figure and not the multiplier.

## Design tips

- Roll on the server, then play the animation on the client.
- Let players skip the animation. It's exciting the first time and tiring by the hundredth.
- A pity system makes long unlucky streaks bearable, but it must be disclosed too.
