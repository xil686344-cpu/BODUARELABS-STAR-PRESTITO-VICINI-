[🇬🇧 English](README.md) · [🇮🇹 Italiano](README.it.md) · [🇪🇸 Español](README.es.md) · [🇫🇷 Français](README.fr.md) · 🇩🇪 **Deutsch**

# PRESTITO-VICINI — geteilte Gegenstände mit Reservierung

`★ Neue Generation, zu prüfen.`

Gegenstände aus der Nachbarschaft mit Reservierung: Bohrer, Leiter, Hochdruckreiniger. Reservieren, zurückgeben, sehen was heute frei ist. Offline.

![demo](docs/demo-de.gif)

![screenshot](docs/screenshot-de.png)

## Wie es funktioniert

Probiere es:

```
vicini free lun
vicini book trapano marco lun mer
vicini done trapano marco
```

## Die Versionen

- **PC** (`pc/`): echte Python-Engine + CLI, getestet in CI.
- **Mac** (`mac/`), **iOS** (`ios/`), **Android** (`android/`): native Offline-Hüllen über derselben Logik.

Engines kopiert aus `BODUARELABS-STAR-KIT`: store.
Vollständiger Test: `python -m pytest pc/ -q`.

## Schnellstart (PC)

```
vicini free lun
```

## Ehrliche Grenzen

Lokal aus deinen Regeln berechnet. Kein Netz, kein Konto, keine Cloud.

## Lizenz

MIT — siehe `LICENSE`.

<p align="center">BoduareLabs ©</p>
