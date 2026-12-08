# Architecture

*[English version](ARCHITECTURE.md)*

Comment Craft Journey est organisé : ses couches, ses fichiers et les mots qu'il emploie. Pour les principes de code (SOLID, clean code), voir [CONTRIBUTING.fr.md](../CONTRIBUTING.fr.md#software-craftsmanship).

## Couches

L'addon suit un découpage MVC en couches : chaque couche a son dossier dans `src/`.

| Couche | Dossier | Rôle | Dépend de l'API WoW | Testée par |
| --- | --- | --- | --- | --- |
| **Contrôleurs** | `Controllers/` | Points d'entrée : un contrôleur par évènement du jeu ou par saisie du joueur. Ils lisent ce que donne le jeu, appellent les autres couches et affichent le résultat (le *C* de MVC) | Oui | Une fausse API du jeu, puis en jeu |
| **Routeur** *(à venir)* | `Router/` | Routage de la commande `/cj` : trouve la sous-commande tapée et appelle l'action qu'un contrôleur a déclarée pour elle | Non, Lua pur | Tests unitaires |
| **Services** *(à venir)* | `Services/` | Cas d'usage métier : compter les recettes en cache, créer une commande… | Non, Lua pur | Tests unitaires, avec de faux repositories |
| **Repositories** *(à venir)* | `Repositories/` | Lisent et écrivent les données externes : variables sauvegardées, sacs, banque, métiers | Oui | En jeu |
| **Domaine** *(à venir)* | `Domain/` | Uniquement les modèles métier : recette, commande, composant, stock | Non, Lua pur | Tests unitaires |
| **Vues** | `Views/` | Ce que voit le joueur : messages du chat aujourd'hui, fenêtres plus tard (le *V* de MVC) | Chat : non (renvoie du texte). Fenêtres : oui | Tests unitaires (chat), en jeu (fenêtres) |
| **Traductions** | `Locales/` | Une table de traduction par langue, et le choix de la table pour la langue du client | Non, Lua pur | Tests unitaires |
| **Utilitaires** *(à venir)* | `Utils/` | Fonctions génériques (traitement de texte…) | Non, Lua pur | Tests unitaires |

Les contrôleurs appellent les services, le routeur et les vues. Les services utilisent les repositories et le domaine. Le domaine ne dépend de rien.

Seuls les contrôleurs et les repositories appellent l'API WoW. Toutes les autres couches reçoivent ce dont elles ont besoin (la table de traduction, la version, plus tard le stock), ce qui les garde testables hors du jeu.

Les traductions ne contiennent que des phrases. La mise en forme identique dans toutes les langues (couleurs, préfixe du chat) appartient aux vues : un traducteur ne peut pas la casser.

`Utils/` n'accueille que des fonctions qui ne savent rien de l'addon : on pourrait les copier telles quelles dans un autre addon. Tout ce qui est propre à Craft Journey appartient à une couche.

### Nommage

Un module porte le nom de sa ressource et de sa couche, au singulier : `LoginController`, `SlashCommandController`, `MessageView`, plus tard `RecipeService`, `RecipeRepository`. Le domaine garde le nom nu du modèle : `Recipe`, `Order`. Un module vit dans un fichier du même nom, dans le dossier de sa couche.

## Fichiers

```text
CraftJourney.toc          Manifeste de l'addon : métadonnées et fichiers à charger, dans l'ordre
src/
  Locales/
    enUS.lua              Table de traduction anglaise (repli pour toute autre langue)
    frFR.lua              Table de traduction française
    Locale.lua            Choisit la table de traduction d'une langue, l'anglais par défaut
  Views/
    MessageView.lua       Messages du chat : bienvenue, aide, préfixe coloré
  Controllers/
    LoginController.lua           Message de bienvenue à la connexion (évènement PLAYER_LOGIN)
    SlashCommandController.lua    La commande /cj
spec/                     Tests, à l'image de src/
  Locales/Locale_spec.lua
  Views/MessageView_spec.lua
  Controllers/            Tests des contrôleurs, avec une fausse API du jeu
  support/addon.lua       Helper de test : charge les fichiers de l'addon comme le jeu
scripts/
  sync-to-game.sh         Copie la copie de travail dans le dossier AddOns du jeu
docs/                     Documentation du projet
```

Seul le `.toc` est à la racine, comme l'exige le jeu. La racine contient sinon la configuration de l'environnement de dev et les documents du projet.

### Ordre de chargement

Le jeu charge les fichiers listés dans le `.toc` de haut en bas, qui partagent tous la même table d'espace de noms `ns`. Un fichier ne peut utiliser que ce que les fichiers précédents ont rangé dans `ns` : l'ordre suit donc les couches, de l'intérieur vers l'extérieur : traductions, utilitaires, domaine, repositories, services, vues, routeur, puis contrôleurs.

## Parcours d'un message

À la connexion :

1. Le jeu envoie `PLAYER_LOGIN` à `LoginController`.
2. Le contrôleur demande sa langue au jeu (`GetLocale`) et obtient la table de traduction correspondante avec `Locale.get`, l'anglais si la langue n'est pas traduite. Il lit la version dans le `.toc`.
3. Il appelle `MessageView.welcome`, qui colore la version, remplit la phrase traduite et ajoute le préfixe coloré.
4. Le contrôleur affiche le résultat dans le chat.

Quand le joueur tape `/cj`, le jeu appelle la fonction que `SlashCommandController` a rangée dans `SlashCmdList` ; le contrôleur suit alors le même chemin avec `MessageView.help`.

## Erreurs

- **Les erreurs montrées au joueur** (une sous-commande inconnue, par exemple) sont des cas prévus, pas des exceptions : le code les renvoie comme résultat, et leur phrase n'existe qu'une fois, dans les tables de traduction.
- **Les erreurs de programmation**, qui ne devraient jamais arriver, sont lancées avec `error()`. Un module partagé `src/Errors.lua` les regroupera quand la première sera nécessaire.

## Variables globales

WoW partage un seul environnement global entre tous les addons : l'addon partage donc ses modules via `ns`, jamais via des variables globales (voir [CONTRIBUTING.fr.md](../CONTRIBUTING.fr.md#pas-de-variable-globale)).

Seule exception : ce que le jeu lui-même lit dans l'environnement global. Une commande `/` s'enregistre en posant `SLASH_CRAFTJOURNEY1` et en rangeant sa fonction dans la table du jeu `SlashCmdList`. Ces noms sont déclarés dans la liste `globals` du `.luacheckrc`, et seul `SlashCommandController` les écrit.

## Tests

- **Couches en Lua pur** (traductions, vues, domaine, services, routeur, utilitaires) : tests unitaires, sans faux jeu. Une fonction privée (`local function`) est inaccessible depuis un test : elle se teste à travers les fonctions publiques qui l'utilisent.
- **Contrôleurs** : le test charge les vraies traductions, les vraies vues et le vrai contrôleur, et ne remplace que le jeu (`CreateFrame`, `GetLocale`, `SlashCmdList`, `print`…). Ne simuler que ce que le contrôleur testé appelle. Le test vérifie que les couches s'assemblent.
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
