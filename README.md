# Mage Tools Forever Broker

Keep Mage Tools Forever settings, conjure status and frame controls one click away on a LibDataBroker bar.

- Left-click opens Mage Tools settings.
- Right-click prints conjure status.
- Shift-left-click unlocks Dyre’s addon frames.
- Shift-right-click locks those frames again.

## Setup

Requires [Mage Tools Forever](https://www.curseforge.com/wow/addons/mage-tools-forever). This launcher activates on mage characters. Use a LibDataBroker display such as Bazooka and enable **Mage Tools Forever**.

[Source code](https://github.com/bhuddleston42/MageToolsForeverBroker) · [Report an issue](https://github.com/bhuddleston42/MageToolsForeverBroker/issues)

## Publishing

Push a stable annotated version tag matching the TOC, such as `v1.0.1`, to publish. GitHub Actions validates the source and packages a GitHub release; the connected CurseForge native packager handles the CurseForge Release file through its push webhook. No CurseForge publishing token belongs in this repository or its Actions secrets.

## Feedback

[Report an issue](https://github.com/bhuddleston42/MageToolsForeverBroker/issues) with the addon version, expected behavior and Lua error if available.

## Testing

Release packaging and Lua syntax are checked automatically. Included regression tests use simulated game APIs. Real gameplay and combinations of third-party addons can expose additional issues; please report them.
