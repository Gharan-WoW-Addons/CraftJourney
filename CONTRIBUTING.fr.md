# Contribuer à Craft Journey

*[English version](CONTRIBUTING.md)*

Merci de votre intérêt pour Craft Journey ! Ce guide explique comment signaler un problème, proposer une idée et contribuer au code.

## Comment contribuer

- **Signaler un bug** : ouvrez une issue avec le formulaire *Bug report*. Une traduction fausse ou manquante est aussi un bug.
- **Proposer une fonctionnalité** : ouvrez une issue avec le formulaire *Feature request*, en partant de votre cas d'usage.
- **Traduire** : quand l'addon aura ses fichiers de langue, les traductions se proposeront par pull request.
- **Écrire du code ou de la documentation** : choisissez une issue avec le label `accepted` (voir plus bas) et ouvrez une pull request.

Cherchez d'abord dans les [issues existantes](https://github.com/Gharan-WoW-Addons/CraftJourney/issues) : votre problème ou votre idée y est peut-être déjà.

Les formulaires d'issue sont en anglais, mais vous pouvez les remplir en français.

## Cycle de vie d'une issue

| Étape | Statut | Comment |
| --- | --- | --- |
| Nouvelle issue | Backlog | Label `needs-triage` posé par les formulaires |
| Affinage | Backlog | Les mainteneurs précisent le périmètre et les critères d'acceptation. Pour un bug, ils vérifient seulement qu'il est complet (étapes de reproduction, versions, logs) et que ce n'est pas un doublon. Un bug **Urgent** saute l'affinage |
| Acceptée | Todo | Label `accepted` : l'issue est prête à être réalisée |
| Démarrée | In progress | Quelqu'un est assigné : il travaille dessus |
| Pull request | In review | Une pull request liée à l'issue est prête pour la relecture |
| Fusionnée | Done | La pull request ferme l'issue |

Le statut change automatiquement. **Attendez le label `accepted` avant de coder**, et laissez un commentaire sur l'issue pour qu'un mainteneur vous l'assigne. Ainsi, personne ne travaille sur quelque chose qui ne sera pas fusionné, et deux personnes ne travaillent jamais sur la même issue.

### Priorité et effort

Chaque issue reçoit une priorité et un effort pendant l'affinage. Ils indiquent quand elle sera réalisée.

**Pas de patch avant la v1.0.0.** Les versions alpha et beta servent aux tests : qui en installe une accepte ses bugs et attend la version suivante. Jusqu'à la v1.0.0, un bug n'est jamais Urgent ni High : il va dans un milestone (Medium ou Low), et aucun hotfix n'interrompt le travail en cours. La grille complète ci-dessous s'applique à partir de la v1.0.0.

| Priorité | Bug | Feature / Task |
| --- | --- | --- |
| Urgent | Casse une version publiée ou faille de sécurité : pris tout de suite, sans affinage, hotfix depuis `main` | Non utilisée |
| High | Bug en jeu gênant : corrigé après la feature en cours, dans une version de patch (hotfix) | Bloque d'autres issues du milestone : prise en premier |
| Medium | Gênant, sans version publiée touchée (outillage, développement) : corrigé dans le milestone en cours | Cœur du milestone |
| Low | Pas gênant : corrigé dans un milestone à venir | Optionnelle : sort du milestone si le temps manque |

L'effort est relatif à la complexité, pas un nombre d'heures :

| Effort | Signification |
| --- | --- |
| Low | Changement simple et connu, peu de fichiers, aucune inconnue |
| Medium | Plusieurs fichiers ou parties, ou une inconnue à lever |
| High | Beaucoup d'inconnues ou gros morceau : à découper si possible |

## Workflow Git

Le dépôt suit un gitflow allégé :

