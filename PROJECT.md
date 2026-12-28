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
- [x] Professor task 4 (models and metric) — metric, baseline, feature ablation, algorithm screening, choice of SVR and ridge v2 plus Extra Trees and boosting, ensembles including stacking with justified base models and meta-models (5.1–5.9)
- [x] Professor task 5 (validation and tuning) — shared splits, pipelines and out-of-fold stacking (5.2–5.9); tuning with before/after results and a nested-CV optimism check (5.10)
- [x] Professor task 6 (dimensionality reduction) — PCA (6.1) and feature selection by permutation importance with real attribute removal (6.2), feature selection inside the ensemble (6.3), verdict on reduction (6.4)
- [x] Professor task 7 (final test comparison with 95% CI) — two finalists chosen before the test set (7.1), nested CV (7.2), test results, MAE difference with paired bootstrap 95% CI and hypothesis tests (7.3)
- [x] Professor task 8 (interpretation, residuals, discussion) — permutation importance and partial dependence (8.1), SHAP (8.2), residual analysis (8.3), discussion (8.4)
- [x] Task-to-section map at the top of the notebook
- [ ] Notebook runs from start to finish with reproduction instructions
- [ ] Repository link submitted through the course forum

## Current state and next step

All eight professor tasks are in the notebook (sections 1–8), with a task-to-section map at the top. Cross-validated MAE (USD/m², 5 folds on the training set): baseline 405; tuned boosting v2 207; the average of tuned Extra Trees and boosting v2, each with 12 of 21 attributes chosen by permutation importance, 200. Nested CV: boosting 209.5, the average 202.1 (better in 5 of 5 folds). These two are the finalists. On the held-out test set (776 listings): baseline 396.9, boosting 195.9, average 186.3 (MAPE 10.5%, R² 0.69). The average is better by 9.5 USD/m² (paired bootstrap 95% CI 3.1–16.0; paired t-test p = 0.0045). This is statistically significant but practically small: about 680 USD per apartment, against a total-price MAE of about 18,600 USD. The average is kept as the final model, with boosting an adequate simpler alternative. Section 8 interprets the final model (neighborhood, condition and area matter most), analyses residuals and discusses usefulness, limitations and possible improvements.

Remaining plan:

1. **Review and refinement:** external review rounds of the whole notebook and the author's review, applied step by step.
2. **Writing pass** over the whole notebook.
3. **Final run from a clean cache** (`./render.sh --fresh`), checking that all cells execute in order.
4. **Forum submission** of the repository link.

## Submission evidence

- Repository URL: https://github.com/mikelandjelos/supervised-learning-ml
- Forum submission URL/date: TBD
