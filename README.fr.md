# Craft Journey

[![CI](https://github.com/Gharan-WoW-Addons/CraftJourney/actions/workflows/ci.yml/badge.svg?event=pull_request)](https://github.com/Gharan-WoW-Addons/CraftJourney/actions/workflows/ci.yml)
[![License: GPL v3](https://img.shields.io/badge/License-GPLv3-blue.svg)](LICENSE)
[![Release](https://img.shields.io/github/v/release/Gharan-WoW-Addons/CraftJourney?include_prereleases&sort=semver)](https://github.com/Gharan-WoW-Addons/CraftJourney/releases)
[![CurseForge](https://img.shields.io/curseforge/dt/1858807?label=CurseForge&logo=curseforge)](https://www.curseforge.com/wow/addons/craft-journey)
[![Wago](https://img.shields.io/badge/Wago-Craft%20Journey-c1272d)](https://addons.wago.io/addons/craft-journey)

*[English version](README.md)*

Un addon **World of Warcraft: Forever** qui suit vos commandes d'artisanat sur tous vos personnages.

> 🚧 **Alpha** — en cours de développement : les versions alpha posent les fondations, rien n'est encore utilisable en jeu.

## Ce qu'il fait

Choisissez une recette, indiquez le nombre d'exemplaires, et Craft Journey affiche à l'écran les composants nécessaires, comme le suivi de quêtes : `possédé / nécessaire`, sacs et banque compris.

- **Toute la chaîne de composants** : pour 4 sacs, Craft Journey calcule les rouleaux d'étoffe *et* l'étoffe brute qu'il faut pour les fabriquer. Le calcul s'arrête au premier composant qu'aucun de vos personnages ne sait fabriquer.
- **Partagé entre vos personnages** : n'importe quel personnage peut suivre n'importe quelle commande. Créez une commande sur votre tailleur, suivez-la sur votre guerrier, et voyez combien d'étoffe il reste à farmer.
- **Totaux par personnage** : le suivi de chaque personnage additionne toutes les commandes qu'il suit.

## Compatibilité

| Jeu | État |
| --- | --- |
| World of Warcraft: Forever | Visé |
| Autres versions de WoW | Non pris en charge |

## Installation

Installez-le depuis [CurseForge](https://www.curseforge.com/wow/addons/craft-journey) ou [Wago](https://addons.wago.io/addons/craft-journey) avec leur application, ou téléchargez le zip d'une version dans les [Releases](https://github.com/Gharan-WoW-Addons/CraftJourney/releases) et décompressez-le dans `_forever_/Interface/AddOns/`.

| Versions | Canal | À quoi s'attendre |
| --- | --- | --- |
| 0.1 à 0.4 | Alpha | Les fondations, rien d'utilisable en jeu pour l'instant |
| 0.5 à 0.12 | Beta | Le moteur de suivi, avec les commandes `/cj` : utilisable, avec des imperfections |
| 1.0 et plus | Release | L'interface en jeu, à commencer par un bouton « Suivre » |

En alpha et en beta, un bug est corrigé dans la version suivante, pas par un patch entre deux versions.

## Contribuer

Signalements de bugs, idées, traductions et corrections sont les bienvenus. Lisez le [guide de contribution](CONTRIBUTING.fr.md) pour commencer.

## Licence

Copyright (C) 2026 GharanDev

Craft Journey est un logiciel libre, distribué sous la [licence publique générale GNU v3.0](LICENSE).
