# 9. Interface

Design for a phone first. If it works there, it will work on a computer.

## Layout

- Size with **Scale**, then limit the extremes with `UISizeConstraint` or `UIAspectRatioConstraint`.
- Keep buttons away from the top bar, the thumbstick and the jump button.
- Make touch targets at least 44 pixels on their shortest side (rule of thumb).
- Check small phone, tablet and desktop in the device emulator. Try long text and large numbers.

## Make it clear

- Give each screen **one main action**, and make that button the most obvious thing on it.
- Put a few important buttons on the main screen, and the rest in menus.
- Never rely on colour alone. Add an icon or a word.
- Use short words: "Buy", "Equip", "Maxed".
- Show why something is unavailable: "Need 50 more coins" is better than a grey button.

## Make it feel good

- Respond to a press immediately, even if the server hasn't answered yet.
- Keep animations short, around 0.15 to 0.25 seconds (rule of thumb).
- Respect `GuiService.ReducedMotionEnabled`.

## Show the right buttons

Use `UserInputService.PreferredInput` to choose between keyboard, gamepad and touch prompts, and update when it changes. Checking `TouchEnabled` gets laptops with touchscreens wrong.

## Small traps

- Some emoji don't display in game. Use an image for currency icons.
- Dark items vanish on dark cards. Check every skin against its background.
- `AbsolutePosition` and mouse positions can differ by the height of the top bar. If clicks land slightly off, check `IgnoreGuiInset` first.
- Text that players type, such as pet names, must be filtered with `TextService` before others see it.
