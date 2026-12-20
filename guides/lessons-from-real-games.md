# Lessons from real games

These come from three projects: a rolling game with seasonal maps, a first-person team shooter, and a collecting game. Each one cost real time.

## The gun that was 595 studs away

**What happened:** After new gun models went in, players' hands were empty. The gun existed, with no errors.
**Why:** It was attached with a `WeldConstraint`, which keeps whatever distance exists at that moment. The mesh had been about 595 studs away.
**Fix:** A normal `Weld` with `C0` set to the grip position.
**Lesson:** When something is invisible, check where it is before you check whether it exists.

## Group games and personal uploads

**What happened:** New icons were refused in a game owned by a group. The importer also offered only a personal account as the owner for the meshes.
**Why:** In a group game, who uploads an asset matters as much as the asset itself.
**Fix:** Bring the images in through Studio's importer, then check that they load in the game.
**Lesson:** Decide who owns your assets on day one. Test one of each type before you upload a hundred.

## Maps that moved by themselves

**What happened:** Three finished maps imported at the wrong height, by about 16, 53 and 251 studs.
**Why:** Studio put the import inside another model and shifted it.
**Fix:** Move each one back, then compare one known part with its intended position.
**Lesson:** "It imported" isn't the same as "it's in the right place". Check a number.

## Flickering walls

**What happened:** Large areas shimmered as the camera moved.
**Why:** Different blocks had faces in exactly the same place. Simple collision parts also poked through the detailed meshes.
**Fix:** Make overlapping pieces slightly different sizes, and shrink the collision parts so they sit inside.
**Lesson:** Check for overlaps with a script. Still screenshots hide flicker.

## The landmark that hid the title

**What happened:** A big trophy in the lobby covered the game's name from the spawn point.
**Fix:** Scale it down and move the title.
**Lesson:** Judge a map from where players stand, not from the editor's camera.

## Invisible black wings

**What happened:** The black version of an item vanished on its dark shop card. A red flame did the same on a red one.
**Fix:** Change the colours, and zoom in on small items.
**Lesson:** Look at every skin on the background it will really appear on.

## The silent sounds

**What happened:** Ten sounds from a sound pack never played.
**Why:** They were private, so the game wasn't allowed to load them.
**Lesson:** Having an ID doesn't mean you can use it. Load every sound in a test and list the failures.

## The coin that wouldn't show

**What happened:** A coin emoji didn't appear in the interface.
**Fix:** Use plain text at first, then a proper coin image.
**Lesson:** Use images for important symbols.

## Clicks that missed by 58 pixels

**What happened:** Automated clicks on a Collect button did nothing, so it looked broken.
**Why:** The button's position included the top bar, and the click position didn't.
**Lesson:** Before you fix a bug, make sure the test isn't the thing that's wrong.

## Patterns across all three

- **Nothing was done until someone played it.** Most of these problems produced no error at all.
- **Imports are where things break.** Check size, position, ownership and collision every time.
- **Keep the old version** until the new one has been walked through.
- **Change the scenery, not the skeleton.** Keeping spawns, portals and names in place meant scripts kept working after full rebuilds.
