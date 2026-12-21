# Architecture

*[Version française](ARCHITECTURE.fr.md)*

How Craft Journey is organized: its layers, its files, and the words it uses. For the coding principles (SOLID, clean code), see [CONTRIBUTING.md](../CONTRIBUTING.md#software-craftsmanship).

## Layers

The addon follows a layered MVC design: each layer has its own folder in `src/`.

| Layer | Folder | Role | Depends on the WoW API | Tested with |
| --- | --- | --- | --- | --- |
| **Controllers** | `Controllers/` | Entry points: one controller per game event or player input, which reads what the game gives, calls the other layers and displays the result (the *C* of MVC). Controllers also declare the `/cj` subcommands they handle | Yes | A fake game API, then in game |
| **Router** | `Router/` | Plumbing of the `/cj` slash command: splits what the player typed, keeps the subcommands the controllers declared, and runs the one typed | No, pure Lua | Unit tests |
| **Services** *(to come)* | `Services/` | Business use cases: count the cached recipes, create an order… | No, pure Lua | Unit tests, with fake repositories |
| **Repositories** *(to come)* | `Repositories/` | Read and write external data: saved variables, bags, bank, professions | Yes | In game |
| **Domain** *(to come)* | `Domain/` | Business models only: recipe, order, reagent, stock | No, pure Lua | Unit tests |
| **Views** | `Views/` | What the player sees: chat messages today, frames later (the *V* of MVC) | Chat: no (returns text). Frames: yes | Unit tests (chat), in game (frames) |
| **Locales** | `Locales/` | One translation table per language, and the choice of the table for the client language | No, pure Lua | Unit tests |
| **Utils** | `Utils/` | Generic helpers (text processing…) | No, pure Lua | Unit tests |

Controllers call the services, the router and the views. Services use the repositories and the domain. The domain depends on nothing. Every layer can raise the player errors listed in `src/Errors.lua` (see [Errors](#errors)).

Only the controllers and the repositories call the WoW API. Every other layer receives what it needs (the translation table, the version, later the stock), which keeps it testable outside the game.

Translations hold sentences only. Formatting that is the same in every language (colors, the chat prefix) belongs to the views, so a translator cannot break it.

`Utils/` only takes functions that know nothing about the addon: they could be copied as is into another addon. Anything specific to Craft Journey belongs to a layer.

### Naming

A module is named after its resource and its layer, in the singular: `LoginController`, `SlashCommandController`, `HelpController`, `SlashCommandRouter`, `MessageView`, `TextUtil`, later `RecipeService`, `RecipeRepository`. The domain keeps the bare name of the model: `Recipe`, `Order`. A module lives in a file of the same name, in the folder of its layer.

## Files

```text
CraftJourney.toc          Addon manifest: metadata and the files to load, in order
src/
  Locales/
    enUS.lua              English translation table (fallback for every other language)
    frFR.lua              French translation table
    Locale.lua            Picks the translation table of a language, English by default
  Utils/
    TextUtil.lua          Text helpers: splits the first word from the rest
  Errors.lua              Catalogue of the player errors: one code and one raise function each
  Views/
    MessageView.lua       Chat messages: welcome, help, errors, colored prefix
  Router/
    SlashCommandRouter.lua        Keeps the /cj subcommands and runs the one typed
  Controllers/
    LoginController.lua           Welcome message at login (PLAYER_LOGIN event)
    HelpController.lua            Declares the help subcommand
    SlashCommandController.lua    The /cj slash command: bridge between the game and the router
spec/                     Tests, mirroring src/
  Locales/Locale_spec.lua
  Utils/TextUtil_spec.lua
  Errors_spec.lua
  Views/MessageView_spec.lua
  Router/SlashCommandRouter_spec.lua
  Controllers/            Controller tests, with a fake game API
  support/addon.lua       Test helper: loads addon files the way the game does
scripts/
  sync-to-game.sh         Copies the working copy to the game's AddOns folder
docs/                     Project documentation
```

Only the `.toc` sits at the root, as the game requires. The root otherwise holds the development configuration and the project documents.

### Load order

The game loads the files listed in the `.toc` from top to bottom, all sharing the same namespace table `ns`. A file can only use what earlier files put in `ns`, so the order follows the layers, from the inside out: locales, utils, errors, domain, repositories, services, views, router, then controllers. Controllers that declare subcommands load after the router, since they register with it as soon as they are loaded.

## Flow of a message

At login:

1. The game sends `PLAYER_LOGIN` to `LoginController`.
2. The controller asks the game for its language (`GetLocale`) and gets the matching translation table from `Locale.get`, English if the language is not translated. It reads the version from the `.toc`.
3. It calls `MessageView.welcome`, which colors the version, fills the translated sentence and adds the colored prefix.
4. The controller prints the result in the chat.

## Slash command

Two moments, like the routes of a web framework:

- **When the addon loads**, each controller declares the subcommands it handles with `SlashCommandRouter.register({ name = "help", run = function(args) … end })`. The router keeps them in a dictionary and never changes when a subcommand is added.
- **When the player types `/cj count Rugged Leather`**, the game calls the handler `SlashCommandController` stored in `SlashCmdList`. The controller passes the text to `SlashCommandRouter.dispatch`, which splits the subcommand from its arguments (`TextUtil.splitFirstWord`), lowercases it (an empty input means `help`), runs the matching `run` with the arguments untouched, and returns its result. The controller prints it.

`SlashCommandController` is only the bridge with the game: it declares no subcommand and holds the single `dispatch` call of the addon. The help is a subcommand like any other, declared by `HelpController`: it asks the router for the list of subcommands (`SlashCommandRouter.list()`, sorted by name) and gives it to `MessageView.help`.

### Adding a subcommand

1. In the controller of its domain, register it with a `name` (in English) and a `run` that calls the service and returns the text to print.
2. Add its help sentence `HELP_<NAME>` (for example `HELP_COUNT`) in every translation table: the help builds the key from the name.
3. If the controller is new, list it in the `.toc` after the router.

The router, the bridge and the help do not change.

## Errors

Errors are exceptions: the code that detects a problem raises it, and a single place catches it, so the layers in between do not pass error codes along.

- **Player errors** (an unknown subcommand, for example) are listed in `src/Errors.lua`: one constant per code (`Errors.UNKNOWN_SUBCOMMAND`) and one public function per error (`Errors.raiseUnknownSubCommand()`), which raises the table `{ code = "UNKNOWN_SUBCOMMAND" }`. Their sentence lives once in the translation tables, under the key `ERROR_<CODE>`.
- **Bugs**, which should never happen, are raised by Lua itself or with `error("…")` / `assert`, in English, with no code and no catalogue.

`SlashCommandController` runs `dispatch` inside `pcall`, the only one of the addon. When it catches an error, `Errors.isPlayerError` sorts it: a table with a `code` is shown in the chat through `MessageView.error`; anything else is a bug, raised again unchanged with `error(result, 0)`, so the game shows its error window with the original message.

To add a player error: a constant and a `raise` function in `Errors.lua`, and its `ERROR_<CODE>` sentence in every translation table.

## Globals

WoW shares one global environment between all addons, so the addon shares its modules through `ns`, never through globals (see [CONTRIBUTING.md](../CONTRIBUTING.md#no-globals)).

The only exception is what the game itself reads from the global environment. A slash command is registered by setting `SLASH_CRAFTJOURNEY1` and storing its handler in the game table `SlashCmdList`. These names are declared in the `globals` list of `.luacheckrc`, and only `SlashCommandController` writes them.

## Tests

- **Pure Lua layers** (locales, views, domain, services, router, utils): unit tests, no fake of the game. A private function (`local function`) cannot be reached from a test: it is tested through the public functions that use it.
- **Controllers**: the test loads the real locales, views and controller, and replaces only the game (`CreateFrame`, `GetLocale`, `SlashCmdList`, `print`…). Fake only what the controller under test calls. The test checks that the layers fit together. It can register a fake subcommand through `ns` to check the routing, the help or the error handling.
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
