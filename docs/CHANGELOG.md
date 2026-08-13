# Changelog

All notable changes to this project are documented in this file.

## [Unreleased]

### Added
- Celestial details card: solar noon, civil dawn, civil dusk, golden hour
- Moon details card: moonrise, moonset, moon distance (km)
- Timezone suffix on all celestial time displays (e.g. `14:30 WIB`)
- Polar condition labels: "Tidak Pernah Terbenam" / "Tidak Pernah Terbit"
- `.env` creation step in CI and release workflows via GitHub Secret `BMKG_API_TOKEN`
- Grouped release notes (Added / Fixed / Changed / Other) with date stamp

### Fixed
- Celestial time display showing `UTC+00:00` instead of local timezone
  - Root cause: `timeZoneOffset` accessed before `toLocal()` on UTC DateTimes
- `.toLocal()` calls on UTC DateTimes from `apsl_sun_calc` for display
- Missing `.env` file causing build failure in CI (file is gitignored)

### Changed
- Release notes format: cleaner Markdown, no emoji, commits grouped by type
- Release title: `vX.X.X` (was `Release vX.X.X`)
- `CelestialObjectEntity` extended with 7 new fields: `solarNoon`, `dawn`, `dusk`, `goldenHour`, `waxing`, `alwaysUp`, `alwaysDown`
- Localization strings updated (ID): "Tengah Hari Sejati", "Waktu Keemasan", "Membesar", "Menyusut"

---

## Earlier work

### Celestial accuracy fix (`apsl_sun_calc` package)

The `apsl_sun_calc` fork (at `apsl_sun_calc/`) was overhauled to fix drifting
moon rise/set times. Validation against USNO data confirmed accuracy within
plus/minus 1 minute for multiple Indonesian cities.

Key changes in the package:
- Full Meeus ch.47 moon coordinate model (60 longitude + 60 latitude terms)
- Topocentric parallax correction for moon altitude
- Newton refinement on moon crossing times
- Delta T (TT-UT) correction via Espenak and Meeus polynomial
- Sidereal time upgraded to Meeus 12.4
- Sun coordinates upgraded to Meeus ch.25
- All angle outputs switched from radians to degrees
- Timezone handling fixed: `fromJulian` returns UTC, noon-anchored Julian day

### Performance
- GeoJSON parsing moved to isolate via `compute()`
- Decoded GeoJSON cached in cubit state
- GeoJSON assets simplified via Douglas-Peucker (10 percent keep)
- GeoJSON cubits registered as `LazySingleton`
- Stream leaks fixed in `mmi_marker` and `warning_area_marker`
- Earthquake map marker caching and camera move deferred to reduce stutter
