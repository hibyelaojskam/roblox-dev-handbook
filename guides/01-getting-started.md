# 1. Getting started

The fastest way to learn is to finish something tiny. Aim for a game with one action and one reward, not your dream project.

## Your first project

1. Install [Roblox Studio](https://create.roblox.com) and open the **Baseplate** template.
2. Add a Part to the Workspace. Anchor it, or it will fall.
3. Put a **Script** inside the Part and paste this in:

```lua
local Players = game:GetService("Players")
local coin = script.Parent
local taken = false

coin.Touched:Connect(function(hit)
	local player = Players:GetPlayerFromCharacter(hit.Parent)
	if not player or taken then
		return
	end
	taken = true
	player:SetAttribute("Coins", (player:GetAttribute("Coins") or 0) + 1)
	coin:Destroy()
end)
```

4. Press **Play** and walk into it. Select your player in the Explorer to see the `Coins` attribute.

`taken` matters: `Touched` fires once per body part, so without it one coin could pay out several times.

## The idea to learn first

Roblox games run in two places:

- **The server** is Roblox's computer. There's one per group of players, and it decides what's true.
- **The client** is each player's own device. It shows the game and reads input.

Players can change anything on their own client. Coins, damage, prices and saves must therefore be decided on the server. Most guides here come back to this.

## A good order to learn in

1. Parts, anchoring and the Explorer
2. [Luau basics](03-luau-essentials.md): variables, functions, tables, events
3. Server and client, then [remotes](05-secure-remotes.md)
4. A simple [interface](09-interface.md)
5. [Saving data](06-saving-data.md)
6. [Publishing](17-publishing.md) something small to friends

## Common beginner traps

- **Starting too big.** If you can't describe the game in one sentence, cut it down.
- **Inserting free models without reading their scripts.** They can contain backdoors. Open them in an empty place first.
- **Polishing before it's fun.** Test with grey boxes, then make it pretty.
