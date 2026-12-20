# 5. Secure remotes

A RemoteEvent lets the client ask the server for something. An exploiter can fire any remote, at any time, with any values, so treat every message as a request and never as a fact.

## The rule

> The client says what it **wants**. The server decides what **happens**.

```lua
-- Dangerous: the player chooses the price
buy:FireServer("Sword", 0)

-- Safe: the server looks up the price and the balance
buy:FireServer("Sword")
```

## Check every request in this order

1. **Rate:** is this player sending too many? Check this first, because it's the cheapest test.
2. **Type:** is it really a number or a string?
3. **Range:** is it finite, whole and within limits? `NaN` is a number that slips past careless checks.
4. **Permission:** do they own it, can they afford it, are they alive and close enough?
5. **Act**, using only values the server looked up.

The first argument of `OnServerEvent` is the player who sent it. Roblox fills that in, so it can be trusted. Nothing after it can.

[RemoteGuard](../examples/src/server/RemoteGuard.luau) handles steps 1 to 3.

## Mistakes to avoid

- **Checking only on the client.** Client checks make the game feel quick, but they don't protect anything.
- **`RemoteFunction:InvokeClient`.** A player can make your server wait forever. Use two events instead.
- **Kicking on the first odd message.** Lag looks strange too. Drop the request and log it.
- **Sending a stream through a normal RemoteEvent.** For aim or position updates where losing one is fine, use an `UnreliableRemoteEvent`.

## Movement cheats

Roblox now has [Server Authority](https://create.roblox.com/docs/projects/server-authority), where the server runs movement and clients predict it. It blocks speed and fly hacks for default characters, but it also turns on streaming and other settings that affect the whole game. Consider it at the start of a competitive game rather than halfway through.
