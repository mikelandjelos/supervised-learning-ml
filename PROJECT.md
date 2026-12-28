# Project 1 — supervised learning — project record

- Course: Machine Learning
- Professor requirements: [Updated description](requirements/professor.md)
- Compiled checklist: [Project checklist](requirements/checklist.md)
- Dataset selection and first findings: [Dataset selection](docs/dataset-selection.md)

## Registration

- Dataset: **Tbilisi Apartment Listings + OSM Features (2026)**; Kaggle tag `3004-Cities and Urban Areas`, CSV
- Dataset URL and license/access notes: <https://www.kaggle.com/datasets/loremiiipsum/tbilisi-apartment-listings-osm-features-2026>, CC BY 4.0, version 1; see [data/README.md](data/README.md)
- Prediction target and exact question: Regression of an apartment's asking price per square metre in Tbilisi from its characteristics and location; target `price_per_m2_usd` (USD/m²); `price_usd` is dropped because it equals target × area
- Team or individual: Individual — Mihajlo Madić (indeks 2119)
- Registration status: Registered in the professor's document (individual; target `price_per_m2_usd`)
- Duration: five weeks from the professor's announcement

## Scope

- Deliverable: Reproducible Jupyter notebook in this GitHub repository; submit its link in the course forum
- Problem type: Regression
- Baseline: median of the training target (`DummyRegressor`), CV MAE 405 USD/m²
- Primary metric: MAE in USD/m²; 5-fold CV on the training set, stratified by target deciles, fixed in `CV_SPLITS`
- Required comparisons: Screen several algorithms, then carry at least two best individual models with different algorithms forward; at least one boosting model; one stacking ensemble
- Validation: Same training-validation splits and primary metric; tune selected models; keep learned preprocessing and reduction inside pipelines
- Final comparison: Two models chosen before test evaluation; same held-out test examples; metric difference with 95% confidence interval
- Interpretation: At least one suitable method, plus error analysis and discussion of practical significance
- Forum submission URL/date: TBD

## Progress

- [x] Dataset selected
- [x] Topic and dataset registered in the professor's document
- [x] Formal problem definition (target, unit, use, features available at prediction time) — notebook section 1
- [x] Initial EDA on the training set and preprocessing plan — notebook sections 2–4 (test split, EDA, plan)
- [x] Evaluation design and leakage checks recorded — notebook sections 1, 2 and 5.1–5.2
- [x] Professor task 4 (models and metric) — metric, baseline, feature ablation, algorithm screening, choice of SVR and ridge v2 plus Extra Trees and boosting, ensembles including stacking with justified base models and meta-models (5.1–5.10)
- [x] Professor task 5 (validation and tuning) — shared splits, pipelines and out-of-fold stacking (5.2–5.10); tuning with before/after results and a nested-CV optimism check (5.11)
- [ ] Professor task 6 (dimensionality reduction) — not started
- [ ] Professor task 7 (final test comparison with 95% CI) — not started
- [ ] Professor task 8 (interpretation, residuals, discussion) — not started
- [ ] Notebook runs from start to finish with reproduction instructions
- [ ] Repository link submitted through the course forum

## Current state and next step

Notebook sections 1–5.11 are done: problem definition, deduplication (including repeated listings of the same flat) and the split, EDA, preprocessing plan, modelling with default hyperparameters, a feature ablation (pipeline v2), a screening of individual algorithms, the choice of models, and ensembles. Cross-validated MAE (USD/m², 5 folds on 3,101 training listings, default hyperparameters): baseline 405; chosen models SVR 238 and ridge v2 242 (individual, different algorithms), Extra Trees 213 and boosting v2 211 (ensembles). Ensembles draw on all 11 screened models, not only the four chosen ones: error correlations and win rates are shown for all 11; the simple average of Extra Trees and boosting is best (205, better than boosting in 5 of 5 folds); greedy ensemble selection over all 11 (Caruana et al. 2004) reaches 206 and non-negative stacking over all 11 reaches 208, both putting almost all weight on the tree ensembles; an equal-weight average of all 11 is worse than boosting alone (220). After tuning (5.11): SVR 231 (nested CV 232), boosting v2 207, Extra Trees 212, ridge v2 unchanged at 242; ensembles with tuned members: Extra Trees + boosting average 203, greedy selection 204, non-negative stacking 205 (better than tuned boosting in only 2 of 5 folds, so dropped). Finalists are chosen by CV after dimensionality reduction.

Remaining plan (each step is reviewed and committed separately):

2. ~~**Validation fix:**~~ (done) listings matching on seven core fields (`lat, lng, floor, area, rooms, bedrooms, total_floors`) are very likely the same flat posted again (318 groups, 709 listings; 58% with identical price). Deduplicate on this key, keeping the lowest `listing_id` (never chosen by price), report removals, check that no key crosses the split, then make a fresh split with the same seed and decile stratification and rerun everything. Location-grouped CV only as a sensitivity analysis.
3. ~~**Pipeline v2 and feature ablation:**~~ (done, notebook 5.7) floor features, area per room, rooms minus bedrooms, balcony share, rotated coordinates; splines for linear models; native categorical handling for boosting.
4. ~~**Screening:**~~ (done, notebook 5.8–5.10) individual algorithms (linear regression, ridge, lasso, Huber, k-NN, SVR, decision tree, spline ridge; random forest and Extra Trees shown with a note that they are internally ensembles) and ensembles (gradient boosting, simple averaging, stacking variants). Choose at least two non-ensemble individual models with justification (professor task 4).
5. ~~**Tuning:**~~ (done, notebook 5.11) grid search for ridge v2, randomized search for SVR, Extra Trees and boosting on the same folds; before/after results; nested CV for SVR; shortlisted ensembles re-evaluated with the tuned models.
6. **Dimensionality reduction** with and without, for at least one algorithm (task 6); then freeze two finalists.
7. **Final test comparison** of the two finalists with a 95% CI for the MAE difference (task 7).
8. **Interpretation, residual analysis and discussion** (task 8), a task-to-section map at the top of the notebook, a final run of all cells, and the forum submission.

## Submission evidence

- Repository URL: https://github.com/mikelandjelos/supervised-learning-ml
- Forum submission URL/date: TBD
