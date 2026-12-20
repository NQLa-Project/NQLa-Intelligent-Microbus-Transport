# Alexandria Transit Seed Data (GP-1 · Track 2)

Cleaned, merged and validated GTFS feed of Alexandria's public transport, prepared as seed data for NQLa's
route planning and matching. Built by `nqla_alexandria_transit_data_pipeline.ipynb`; every file here can be rebuilt from the raw sources.

## Contents

```
alexandria/
├── README.md
├── nqla_alexandria_transit_data_pipeline.ipynb      # full pipeline: download → compare → merge → validate → flag → export
└── nqla_data/
    ├── gtfs_merged/
    │   ├── agency.txt  calendar.txt  feed_info.txt  frequencies.txt
    │   ├── routes.txt  shapes.txt  stop_times.txt  stops.txt  trips.txt
    │   ├── trips_enriched.csv     # trips + fare (EGP), len_km, vehicle_name
    │   └── trips_analysis.csv     # + n_stops, duration, headway, speed, seats, flag_* columns
    ├── extra/
    │   └── alex_terminals.geojson # 54 terminal (gathering-area) polygons
    ├── figures/
    │   └── eda_overview.png
    └── data_summary.json          # key numbers + documented modifications
```

## Sources

| Source | What it provides |
|---|---|
| [DT4A / TfC Alexandria dataset (GitLab)](https://gitlab.com/digitaltransport/data/africa/alexandria) — original | Field survey by 80 AASTMT students, 14 Nov – 15 Dec 2022, 104 routes. GTFS + frequencies, processed trips (fare, length, vehicle type), terminals, Metadata.xlsx |
| [Alexandria-Multimodal-Routing-Engine (GitHub)](https://github.com/AhmedAlaa612/Alexandria-Multimodal-Routing-Engine) — derived copy | Same GTFS feed + Arabic names for stops, routes and trips + one missing stop and one shape point restored |

The two copies describe the same network (same 104 routes, 192 trips and 441 stops; stop coordinates differ only by
floating-point rounding, < 4×10⁻¹⁵ degrees).

## Merge rules

| Component | Taken from | Reason |
|---|---|---|
| Core GTFS (stops, routes, trips, stop_times, shapes, agency, calendar, feed_info) | GitHub | Arabic names and corrected records |
| `frequencies.txt` | GitLab | Absent from GitHub; service headways |
| fare, len_km, vehicle type per trip | GitLab processed trips | Joined on `trip_id` without its `-07:00:00` suffix (192/192 matched) |
| Terminals | GitLab | Gathering areas, useful for driver–passenger matching |

Not used: GitHub `data/utils/` (third-party precomputed files) and GitLab passenger-flow layers.

## Key numbers

| | |
|---|---|
| Routes / trips / stops | 104 / 192 / 441 |
| Trips by vehicle type | Microbus 137 (71%) · Tomnaya 26 · Bus 21 · Minibus 8 |
| Seats per vehicle | Microbus (`P_O_14`) 14 · Tomnaya (`P_B_8`) 8 · not given for Bus/Minibus |
| Typical trip (median) | 11.5 km · 4 EGP · a vehicle every 5 min · 11 stops |
| Integrity | 0 broken links · 0 duplicate rows · all 441 stops used · all stops inside Alexandria |
| Stops served by 2+ routes | 356 (possible transfer points) |

## Data quality notes

| Issue | Extent | Handling |
|---|---|---|
| Fare outliers | 3 trips (e.g. one microbus at 45 EGP vs. typical 4–6) | `flag_fare_outlier`, value unchanged |
| Long trips | 2 microbus trips ≈ 60 km | `flag_long_trip`, value unchanged |
| Headway capped at 45 min | 9 trips — the field observation lasted 45 min and saw ≤ 1 vehicle | `flag_headway_45`; real headway is 45 min **or more** |
| Non-unique stop names | 374/441 stops share 168 names (often two sides of one road) | Match by `stop_id` and coordinates, never by name |
| Missing return trips | 16 of 208 expected trips (Metadata: two directions per route) | Those routes are usable in one direction only |
| Template schedule | All stop times interpolated (`timepoint = 0`); arrivals 07:00–08:41 | Use as estimates; `frequencies.txt` defines service 07:00–22:00 |
| Missing `main_streets` | 106/192 trips | Optional descriptive field; not used |
| Mislabeled codes in GitLab passenger-flow README | `P_O_14` / `P_B_8` swapped | Follow `agency.txt` and Metadata.xlsx: `P_O_14` = Microbus |

## Modifications to the source data

Required by the CC BY-NC 4.0 license; also listed in `data_summary.json`.

1. Merged the two sources using the rules above.
2. Added derived files `trips_enriched.csv` and `trips_analysis.csv` (statistics, seats, `flag_*` columns).
3. Extended `calendar.txt` `end_date` and `feed_info.txt` `feed_end_date` to **2027-12-31**
   (GitHub versions ended 2026-12-30 and 2026-01-01). Routing tools check these dates first.
   **The data itself is still from the 2022 survey.**
4. No original value was corrected; anomalies are flagged only.

## How to reproduce

1. Open `nqla_data_pipeline.ipynb` in Google Colab.
2. *Runtime → Run all*. The notebook clones both sources and rebuilds `nqla_data/` from scratch.
3. Check: integrity counts print `0`, flagged trips are `{3, 2, 9}`, and `data_summary.json` matches this README.

## Using it in the backend

The feed is ready to replace the synthetic network in `backend/app/services/routing.py`:

- `stops.txt` → `transit_stops` (`stop_id` → `source_id`, `data_source = 'gtfs'`); `stop_name` is **not** unique.
- `routes.txt` + `shapes.txt` → `transit_routes` (geometry as LINESTRING, SRID 4326).
- `stop_times.txt` → ordered route–stop membership; `frequencies.txt` → service headways.
- Exclude or down-weight trips with `flag_headway_45 = True` when estimating waiting time.

## Limitations

- Survey from Nov–Dec 2022; fares have likely changed since, so treat them as indicative.
- Stop times are estimated, not measured.
- No continuous passenger-demand data exists; demand for NQLa is simulated (Track 3) and labeled as simulated.

## Attribution & license

Data © [DigitalTransport4Africa](https://digitaltransport4africa.org/) and [Transport for Cairo](https://transportforcairo.com/),
funded by the French Development Agency (AfD); collected by students of the Arab Academy for Science, Technology & Maritime Transport.
Licensed under [CC BY-NC 4.0](https://creativecommons.org/licenses/by-nc/4.0/). Modified by the NQLa team as listed above.
Arabic names from [AhmedAlaa612/Alexandria-Multimodal-Routing-Engine](https://github.com/AhmedAlaa612/Alexandria-Multimodal-Routing-Engine).
Non-commercial academic use only.
