# 10. Input and cameras

## Input

Roblox's current approach is the [Input Action System](https://create.roblox.com/docs/input/input-action-system):

- An **InputAction** is something the player can do, such as Jump or Throw.
- **InputBindings** connect it to keys, gamepad buttons and touch buttons.
- An **InputContext** groups actions that are active together, such as Driving or Menu.

Your code listens for "Throw" and doesn't care which device was used. New projects should choose this over `ContextActionService`, which is being retired.

When a menu opens, enable a context with a higher priority that blocks the gameplay keys. When a vehicle is left or a character dies, turn its context off again.

## First person

Lessons from switching a team shooter to first person:

- **Show a separate set of arms and gun** to the local player, attached to the camera. Other players see the normal character.
- **Turn off `CanCollide`, `CanQuery` and `CanTouch`** on those parts, or your own gun will block your shots.
- **Update it after the camera**, using `BindToRenderStep` with a priority just above `Enum.RenderPriority.Camera`. Otherwise it trails behind.
- **Aim from the centre of the screen**, so bullets go where the crosshair points.
- **Lower the turning speed while zoomed.**
- **Hide the gun when using a scope.** It blocks the view.
- **Return to third person on death**, then go back on respawn.
- **Keep the lobby in third person** if players want to see their avatars.

## Comfort

- Offer a sensitivity setting.
- Keep camera shake small, and reduce it when `GuiService.ReducedMotionEnabled` is on.
- Never move the camera while the player is trying to aim.

## Hits in a shooter

Detect the hit on the client so it feels instant, then have the server check the fire rate, distance and line of sight before doing any damage. See [Secure remotes](05-secure-remotes.md).
