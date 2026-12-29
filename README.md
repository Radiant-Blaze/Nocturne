<img src="Nocturne/docs/screenshots/menu.png" alt="Nocturne Theme menu with nine palette presets, visualizer tuning, weather location and disk row controls" width="100%">

<h1 align="center">Nocturne Rainmeter Suite</h1>

<p align="center">
  A cohesive, lightweight desktop widget suite built on native Rainmeter measures and Shape meters.
</p>

<p align="center">
  <a href="https://github.com/Radiant-Blaze/Nocturne">View the repository</a>
  ·
  <a href="https://radiant-blaze.github.io/">Radiant Blaze</a>
</p>

---

## About

Nocturne is a set of coordinated Windows desktop widgets for Rainmeter 5: a spectrum visualizer, drive usage panel, recycle bin, clock, media player, weather card, system monitor, and a live theme menu. Every widget shares one palette and typography definition in `@Vault/DesignSystem/Design.inc`, so theme changes apply across the whole suite.

All widgets use Rainmeter's native measures and meters. There are no external plugins, DLLs, or background helper processes.

## Widgets

| Widget | Config | Highlights |
|---|---|---|
| Visualizer | `Nocturne/Visualizer/Visualizer.ini` | Native `AudioLevel` FFT, Classic and Radial modes, 64/96/128 Classic bars, 48/64/96 Radial bars, generated Shape meters, peak dots, mirror reflections |
| Disks | `Nocturne/Disks/5 Disks.ini` | Up to five drive rows, live free/used/percentage, low-space warning, offline fallback, full-row open action, wheel scaling |
| Recycle Bin | `Nocturne/Recycle Bin/Recycle Bin.ini` | Native `RecycleManager`, count and size, empty/full icon states, left-click open, right-click empty |
| Clock | `Nocturne/Clock/Clock.ini` | Quicksand typography, day and date, configurable sizes/date format/seconds suffix, wheel scaling |
| Theme Menu | `Nocturne/Menu/Menu.ini` | Nine palette themes, custom accent, per-role color editor, visualizer tuning, weather location editor, disk row selector |
| Player | `Nocturne/Player/Player.ini` | Native `NowPlaying` Windows media session, artwork, progress seek, previous/play-pause/next, shuffle/repeat |
| Weather | `Nocturne/Weather/Weather.ini` | One Open-Meteo request with WebParser `JsonPointer`, current conditions plus 3-day forecast, local monochrome icons, offline fallback |
| System | `Nocturne/System/System.ini` | Native CPU, RAM, network, uptime, and top CPU/RAM process rows via `UsageMonitor` |

<table>
  <tr>
    <td width="50%" valign="top">
      <img src="Nocturne/docs/screenshots/player.png" alt="Nocturne media player widget" width="100%">
    </td>
    <td width="50%" valign="top">
      <img src="Nocturne/docs/screenshots/weather.png" alt="Nocturne weather widget showing Karachi" width="100%">
    </td>
  </tr>
  <tr>
    <td width="50%" valign="top">
      <img src="Nocturne/docs/screenshots/system.png" alt="Nocturne system monitor widget" width="100%">
    </td>
    <td width="50%" valign="top">
      <img src="Nocturne/docs/screenshots/menu.png" alt="Nocturne Theme menu" width="100%">
    </td>
  </tr>
</table>

## Features

- **Nine coordinated themes** — Classic, Midnight Violet, Arctic Signal, Sakura Dusk, Solar Amber, Terminal Green, OLED Mono, Synthwave Pulse, and Aurora Drift, plus custom hex/RGB accent and per-role color editing.
- **One shared design system** — colors, fonts, layout constants, visualizer geometry, disk visibility, and weather settings live in `@Vault/DesignSystem/Design.inc`.
- **Two visualizer personalities** — Classic vertical bars and Radial Orbit Pulse, each with independent tuning saved per bar-count slot. Classic 128-bar mode uses a 1-2-1 neighbor blend to smooth narrow bins.
- **Native media session integration** — the Player follows Windows SMTC media sessions through `NowPlaying` and displays cover art when the session provides it.
- **Live weather with editable location** — the Theme Menu edits the display name, latitude, and longitude, writes them to `Design.inc`, and refreshes only the Weather skin. Reset restores New York.
- **Configurable disk panel** — the Theme Menu selects 1–5 visible rows; the Disks panel resizes and hides unused rows immediately.
- **Offline-safe weather** — failed downloads set the weather status to `OFFLINE`; invalid fields render `--` instead of misleading zeros.
- **Theme changes without weather refetch** — Weather is excluded from the `Nocturne` refresh group and receives palette updates through skin variables.
- **Efficient rendering** — Classic and Radial alternate modes are generated into compact Shape includes; inactive modes are not loaded. Non-visualizer widgets use long update intervals or dividers.
- **Native-only runtime** — no external plugins, DLLs, executable helpers, or background services are required.

## Tech Stack

<p>
  <img alt="Rainmeter" src="https://img.shields.io/badge/Rainmeter-5.0.3-1E90FF?style=flat-square&logo=rainmeter&logoColor=white">
  <img alt="Lua" src="https://img.shields.io/badge/Lua-2C2D72?style=flat-square&logo=lua&logoColor=white">
  <img alt="INI" src="https://img.shields.io/badge/INI-Skin_Config-555555?style=flat-square">
  <img alt="Markdown" src="https://img.shields.io/badge/Markdown-000000?style=flat-square&logo=markdown&logoColor=white">
</p>

