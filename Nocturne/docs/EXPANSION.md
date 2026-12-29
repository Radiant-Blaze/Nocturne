# Nocturne Expansion — Player, Weather, System

## Modules and enabling/disabling

| Module | Config | Enable | Disable |
|---|---|---|---|
| Player | `Nocturne/Player/Player.ini` | Load config in Rainmeter Manage | Deactivate `Nocturne\Player` |
| Weather | `Nocturne/Weather/Weather.ini` | Load config in Rainmeter Manage | Deactivate `Nocturne\Weather` |
| System | `Nocturne/System/System.ini` | Load config in Rainmeter Manage | Deactivate `Nocturne\System` |

Each module is independent. Loading or unloading one does not affect another or the visualizer. All use the active palette and typography from `@Vault/DesignSystem/Design.inc`; no module contains private theme definitions.

## Player

- **Engine:** native Rainmeter 5.0+ `Measure=NowPlaying` with `PlayerName=Windows` (System Media Transport Controls / SMTC). Rainmeter installed here is 5.0.3.
- **Follows:** the current Windows media session selected by Windows — Spotify desktop, modern Windows Media Player, and browser sessions that publish SMTC. It does not select a specific application itself.
- **Controls:** previous, play/pause, next, progress seek (`$MouseX$` percentage), shuffle toggle, repeat toggle. Shuffle/repeat state uses native `PlayerType=SHUFFLE/REPEAT` and only works where the session supports it.
- **Metadata:** title, artist, album, elapsed, total duration, playback state; empty values fall back to `NO MEDIA SESSION`, `—`, `Unknown album`.
- **Artwork:** `PlayerType=COVER` displayed with `PreserveAspectRatio=2` to avoid stretching; `NO ART` fallback is visible when no cover is supplied. No external artwork downloads.
- **Limitations:** Windows media sessions do not support volume control, OpenPlayer/ClosePlayer, lyrics, or guaranteed cover art/seeking/shuffle/repeat; availability depends on the app.
- **Configuration:** `PlayerName` (default `Windows`) and `PlayerUpdateMs` (`500`) in `Design.inc`. Legacy players can set `PlayerName=WMP`, `Winamp`, `AIMP`, `CAD`, `iTunes`, etc.
- **CPU:** no animation loop beyond the 500 ms update; progress bar is a single Shape meter.

## Weather

- **Provider:** Open-Meteo forecast API, one request for current weather plus a 3-day daily forecast. JSON is parsed with native `WebParser` `JsonPointer` (Rainmeter 5.0+), using one parent and child measures.
- **Fields:** current temperature, apparent temperature, humidity, precipitation, wind speed, WMO weather code/description, today's max/min, precipitation probability, and two forecast days labeled `TOMORROW` and `DAY 3` (icon + max/min). Forecast weekday conversion was removed because the `Time` measure could not reliably parse Open-Meteo day strings without blocking the weather update; static day labels are used instead.
- **Location selector:** the Theme Menu **WEATHER** row edits Name/LAT/LON, applies via `SetWeatherLocationFields`/`QueueWeatherField`/`ApplyWeatherFields`, writes the three variables to `Design.inc`, and refreshes only `Nocturne\Weather`; **RESET** restores New York. The saved values are visible immediately in the Weather header and the Menu fields.
- **Configuration in `Design.inc`:** `WeatherLocationName`, `WeatherLatitude`, `WeatherLongitude`, `WeatherTemperatureUnit` (`celsius`/`fahrenheit`), `WeatherTempUnitLabel`, `WeatherWindSpeedUnit` (`kmh`/`mph`/`ms`/`kn`), `WeatherWindUnitLabel`, `WeatherForecastDays`, `WeatherRefreshMinutes`, `WeatherUpdateRate`.
- **Refresh:** skin `Update=1000`, parent `UpdateDivider=1`, `UpdateRate=#WeatherUpdateRate#` (default `1200` = 20 minutes). Change both `WeatherRefreshMinutes` and `WeatherUpdateRate` together if adjusting.
- **Offline/failure:** failed downloads set status `OFFLINE`; HTTP 400 error bodies (for example invalid coordinates) are parsed as missing JSON fields and display `--` rather than `0°C`, while the status can still show `LIVE` because WebParser received a valid response. No retry loop is created; no skin refresh is forced on failure.
- **Theme switching:** Weather is **not** in the `Nocturne` refresh group. `Theme.lua` writes palette changes to the loaded Weather config via `!SetVariable` + `!UpdateMeterGroup WeatherMeters` + `!Redraw`, so switching themes does not refresh the skin or refetch the WebParser parent.
- **Icons:** local monochrome PNGs in `Nocturne/Weather/Icons/` mapped by WMO code; tinted with current theme `ColorText`/`ColorHighlight`.
- **Attribution:** footer says `DATA: OPEN-METEO.COM · CC BY 4.0`. Open-Meteo free service is non-commercial and requires CC BY 4.0 attribution; review https://open-meteo.com/en/license before commercial redistribution.

