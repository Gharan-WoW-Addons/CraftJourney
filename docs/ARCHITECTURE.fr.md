# Architecture

*[English version](ARCHITECTURE.md)*

Comment Craft Journey est organisé : ses couches, ses fichiers et les mots qu'il emploie. Pour les principes de code (SOLID, clean code), voir [CONTRIBUTING.fr.md](../CONTRIBUTING.fr.md#software-craftsmanship).

## Couches

L'addon suit un découpage MVC en couches : chaque couche a son dossier dans `src/`.

| Couche | Dossier | Rôle | Dépend de l'API WoW | Testée par |
| --- | --- | --- | --- | --- |
| **Contrôleurs** | `Controllers/` | Points d'entrée : un contrôleur par évènement du jeu ou par saisie du joueur, qui lit ce que donne le jeu, appelle les autres couches et affiche le résultat (le *C* de MVC). Les contrôleurs déclarent aussi les sous-commandes de `/cj` qu'ils traitent | Oui | Une fausse API du jeu, puis en jeu |
| **Routeur** | `Router/` | Plomberie de la commande `/cj` : découpe la saisie du joueur, garde les sous-commandes déclarées par les contrôleurs et lance celle qui a été tapée | Non, Lua pur | Tests unitaires |
| **Services** *(à venir)* | `Services/` | Cas d'usage métier : compter les recettes en cache, créer une commande… | Non, Lua pur | Tests unitaires, avec de faux repositories |
| **Repositories** *(à venir)* | `Repositories/` | Lisent et écrivent les données externes : variables sauvegardées, sacs, banque, métiers | Oui | En jeu |
| **Domaine** *(à venir)* | `Domain/` | Uniquement les modèles métier : recette, commande, composant, stock | Non, Lua pur | Tests unitaires |
| **Vues** | `Views/` | Ce que voit le joueur : messages du chat aujourd'hui, fenêtres plus tard (le *V* de MVC) | Chat : non (renvoie du texte). Fenêtres : oui | Tests unitaires (chat), en jeu (fenêtres) |
| **Traductions** | `Locales/` | Une table de traduction par langue, et le choix de la table pour la langue du client | Non, Lua pur | Tests unitaires |
| **Utilitaires** | `Utils/` | Fonctions génériques (traitement de texte…) | Non, Lua pur | Tests unitaires |

