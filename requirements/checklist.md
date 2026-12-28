# Project 1 — supervised learning checklist

Compiled from the updated [professor description](professor.md). Project-specific choices (dataset, target, registration) are recorded in [PROJECT.md](../PROJECT.md). Ticked items name the notebook section where the work is; partly done items stay unticked with a note.

## Dataset and registration

- [x] Choose a **CSV** dataset on Kaggle tagged `3004-Cities and Urban Areas` with a viable target and enough input attributes to examine reduction. Confirm it has not been registered by another team.
- [x] Define one classification or regression problem: data source, unit of observation, target, prediction use, and features available at prediction time. Check direct target leakage if the target is derived from other columns. *(Section 1.)*
- [x] Enter the team members, dataset URL, target, and short problem description in the specified course document without changing its structure. *(Done; see [PROJECT.md](../PROJECT.md).)*

## Evaluation design and modeling

- [x] Reserve a final test set at the beginning. Choose a split reflecting intended use and perform exploratory analysis on the training data. *(Sections 2–3.)*
- [x] Justify preprocessing from observed data quality and distributions. Check leakage; fit imputers, encoders, scalers, and other learned steps only on training folds through a scikit-learn `Pipeline`. *(Sections 3–4, pipeline in 4.2.)*
- [x] Choose and explain one primary metric in the problem's terms. *(Section 5.1: MAE in USD/m².)*
- [x] Compare a simple baseline; **try several different algorithms and select for further analysis at least two individual models with different algorithms that perform best**, with a short justification; at least one boosting model; and a stacking ensemble with at least two distinct base models. Explain the base and meta-model choices. Train the stacking meta-model on out-of-fold predictions within each training fold. *(Done in 5.3–5.9: baseline, feature ablation, screening of individual algorithms, choice of SVR and ridge v2 plus Extra Trees and boosting, averaging and stacking ensembles with justified base models and meta-models.)*
- [x] Use identical validation splits and the same primary metric. Try several hyperparameter combinations and show results before and after tuning. *(Same splits and metric from 5.2; tuning with before/after results in 5.10.)*
- [x] Apply at least one reduction method inside the pipeline. For at least one algorithm, compare with and without reduction on the same splits and metric; report initial/final feature or component counts, selection method, performance, and interpretability effect. *(Section 6: PCA for four models in 6.1, feature selection by permutation importance in 6.2–6.3, verdict in 6.4.)*
- [x] Select two models using validation results **before** consulting the final test set. Refit both on all training data, evaluate on the same test examples, and report their metric difference and a **95% confidence interval for that difference**. Explain statistical and practical significance. *(Section 7: choice before the test set in 7.1, nested CV in 7.2, test results, difference, 95% CI and hypothesis tests in 7.3; practical significance in 8.4.)*

## Interpretation and delivery

- [x] Use **at least one** suitable interpretation method, such as coefficients, tree visualization, permutation importance, LIME, or SHAP. Analyze errors: confusion matrix and class patterns for classification, or residuals and large over/underpredictions for regression. *(Sections 8.1–8.3: permutation importance, partial dependence, SHAP, residuals and largest errors.)*
- [x] Discuss the original question, whether gains justify ensemble complexity, and dataset/experiment limitations. *(Section 8.4.)*
- [ ] Deliver a Jupyter notebook with data source, procedure, executable code in order, results table, and discussion. Record setup and rerun steps; publish it in the GitHub repository and submit the repository link through the course forum. *(Notebook, task-to-section map and [ENVIRONMENT.md](../ENVIRONMENT.md) are in place; the final clean run and the forum submission remain.)*

The professor states a duration of **five weeks from project start**.
