# Project 1 — supervised learning checklist

Compiled from the updated [professor description](professor.md), provided 13 December 2026. Project-specific choices (dataset, target, registration, dates) are recorded in [PROJECT.md](../PROJECT.md). This checklist is not evidence of completed work.

## Dataset and registration

- [ ] Choose a **CSV** dataset on Kaggle tagged `3004-Cities and Urban Areas` with a viable target and enough input attributes to examine reduction. Confirm it has not been registered by another team.
- [ ] Define one classification or regression problem: data source, unit of observation, target, prediction use, and features available at prediction time. Check direct target leakage if the target is derived from other columns.
- [ ] Enter the team members, dataset URL, target, and short problem description in the specified course document without changing its structure.

## Evaluation design and modeling

- [ ] Reserve a final test set at the beginning. Choose a split reflecting intended use and perform exploratory analysis on the training data.
- [ ] Justify preprocessing from observed data quality and distributions. Check leakage; fit imputers, encoders, scalers, and other learned steps only on training folds through a scikit-learn `Pipeline`.
- [ ] Choose and explain one primary metric in the problem's terms.
- [ ] Compare a simple baseline, **at least two individual models with different algorithms**, at least one boosting model, and a stacking ensemble with at least two distinct base models. Explain the base and meta-model choices. Train the stacking meta-model on out-of-fold predictions within each training fold.
- [ ] Use identical validation splits and the same primary metric. Try several hyperparameter combinations and show results before and after tuning.
- [ ] Apply at least one reduction method inside the pipeline. For at least one algorithm, compare with and without reduction on the same splits and metric; report initial/final feature or component counts, selection method, performance, and interpretability effect.
- [ ] Select two models using validation results **before** consulting the final test set. Refit both on all training data, evaluate on the same test examples, and report their metric difference and a **95% confidence interval for that difference**. Explain statistical and practical significance.

## Interpretation and delivery

- [ ] Use **at least one** suitable interpretation method, such as coefficients, tree visualization, permutation importance, LIME, or SHAP. Analyze errors: confusion matrix and class patterns for classification, or residuals and large over/underpredictions for regression.
- [ ] Discuss the original question, whether gains justify ensemble complexity, and dataset/experiment limitations.
- [ ] Deliver a Jupyter notebook with data source, procedure, executable code in order, results table, and discussion. Record setup and rerun steps; publish it in the GitHub repository and submit the repository link through the course forum.

The professor states a duration of **five weeks from project start**: started 24 November 2026, due **29 December 2026**.