- **Rainmeter 5** — skin runtime, native measures, Shape meters, WebParser JSONPointer, TextEdit, and mouse actions.
- **Lua** — `Nocturne/@Resources/Theme.lua` writes theme, visualizer, weather-location, and disk-row settings to `Design.inc` and generates the Classic/Radial Shape includes.
- **INI skin files** — configuration for each widget and shared variables.
- **Quicksand** — bundled OFL font used across the suite.

## Repository Structure

```text
.
├── .gitattributes               # LF text policy and binary asset rules
├── .gitignore                   # Local backups and scratch files excluded
├── LICENSE                      # MIT License + third-party addendum
├── README.md
├── docs/
│   ├── CREDITS.md               # Credits and attribution
│   └── THIRD_PARTY_LICENSES.md  # Font and weather data licenses
├── @Vault/
│   └── DesignSystem/
│       └── Design.inc           # Shared palette, fonts, geometry, settings
└── Nocturne/
    ├── @Resources/
    │   ├── BinEmpty.png, BinFull.png
    │   ├── Fonts/               # Quicksand.otf + OFL-Quicksand.txt
    │   └── Theme.lua            # Shared theme/geometry engine
    ├── Clock/
    ├── Disks/                   # 5 Disks.ini
    ├── Menu/                    # Two-column Theme Menu
    ├── Player/                  # Player.ini + Icons/
    ├── Recycle Bin/
    ├── System/
    ├── Visualizer/              # Visualizer.ini + generated Classic/Radial includes
    ├── Weather/                 # Weather.ini + Icons/
    └── docs/
        ├── EXPANSION.md         # Module, API, refresh, and benchmark notes
        └── screenshots/
```

## Getting Started

### Prerequisites

- Windows 10 or later.
- Rainmeter 5.0 or newer (developed and verified with Rainmeter 5.0.3 64-bit).
- No additional plugins are required.

### Install

1. Download or clone this repository.
2. Copy the `Nocturne` folder and the `@Vault/DesignSystem` folder into your Rainmeter Skins folder. The include paths expect this layout:

   ```text
   <Rainmeter Skins>/
   ├── @Vault/
   │   └── DesignSystem/Design.inc
   └── Nocturne/
       ├── Clock/Clock.ini
       ├── Disks/5 Disks.ini
       ├── Menu/Menu.ini
       ├── Player/Player.ini
       ├── Recycle Bin/Recycle Bin.ini
       ├── System/System.ini
       ├── Visualizer/Visualizer.ini
       └── Weather/Weather.ini
   ```

3. Open the Rainmeter Manage dialog and load the configs you want from `Nocturne`:

   | Config | File |
   |---|---|
   | `Nocturne\Visualizer` | `Visualizer.ini` |
   | `Nocturne\Disks` | `5 Disks.ini` |
   | `Nocturne\Recycle Bin` | `Recycle Bin.ini` |
   | `Nocturne\Clock` | `Clock.ini` |
   | `Nocturne\Menu` | `Menu.ini` |
   | `Nocturne\Player` | `Player.ini` |
   | `Nocturne\Weather` | `Weather.ini` |
   | `Nocturne\System` | `System.ini` |

4. Load `Nocturne\Menu` to change the theme, visualizer tuning, weather location, or visible disk rows.

### Configuration

Most settings live in `@Vault/DesignSystem/Design.inc`; the Theme Menu writes changes there so they persist across Rainmeter restarts.

- **Themes and custom accent** — select a preset in the Theme Menu or enter a 6-digit hex value (for example `#B99BFF`) or an `R,G,B` triple.
- **Visualizer** — the menu's bar-count and tuning fields are the single tuning path. Classic and Radial settings, including per-bar-count slots (`C64*`, `C96*`, `C128*`, `R48*`, `R64*`, `R96*`), are stored in `Design.inc`. See `Nocturne/docs/EXPANSION.md` and the generated includes under `Nocturne/Visualizer/`.
- **Weather location** — the Theme Menu's **WEATHER** section edits `WeatherLocationName`, `WeatherLatitude`, and `WeatherLongitude`. **APPLY** saves and refreshes only the Weather skin; **RESET** restores New York. Forecast data comes from Open-Meteo and attribution is shown in the Weather footer.
- **Disks** — the Theme Menu's **DISKS** section selects 1–5 visible rows and writes `DiskShowCount`, `DiskPanelH`, and `DiskHide2`–`DiskHide5`.
- **Weather refresh** — keep `WeatherRefreshMinutes` and `WeatherUpdateRate` synchronized; the default is one Open-Meteo request every 20 minutes.
- **Module notes** — `Nocturne/docs/EXPANSION.md` covers Player/Weather/System details, limitations, update policy, and benchmark notes.

## Credits

- **Author** — Talha Ahmed (Radiant-Blaze), with AI-assisted additions.
- **Quicksand font** — The Quicksand Project Authors, SIL Open Font License 1.1.
- **Weather data** — Open-Meteo, CC BY 4.0; attribution is displayed in the Weather skin.
- **Runtime** — Rainmeter, https://www.rainmeter.net/.

See `docs/CREDITS.md` and `docs/THIRD_PARTY_LICENSES.md` for full attribution and license details.

## License

The original Nocturne source code and documentation, including AI-assisted additions, are licensed under the **MIT License** — see `LICENSE`.

Third-party materials are **not** covered by the MIT License and remain subject to their own terms:

- Quicksand font — SIL Open Font License 1.1; full text in `Nocturne/@Resources/Fonts/OFL-Quicksand.txt`.
- Open-Meteo weather data — CC BY 4.0 and Open-Meteo API terms.
- Rainmeter — separate application, not bundled here.

See `docs/THIRD_PARTY_LICENSES.md` and `docs/CREDITS.md` before redistributing third-party components.
