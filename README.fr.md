[🇬🇧 English](README.md) · [🇮🇹 Italiano](README.it.md) · [🇪🇸 Español](README.es.md) · 🇫🇷 **Français** · [🇩🇪 Deutsch](README.de.md)

# PRESTITO-VICINI — objets partagés avec réservations

`★ Nouvelle génération, à vérifier.`

Objets du voisinage avec réservations : perceuse, échelle, nettoyeur haute pression. Réserve, rends, vois quoi est libre aujourd'hui. Hors-ligne.

![demo](docs/demo-fr.gif)

![screenshot](docs/screenshot-fr.png)

## Comment ça marche

Essaie :

```
vicini free lun
vicini book trapano marco lun mer
vicini done trapano marco
```

## Les versions

- **PC** (`pc/`) : vrai moteur Python + CLI, testé en CI.
- **Mac** (`mac/`), **iOS** (`ios/`), **Android** (`android/`) : coquilles natives hors-ligne sur la même logique.

Moteurs copiés de `BODUARELABS-STAR-KIT` : store.
Test complet : `python -m pytest pc/ -q`.

## Démarrage rapide (PC)

```
vicini free lun
```

## Limites honnêtes

Calculé en local depuis tes règles. Sans réseau, sans compte, sans cloud.

## Monterey sur Mac Pro 2013 (Trashcan) : TIPS et SOLUTIONS

Pensé pour ce Mac : **Mac Pro 2013 (MacPro6,1, Trashcan) — Xeon 6 cœurs, 64 Go de RAM, double AMD FirePro D500 — sous macOS Monterey (12.x)**, le dernier macOS officiel pour cette machine. Catalina reste pris en charge : ci-dessous des notes pour Monterey.

- **PC/Mac sur Monterey** : CLI et tests avec Python Intel de python.org (`python -m pytest pc/ -q`) ; `mac/`/`ios/` compilent avec Xcode max 14.2, `android/` avec Android Studio.
- **100 % hors-ligne** : sans compte, sans cloud — idéal pour le Trashcan même sans réseau.
- **WORKAROUND iOS** : signer `ios/` exige Xcode 14.2 (sideload perso) ; sinon utilise `pc/` ou `mac/`.

## Licence

MIT — voir `LICENSE`.

<p align="center">BoduareLabs ©</p>
