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

## Notebook conventions

- The notebook text is in Serbian (Latin script) using ASCII only; established English ML terms are kept in italics (e.g. *seed*). Column names stay as in the data.
- The notebook shows the process (observation, check in code, conclusion), not only results.
- Every technique and choice cites literature in the form `[Autor godina, recept/poglavlje X, str. N]`, listed in the notebook's "Literatura" section; citations are checked against the books themselves.
- After editing, run `./render.sh` (executes the notebook and renders it to HTML; `./render.sh --no-exec` only renders). Slow results (CV evaluations, hyperparameter searches) are cached in `notebooks/.cache/`, keyed by data, folds and model parameters; `./render.sh --fresh` clears the cache and recomputes everything. Use `--fresh` after changing the code of the notebook's own functions or classes, and for the final run. Quarto renders the outputs saved in the notebook and does not execute it, so execution comes first. The manual equivalent:

```sh
poetry run jupyter nbconvert --to notebook --execute --inplace notebooks/tbilisi-apartment-prices.ipynb
quarto render notebooks/tbilisi-apartment-prices.ipynb --to html -M embed-resources:true
```

The rendered HTML is self-contained except for MathJax, which loads from the web to display formulas.

## Repository conventions

- `notebooks/`: the analysis notebook, the deliverable.
- `data/`: data files are not committed; [data/README.md](data/README.md) records source, license, and checksum.
- `docs/`: working notes, such as the [dataset selection record](docs/dataset-selection.md).
- `requirements/`: the [professor's description](requirements/professor.md) (the authority) and a [compiled checklist](requirements/checklist.md).
- `scratch/`: local exploratory scripts, gitignored and not part of the deliverable.
- LaTeX report or slides only if required; see [LATEX.md](LATEX.md).

Interpretation libraries: SHAP and LIME are declared from an earlier version of the assignment. The current one requires at least one suitable interpretation method, so dependencies may be trimmed once the method is chosen.

The repository started from the [research notebook template](https://github.com/mikelandjelos/research-notebook-template) (commit `1a0b8f5`); course requirements and this project's dependencies take precedence over it.
