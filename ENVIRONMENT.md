# Environment and reproduction

## Setup

Requires Python 3.11 and Poetry 2. The lockfile pins resolved versions.

```sh
poetry install              # add --with dev for the optional ruff linter
poetry run jupyter lab
```

Place the dataset as described in [data/README.md](data/README.md) (`data/raw/tbilisi_apartments_kaggle.csv`, with a checksum to verify it). Then open [notebooks/tbilisi-apartment-prices.ipynb](notebooks/tbilisi-apartment-prices.ipynb) and run all cells in order.

## Rendering the notebook with Quarto

Quarto is a separate CLI installation, outside Poetry (tested with 1.8). It reads the saved notebook outputs and does not rerun cells.

```sh
# live preview while working
quarto preview notebooks/tbilisi-apartment-prices.ipynb --to html

# self-contained HTML committed next to the notebook
quarto render notebooks/tbilisi-apartment-prices.ipynb --to html -M embed-resources:true
```

Only the rendered deliverable `notebooks/tbilisi-apartment-prices.html` is committed; other generated HTML and `*_files/` folders are gitignored.

## Repository conventions

- `notebooks/`: the analysis notebook, the deliverable.
- `data/`: data files are not committed; [data/README.md](data/README.md) records source, license, and checksum.
- `docs/`: working notes, such as the [dataset selection record](docs/dataset-selection.md).
- `requirements/`: the [professor's description](requirements/professor.md) (the authority) and a [compiled checklist](requirements/checklist.md).
- `scratch/`: local exploratory scripts, gitignored and not part of the deliverable.
- LaTeX report or slides only if required; see [LATEX.md](LATEX.md).

Interpretation libraries: SHAP and LIME are declared from an earlier version of the assignment. The current one requires at least one suitable interpretation method, so dependencies may be trimmed once the method is chosen.

The repository started from the [research notebook template](https://github.com/mikelandjelos/research-notebook-template) (commit `1a0b8f5`); course requirements and this project's dependencies take precedence over it.
