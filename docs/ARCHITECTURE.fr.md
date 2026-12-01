# Architecture

*[English version](ARCHITECTURE.md)*

Comment Craft Journey est organisé : ses couches, ses fichiers et les mots qu'il emploie. Pour les principes de code (SOLID, clean code), voir [CONTRIBUTING.fr.md](../CONTRIBUTING.fr.md#software-craftsmanship).

## Couches

L'addon est découpé en couches. Les dépendances pointent uniquement vers l'intérieur, vers le domaine.

| Couche | Rôle | Dépend de l'API WoW | Testée par |
| --- | --- | --- | --- |
| **Domaine** | Règles métier : commandes, recettes, chaîne de composants, totaux, messages du chat | Non, Lua pur | Tests unitaires |
| **Traductions** | Une table de traduction par langue : les phrases montrées au joueur | Non, données seulement | Les tests du domaine |
| **Contrôleurs** | Gèrent les évènements du jeu et les actions du joueur (commandes `/`), appellent le domaine, rafraîchissent les vues (le *C* de MVC) | Oui | Tests avec une fausse API du jeu, puis en jeu |
| **Adaptateurs** *(à venir)* | Lisent le jeu : sacs, banque, métiers, variables sauvegardées | Oui | En jeu |
| **Vues** *(à venir)* | Fenêtres affichées au joueur (le *V* de MVC) | Oui | En jeu |

Le domaine n'appelle jamais l'API WoW. Il reçoit ce dont il a besoin des couches extérieures (la table de traduction, la version, plus tard le stock), ce qui le garde testable hors du jeu.

Les traductions ne contiennent que des phrases. La mise en forme identique dans toutes les langues (couleurs, préfixe du chat) appartient au domaine : un traducteur ne peut pas la casser.

## Fichiers

```text
CraftJourney.toc          Manifeste de l'addon : métadonnées et fichiers à charger, dans l'ordre
src/
  Locales/
    enUS.lua              Table de traduction anglaise (repli pour toute autre langue)
    frFR.lua              Table de traduction française
  Domain/
    Message.lua           Messages du chat : bienvenue, aide, préfixe coloré
  Controller.lua          Évènement de connexion et commande /cj
spec/                     Tests, à l'image de src/
  Domain/
    Message_spec.lua      Tests unitaires du domaine
  Controller_spec.lua     Tests du contrôleur, avec une fausse API du jeu
  support/addon.lua       Helper de test : charge les fichiers de l'addon comme le jeu
scripts/
  sync-to-game.sh         Copie la copie de travail dans le dossier AddOns du jeu
docs/                     Documentation du projet
```

Seul le `.toc` est à la racine, comme l'exige le jeu. La racine contient sinon la configuration de l'environnement de dev et les documents du projet.

### Ordre de chargement

Le jeu charge les fichiers listés dans le `.toc` de haut en bas, qui partagent tous la même table d'espace de noms `ns`. Un fichier ne peut utiliser que ce que les fichiers précédents ont rangé dans `ns` : l'ordre suit donc les couches, traductions, puis domaine, puis contrôleurs.

## Parcours d'un message

À la connexion :

1. Le jeu envoie `PLAYER_LOGIN` au contrôleur.
2. Le contrôleur choisit la table de traduction de la langue du client (l'anglais si la langue n'est pas traduite) et lit la version dans le `.toc`.
3. Il appelle `Message.welcome`, qui colore la version, remplit la phrase traduite et ajoute le préfixe coloré.
4. Le contrôleur affiche le résultat dans le chat.

Quand le joueur tape `/cj`, le jeu appelle la fonction rangée dans `SlashCmdList` ; le contrôleur suit alors le même chemin avec `Message.help`.

## Variables globales

WoW partage un seul environnement global entre tous les addons : l'addon partage donc ses modules via `ns`, jamais via des variables globales (voir [CONTRIBUTING.fr.md](../CONTRIBUTING.fr.md#pas-de-variable-globale)).

Seule exception : ce que le jeu lui-même lit dans l'environnement global. Une commande `/` s'enregistre en posant `SLASH_CRAFTJOURNEY1` et en rangeant sa fonction dans la table du jeu `SlashCmdList`. Ces noms sont déclarés dans la liste `globals` du `.luacheckrc`, et seuls les contrôleurs les écrivent.

## Tests

- **Domaine** : tests unitaires en Lua pur, sans faux objet. Une fonction privée (`local function`) est inaccessible depuis un test : elle se teste à travers les fonctions publiques qui l'utilisent.
- **Contrôleurs** : le test charge les vraies traductions, le vrai domaine et le vrai contrôleur, et ne remplace que le jeu (`CreateFrame`, `GetLocale`, `SlashCmdList`, `print`…). Il vérifie que les couches s'assemblent.
- **En jeu** : la vérification finale, avec le vrai jeu.

Un faux objet remplace ce qu'on ne contrôle pas (le jeu) ou, plus tard, un autre module du domaine utilisé par celui qu'on teste. Jamais une fonction privée du module lui-même.

## Langage ubiquitaire

Le code parle la langue des joueurs (Domain-Driven Design). Utilisez ces mots, en anglais, partout : code, tests, issues et pull requests.

| Terme | Sens |
| --- | --- |
| **Recipe** | Ce qu'un métier peut fabriquer, avec ses composants |
| **Reagent** | Un objet consommé par une recette : tissu, rouleau, fil… |
| **Order** | Une recette et une quantité que le joueur veut fabriquer |
| **Stock** | Les objets qu'un personnage possède, dans ses sacs et sa banque |
| **Track** | Un personnage suit une commande dans sa fenêtre de suivi |
