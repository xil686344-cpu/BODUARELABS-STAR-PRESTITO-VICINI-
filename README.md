🇬🇧 **English** · [🇮🇹 Italiano](README.it.md) · [🇪🇸 Español](README.es.md) · [🇫🇷 Français](README.fr.md) · [🇩🇪 Deutsch](README.de.md)

# PRESTITO-VICINI — shared objects with reservations

`★ New generation, to be reviewed.`

Neighborhood objects with bookings: drill, ladder, pressure washer.
Reserve, return, see what is free today. Offline PC/Mac/iOS/Android.

![demo](docs/demo-en.gif)

![screenshot](docs/screenshot-en.png)

## How it works

Try it:

```
vicini free lun
vicini book trapano marco lun mer
vicini done trapano marco
```

## The builds

- **PC** (`pc/`): real Python engine + CLI, tested in CI.
- **Mac** (`mac/`), **iOS** (`ios/`), **Android** (`android/`): native offline shells over the same logic.

Engines vendored from `BODUARELABS-STAR-KIT`: store.
Full test: `python -m pytest pc/ -q`.

## PC quickstart

```
vicini free lun
```

## Honest limits

Computed locally from your rules. No network, no account, no cloud.

## Monterey on Mac Pro 2013 (Trashcan): TIPS and WORKAROUNDS

Written for this Mac: **Mac Pro 2013 (MacPro6,1, Trashcan) — 6-core Xeon, 64 GB RAM, dual AMD FirePro D500 — running macOS Monterey (12.x)**, the last official macOS for this machine. Catalina is still supported: below are extra notes for Monterey.

- **PC/Mac on Monterey**: CLI and tests with python.org Intel Python (`python -m pytest pc/ -q`); `mac/`/`ios/` shells build with Xcode max 14.2, `android/` with Android Studio.
- **Fully offline**: no account, no cloud — ideal for the Trashcan even with no network.
- **WORKAROUND iOS**: signing `ios/` needs Xcode 14.2 (personal sideload); otherwise use `pc/` or `mac/`.

## License

MIT — see `LICENSE`.

<p align="center">BoduareLabs ©</p>

## Linea base di pensiero — metodo "Ruoli, non contenitori" (2026-12-26)
Vedi `METODO-LINEA-BASE.md` nella root di questa repo (testo completo, 8 fasi).
Attivala con: "applica la linea base" / "brainstorming vero" / "non e' il massimo".
Regola: classifica prima i vincoli (H hard / E engineering / C convenzionale / I ignoto), separa i ruoli dai contenitori, prototipo minimo con soglia scritta prima. Ogni "impossibile" va datato: "impossibile con [strumenti] al [data]".
