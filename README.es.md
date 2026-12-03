[🇬🇧 English](README.md) · [🇮🇹 Italiano](README.it.md) · 🇪🇸 **Español** · [🇫🇷 Français](README.fr.md) · [🇩🇪 Deutsch](README.de.md)

# PRESTITO-VICINI — objetos compartidos con reservas

`★ Nueva generación, por revisar.`

Objetos del vecindario con reservas: taladro, escalera, hidrolimpiadora. Reserva, devuelve, mira qué hay libre hoy. Sin conexión.

![demo](docs/demo-es.gif)

![screenshot](docs/screenshot-es.png)

## Cómo funciona

Pruébalo:

```
vicini free lun
vicini book trapano marco lun mer
vicini done trapano marco
```

## Las versiones

- **PC** (`pc/`): motor Python real + CLI, probado en CI.
- **Mac** (`mac/`), **iOS** (`ios/`), **Android** (`android/`): interfaces nativas sin conexión sobre la misma lógica.

Motores copiados de `BODUARELABS-STAR-KIT`: store.
Prueba completa: `python -m pytest pc/ -q`.

## Inicio rápido (PC)

```
vicini free lun
```

## Límites honestos

Calculado en local con tus reglas. Sin red, sin cuenta, sin nube.

## Licencia

MIT — ver `LICENSE`.

<p align="center">BoduareLabs ©</p>
