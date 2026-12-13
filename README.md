# Project 1 — supervised learning

Course: Machine Learning.

The [updated professor description](requirements/professor.md) requires one classification or regression problem on a Kaggle CSV tagged **Cities and Urban Areas** (`3004`), with individual models, boosting, stacking, dimensionality reduction, and a final paired test comparison. See the [project record](PROJECT.md) and [compiled checklist](requirements/checklist.md) for the full scope. A dataset and exact question have not yet been chosen or registered. This repository adopts the starting conventions from the [research notebook template](https://github.com/mikelandjelos/research-notebook-template) (initial commit `1a0b8f5`); its course requirements and project-specific Poetry dependencies take precedence.

## Environment

Use Python 3.11 and Poetry 2. Run `poetry install`, then `poetry run jupyter lab`. The lockfile records resolved versions. Optional lint tools are available with `poetry install --with dev`. SHAP and LIME remain declared from the earlier assignment, but the updated assignment requires **at least one suitable interpretation method**, which may be something else. Adjust project-specific libraries after choosing the method.

## Notebook and Quarto preview

Keep analysis in `notebooks/*.ipynb`. After executing and saving a notebook, open a live browser preview with:

```sh
quarto preview notebooks/analysis.ipynb --to html
```

Replace `analysis.ipynb` with the actual filename. Quarto reads saved notebook outputs without rerunning cells by default. It is a separate CLI installation, outside Poetry. Generated HTML is ignored by Git; the notebook is the source to commit for the course deliverable.

## Other files

Record dataset acquisition and licensing in [data/README.md](data/README.md). Add LaTeX report or presentation files only if required; see [LATEX.md](LATEX.md). The notebook and professor's requirements remain the authority for this project.
