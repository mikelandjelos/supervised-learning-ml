# Dataset selection and first findings

Recorded on 14 December 2026. This note keeps the reasoning behind the dataset choice and the facts found while checking candidates, so later tasks (problem definition, EDA, preprocessing) can build on them. It is a working record, not part of the graded notebook; findings worth showing belong in the notebook.

## Choice

**Tbilisi Apartment Listings + OSM Features (2026)**, Kaggle, by `loremiiipsum`, version 1 (updated 4 June 2026), CC BY 4.0: <https://www.kaggle.com/datasets/loremiiipsum/tbilisi-apartment-listings-osm-features-2026>

One file, `tbilisi_apartments_kaggle.csv`: 4,700 apartment-for-sale listings scraped from myhome.ge in May 2026, enriched by the author with OpenStreetMap distances and counts. One row is one listing. The problem type is regression with target `price_per_m2_usd` (see [Decisions](#decisions)).

## How candidates were found

- Kaggle's public API lists 604 CSV datasets tagged *Cities and Urban Areas*. The listing is kept locally in `scratch/kaggle_cities_tag_listing.json` (gitignored).
- Excluded: every dataset already registered by other students (list provided on 13 December 2026), and near-duplicates of them, e.g. *NYC Property Sales* (2016–17) against the taken *Current NYC Property Sales*.
- 13 candidates were downloaded and profiled (rows, columns, types, missing values). Five were shortlisted:

| Candidate | Problem | Why not chosen |
|---|---|---|
| SF Fire Department calls (CC0) | Response delay | 4.4M rows, ~1 GB CSV, needs heavy subsampling and leakage cleaning; too much preparation for the time available |
| Weather Forecast Accuracy (license "Other") | Absolute forecast error | Target barely predictable (see below) |
| Singapore HDB resale prices (license unknown) | Resale price | Few raw features, unclear license |
| **Tbilisi apartments (CC BY 4.0)** | Price | **Chosen** |
| Portland Zillow sales (CC0) | Price | 348 scraped columns, heavy cleaning, many leaking price-history columns |

Also rejected after inspection: London EPC (the natural target leaks through CO₂/energy columns), Brazil highway crashes (accident severity already taken several times), thermal-comfort and low-cost air-sensor sets (too small/sparse or many files to join).

## Comparison of the final two (quick check)

Quick 5-fold CV with default models (`scratch/eda_candidates.py`, `scratch/eda_weather_hgb.py`, gitignored). These are orientation numbers only; the real evaluation design comes later and must start with a held-out test set.

| | Tbilisi (`price_usd`, log-target models) | Weather (`abs_err`, 100k sample) |
|---|---|---|
| Median baseline MAE | $63,945 | 1.48 °F |
| Ridge MAE | $28,988 (R² 0.48) | 1.51 °F |
| Random forest MAE | $19,267 (R² 0.85), 2.8 s | 1.42 °F (R² 0.16), **546 s** |
| HistGradientBoosting MAE | **$18,626 (R² 0.88)**, 1.2 s | 1.47 °F (R² 0.12), 6.7 s |

Weather has clear aggregate patterns (error grows from 2.1 °F at 12 h to 2.6 °F at 48 h lead time; winter and high/inland cities are worse) but individual errors are nearly unpredictable, so model comparisons and confidence intervals would mostly compare noise. Tbilisi has strong signal and trains in seconds on a CPU.

## Tbilisi findings to carry forward

All numbers are on the full file (before any split), so they guide decisions but must be rechecked on the training set in the notebook EDA.

**Columns (24):** `listing_id`, `price_usd`, `price_per_m2_usd`, `area`, `rooms`, `bedrooms`, `floor`, `total_floors`, `urban_name` (neighborhood), `status` (secondary / new_building / under_construction), `lat`, `lng`, `condition`, `balconies`, `balcony_area`, `bathroom_type_id` (1 combined, 2 separate, 3 multiple), `for_special_people`, `dist_to_metro`, `dist_to_park`, `dist_to_school`, `dist_to_hospital`, `dist_to_center` (Freedom Square), `cafes_500m`, `shops_500m`. Distances are in metres.

**Target candidates:**

- `price_usd`: median $115,000, range $20,000–$1,386,200, skew 3.5 (0.71 after log). Strongly driven by `area` (Spearman 0.83).
- `price_per_m2_usd`: median $1,612, range $893–$4,112, skew 1.27; almost unrelated to `area` (Spearman 0.05). **The dataset author calls this the target.**
- `price_usd` = `price_per_m2_usd` × `area` for every row (ratio 0.9995–1.0005, i.e. rounding only), so whichever target is chosen, the other price column must be dropped: it reveals the answer.

**Data quality:**

- 361 rows duplicate another row in every column except `listing_id` (235 duplicate groups); likely re-posted ads. Deduplicate before the train/test split, or the same flat can land in both sets.
- `listing_id` is only a sequential number (1–4,700); it carries no meaning and must not be a feature. There is no listing date, so a time-based split is not possible.
- Missing values: `balconies` 51.0% and `balcony_area` 50.9% (probably "no balcony"; verify), `bathroom_type_id` 22.3%, `bedrooms` 4.9%, `urban_name` 0.4%, `condition` 0.1%.
- `rooms` and `bedrooms` are stored as text (e.g. `'2'`); `rooms` has 10 levels, `bedrooms` 7.
- Categorical cardinality: `urban_name` 49 neighborhoods (Saburtalo 1,075 and Didi Digomi 746 dominate), `condition` 8 levels, `status` 3, `bathroom_type_id` 3, `for_special_people` 2 (375 true).
- `area` ranges 16–488.6 m² (median 70); check extreme values and `floor` > `total_floors` during EDA.

**Signal (Spearman with log `price_usd`):** `area` 0.83, `bathroom_type_id` 0.52, `cafes_500m` 0.42, `balconies` 0.38, `shops_500m` 0.28, `balcony_area` 0.22; distances are negative (`dist_to_center` −0.41, `dist_to_hospital` −0.32, `dist_to_metro`/`dist_to_school` −0.23, `dist_to_park` −0.22); `floor` and `total_floors` near 0.

**Ideas for later tasks (status as of 14 December 2026):**

- Dimensionality reduction: the OSM distance and count features are mutually correlated, so PCA on that block or feature selection over all features is a natural experiment. One-hot encoding of 49 neighborhoods also gives selection something to do.
- Split: **decided** — random 80/20 split after deduplication, stratified by target deciles (notebook section 2, with a variance check over 300 simulated splits). A neighborhood-grouped split was rejected because the model is meant for neighborhoods already on the market.
- Limitations to discuss: asking prices, not sale prices; one month of one website; scraped data (myhome.ge terms are the source's, the Kaggle copy is CC BY 4.0).

## Decisions

- **Target: `price_per_m2_usd`** (14 December 2026). It is the author's stated target, it is far less dominated by `area` than total price (Spearman 0.05 vs 0.83), so the model must learn location and quality effects, which fits the urban theme. MAE is reported in USD/m² and can be multiplied by area to read as a total-price error. `price_usd` is dropped as a direct leak.
- Duplicates are removed before the train/test split: 361 exact repeats plus 71 listings with identical attributes and a slightly different price (432 rows, keep first); done in notebook section 2.
- Registered in the professor's document on 14 December 2026 (individual).
- `balcony_area` has entry errors (11,111 and 1,111 m²; 7 rows larger than the flat in the full file); the plan treats balcony area larger than `area` as missing.
