# 6. Saving data

Losing a player's progress is one of the worst bugs you can ship. Most losses come from the same few mistakes.

## What goes wrong

| Mistake | What players see |
|---|---|
| Treating a failed load as a new player | Their whole save is wiped |
| `GetAsync`, then `SetAsync` | Two servers overwrite each other |
| No session lock | Items duplicate after hopping servers |
| Saving only when players leave | A crash loses the whole session |
| No `BindToClose` | Updates lose recent progress |

## A design that holds up

1. **Claim the save when loading.** In one `UpdateAsync`, write a random token and an expiry time. If another server holds it, wait and retry.
2. **Refuse to play on a failed load.** Ask the player to rejoin. Never start them on blank data.
3. **Check the token on every save.** If it has changed, another server owns the data, so stop writing.
4. **Autosave**, more often than the claim expires.
5. **Release when the player leaves**, so the next server can load at once.
6. **Save everyone in parallel in `BindToClose`.** One at a time can run out of time.

[PlayerData](../examples/src/server/PlayerData.luau) does all of this in about 200 lines. [ProfileStore](https://github.com/MadStudioRoblox/ProfileStore) is a widely used alternative.

## Limits to know

| Limit | Value |
|---|---|
| Key, store name and scope | 50 characters each |
| One value | 4,194,304 characters as JSON |
| Writes to one key | 4 MB per minute |
| Reads from one key | 25 MB per minute |
| Default requests per server | 60 + 40 per player each minute, for reads and for writes |

`UpdateAsync` counts as both a read and a write. Source: [Roblox's limits page](https://create.roblox.com/docs/cloud-services/data-stores/error-codes-and-limits).

## Good to know

- Code inside `UpdateAsync` can run more than once and must not wait.
- A save that reports an error **may still have gone through**. Design so that repeating it is harmless.
- Use keys like `User_123`, built from the user ID. Roblox can then [delete data automatically](https://create.roblox.com/docs/cloud-services/data-stores/right-to-be-forgotten) when a player asks for that, once you register the pattern.
- Keep Studio tests away from real saves. The example uses a fake store in Studio.