## System panel

- **Measures:** native `CPU` (Processor=0), `PhysicalMemory` (used + total), `NetIn`/`NetOut` (`Interface=Best`, `AverageSize=3`, `DynamicVariables=1` to track adapter changes), `Uptime`, and optional `UsageMonitor` top CPU/RAM process rows.
- **Single panel view:** CPU %, RAM %, download/upload rates, uptime, slim Shape progress bars, plus RAM used/total and top CPU/RAM process rows. Details are always visible in the fixed-height panel (250×214 logical) rather than as a click-toggled expander. No GPU monitoring.
- **Update:** `SystemUpdateMs=1000` in `Design.inc`; RAM total is static (`UpdateDivider=-1`); top-process measures use `UpdateDivider=2`.
- **Disk rows selector:** the Theme Menu **DISKS** row selects 1–5 visible rows in `Nocturne/Disks/5 Disks.ini`; `DiskShowCount`, `DiskPanelH`, `DiskHide2`–`DiskHide5` are written to `Design.inc` and the Disks panel resizes/hides rows immediately.
- **Theme colors:** CPU bar `ColorAccent`, RAM bar `ColorAccentDeep`, download `ColorAccent`, upload `ColorHighlight`, tracks `ColorTrack`, labels `ColorTextDim`, readings `ColorText`; `ColorError` only above 90%.
- **Adapter changes:** `Interface=Best` with `DynamicVariables=1`; disconnected interfaces report 0 rather than stale values.
- **Limitations:** UsageMonitor category/counter names are Windows locale/perf-counter dependent; CPU core count is not hardcoded into layout.

## Theme integration

All three modules consume `Design.inc` and have no hardcoded theme literals. All nine themes — Classic, Midnight Violet, Arctic Signal, Sakura Dusk, Solar Amber, Terminal Green, OLED Mono, Synthwave Pulse, Aurora Drift — apply through the existing Theme Menu and Theme.lua. Custom accent and per-role color editing also flow through `writeMap` and Weather's variable push.

## Benchmarks

Measured with Rainmeter 5.0.3 on this machine (12 logical cores), 5 s sample:

- Full suite active (Visualizer Classic 128 bars at 30 FPS + Disks + Recycle Bin + Clock + Player + System + Weather): **0.91% avg CPU all cores / 10.9% one core**, 123.9 MB working set (final 5 s sample on this machine). Weather adds one WebParser request every 20 minutes; no per-second Time measures remain.
- Player + System + Weather + existing non-visualizer widgets without visualizer sample: **0.52% avg CPU all cores / 6.2% one core**, 49.8 MB.

## Screenshots

- `Nocturne/docs/screenshots/menu.png`
- `Nocturne/docs/screenshots/player.png`
- `Nocturne/docs/screenshots/system.png`
- `Nocturne/docs/screenshots/weather.png`
- `Nocturne/docs/screenshots/disks.png`
- `Nocturne/docs/screenshots/clock.png`
- `Nocturne/docs/screenshots/recycle-bin.png`
