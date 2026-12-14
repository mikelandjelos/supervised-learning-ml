# Project 1 — supervised learning — project record

- Course: Machine Learning
- Professor requirements: [Updated description](requirements/professor.md)
- Compiled checklist: [Project checklist](requirements/checklist.md)
- Dataset selection and first findings: [Dataset selection](docs/dataset-selection.md)

## Registration

- Dataset: **Tbilisi Apartment Listings + OSM Features (2026)** — chosen 14 December 2026; Kaggle tag `3004-Cities and Urban Areas`, CSV
- Dataset URL and license/access notes: <https://www.kaggle.com/datasets/loremiiipsum/tbilisi-apartment-listings-osm-features-2026>, CC BY 4.0, version 1; see [data/README.md](data/README.md)
- Prediction target and exact question: Regression of an apartment's asking price per square metre in Tbilisi from its characteristics and location; target `price_per_m2_usd` (USD/m², chosen 14 December 2026); `price_usd` is dropped because it equals target × area
- Team or individual: Individual — Mihajlo Madić (indeks 2119)
- Registration status: Registered 14 December 2026 in the professor's document (individual; target `price_per_m2_usd`)
- Project start date: 24 November 2026 (professor's announcement); five weeks from start gives a **deadline of Tuesday, 29 December 2026**

## Scope

- Deliverable: Reproducible Jupyter notebook in this GitHub repository; submit its link in the course forum
- Problem type: Regression
- Baseline: median of the training target (planned; metric not yet chosen, MAE in USD/m² is the leading candidate)
- Required comparisons: Two different individual algorithms, at least one boosting model, one stacking ensemble
- Validation: Same training-validation splits and primary metric; tune selected models; keep learned preprocessing and reduction inside pipelines
- Final comparison: Two models chosen before test evaluation; same held-out test examples; metric difference with 95% confidence interval
- Interpretation: At least one suitable method, plus error analysis and discussion of practical significance
- Forum submission URL/date: TBD

## Progress

- [x] Dataset selected (14 December 2026)
- [x] Topic and dataset registered in the professor's document (14 December 2026)
- [x] Formal problem definition (target, unit, use, features available at prediction time) — notebook section 1
- [x] Initial EDA on the training set and preprocessing plan — notebook sections 2–4 (test split, EDA, plan)
- [ ] Evaluation design and leakage checks recorded — test split and leakage checks done (notebook sections 1–2); CV scheme and primary metric still open
- [ ] Baseline, required models, tuning, and reduction compared
- [ ] Final paired test comparison and interpretation completed
- [ ] Notebook runs from start to finish with reproduction instructions
- [ ] Repository link submitted through the course forum

## Current state and next step

As of 14 December 2026, notebook sections 1–4 are done and pushed: problem definition, data split (432 repeated listings removed, stratified 80/20 split by target deciles, 3,414 train / 854 test), training-set EDA, and a preprocessing plan with a literature column. The user wants to review and refine these sections before modelling starts.

Next: section 5 (modelling): choose and justify the primary metric, set up a shared CV scheme on the training set, build the `Pipeline` from the section 4 plan, then baseline, two individual models, boosting, stacking (out-of-fold meta-learner), tuning before/after, and the with/without reduction comparison. The test set stays untouched until the final paired comparison.

## Submission evidence

- Repository URL: https://github.com/mikelandjelos/supervised-learning-ml
- Forum submission URL/date: TBD
