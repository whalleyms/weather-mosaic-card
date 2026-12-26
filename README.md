<p align="center">
  <img src="https://raw.githubusercontent.com/whalleyms/weather-mosaic-card/main/assets/logo-banner.png" alt="Weather Mosaic" width="760">
</p>

<p align="center">
  <a href="https://my.home-assistant.io/redirect/marketplace_repository/?owner=whalleyms&repository=weather-mosaic-card&category=plugin"><img src="https://img.shields.io/badge/Home%20Assistant-Marketplace-41BDF5.svg" alt="Available in the Home Assistant Marketplace"></a>
  <a href="https://github.com/whalleyms/weather-mosaic-card/releases"><img src="https://img.shields.io/github/v/release/whalleyms/weather-mosaic-card" alt="Latest release"></a>
  <a href="https://github.com/whalleyms/weather-mosaic-card/releases"><img src="https://img.shields.io/github/downloads/whalleyms/weather-mosaic-card/total" alt="Downloads"></a>
  <a href="https://github.com/whalleyms/weather-mosaic-card"><img src="https://img.shields.io/github/stars/whalleyms/weather-mosaic-card?style=flat&color=f59e0b" alt="GitHub stars — click through to star the repo"></a>
  <a href="https://github.com/whalleyms/weather-mosaic-card/actions/workflows/validate.yml"><img src="https://github.com/whalleyms/weather-mosaic-card/actions/workflows/validate.yml/badge.svg" alt="Validate"></a>
  <a href="https://github.com/whalleyms/weather-mosaic-card/blob/main/LICENSE"><img src="https://img.shields.io/github/license/whalleyms/weather-mosaic-card" alt="License"></a>
</p>

