# 11. Maps

## Start with grey boxes

1. Block out the space with plain parts.
2. Walk it. Is it obvious where to go? Does it take too long?
3. Fix the layout while it's still cheap to change.
4. Only then add detail.

Use an avatar for scale. Doors, stairs and railings that look right in the editor are often too small in play.

## Help players find their way

- Put **one landmark** in view of the spawn, and make it the biggest or brightest thing there.
- Lead with **paths and light** before adding signs.
- Give each area its own colour or shape, so players can say where they are.
- Keep the busiest detail at eye level and near the route.
- Leave empty space. If everything is decorated, nothing stands out.

## Rebuilding a map in a live game

Scripts often depend on map objects, so list these before you replace anything:

- spawn points and checkpoints
- portals, shops, leaderboards and player plots
- anything scripts find by name or tag

Keep their names and positions, and swap the scenery around them. Then walk every route again and look for gaps, snags and steps that are too high.

## Seasonal versions

Build the event version on the same layout as the normal map. Players already know the way, scripts keep working, and switching back is simple.

## Collision

- Use simple invisible parts for the floor and walls under a detailed mesh.
- Turn off collision on small decorations, so nobody trips on a flower.
- Make sure the invisible parts don't poke through what players see.
