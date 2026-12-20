# 7. Selling items

| Type | Use it for | Bought |
|---|---|---|
| Game pass | Permanent perks | Once |
| Developer product | Coins, revives, boosts | Many times |
| Subscription | Ongoing benefits | Monthly |

## Never lose a purchase

Roblox sends your server a receipt for each developer product. Follow these rules:

1. **Grant only from the receipt.** `PromptProductPurchaseFinished` doesn't prove that anyone paid.
2. **Save, then confirm.** Return `PurchaseGranted` only after the save succeeds. Otherwise return `NotProcessedYet`, and Roblox sends the receipt again later.
3. **Store the purchase ID in the player's save**, next to what it bought. The same receipt can arrive twice, and this stops a double grant.
4. **Set `ProcessReceipt` in one script only.** A second script silently replaces the first.

[Receipts](../examples/src/server/Receipts.luau) does this, and its tests include a save that fails halfway through.

Roblox also offers [`BindReceiptHandler`](https://create.roblox.com/docs/reference/engine/classes/MarketplaceService), which allows separate handlers for different products. The same rules apply.

## Keep it fair

- Show exactly what the player gets before they buy.
- Don't interrupt someone's first few minutes with a shop.
- Sell time, looks and convenience before power. In a competitive game, selling power drives away everyone who doesn't pay.
- Read prices with `MarketplaceService:GetProductInfoAsync` instead of typing them into the interface, because they can differ between players.
- If anything you sell is random, or improves random odds, read [Random rewards](08-random-rewards.md) first.

## Before you launch

- [ ] Every product for sale has a grant in the code
- [ ] No button uses a product ID of `0`
- [ ] You bought each product yourself in a private test
- [ ] Leaving halfway through a purchase still delivers the item
