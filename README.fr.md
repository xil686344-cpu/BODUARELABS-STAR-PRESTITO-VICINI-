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

## Licence

MIT — voir `LICENSE`.

<p align="center">BoduareLabs ©</p>
