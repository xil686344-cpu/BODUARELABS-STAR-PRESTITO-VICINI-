[🇬🇧 English](README.md) · 🇮🇹 **Italiano** · [🇪🇸 Español](README.es.md) · [🇫🇷 Français](README.fr.md) · [🇩🇪 Deutsch](README.de.md)

# PRESTITO-VICINI — oggetti condivisi con prenotazioni

`★ Nuova generazione, da ricontrollare.`

Oggetti di quartiere con prenotazioni: trapano, scala, idropulitrice.
Prenota, restituisci, vedi cosa è libero oggi. Offline PC/Mac/iOS/Android.

![demo](docs/demo-it.gif)

![screenshot](docs/screenshot-it.png)

## Come funziona

Provalo:

```
vicini free lun
vicini book trapano marco lun mer
vicini done trapano marco
```

## Le versioni

- **PC** (`pc/`): motore Python reale + CLI, testato in CI.
- **Mac** (`mac/`), **iOS** (`ios/`), **Android** (`android/`): gusci nativi offline sulla stessa logica.

Motori copiati da `BODUARELABS-STAR-KIT`: store.
Test completo: `python -m pytest pc/ -q`.

## Avvio rapido (PC)

```
vicini free lun
```

## Limiti onesti

Calcolato in locale dalle tue regole. Niente rete, niente account, niente cloud.

## Licenza

MIT — vedi `LICENSE`.

<p align="center">BoduareLabs ©</p>
