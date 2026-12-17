# Review: iOS (phase 2)

## What was missing or weak

- Readability: the opener was a flat blue rectangle under a thin dark strip. Nothing said that the strip was the notch, where the safe area starts, or what to press. A rejected F/click did nothing visible.
- Art: no phone cues at all, so it did not read as an iPhone layout. Leap stretched the rectangle upward instead of moving it.
- Audio: none.
- Feedback: pause had no on-screen state; the capture driver drew a loose scene-name label in the middle of the screen.
- Docs: README media used relative paths that break in the release zip; no credits or publishing section.

## What changed

- `scripts/phone_shell.gd` draws a mock iPhone in two layers: under the UI, amber stripes over the unsafe band, a dashed safe-area line at y 62 and a faint dot grid; on top, a Dynamic Island pill with a camera dot, a 9:41 clock, signal and battery glyphs, rounded black screen corners and a home indicator. On a rejection the band and line flash red (`alarm()`).
- `PanelMark` is now a Hub-styled `Panel` (#231C37, #AD41DE border, rounded corners, glow) with sample text and a live status line ("top = 62 clear of the notch" in green, "top = 0 under the notch" in red with a red border). Space slides it up under the island with a tween instead of stretching it.
- Welcome card (`Welcome`, `scripts/welcome.gd`) explains the rule, shows the three controls as key chips, answers each action in a notice line, and names the next step. It fades in; the presenter only calls it if it exists.
- Rejected F/tap: panel shake, red band flash, soft error tone, notice. Space: soft tap tone. Opening `scenes/panel.tscn`: card pops in with a green border and a confirm tone. Esc: "Paused / Esc to resume" veil with a click (`scenes/pause_veil.tscn`, both scenes).
- m5x7 font and Hub colours in `assets/hub_theme.tres`, purple gradient background, dark clear colour, "Made with Blazium" on both scenes.
- Capture driver: Hub-styled caption bar near the bottom with the scene path under it; `DEMO_NO_CAPTIONS=1` hides it for header frames.
- README: absolute media URLs, header, updated "What you get", "Publish on Blazium Games", "Credits". `docs/engineer.md` lists the new files.
- Rules, node names used by scripts/tests/MCP (`Opener`, `Follow`, `SheetLens`, `PanelMark`, `Notch`, `Field`, `ClearPanel`) and tests are unchanged.

## Still left

- The notch is a fixed 62 px of a 1080x1920 layout. It does not read the real device safe area (`DisplayServer.get_display_safe_area()`); that is the natural next step for a real iOS build.
- Space has no way back except reloading the scene (by design of the rule; the demo uses a reload).
- Text is English only, and the pixel font is soft at the 540x960 desktop window scale.
- Running the test runner prints the expected "No current camera" line from BootGuard (the runner is the main loop).