A custom [Home Assistant](https://www.home-assistant.io/) dashboard card that displays a multi-day hourly weather forecast as a color-coded grid — one row per day, one cell per hour. Each cell's color encodes temperature, so patterns jump out — hot afternoons, cool nights, a rainy stretch mid-week. The same forecast can also wind into a **spiral** that gives near-term hours more space, and either layout can mark **sunrise and sunset**.

<p align="center">
  <a href="https://whalleyms.github.io/weather-mosaic-card/"><img src="https://img.shields.io/badge/%E2%96%B6%20Try%20it%20with%20your%20weather-live%20demo-3b82f6?style=for-the-badge" alt="Try it with your weather — live demo" width="632"></a>
</p>

**See it with your own weather before installing anything.** Open the [**live demo**](https://whalleyms.github.io/weather-mosaic-card/), type in your city (anywhere in the world), and it renders your real next 7 days right in the browser — grid and spiral, light or dark.

![Weather Mosaic Card — a week of hourly weather as a color-coded grid](https://raw.githubusercontent.com/whalleyms/weather-mosaic-card/main/assets/weather_mosaic_hero_grid.png)

<sub>The color-mosaic **grid** — a week of hourly temperature at a glance, with daily highs/lows and precipitation markers.</sub>

<p align="center">
  <img src="https://raw.githubusercontent.com/whalleyms/weather-mosaic-card/main/assets/weather_mosaic_hero_spiral.png" alt="Weather Mosaic Card — the same forecast as a spiral, with sunrise and sunset markers" width="480">
</p>

<sub>The same forecast wound into a **spiral** — near-term hours get more room, the current temperature reads from the center, and **sunrise/sunset** show as radial gaps (here 5:55a and 8:17p).</sub>

---

## Design

Most weather cards are cluttered — icons, numbers, labels, and legends all fighting for attention. I wanted the opposite: put the whole forecast into color and let your eye do the work.

The complete 7-day hourly forecast fits in a single glance. This is possible because daily temperatures follow a strongly predictable diurnal cycle — cool before dawn, warming through the morning, peaking mid-afternoon, falling through the evening — and that rhythm maps naturally onto the grid. But the display also captures multi-day patterns: heat waves appear as broad warm patches, cold fronts as abrupt color shifts, rainy stretches as clusters of precipitation markers spanning several rows. Your mind quickly adapts to these patterns, enabling you to read a week of weather in one eyespan.

The idea comes from Edward Tufte's data-to-ink ratio: as much information as possible, as little visual noise as possible. I've been refining this one for years — it started as a [MagicMirror](https://magicmirror.builders/) module and became a Home Assistant card. It works best on a kiosk or always-on display, where you want to read the forecast across the room without touching anything.

## How It Works

Each cell represents one hour of one day. Cell color encodes temperature using your choice of color scale. Precipitation probability is shown as subtle markers within cells. Daily high and low temperatures are labeled directly on their peak cells. The card scales to fit any dashboard column width.

**Today is a partial day.** A forecast only covers the hours ahead, so today's row starts at the current hour and the cells behind it stay empty. Most integrations hand over only the hours still to come; a few publish the whole day from midnight, and the card drops those elapsed hours too, so today reads the same whichever one you use.

Today's high and low labels disappear once they've passed, for the same reason. Whatever hours are left always have a warmest and a coldest one, but labeling those would promote an ordinary hour into a daily extreme — if the low was at dawn, the coldest hour remaining by mid-afternoon is somewhere near midnight, which isn't today's low in any useful sense. Later days are whole, so they always carry both labels.

The [Spiral Layout](#spiral-layout) winds the same forecast into a spiral that gives near-term hours more space than distant ones, encoding forecast confidence as screen space. Optionally, [Sunrise & Sunset Markers](#sunrise--sunset-markers) bracket the daylight hours on either layout, computed automatically for your location.

The card is fully theme-aware — it renders in light or dark to match your dashboard:

<p>
  <img src="https://raw.githubusercontent.com/whalleyms/weather-mosaic-card/main/assets/weather_mosaic_white.png" alt="Weather Mosaic Card in a light theme" width="420">
  <img src="https://raw.githubusercontent.com/whalleyms/weather-mosaic-card/main/assets/weather_mosaic_black.png" alt="Weather Mosaic Card in a dark theme" width="420">
</p>

---

<!-- ha-marketplace:exclude-start -->

## Installation

<a href="https://my.home-assistant.io/redirect/marketplace_repository/?owner=whalleyms&repository=weather-mosaic-card&category=plugin">
  <img src="https://my.home-assistant.io/badges/marketplace_repository.svg" alt="Open your Home Assistant instance and open this repository in the Marketplace.">
</a>

### Marketplace (Recommended)

Weather Mosaic Card is in the Home Assistant Marketplace, which is built into Home Assistant 2026.11 and newer — no need to add it as a custom repository.

1. In Home Assistant go to **Settings → Marketplace**
2. Search for **Weather Mosaic Card**
3. Open it and select **Install**
4. Reload your browser

Or click the badge above to jump straight to it.

**On Home Assistant 2026.10 or older?** The Marketplace grew out of [HACS](https://hacs.xyz/), and the card is in its default store too: open **HACS**, search for **Weather Mosaic Card**, click **Download**, then reload your browser.

### Manual

1. Download `weather-mosaic-card.js` from the [latest release](../../releases/latest)
2. Copy it to `/config/www/weather-mosaic-card.js`
3. In Home Assistant go to **Settings → Dashboards → Resources**
4. Add a new resource:
   - URL: `/local/weather-mosaic-card.js`
   - Type: `JavaScript Module`
5. Reload your browser

**First custom card?** If your configuration folder had no `www` folder before this, restart Home Assistant once before reloading, whichever way you installed.

<!-- ha-marketplace:exclude-end -->

---

## Weather Integrations

This card requires a Home Assistant weather entity that provides **hourly** forecast data. If you don't have one set up yet, here are the easiest options:

| Integration | Cost | Coverage | Notes |
|-------------|------|----------|-------|
| [Open-Meteo](https://www.home-assistant.io/integrations/open_meteo/) | Free, no account | Global | Built into HA — just add the integration and pick your location. Easiest starting point. |
| [PirateWeather](https://pirateweather.net/) | Free tier available | Global | Requires a free API key. Closely mirrors the Dark Sky API. |
| [National Weather Service](https://www.home-assistant.io/integrations/nws/) | Free, no account | US only | Built into HA. Good choice if you're in the US and prefer an official government source. |

Once your integration is set up, HA will create a `weather.` entity you can point this card at.

---

## Configuration

The card supports a visual editor — click the card in the dashboard editor to configure it. All options are also available via YAML:

```yaml
type: custom:weather-mosaic-card
entity: weather.your_weather_entity
```

### Visual Editor Options

These options are available in the card's visual editor:

| Option | Type | Default | Description |
|--------|------|---------|-------------|
| `entity` | string | `weather.pirateweather` | Weather entity ID (must provide hourly forecast) |
| `temperature_entity` | string | _(unset)_ | Optional sensor that overrides the header's current temperature (e.g. a local/personal weather station). Leave unset to read the temperature from the weather entity. |
| `title` | string | Derived from entity name | Card title. Set to empty string to hide. |
| `temperature_unit` | `F` \| `C` | `F` | Unit for displayed temperature labels |
| `layout` | `grid` \| `spiral` | `grid` | `grid` draws one row per day. `spiral` wraps each day into a full 360° turn, winding inward into the future. See [Spiral Layout](#spiral-layout). |
| `days` | 1–7 | `7` | Number of days to display |
| `show_current` | boolean | `true` | Show current temperature and conditions in the header |
| `show_minmax` | boolean | `true` | Show daily high and low temperature labels |
| `show_precip` | boolean | `true` | Show precipitation symbols |
| `color_scale` | `mosaic` \| `blue_red` \| `turbo` \| `viridis` \| `inferno` \| `white_hot` \| `black_hot` | `mosaic` | Color scale used to encode temperature |
| `interpolate` | boolean | `false` | Fill gaps in a **sparse** forecast. Some sources (e.g. Météo-France) give hourly data for the first day or two, then switch to 3-hourly and 6-hourly — which leaves the grid full of holes. With this on, the missing hours are filled by linear interpolation between the known points (temperature and precipitation probability), so the grid reads as a continuous whole. See [Sparse Forecasts](#sparse-forecasts). |
| `sun_gaps` | boolean | `false` | Mark **sunrise and sunset** as thin vertical gaps on the grid, bracketing the daytime hours. See [Sunrise & Sunset Markers](#sunrise--sunset-markers). |
| `locations` | list | _(unset)_ | Other places to switch to by tapping the card. See [Multiple Locations](#multiple-locations). |
| `location_reset` | minutes | _(unset)_ | Go back to the preferred location this long after a tap switches away. Leave unset to stay put. |

### Advanced YAML Options

These options can be set in YAML. (`timezone`, `latitude` and `longitude` also appear in the visual editor once **Mark Sunrise & Sunset** is switched on.)

| Option | Type | Default | Description |
|--------|------|---------|-------------|
| `hours` | `above` \| `below` \| `none` | `above` | Hour labels: above the grid, below it, or `none` to hide them entirely. In the spiral layout the labels always ring the outside, so `above` and `below` behave identically there and `none` hides them. |
| `time_format` | `12` \| `24` | `12` | Format for hour labels (3a/6p vs 3/15) |
| `font_scale` | number | `1.0` | Multiplier for font size. `1.2` = 20% larger, `0.8` = 20% smaller. |
| `timezone` | string | Auto-detected | IANA timezone for the forecast location (e.g. `America/New_York`). Auto-detected from the entity's `timezone` attribute if present, otherwise uses local browser time. |
| `spiral_gap` | number | `1` | _(Spiral layout only)_ Thickness of the gap between spiral turns, as a multiple of the default. `0` removes it (turns abut into a solid disk); `2` doubles it. |
| `latitude` / `longitude` | number | _(auto)_ | _(with `sun_gaps`)_ Coordinates used to compute sunrise/sunset. Resolved automatically: a home-timezone card uses your Home Assistant location; a card with a different `timezone` uses that timezone's reference location. Set both to pin an exact spot (recommended for large timezones such as `America/New_York`, whose reference is New York City). |
| `sun_gap_width` | number | `2` | _(with `sun_gaps`)_ Width in pixels of the sunrise/sunset gaps. |
| `sun_labels` | boolean | _(matches `hours`)_ | _(with `sun_gaps`)_ Whether to print the exact sunrise/sunset **times** at the gaps. Defaults to following the hour labels; set `true` to show the times even when hour labels are off (`hours: none`), or `false` to keep the gaps unlabeled while hour labels stay on. |
| `sunrise` / `sunset` | 0–23 | _(computed)_ | _(with `sun_gaps`)_ Force the sunrise/sunset hour directly, bypassing the coordinate calculation. Rarely needed. |
| `custom_color_scale` | list | _(unset)_ | Define your own temperature→color stops, overriding `color_scale`. See [Custom Color Scale](#custom-color-scale). |
| `custom_color_scale_unit` | `F` \| `C` | `F` | Unit the `custom_color_scale` stops are written in. |
| `precipitation_symbols` | list | _(unset)_ | Define your own precipitation markers and the conditions they appear under. See [Custom Precipitation Symbols](#custom-precipitation-symbols). |

### Full Example

```yaml
type: custom:weather-mosaic-card
entity: weather.pirateweather
title: My Weather
temperature_unit: F
days: 7
show_current: true
show_minmax: true
show_precip: true
color_scale: turbo
hours: above
time_format: 12
font_scale: 1.0
timezone: America/New_York
```

---

## Local Temperature Override

By default the header's current temperature comes from the weather entity. If you have a more accurate local source — a personal weather station, an outdoor sensor, or a hyperlocal helper — point `temperature_entity` at it:

```yaml
type: custom:weather-mosaic-card
entity: weather.home
temperature_entity: sensor.outdoor_temperature
```

The header then shows that sensor's reading, followed by the current condition from the weather entity. The sensor's own `unit_of_measurement` is respected, so a °C sensor is converted to match `temperature_unit`. The forecast grid is unaffected — it always uses the weather entity's hourly data. Leaving `temperature_entity` unset keeps the original behaviour.

---

## Multiple Locations

One card can show several places. Add them under **Other Locations** in the visual editor, or as `locations` in YAML. Once a card has more than one location, **tap or click it** to open a list of locations, then pick one to switch to it. From the keyboard, Tab to the card's **Change location** button. Tap outside the list, or press Esc, to close it without switching.

```yaml
type: custom:weather-mosaic-card
entity: weather.home          # the first location in the list
title: Home
locations:
  - entity: weather.paris
    name: Paris
    timezone: Europe/Paris
  - entity: weather.tokyo
    name: Tokyo
    timezone: Asia/Tokyo
    latitude: 35.68           # only needed with sun_gaps, to pin the exact spot
    longitude: 139.69
  - weather.oslo              # an entity id on its own works too
```

Each location can set its own:

| Key | Description |
|-----|-------------|
| `entity` | **Required.** The location's weather entity. |
| `name` | The name shown in the header and in the list. Defaults to the entity's name. |
| `timezone` | IANA timezone of the location. **Set this for anywhere outside your own timezone**, or the hours will be shown in your local time. |
| `latitude` / `longitude` | Coordinates for the sunrise/sunset markers (see [Sunrise & Sunset Markers](#sunrise--sunset-markers)). |
| `temperature_entity` | A local sensor for that location's current temperature (YAML only). |
| `preferred` | `true` to open the card on this location instead of the top-level `entity`. |

Everything else (layout, color scale, days, units and so on) applies to every location. Each location's settings stay separate, so your home `timezone`, coordinates and `temperature_entity` are never used for another place.

### Preferred location and returning to it

The card opens on the **preferred** location: the top-level `entity`, unless one of the `locations` has `preferred: true`. In the visual editor, choose it under **Preferred location**.

A tap moves the card to another location until the dashboard is reloaded. On a wall display you may want it to go back by itself. Set `location_reset` to a number of minutes (**Return to preferred after** in the editor), and the card returns to the preferred location that long after each tap:

```yaml
location_reset: 5             # minutes
locations:
  - entity: weather.paris
    name: Paris
    timezone: Europe/Paris
    preferred: true
  - weather.oslo
```

---

## Spiral Layout

Set `layout: spiral` to wrap the same forecast into a spiral instead of a grid:

```yaml
type: custom:weather-mosaic-card
entity: weather.home
layout: spiral
```

<img src="https://raw.githubusercontent.com/whalleyms/weather-mosaic-card/main/assets/weather_mosaic_spiral.png" alt="Weather Mosaic Card - spiral layout" width="520">

**Why a spiral?** A forecast is most trustworthy right now and least trustworthy a week out — but a grid gives every hour the same amount of space, quietly implying every hour is equally certain. The spiral encodes that confidence as screen real estate. It begins at the current hour on the outer edge, where the turns are longest and each hour gets the most room, and winds **inward into the future**, where the turns grow shorter and each day takes up steadily less area. How much of the display a moment occupies scales with how much you can trust it: the near term is large and prominent, the far edge of the forecast small and quiet.

**How to read it.** One full turn is one 24-hour day. Because a turn is exactly 24 hours, every hour always lands at the same angle — **midnight is at 12 o'clock** — so the same hour on successive days lines up radially, the polar equivalent of the grid's columns. The spiral starts at *now* (a small step in the outer edge marks the current time), so no space is wasted on hours that have already passed. The **current temperature sits in the center**, the even hours are labelled around the rim as a 24-hour clock (24 at the top), and two-letter day names run down from midnight.

Everything else works exactly as it does in the grid — color scales, `custom_color_scale`, precipitation symbols, min/max labels, `days`, and `font_scale` all apply unchanged. The thin gap between turns is adjustable with [`spiral_gap`](#advanced-yaml-options) (set it to `0` for a solid disk).

> **Sizing:** the spiral is square, so give the card more height than the wide grid needs. In a sections dashboard it claims a taller footprint automatically; in a masonry dashboard it renders as a tall card.

---

## Sunrise & Sunset Markers

Turn on **`sun_gaps`** (a switch in the visual editor) to mark **sunrise and sunset** as thin vertical gaps on the grid:

```yaml
type: custom:weather-mosaic-card
entity: weather.home
sun_gaps: true
```

<img src="https://raw.githubusercontent.com/whalleyms/weather-mosaic-card/main/assets/weather_mosaic_sun_gaps.png" alt="Weather Mosaic Card - sunrise and sunset markers on grid and spiral" width="820">

On the grid, a gap opens at the sunrise column and another at the sunset column, so the daytime hours are visibly bracketed off from the night — a narrow band in winter, wide in summer. On the **spiral layout** the same markers appear as radial gaps at the sunrise and sunset angles, separating the daytime arc from the night arc.

By default, whenever the hour labels are shown the **exact sunrise and sunset times** are printed at the gaps too (in the same 12- or 24-hour style as the hour labels), replacing any hour label they would overlap. The `sun_labels` option controls this independently of the hour labels, so all four combinations are possible — no labels, sun times only, hour labels only, or both:

```yaml
sun_gaps: true
hours: none         # hide the hour labels…
sun_labels: true    # …but still print the sunrise/sunset times
```

Sunrise and sunset are **computed from the location's coordinates and today's date**, rounded to the nearest hour. Coordinates are resolved automatically, so most cards need **no geographic setup**:

- A card for your **home location** uses your Home Assistant coordinates.
- A card with a **different `timezone`** (which a remote card needs anyway, for the hour labels) uses **that timezone's reference location** — so `timezone: Atlantic/Reykjavik` alone is enough to place the sun over Reykjavik.

For a large timezone that spans many cities — `America/New_York` covers the whole US East and resolves to New York City — set `latitude` / `longitude` to pin the exact spot; the printed sunrise/sunset times can otherwise be off by a few minutes. Coordinates are a one-time geographic fact, with no seasonal upkeep. The gap width is adjustable with `sun_gap_width` (pixels, default 2).

> Works on both the grid and the spiral. Everything else — color scales, precipitation symbols, min/max labels — is unchanged.

---

## Sparse Forecasts

The card draws one cell per hour. Some weather sources don't provide a value for every hour — [Météo-France](https://www.home-assistant.io/integrations/meteo_france/), for example, gives hourly data for the first day or two, then drops to a point every 3 hours, then every 6. On a grid that leaves visible holes where there's no data.

Turn on **`interpolate`** (a switch in the visual editor) to fill those gaps:

```yaml
type: custom:weather-mosaic-card
entity: weather.home
interpolate: true
```

The missing hours are filled by **linear interpolation** between the known points — both temperature and precipitation probability — so the grid reads as a continuous whole instead of a checkerboard. The condition that drives each precipitation symbol is carried from the nearer known hour.

A couple of things worth knowing:

- It's **off by default**. Interpolated values are an estimate, not a forecast — this keeps the default honest and shows only what your source actually reported. Turn it on when a source is too sparse to look good raw.
- It never **extrapolates**. Only gaps *between* two known points are filled; if the forecast simply ends, the grid ends there too rather than inventing hours past it.

---

## Color Scales

| Scale | Description |
|-------|-------------|
| `mosaic` | Multi-color scale: blue → teal → green → yellow → orange → red |
| `blue_red` | Clean diverging scale: blue (cold) → red (hot) |
| `turbo` | Perceptually uniform: blue → green → yellow → red |
| `viridis` | Colorblind-safe: dark purple → teal → green → yellow |
| `inferno` | High contrast, dark theme-friendly: black → purple → red → orange → yellow |
| `white_hot` | Thermal grayscale: coldest = black → hottest = white |
| `black_hot` | Inverted thermal grayscale: coldest = white → hottest = black |

All scales are calibrated in °F. The card converts your entity's forecast to °F internally before mapping colors, so a °C-native integration is colored correctly with no setup. The `temperature_unit` option affects only the numbers shown on the labels, not the colors.

---

## Custom Color Scale

You can define your own scale with the advanced `custom_color_scale` option (YAML only — it isn't in the visual editor). It takes a list of `[temperature, color]` stops, and the card interpolates between them exactly like a built-in scale. Colors may be hex strings or `[r, g, b]` arrays:

```yaml
type: custom:weather-mosaic-card
entity: weather.home
custom_color_scale:
  - [30, "#2b83ba"]        # hex
  - [50, "#abdda4"]
  - [70, "#ffffbf"]
  - [90, [215, 25, 28]]    # or [r, g, b]
```

- You need at least **two** stops. Order doesn't matter — stops are sorted automatically.
- Temperatures below your lowest stop take its color; above your highest, its color (no extrapolation).
- When set, `custom_color_scale` **overrides** the named `color_scale`. If it's missing or malformed, the card silently falls back to `color_scale` (or `mosaic`).
- Stops are in **°F** by default. To write them in **°C**, add `custom_color_scale_unit: C`. This works whatever unit your weather entity reports, because the card converts the forecast before matching.

```yaml
type: custom:weather-mosaic-card
entity: weather.home
custom_color_scale_unit: C
custom_color_scale:
  - [-5, "#2b83ba"]
  - [10, "#abdda4"]
  - [20, "#ffffbf"]
  - [32, "#d7191c"]
```

  `temperature_unit` doesn't change how the stops are read. It only sets the unit of the numbers shown on the card, so an existing °F scale keeps working when you switch the display to °C.

---

## Precipitation Indicators

| Symbol | Meaning |
|--------|---------|
| `-` | 10–49% chance of precipitation |
| `/` | 50%+ chance of rain |
| `*` | 50%+ chance of snow |

Set `show_precip: false` to hide these markers.

### Custom Precipitation Symbols

The markers above are the default. To choose your own symbols and your own probability levels, use the advanced `precipitation_symbols` option (YAML only, not in the visual editor). It's an ordered list of rules; for each cell the card walks the list top to bottom and uses the **first rule that matches**. A cell that matches nothing shows no marker.

This example reproduces the exact default behavior — a good starting point to copy and tweak:

```yaml
precipitation_symbols:
  - symbol: "*"          # 50%+ chance and snowing
    condition: snow
    min_probability: 50
  - symbol: "/"          # 50%+ chance (rain)
    min_probability: 50
  - symbol: "-"          # 10–49% chance
    min_probability: 10
```

Each rule needs a `symbol`; the other fields are optional gates (a rule matches only when **all** of its gates pass):

| Field | Meaning |
|-------|---------|
| `symbol` | The text to show in the cell (required). |
| `min_probability` | Minimum precipitation probability, in percent. Omit to match any probability. |
| `condition` | Matches only when the weather entity's state contains this text (e.g. `snow`, `rain`). Omit to ignore the condition. |

Since rules are matched top to bottom, list your higher-probability levels first. Set your own thresholds and symbols — for example, three probability bands with no rain/snow split:

```yaml
precipitation_symbols:
  - symbol: "#"          # 70%+ chance
    min_probability: 70
  - symbol: "="          # 40–69%
    min_probability: 40
  - symbol: "."          # 15–39%
    min_probability: 15
```

Leave `precipitation_symbols` unset to keep the default markers. `show_precip: false` still hides everything.

---

## Troubleshooting

**"No forecast data for …"**

The card shows this in place of the grid after waiting 15 seconds for forecast data that never arrived:

> No forecast data for "weather.your_entity". Check the entity exists and provides hourly forecasts.

The card asks Home Assistant for an **hourly** forecast, falling back to the entity's legacy `forecast` attribute. An integration that only publishes a *daily* forecast will never satisfy it — see [Weather Integrations](#weather-integrations) for sources that provide hourly data. If the entity is the right one, check in **Developer Tools → States** that it exists and isn't `unavailable`.

The 15-second grace period is there because integrations are often still loading right after a Home Assistant restart, so a briefly blank card at startup is normal and is not this error.

**A red "Configuration error" card instead of the mosaic**

`entity` must be in the `weather.` domain. Pointing it at a `sensor.` — even a temperature sensor — raises:

> weather-mosaic-card: "entity" must be a weather entity, e.g. weather.home

A local temperature sensor belongs in [`temperature_entity`](#local-temperature-override), not `entity`.

**The hours are shifted — the forecast doesn't line up with local time there**

The most common surprise on a card for somewhere you don't live. The card picks its timezone in this order:

1. the `timezone` option, if you set it
2. the weather entity's own `timezone` attribute, if the integration publishes one
3. **your browser's local time**

Most integrations don't publish a `timezone` attribute, so a card for a remote location quietly falls through to step 3 and draws that city's forecast against your clock. Set it explicitly:

```yaml
timezone: Europe/Lisbon
```

**Today's row starts blank, and today (or the last day) has no high/low labels**

Both are deliberate — see [How It Works](#how-it-works). A forecast only covers the hours ahead, so the elapsed part of today is empty; and labelling the warmest hour still to come as "today's high" would promote an ordinary hour into a daily extreme. The same goes for the last day when the forecast ends partway through it.

**The grid is full of holes**

Your source isn't hourly the whole way out. Turn on `interpolate` — see [Sparse Forecasts](#sparse-forecasts).

**Every cell is the coldest color**

The card normalizes the forecast to °F internally before mapping colors, reading the weather entity's `temperature_unit` attribute — and **assumes °F when that attribute is missing**. An entity reporting °C without declaring it therefore looks uniformly freezing. Check `temperature_unit` on the entity in **Developer Tools → States**. (The card's own `temperature_unit` option only changes the numbers on the labels; it has no effect on the colors.)

**Sunrise/sunset markers don't appear, or the times are slightly off**

With `sun_gaps` on and no location it can resolve, the card explains itself in the browser console:

> weather-mosaic-card: "Mark Sunrise & Sunset" is enabled but no coordinates could be resolved …

Set `latitude` / `longitude` explicitly. Times that are only a *little* off usually mean the card is using a large timezone's reference city — `America/New_York` resolves to New York City — so pin the coordinates for anywhere else in that zone. See [Sunrise & Sunset Markers](#sunrise--sunset-markers).

**The card doesn't appear at all, or "Custom element doesn't exist: weather-mosaic-card"**

The resource isn't loaded. After installing from the Marketplace (or HACS), hard-refresh the browser (Ctrl/Cmd-Shift-R) — a cached copy of the old dashboard bundle is the usual culprit. If this is your first custom card, restart Home Assistant once too, so it picks up the new `www` folder. For a manual install, confirm the resource is registered under **Settings → Dashboards → Resources** with type **JavaScript Module**.

---

## Tested With

- [PirateWeather](https://pirateweather.net/)
- [Open-Meteo](https://www.home-assistant.io/integrations/open_meteo/)
- [National Weather Service](https://www.home-assistant.io/integrations/nws/)

*Using this card with another integration? Open an issue or PR to add it to this list.*

---

## Contributing

Issues and pull requests are welcome. If you find a bug or have a feature request, please [open an issue](../../issues).

---

## License

MIT