Les contrôleurs appellent les services, le routeur et les vues. Les services utilisent les repositories et le domaine. Le domaine ne dépend de rien. Toute couche peut lever les erreurs du joueur listées dans `src/Errors.lua` (voir [Erreurs](#erreurs)).

Seuls les contrôleurs et les repositories appellent l'API WoW. Toutes les autres couches reçoivent ce dont elles ont besoin (la table de traduction, la version, plus tard le stock), ce qui les garde testables hors du jeu.

Les traductions ne contiennent que des phrases. La mise en forme identique dans toutes les langues (couleurs, préfixe du chat) appartient aux vues : un traducteur ne peut pas la casser.

`Utils/` n'accueille que des fonctions qui ne savent rien de l'addon : on pourrait les copier telles quelles dans un autre addon. Tout ce qui est propre à Craft Journey appartient à une couche.

### Nommage

Un module porte le nom de sa ressource et de sa couche, au singulier : `LoginController`, `SlashCommandController`, `HelpController`, `SlashCommandRouter`, `MessageView`, `TextUtil`, plus tard `RecipeService`, `RecipeRepository`. Le domaine garde le nom nu du modèle : `Recipe`, `Order`. Un module vit dans un fichier du même nom, dans le dossier de sa couche.

## Fichiers

```text
CraftJourney.toc          Manifeste de l'addon : métadonnées et fichiers à charger, dans l'ordre
src/
  Locales/
    enUS.lua              Table de traduction anglaise (repli pour toute autre langue)
    frFR.lua              Table de traduction française
    Locale.lua            Choisit la table de traduction d'une langue, l'anglais par défaut
  Utils/
    TextUtil.lua          Outils de texte : sépare le premier mot du reste
  Errors.lua              Catalogue des erreurs du joueur : un code et une fonction raise pour chacune
  Views/
    MessageView.lua       Messages du chat : bienvenue, aide, erreurs, préfixe coloré
  Router/
    SlashCommandRouter.lua        Garde les sous-commandes de /cj et lance celle qui est tapée
  Controllers/
    LoginController.lua           Message de bienvenue à la connexion (évènement PLAYER_LOGIN)
    HelpController.lua            Déclare la sous-commande help
    SlashCommandController.lua    La commande /cj : le pont entre le jeu et le routeur
spec/                     Tests, à l'image de src/
  Locales/Locale_spec.lua
  Utils/TextUtil_spec.lua
  Errors_spec.lua
  Views/MessageView_spec.lua
  Router/SlashCommandRouter_spec.lua
  Controllers/            Tests des contrôleurs, avec une fausse API du jeu
  support/addon.lua       Helper de test : charge les fichiers de l'addon comme le jeu
scripts/
  sync-to-game.sh         Copie la copie de travail dans le dossier AddOns du jeu
docs/                     Documentation du projet
```

Seul le `.toc` est à la racine, comme l'exige le jeu. La racine contient sinon la configuration de l'environnement de dev et les documents du projet.

### Ordre de chargement

Le jeu charge les fichiers listés dans le `.toc` de haut en bas, qui partagent tous la même table d'espace de noms `ns`. Un fichier ne peut utiliser que ce que les fichiers précédents ont rangé dans `ns` : l'ordre suit donc les couches, de l'intérieur vers l'extérieur : traductions, utilitaires, erreurs, domaine, repositories, services, vues, routeur, puis contrôleurs. Les contrôleurs qui déclarent des sous-commandes se chargent après le routeur, puisqu'ils s'y inscrivent dès leur chargement.

## Parcours d'un message

À la connexion :

1. Le jeu envoie `PLAYER_LOGIN` à `LoginController`.
2. Le contrôleur demande sa langue au jeu (`GetLocale`) et obtient la table de traduction correspondante avec `Locale.get`, l'anglais si la langue n'est pas traduite. Il lit la version dans le `.toc`.
3. Il appelle `MessageView.welcome`, qui colore la version, remplit la phrase traduite et ajoute le préfixe coloré.
4. Le contrôleur affiche le résultat dans le chat.

## Commande `/cj`

Deux moments, comme les routes d'un framework web :

- **Au chargement de l'addon**, chaque contrôleur déclare les sous-commandes qu'il traite avec `SlashCommandRouter.register({ name = "help", run = function(args) … end })`. Le routeur les garde dans un dictionnaire et ne change jamais quand on ajoute une sous-commande.
- **Quand le joueur tape `/cj count Cuir épais`**, le jeu appelle la fonction que `SlashCommandController` a rangée dans `SlashCmdList`. Le contrôleur passe le texte à `SlashCommandRouter.dispatch`, qui sépare la sous-commande de ses arguments (`TextUtil.splitFirstWord`), la met en minuscules (une saisie vide vaut `help`), lance le `run` correspondant avec les arguments intacts et renvoie son résultat. Le contrôleur l'affiche.

`SlashCommandController` n'est que le pont avec le jeu : il ne déclare aucune sous-commande et porte le seul appel à `dispatch` de l'addon. L'aide est une sous-commande comme les autres, déclarée par `HelpController` : elle demande la liste des sous-commandes au routeur (`SlashCommandRouter.list()`, triée par nom) et la donne à `MessageView.help`.

### Ajouter une sous-commande

1. Dans le contrôleur de son domaine, l'inscrire avec un `name` (en anglais) et un `run` qui appelle le service et renvoie le texte à afficher.
2. Ajouter sa phrase d'aide `HELP_<NOM>` (par exemple `HELP_COUNT`) dans chaque table de traduction : l'aide fabrique la clé à partir du nom.
3. Si le contrôleur est nouveau, l'ajouter au `.toc` après le routeur.

Le routeur, le pont et l'aide ne changent pas.

## Erreurs

Les erreurs sont des exceptions : le code qui détecte un problème le lance, et un seul endroit le rattrape. Les couches intermédiaires n'ont pas à faire suivre de codes d'erreur.

- **Les erreurs du joueur** (une sous-commande inconnue, par exemple) sont listées dans `src/Errors.lua` : une constante par code (`Errors.UNKNOWN_SUBCOMMAND`) et une fonction publique par erreur (`Errors.raiseUnknownSubCommand()`), qui lance la table `{ code = "UNKNOWN_SUBCOMMAND" }`. Leur phrase n'existe qu'une fois, dans les tables de traduction, sous la clé `ERROR_<CODE>`.
- **Les bugs**, qui ne devraient jamais arriver, sont lancés par Lua lui-même ou avec `error("…")` / `assert`, en anglais, sans code ni catalogue.

`SlashCommandController` lance `dispatch` dans un `pcall`, le seul de l'addon. Quand il rattrape une erreur, `Errors.isPlayerError` la trie : une table avec un `code` s'affiche dans le chat via `MessageView.error` ; tout le reste est un bug, relancé tel quel avec `error(result, 0)`, pour que le jeu affiche sa fenêtre d'erreur avec le message d'origine.

Pour ajouter une erreur du joueur : une constante et une fonction `raise` dans `Errors.lua`, et sa phrase `ERROR_<CODE>` dans chaque table de traduction.

## Variables globales

WoW partage un seul environnement global entre tous les addons : l'addon partage donc ses modules via `ns`, jamais via des variables globales (voir [CONTRIBUTING.fr.md](../CONTRIBUTING.fr.md#pas-de-variable-globale)).

Seule exception : ce que le jeu lui-même lit dans l'environnement global. Une commande `/` s'enregistre en posant `SLASH_CRAFTJOURNEY1` et en rangeant sa fonction dans la table du jeu `SlashCmdList`. Ces noms sont déclarés dans la liste `globals` du `.luacheckrc`, et seul `SlashCommandController` les écrit.

## Tests

- **Couches en Lua pur** (traductions, vues, domaine, services, routeur, utilitaires) : tests unitaires, sans faux jeu. Une fonction privée (`local function`) est inaccessible depuis un test : elle se teste à travers les fonctions publiques qui l'utilisent.
- **Contrôleurs** : le test charge les vraies traductions, les vraies vues et le vrai contrôleur, et ne remplace que le jeu (`CreateFrame`, `GetLocale`, `SlashCmdList`, `print`…). Ne simuler que ce que le contrôleur testé appelle. Le test vérifie que les couches s'assemblent. Il peut inscrire une fausse sous-commande via `ns` pour vérifier le routage, l'aide ou le traitement des erreurs.
- **En jeu** : la vérification finale, avec le vrai jeu.

Un faux objet remplace ce qu'on ne contrôle pas (le jeu) ou un autre module utilisé par celui qu'on teste (un repository derrière un service, par exemple). Jamais une fonction privée du module lui-même.

## Langage ubiquitaire

Le code parle la langue des joueurs (Domain-Driven Design). Utilisez ces mots, en anglais, partout : code, tests, issues et pull requests.

| Terme | Sens |
| --- | --- |
| **Recipe** | Ce qu'un métier peut fabriquer, avec ses composants |
| **Reagent** | Un objet consommé par une recette : tissu, rouleau, fil… |
| **Order** | Une recette et une quantité que le joueur veut fabriquer |
| **Stock** | Les objets qu'un personnage possède, dans ses sacs et sa banque |
| **Track** | Un personnage suit une commande dans sa fenêtre de suivi |
