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

## License

MIT — see `LICENSE`.

<p align="center">BoduareLabs ©</p>
