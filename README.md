# CAC Campus Weather

Live weather for all five Central Arizona College campuses, in CAC green and gold, with an animated desert scene for each campus.

| Campus | City | Scene |
| --- | --- | --- |
| Signal Peak | Coolidge | Peak with a blinking radio tower, Casa Grande Ruins "Great House" |
| Superstition Mountain | Apache Junction | Superstition cliffs, Weaver's Needle, Lost Dutchman gold glints |
| San Tan | San Tan Valley | Saguaro forest, ranch windmill and fence |
| Maricopa | Maricopa | Cotton fields, canal, palms and a passing train |
| Aravaipa | Winkelman | Red canyon, river, copper-mine terraces, bighorn sheep |

## Run it

Open `index.html` in Chrome or Edge. There's nothing to install and no API key. Weather comes from [Open-Meteo](https://open-meteo.com/) and refreshes every 10 minutes.

To host it, copy `index.html` and `snapshot.js` to any static web server (GitHub Pages works). Keep both files in the same folder.

## Features

- Sky, sun and moon follow the real time of day, including Arizona sunsets and starry nights.
- Weather effects: rain, monsoon lightning, snow, haboob dust and heat shimmer.
- Critters you can tap: roadrunner, tumbleweeds, a CAC hot-air balloon, a hawk and bats.
- Current conditions, a 24-hour chart (tap any hour for details), a 7-day outlook and an all-campus comparison.
- **Plan your day:** the most comfortable 2-hour window in the next 24 hours, heat or cold warnings, and a day-pack checklist built from the forecast.
- **Sun, moon & stars:** daylight bar, daylight length and tomorrow's change, golden hour, the real moon phase (also shown in the night scene), and a stargazing score for tonight.
- **Desert almanac:** a fact carousel for each campus area (Picacho Peak, Casa Grande Ruins, Weaver's Needle, the San Pedro River and more), plus live facts based on current conditions.
- **Weather lab:** a heat calculator for pavement and parked-car temperatures, a lightning-distance storm timer, and a desert weather quiz.
- **Sky FX** menu to preview Monsoon, Haboob, Snow Day and other effects.
- **Tour** button rotates campuses every 15 seconds for lobby displays. Add `?tour=1` to the URL to start it automatically.
- °F/°C switch, keys **1–5** to change campus, **V** for a Go Vaqueros confetti burst.
- Scales from phones to 4K signage and respects reduced-motion settings.

## When live weather can't load

Ad blockers or campus web filters sometimes block `api.open-meteo.com`. The app then shows the saved weather in `snapshot.js`, labels it with the time it was saved, and retries every minute. To refresh the saved weather, run:

```powershell
.\update-snapshot.ps1
```

You can run it on a schedule (for example with Windows Task Scheduler) to keep the backup current.

## Notes

- Brand colors (#066E3C green, #F5BF31 gold) came from a third-party logo site and still need to be checked against CAC's official brand standards. They're defined at the top of the `<style>` block in `index.html`.
- The "CAC" badge is a text stand-in for the official logo.
- Campus coordinates are approximate, which is fine for weather.

Weather data by [Open-Meteo.com](https://open-meteo.com/), licensed CC BY 4.0.
