# Architecture

*[Version française](ARCHITECTURE.fr.md)*

How Craft Journey is organized: its layers, its files, and the words it uses. For the coding principles (SOLID, clean code), see [CONTRIBUTING.md](../CONTRIBUTING.md#software-craftsmanship).

## Layers

The addon follows a layered MVC design: each layer has its own folder in `src/`.

| Layer | Folder | Role | Depends on the WoW API | Tested with |
| --- | --- | --- | --- | --- |
| **Controllers** | `Controllers/` | Entry points: one controller per game event or player input. They read what the game gives, call the other layers and display the result (the *C* of MVC) | Yes | A fake game API, then in game |
| **Router** *(to come)* | `Router/` | Routing of the `/cj` slash command: finds the subcommand typed and calls the action a controller declared for it | No, pure Lua | Unit tests |
| **Services** *(to come)* | `Services/` | Business use cases: count the cached recipes, create an order… | No, pure Lua | Unit tests, with fake repositories |
| **Repositories** *(to come)* | `Repositories/` | Read and write external data: saved variables, bags, bank, professions | Yes | In game |
| **Domain** *(to come)* | `Domain/` | Business models only: recipe, order, reagent, stock | No, pure Lua | Unit tests |
| **Views** | `Views/` | What the player sees: chat messages today, frames later (the *V* of MVC) | Chat: no (returns text). Frames: yes | Unit tests (chat), in game (frames) |
| **Locales** | `Locales/` | One translation table per language, and the choice of the table for the client language | No, pure Lua | Unit tests |
| **Utils** *(to come)* | `Utils/` | Generic helpers (text processing…) | No, pure Lua | Unit tests |

Controllers call the services, the router and the views. Services use the repositories and the domain. The domain depends on nothing.

Only the controllers and the repositories call the WoW API. Every other layer receives what it needs (the translation table, the version, later the stock), which keeps it testable outside the game.

Translations hold sentences only. Formatting that is the same in every language (colors, the chat prefix) belongs to the views, so a translator cannot break it.

`Utils/` only takes functions that know nothing about the addon: they could be copied as is into another addon. Anything specific to Craft Journey belongs to a layer.

### Naming

A module is named after its resource and its layer, in the singular: `LoginController`, `SlashCommandController`, `MessageView`, later `RecipeService`, `RecipeRepository`. The domain keeps the bare name of the model: `Recipe`, `Order`. A module lives in a file of the same name, in the folder of its layer.

## Files

```text
CraftJourney.toc          Addon manifest: metadata and the files to load, in order
src/
  Locales/
    enUS.lua              English translation table (fallback for every other language)
    frFR.lua              French translation table
    Locale.lua            Picks the translation table of a language, English by default
  Views/
    MessageView.lua       Chat messages: welcome, help, colored prefix
  Controllers/
    LoginController.lua           Welcome message at login (PLAYER_LOGIN event)
    SlashCommandController.lua    The /cj slash command
spec/                     Tests, mirroring src/
  Locales/Locale_spec.lua
  Views/MessageView_spec.lua
  Controllers/            Controller tests, with a fake game API
  support/addon.lua       Test helper: loads addon files the way the game does
scripts/
  sync-to-game.sh         Copies the working copy to the game's AddOns folder
docs/                     Project documentation
```

Only the `.toc` sits at the root, as the game requires. The root otherwise holds the development configuration and the project documents.

### Load order

The game loads the files listed in the `.toc` from top to bottom, all sharing the same namespace table `ns`. A file can only use what earlier files put in `ns`, so the order follows the layers, from the inside out: locales, utils, domain, repositories, services, views, router, then controllers.

## Flow of a message

At login:

1. The game sends `PLAYER_LOGIN` to `LoginController`.
2. The controller asks the game for its language (`GetLocale`) and gets the matching translation table from `Locale.get`, English if the language is not translated. It reads the version from the `.toc`.
3. It calls `MessageView.welcome`, which colors the version, fills the translated sentence and adds the colored prefix.
4. The controller prints the result in the chat.

When the player types `/cj`, the game calls the handler that `SlashCommandController` stored in `SlashCmdList`; the controller then follows the same path with `MessageView.help`.

## Errors

- **Errors shown to the player** (an unknown subcommand, for example) are expected cases, not exceptions: the code returns them as a result, and their sentence lives once in the translation tables.
- **Programming errors**, which should never happen, are raised with `error()`. A shared `src/Errors.lua` module will hold them when the first one is needed.

## Globals

WoW shares one global environment between all addons, so the addon shares its modules through `ns`, never through globals (see [CONTRIBUTING.md](../CONTRIBUTING.md#no-globals)).

The only exception is what the game itself reads from the global environment. A slash command is registered by setting `SLASH_CRAFTJOURNEY1` and storing its handler in the game table `SlashCmdList`. These names are declared in the `globals` list of `.luacheckrc`, and only `SlashCommandController` writes them.

## Tests

- **Pure Lua layers** (locales, views, domain, services, router, utils): unit tests, no fake of the game. A private function (`local function`) cannot be reached from a test: it is tested through the public functions that use it.
- **Controllers**: the test loads the real locales, views and controller, and replaces only the game (`CreateFrame`, `GetLocale`, `SlashCmdList`, `print`…). Fake only what the controller under test calls. The test checks that the layers fit together.
- **In game**: the final check, with the real game.

A fake replaces what we do not control (the game) or another module used by the one under test (a repository behind a service, for example). Never a private function of the module itself.

## Ubiquitous language

The code speaks the language of the players (Domain-Driven Design). Use these words, in English, everywhere: code, tests, issues and pull requests.

| Term | Meaning |
| --- | --- |
| **Recipe** | What a profession can craft, with its reagents |
| **Reagent** | An item consumed by a recipe: cloth, bolt, thread… |
| **Order** | A recipe and a quantity the player wants to craft |
| **Stock** | The items a character holds, in bags and bank |
| **Track** | A character follows an order in its tracker window |
