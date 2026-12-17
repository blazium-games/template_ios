# iOS

![iOS](https://raw.githubusercontent.com/blazium-games/template_ios/master/docs/media/header.png)

![iOS screenshot](https://raw.githubusercontent.com/blazium-games/template_ios/master/docs/media/screenshot.png)

[Watch the preview (MP4)](https://github.com/blazium-games/template_ios/blob/master/docs/media/preview.mp4)

A blank phone root. `notch_clear(top)` rejects a top under 62, so the panel stays clear of the notch.

Follow-on scene: `scenes/panel.tscn`.

## What you get

A portrait 1080x1920 phone layout drawn as a mock iPhone: a Dynamic Island, clock and battery in a striped unsafe band along the top, a dashed safe-area line at 62, rounded screen corners and a home indicator. One Hub-styled sample panel sits just under the line, and a welcome card explains the rule, the controls and the next step. A single rule guards the next screen: the panel may only open while its top is clear of the notch (62 or more). The desktop window opens at 540x960 and scales the phone layout to fit.

## How to play

- F or left click: open the panel (`scenes/panel.tscn`) when the top is clear.
- Space: slide the panel under the notch. Its border and status turn red. Primary is then rejected: the panel shakes, the band flashes, and an error tone plays.
- Escape: pause and resume ("Paused / Esc to resume" veil). Primary does nothing while paused.
- WASD is mapped for you, but this blank starter has nothing to move yet.

The preview was recorded with `tools/capture/capture.tscn`, which plays these steps on its own and prints each result. Run it with `blazium --path . res://tools/capture/capture.tscn`. Set `DEMO_NO_CAPTIONS=1` to hide its caption bar.

## Where to start editing

- `scripts/rules.gd`: the notch rule (`notch_clear`, `may_panel`).
- `scripts/presenter.gd`: reads input and calls the rules.
- `scenes/opener.tscn`: the main scene layout. Delete the `Welcome` card and replace `PanelMark` with your first screen.
- `scripts/phone_shell.gd`: the mock iPhone (island, safe-area line, corners). Delete `SafeGuide` and `PhoneShell` when you no longer need the guide.
- `scripts/welcome.gd`, `scenes/pause_veil.tscn`, `assets/hub_theme.tres`: the welcome card, pause veil, and the m5x7 Hub theme.
- `scenes/panel.tscn` and `scripts/follow.gd`: the follow-on scene.
- `tests/gdscript/test_loop.gd`: the Autowork tests for the rule.

## Open

Download the editor from [blazium.app/download](https://blazium.app/download), or install it with:

```text
blazium-cli install latest-release
```

Open this folder and press Play. The main scene is `scenes/opener.tscn`.

## Controls

WASD or the left stick is mapped for movement (nothing moves yet in this blank starter). Space or the south gamepad button leaps. Escape or Start pauses. F, left click, or the west gamepad button is the primary action. Primary opens the panel when the top is clear. Leap pulls the panel under the notch.

## Tests

From this folder, with `blazium` on your PATH:

```text
blazium --headless --path . -s res://run_tests.gd
python tools/check_names.py
```

Exit code 0 on both is the pass. Crash reporting is in [docs/crash-reporting.md](docs/crash-reporting.md). How to extend this starter is in [docs/engineer.md](docs/engineer.md).

Game MCP tools: `read_ios, reset_ios, set_halt, exercise_ios`. `exercise_*` calls one public rule method. Pass `action` and an `args` array. It is not eval. Headless Autowork does not start MCP unless you also pass `--enable-mcp`.

## Publish on Blazium Games

Games made from this starter can be published on [Blazium Games](https://blazium.games). Docs are at [docs.blazium.games](https://docs.blazium.games). Upload builds with `chauffeur`, from the `@blazium-games/cli` package. The Blazium engine and the Blazium Games store are independent: a game on the store does not have to use the engine, and the engine does not require the store.

## Credits

The m5x7 font and the UI sounds are CC0. See [assets/CREDITS.md](assets/CREDITS.md).

## Blazium Engine

[Blazium Engine](https://blazium.app) is the free MIT game engine. The editor belongs to it. `blazium-cli` installs editors, manages projects, remote-controls a running editor, and deploys to Steam and itch.io. Two lines ship: `blazium-dev` is the Godot 4.3+ line, and `blazium_4.8` is the Godot 4.8+ line. Hub, the crash reporter, skills, and subagents track `blazium_4.8`.

## Blazium Games

[Blazium Games](https://blazium.games) is a separate store, operated by Divine Games, Inc. It is the platform for playing and publishing games, applications, mods, and assets. A game on that store does not have to be made with the Blazium engine, and the engine does not require that store. `chauffeur` is the only upload tool for Blazium Games. Docs are at [docs.blazium.games](https://docs.blazium.games).

## Community

- Official website: [https://blazium.app/](https://blazium.app/)
- IndieDB blog: [https://www.indiedb.com/engines/blazium-engine](https://www.indiedb.com/engines/blazium-engine)
- Official community: [Discord](https://blazium.app/chat)
- Docs: [docs.blazium.app](https://docs.blazium.app)

## Platform

- Docs: [docs.blazium.app](https://docs.blazium.app) and [docs.blazium.games](https://docs.blazium.games)
- Skills: `npm install @blazium-engine/skills`
- Editor MCP: http://127.0.0.1:6506/mcp for scenes, scripts, and Autowork tools
- Game MCP: http://127.0.0.1:6507/mcp for this starter only
- CLI: [blazium-cli](https://github.com/blazium-games/blazium-cli) installs the editor. It is not the Games uploader.
- Hub: [BlaziumHub](https://github.com/blazium-games/blazium-hub) opens projects in the editor
- Launcher: [BlaziumLauncher](https://github.com/blazium-games/games_launcher) plays store games. It does not open this starter.
- Support: [blazium-games/support](https://github.com/blazium-games/support/issues). Status: [status.blazium.games](https://status.blazium.games)

Run one starter at a time. Every starter uses ports 6506 and 6507.

## Support

- Bugs in this starter: open an issue on this repository.
- Engine bugs: [blazium-games/blazium](https://github.com/blazium-games/blazium/issues).
- Store, account, or payment issues: [blazium-games/support](https://github.com/blazium-games/support/issues) or [blazium.games/support](https://blazium.games/support). Email [support@blazium.games](mailto:support@blazium.games) for account and payment problems. Do not post passwords, login codes, API keys, or payment details.
- Security reports: use the private advisory on [blazium-games/support](https://github.com/blazium-games/support/security/advisories/new). Do not open a public issue.
- Status: [status.blazium.games](https://status.blazium.games).

## License

Licensed under the MIT License. See [LICENSE](LICENSE).