- `develop` est la branche par défaut : elle rassemble la prochaine version.
- `main` contient les versions publiées, un tag par version (voir [Publier une version](#publier-une-version)).

Pour contribuer :

1. Forkez le dépôt (les mainteneurs travaillent sur des branches du dépôt lui-même).
2. Créez une branche depuis `develop`, nommée d'après l'issue : `feature/<numéro d'issue>-<sujet>`, par exemple `feature/12-reagent-chain`.
3. Commitez comme vous voulez sur votre branche : les commits sont regroupés (squash) à la fusion.
4. Ouvrez une pull request vers `develop`, remplissez le modèle et ajoutez `Closes #<numéro d'issue>` à sa description.
5. Un code owner la relit. Une fois approuvée, la pull request est fusionnée en squash.

### Titre de la pull request

Le titre de la pull request devient le commit sur `develop` : il suit donc [Conventional Commits](https://www.conventionalcommits.org/fr/) : `<type>: <résumé>`, en anglais, à l'impératif, en minuscules.

| Type | À utiliser pour |
| --- | --- |
| `feat` | Une nouvelle fonctionnalité pour le joueur |
| `fix` | Une correction de bug |
| `docs` | De la documentation uniquement |
| `test` | Ajouter ou corriger des tests |
| `refactor` | Un changement de code qui ne corrige pas de bug et n'ajoute pas de fonctionnalité |
| `perf` | Une amélioration de performance |
| `build` | Configuration du dépôt, outillage, packaging |
| `ci` | Workflows d'intégration continue |

Exemples : `feat: track orders across characters`, `fix: wrong wool count for bags`.

## Intégration continue

Chaque pull request vers `develop` ou `main` lance ces vérifications. Elles sont toutes **obligatoires** : une seule en rouge bloque la fusion.

| Vérification | Ce qu'elle contrôle |
| --- | --- |
| `lint` | Luacheck et `stylua --check` : aucun avertissement, code formaté |
| `test` | Tests busted, avec le résumé de couverture dans le résumé du job |
| `pr-title` | Le titre suit Conventional Commits (voir plus haut) |
| `Analyze (actions)` | Analyse de sécurité CodeQL des workflows GitHub Actions |
| `release-version` | Pull requests vers `main` seulement : voir [Publier une version](#publier-une-version) |

Lancez `luacheck .`, `stylua --check .` et `busted` en local avant de pousser : la CI installe les mêmes outils, aux mêmes versions (figées dans `.github/workflows/ci.yml` : une version change aux deux endroits).

La branche doit aussi être **à jour** avec sa branche cible : ce que la CI a testé est exactement ce qui est fusionné. Si `develop` a avancé depuis l'ouverture de votre pull request, cliquez sur **Update branch** dans la pull request (ou fusionnez `develop` dans votre branche et poussez).

Après une fusion dans `develop`, seul CodeQL tourne à nouveau, pour garder l'onglet *Security* à jour. Dependabot ouvre des pull requests pour mettre à jour les GitHub Actions des workflows.

## Publier une version

Les mainteneurs publient une version en fusionnant `develop` dans `main`. Rien d'autre ne se fait à la main : ni tag, ni numéro de version dans un fichier, ni envoi.

1. Toutes les issues du milestone `vX.Y.Z` sont fermées (fusionnées dans `develop`).
2. Ouvrez une pull request de `develop` vers `main`, titrée `Release vX.Y.Z`.
3. La vérification `release-version` calcule la version avec [svu](https://github.com/caarlos0/svu) à partir des titres de commits depuis la dernière version, et passe au rouge si :
   - le titre ne donne pas cette version (`feat` donne la mineure suivante, `fix` le patch suivant, les autres types aucune version) ;
   - le milestone `vX.Y.Z` n'existe pas ou contient encore des issues ouvertes ;
   - la version est déjà publiée.
4. Fusionnez la pull request en **merge commit** (seule méthode autorisée sur `main`).
5. Le workflow `Release` tague alors la version et lance un second passage sur ce tag : il écrit la release note, [BigWigs Packager](https://github.com/BigWigsMods/packager) construit le zip, crée la GitHub Release et envoie la version sur CurseForge et Wago. Enfin, le milestone est fermé.

Si la publication échoue, corrigez la cause, puis relancez-la sur le tag : *Actions* > *Release* > *Run workflow*, avec *Use workflow from* réglé sur le tag (par exemple `v0.2.0-alpha`).

**Canaux** : le suffixe du tag fixe le canal de CurseForge et Wago.

| Versions | Canal | Tag |
| --- | --- | --- |
| v0.1.0 à v0.4.0 | Alpha : les fondations | `vX.Y.Z-alpha` |
| v0.5.0 à v0.12.0 | Beta : les features pilotées par les commandes `/cj` | `vX.Y.Z-beta` |
| v1.0.0 et plus | Release : l'interface en jeu | `vX.Y.Z` |

Tant que la version est en 0.x, un changement cassant (`feat!`) donne quand même une mineure (`svu next --v0`).

**Release note** : une ligne par commit `feat` et `fix` depuis la version précédente, écrite par `scripts/release-notes.sh`. Elle est publiée avec la GitHub Release, sur CurseForge et Wago, et dans le zip sous le nom `CHANGELOG.md`. Le dépôt ne garde aucun fichier de changelog : l'historique, c'est la page [Releases](https://github.com/Gharan-WoW-Addons/CraftJourney/releases). Les titres de commits sont ce que lisent les joueurs : écrivez-les pour eux.

**Version en jeu** : le fichier `.toc` contient `## Version: @project-version@`, remplacé par le tag dans le zip publié. Une copie de travail affiche `dev` à la place.

**Mise en place** (déjà faite, pour mémoire) : le fichier `.toc` contient les ID des projets (`X-Curse-Project-ID`, `X-Wago-ID`), et les secrets du dépôt `CF_API_TOKEN` et `WAGO_API_TOKEN` contiennent les tokens d'envoi de CurseForge et Wago. svu est figé dans `release-check.yml` et `release.yml`, avec sa somme de contrôle : mettez les deux à jour ensemble.

## Outils de développement

Tout ce qui est propre au projet vit dans le projet : Lua, ses paquets et le formateur sont installés dans `lua_modules/` (ignoré par Git), rien n'est installé en global à part `pipx`.

| Outil | Version | Rôle |
| --- | --- | --- |
| [Lua](https://www.lua.org/) | 5.1.5 | La version embarquée dans le jeu |
| [LuaRocks](https://luarocks.org/) | 3.13.0 | Gestionnaire de paquets Lua |
| [busted](https://lunarmodules.github.io/busted/) | 2.3.0 | Tests unitaires |
| [LuaCov](https://lunarmodules.github.io/luacov/) | 0.17.0 | Couverture des tests |
| [Luacheck](https://luacheck.readthedocs.io/) | 1.2.0 | Analyse statique (variables non définies ou inutilisées, globales…) |
| [StyLua](https://github.com/JohnnyMorganz/StyLua) | 2.7.0 | Formateur de code |

### Installation

Prérequis : Git, Python 3, un compilateur C (sur macOS : `xcode-select --install`) et [pipx](https://pipx.pypa.io/) (sur macOS : `brew install pipx`).

Depuis la racine du dépôt :

```bash
# Lua 5.1 (avec ses correctifs officiels) et LuaRocks, isolés dans lua_modules/
pipx run hererocks==0.25.1 lua_modules -l5.1 --patch -r@v3.13.0

# Activer l'environnement (comme un venv Python), puis installer les outils
source lua_modules/bin/activate
luarocks install busted 2.3.0-1
luarocks install luacov 0.17.0-1
luarocks install luacheck 1.2.0-1

# StyLua : binaire de la release GitHub, dans le même dossier
# (macOS Intel : stylua-macos-x86_64.zip, Linux : stylua-linux-x86_64.zip)
curl -L -o /tmp/stylua.zip https://github.com/JohnnyMorganz/StyLua/releases/download/v2.7.0/stylua-macos-aarch64.zip
unzip -o /tmp/stylua.zip -d lua_modules/bin && chmod +x lua_modules/bin/stylua
```

Sous Windows, [hererocks](https://github.com/luarocks/hererocks) a besoin de MinGW ou de Visual Studio, l'environnement s'active avec `lua_modules\bin\activate.bat` (ou `activate.ps1`), et StyLua vient de `stylua-windows-x86_64.zip` (`stylua-windows-aarch64.zip` sur ARM).

[hererocks](https://github.com/luarocks/hererocks) est lancé avec `pipx run` : il n'est pas installé, il ne sert qu'à créer `lua_modules/`.

### Au quotidien

```bash
source lua_modules/bin/activate   # une fois par terminal ; on en sort avec deactivate-lua

busted                            # tests, avec les données de couverture
luacov                            # rapport de couverture dans luacov.report.out
luacheck .                        # analyse statique
stylua .                          # formate le code (stylua --check . vérifie seulement)
```

Fichiers de configuration : `.busted`, `.luacov`, `.luacheckrc`, `stylua.toml`.

### Tests

Les tests sont dans `spec/` et se terminent par `_spec.lua`. Ils couvrent le domaine en Lua pur, et les contrôleurs avec une fausse API du jeu. Pour charger un fichier de l'addon comme le fait le jeu (avec `local addonName, ns = ...`), utilisez le helper de test :

```lua
local Addon = require("spec.support.addon")

local ns = Addon.load("src/Domain/Order.lua")
```

### VS Code

Ouvrez le dossier du dépôt : VS Code propose les extensions recommandées (`.vscode/extensions.json`) :

- [Lua](https://marketplace.visualstudio.com/items?itemName=sumneko.lua) (LuaLS) : complétion et erreurs dans l'éditeur.
- [WoW API](https://marketplace.visualstudio.com/items?itemName=ketho.wow-api) : documentation de l'API du jeu pour LuaLS.
- [WoW TOC](https://marketplace.visualstudio.com/items?itemName=stanzilla.vscode-wow-toc) : colore le fichier `.toc` (directives, commentaires, fichiers).
- [StyLua](https://marketplace.visualstudio.com/items?itemName=JohnnyMorganz.stylua) : formate les fichiers Lua à l'enregistrement, avec le StyLua de `lua_modules/`.
- [Run on Save](https://marketplace.visualstudio.com/items?itemName=emeraldwalk.RunOnSave) : copie l'addon dans le jeu à l'enregistrement (voir *En jeu*).

Les réglages partagés sont dans `.vscode/settings.json`. Ils demandent à l'extension WoW API d'écrire ses réglages LuaLS (Lua 5.1, annotations de l'API du jeu) dans vos réglages **utilisateur**, pas dans le dépôt : ils s'appliquent alors à tous vos addons WoW, et `.vscode/settings.json` reste propre quelle que soit la façon d'ouvrir le projet.

### En jeu

Copiez l'addon dans le dossier `Interface/AddOns/` du jeu avec le script de synchronisation. Il ne copie que les fichiers utiles au jeu, et retire du dossier du jeu les fichiers que vous avez supprimés :

```bash
# Adaptez le chemin à votre installation
scripts/sync-to-game.sh "/Applications/World of Warcraft/_forever_/Interface/AddOns"
```

Ne liez pas le dépôt par un lien symbolique : il casse les mises à jour du jeu dans Battle.net.

Le script copie la copie de travail dans son propre dossier `CraftJourney-dev`, avec son fichier `.toc` renommé `CraftJourney-dev.toc` (le jeu ne charge qu'un `.toc` qui porte le nom de son dossier) et *(dev)* ajouté à son titre. La version publiée, installée depuis CurseForge ou Wago, garde le dossier `CraftJourney` : les deux restent installées côte à côte, vous pouvez donc reproduire un bug sur la version publiée, puis le corriger sur la copie de travail. **N'activez qu'une des deux à la fois** dans la liste des AddOns du jeu : elles partagent les mêmes commandes et variables globales. Chacune garde ses propres données sauvegardées.

Pour copier à chaque enregistrement, installez l'extension recommandée **Run on Save** et ajoutez ce bloc à vos réglages **utilisateur** (*Preferences: Open User Settings (JSON)*), avec votre propre chemin. L'extension ne lit ses réglages qu'au niveau de la fenêtre : ce bloc ne fonctionne donc pas depuis `.vscode/settings.json` dans un workspace multi-root.

```json
"emeraldwalk.runonsave": {
  "commands": [
    {
      "match": "/CraftJourney/.*\\.(lua|toc)$",
      "notMatch": "/CraftJourney/(spec|lua_modules)/",
      "cmd": "\"${workspaceFolder}/scripts/sync-to-game.sh\" \"/Applications/World of Warcraft/_forever_/Interface/AddOns\""
    }
  ]
}
```

Supprimer un fichier ne déclenche pas la copie : il disparaît du dossier du jeu au prochain enregistrement, ou en lançant le script à la main.

Sous Windows, faites la même copie avec `robocopy` (adaptez les chemins et reprenez les exclusions du script) :

```bat
robocopy "C:\chemin\vers\CraftJourney" "C:\Program Files (x86)\World of Warcraft\_forever_\Interface\AddOns\CraftJourney-dev" /MIR /XD .git .github .vscode lua_modules spec docs scripts /XF *.md LICENSE stylua.toml luacov.* CraftJourney.toc CraftJourney-dev.toc
copy "C:\chemin\vers\CraftJourney\CraftJourney.toc" "C:\Program Files (x86)\World of Warcraft\_forever_\Interface\AddOns\CraftJourney-dev\CraftJourney-dev.toc"
```

Puis en jeu :

- `/reload` recharge l'interface après une modification.
- `/console scriptErrors 1` affiche les erreurs Lua.

## Sécurité

Vous avez trouvé une faille ? N'ouvrez **pas** d'issue publique : signalez-la en privé, comme expliqué dans [SECURITY.md](SECURITY.md) ([version française](SECURITY.fr.md)).

## Software craftsmanship

Craft Journey est un petit addon, écrit avec soin. Nous préférons un code facile à lire, à tester et à faire évoluer à un code astucieux.

### Principes

- **Clean code** : des noms clairs tirés du domaine, des fonctions courtes qui font une seule chose, pas de code mort, pas de code commenté. Les commentaires expliquent le *pourquoi*, le code explique le *quoi*.
- **Les tests d'abord sur le domaine** : les règles métier sont écrites en Lua pur et couvertes par des tests, idéalement écrits avant le code.
- **Règle du boy-scout** : laissez le code un peu plus propre que vous ne l'avez trouvé, dans le périmètre de votre pull request.
- **Pas de sur-ingénierie** : construisez ce dont l'issue a besoin, rien de plus. Trois lignes semblables valent mieux qu'une abstraction prématurée.

### Architecture et langage ubiquitaire

Les couches, les fichiers, les tests et le vocabulaire du domaine sont décrits dans [docs/ARCHITECTURE.fr.md](docs/ARCHITECTURE.fr.md). Lisez-le avant votre première contribution.

### SOLID en Lua

Lua n'a ni classes ni interfaces, mais les principes s'appliquent quand même :

- **Responsabilité unique** : un module, une seule raison de changer. Calculer la chaîne de composants et dessiner la fenêtre de suivi sont deux modules.
- **Ouvert/fermé** : ajoutez un comportement avec de nouveaux modules ou de nouvelles tables, pas en empilant des `if` dans les modules existants.
- **Substitution de Liskov** : un objet qui en remplace un autre (un faux stock dans les tests, par exemple) respecte le même contrat : mêmes fonctions, mêmes valeurs de retour.
- **Ségrégation des interfaces** : passez une fonction ou une petite table avec seulement ce qui est nécessaire, pas l'addon entier.
- **Inversion des dépendances** : le domaine et les services dépendent de contrats, les repositories les fournissent. Injectez les dépendances, ne les récupérez jamais dans une variable globale.

Exemple : le domaine reçoit le stock par son constructeur, les tests peuvent donc injecter un faux.

```lua
-- src/Domain/Order.lua (pure Lua)
local _, ns = ...

local Order = {}
Order.__index = Order

--- Creates an order.
-- @param recipe   the recipe to craft
-- @param quantity how many times to craft it
-- @param stock    any object with a count(itemId) function
function Order.new(recipe, quantity, stock)
  return setmetatable({ recipe = recipe, quantity = quantity, stock = stock }, Order)
end

--- Returns how many of a reagent are still missing.
function Order:missing(reagent)
  local needed = reagent.count * self.quantity
  return math.max(needed - self.stock:count(reagent.itemId), 0)
end

ns.Order = Order
```

```lua
-- In a test: a fake stock, no game needed
local wool = { itemId = 2592, count = 3 }
local stock = { count = function() return 5 end }
local order = Order.new({ reagents = { wool } }, 4, stock)
assert(order:missing(wool) == 7) -- 4 × 3 needed, 5 owned
```

En jeu, un repository fournit le vrai stock en lisant les sacs et la banque.

### Pas de variable globale

WoW partage un seul environnement global entre tous les addons. Chaque fichier commence par :

```lua
local addonName, ns = ...
```

La plupart des fichiers n'ont pas besoin du nom de l'addon : ils écrivent `local _, ns = ...` (`_` reçoit une valeur qui ne sert pas, et luacheck signale toute autre variable inutilisée). Chaque fichier partage ensuite ses modules via la table d'espace de noms `ns`, jamais via des variables globales. Seule exception : ce que le jeu lit dans l'environnement global, comme les commandes `/` (voir [docs/ARCHITECTURE.fr.md](docs/ARCHITECTURE.fr.md#variables-globales)).

## Conventions

- **Anglais** dans le code, les commentaires et les messages de commit. Les issues peuvent être écrites en anglais ou en français.
- **Lua 5.1**, la version embarquée dans le jeu.
- **Textes affichés au joueur** : toujours via les tables de traduction, jamais en chaîne littérale dans le code.

## Licence

En contribuant, vous acceptez que votre contribution soit publiée sous la [GNU General Public License v3.0](LICENSE), comme le reste du projet.
