# Craft Journey

[![CI](https://github.com/Gharan-WoW-Addons/CraftJourney/actions/workflows/ci.yml/badge.svg?event=pull_request)](https://github.com/Gharan-WoW-Addons/CraftJourney/actions/workflows/ci.yml)
[![License: GPL v3](https://img.shields.io/badge/License-GPLv3-blue.svg)](LICENSE)
[![Release](https://img.shields.io/github/v/release/Gharan-WoW-Addons/CraftJourney?include_prereleases&sort=semver)](https://github.com/Gharan-WoW-Addons/CraftJourney/releases)
[![CurseForge](https://img.shields.io/curseforge/dt/1858807?label=CurseForge&logo=curseforge)](https://www.curseforge.com/wow/addons/craft-journey)
[![Wago](https://img.shields.io/badge/Wago-Craft%20Journey-c1272d)](https://addons.wago.io/addons/craft-journey)

*[Version française](README.fr.md)*

A **World of Warcraft: Forever** addon that tracks your crafting orders across all your characters.

> 🚧 **Early alpha** — under development: the alpha versions lay the foundations, nothing is usable in game yet.

## What it does

Pick a recipe, set how many copies you want, and Craft Journey shows the reagents you need on screen, like a quest tracker: `owned / needed`, counting bags and bank.

- **Full reagent chain**: crafting 4 bags? Craft Journey works out the bolts of cloth *and* the raw cloth behind them. The chain stops at the first reagent no character of yours can craft.
- **Shared across your characters**: any character can follow any order. Create an order on your tailor, follow it on your warrior, and see how much cloth is left to farm.
- **Per-character totals**: each character's tracker adds up every order it follows.

## Compatibility

| Game | Status |
| --- | --- |
| World of Warcraft: Forever | Targeted |
| Other WoW versions | Not supported |

## Installation

Install it from [CurseForge](https://www.curseforge.com/wow/addons/craft-journey) or [Wago](https://addons.wago.io/addons/craft-journey) with their app, or download the zip of a version from the [Releases](https://github.com/Gharan-WoW-Addons/CraftJourney/releases) and extract it into `_forever_/Interface/AddOns/`.

| Versions | Channel | What to expect |
| --- | --- | --- |
| 0.1 to 0.4 | Alpha | Foundations, nothing usable in game yet |
| 0.5 to 0.12 | Beta | The tracking engine, with `/cj` commands: usable, rough edges expected |
| 1.0 and later | Release | The in-game interface, starting with a "Follow" button |

In alpha and beta, bugs are fixed in the next version, not patched in between.

## Contributing

Bug reports, ideas, translations and fixes are welcome. Read the [contributing guide](CONTRIBUTING.md) to get started.

## License

Copyright (C) 2026 GharanDev

Craft Journey is free software, released under the [GNU General Public License v3.0](LICENSE).
