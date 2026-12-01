# Architecture

*[Version française](ARCHITECTURE.fr.md)*

How Craft Journey is organized: its layers, its files, and the words it uses. For the coding principles (SOLID, clean code), see [CONTRIBUTING.md](../CONTRIBUTING.md#software-craftsmanship).

## Layers

The addon is split into layers. Dependencies only point inwards, towards the domain.

| Layer | Role | Depends on the WoW API | Tested with |
| --- | --- | --- | --- |
| **Domain** | Business rules: orders, recipes, reagent chain, totals, chat messages | No, pure Lua | Unit tests |
| **Locales** | One translation table per language: the sentences shown to the player | No, data only | Through the domain tests |
| **Controllers** | Handle game events and player actions (slash commands), call the domain, refresh the views (the *C* of MVC) | Yes | Tests with a fake game API, then in game |
| **Adapters** *(to come)* | Read the game: bags, bank, professions, saved variables | Yes | In game |
| **Views** *(to come)* | Frames shown to the player (the *V* of MVC) | Yes | In game |

The domain never calls the WoW API. It receives what it needs from the outer layers (the translation table, the version, later the stock), which keeps it testable outside the game.

Translations hold sentences only. Formatting that is the same in every language (colors, the chat prefix) belongs to the domain, so a translator cannot break it.

## Files

```text
CraftJourney.toc          Addon manifest: metadata and the files to load, in order
src/
  Locales/
    enUS.lua              English translation table (fallback for every other language)
    frFR.lua              French translation table
  Domain/
    Message.lua           Chat messages: welcome, help, colored prefix
  Controller.lua          Login event and the /cj command
spec/                     Tests, mirroring src/
  Domain/
    Message_spec.lua      Unit tests of the domain
  Controller_spec.lua     Controller tests, with a fake game API
  support/addon.lua       Test helper: loads addon files the way the game does
scripts/
  sync-to-game.sh         Copies the working copy to the game's AddOns folder
docs/                     Project documentation
```

Only the `.toc` sits at the root, as the game requires. The root otherwise holds the development configuration and the project documents.

### Load order

The game loads the files listed in the `.toc` from top to bottom, all sharing the same namespace table `ns`. A file can only use what earlier files put in `ns`, so the order follows the layers: locales, then domain, then controllers.

## Flow of a message

At login:

1. The game sends `PLAYER_LOGIN` to the controller.
2. The controller picks the translation table for the client language (English if the language is not translated) and reads the version from the `.toc`.
3. It calls `Message.welcome`, which colors the version, fills the translated sentence and adds the colored prefix.
4. The controller prints the result in the chat.

When the player types `/cj`, the game calls the handler stored in `SlashCmdList`; the controller then follows the same path with `Message.help`.

## Globals

WoW shares one global environment between all addons, so the addon shares its modules through `ns`, never through globals (see [CONTRIBUTING.md](../CONTRIBUTING.md#no-globals)).

The only exception is what the game itself reads from the global environment. A slash command is registered by setting `SLASH_CRAFTJOURNEY1` and storing its handler in the game table `SlashCmdList`. These names are declared in the `globals` list of `.luacheckrc`, and only the controllers write them.

## Tests

- **Domain**: unit tests in pure Lua, no fake needed. A private function (`local function`) cannot be reached from a test: it is tested through the public functions that use it.
- **Controllers**: the test loads the real locales, domain and controller, and replaces only the game (`CreateFrame`, `GetLocale`, `SlashCmdList`, `print`…). It checks that the layers fit together.
- **In game**: the final check, with the real game.

A fake replaces what we do not control (the game) or, later, another domain module used by the one under test. Never a private function of the module itself.

## Ubiquitous language

The code speaks the language of the players (Domain-Driven Design). Use these words, in English, everywhere: code, tests, issues and pull requests.

| Term | Meaning |
| --- | --- |
| **Recipe** | What a profession can craft, with its reagents |
| **Reagent** | An item consumed by a recipe: cloth, bolt, thread… |
| **Order** | A recipe and a quantity the player wants to craft |
| **Stock** | The items a character holds, in bags and bank |
| **Track** | A character follows an order in its tracker window |
