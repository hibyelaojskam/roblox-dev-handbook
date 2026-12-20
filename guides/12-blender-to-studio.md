# 12. Blender to Studio

## Limits

| Thing | Limit |
|---|---|
| Triangles in one mesh | 20,000 |
| Materials on one mesh | 1 |
| Bones affecting one vertex | 4 |
| Texture size | Up to 4096 × 4096 |

Smaller is usually better. Roblox suggests about 256 px for a 5-stud object, 512 px for 10 studs and 1024 px for 20 studs. Sources: [models](https://create.roblox.com/docs/art/modeling/specifications), [textures](https://create.roblox.com/docs/art/modeling/texture-specifications).

## Before you export

- [ ] Scale and rotation are applied
- [ ] The origin is where the object should be placed or held
- [ ] Faces point outwards
- [ ] No two surfaces sit in exactly the same place, because they flicker
- [ ] Objects have clear names

## Export settings

- **GLB** is the simplest choice and keeps its scale. Turn on **Apply Modifiers**, or bevels and mirrors will be missing.
- **FBX** can arrive 100 times too big or too small. Set **Apply Scalings** to **FBX Unit Scale** and leave the other scale settings at 1.

## After importing

1. Check the size beside an avatar.
2. **Check the position.** Imported groups can be shifted or nested inside another model. Compare a known corner with its position in Blender.
3. Set collision. Use `Box` or a few simple parts for most things.
4. Reuse one mesh for repeated props. Duplicate it in Studio instead of importing it again.
5. Confirm who owns the asset. See [group games](lessons-from-real-games.md#group-games-and-personal-uploads).

## Attaching meshes to a character

`WeldConstraint` keeps parts at whatever distance they were when you connected them. If a gun mesh was 600 studs away at the time, it stays 600 studs away. Position it first, or use a `Weld` and set `C0`.

## If you build maps with scripts

- Keep the script as the source and treat the exported file as disposable.
- Render a preview from the player's height, not only from above.
- Automate checks for overlapping faces and triangle counts. They're hard to spot by eye.
