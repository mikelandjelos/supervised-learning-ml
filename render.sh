#!/usr/bin/env bash
# Re-execute the notebook and re-render it to self-contained HTML with Quarto.
#
#   ./render.sh            execute + render the notebook
#   ./render.sh --fresh    clear the result cache first, so every CV run and search is recomputed
#   ./render.sh --no-exec  only render, using the outputs already saved in the notebook
#
# The notebook caches its slow results (CV evaluations, hyperparameter searches) in notebooks/.cache/.
# A cache entry is keyed by its inputs (data, folds, model and its parameters), so changing those
# recomputes it. Changing the code of the notebook's own functions or classes does not: use --fresh then,
# and for the final run.
#
# Quarto does not execute .ipynb files by default: it renders the outputs stored in the notebook.
# That is why the notebook is executed with nbconvert first.
set -euo pipefail
cd "$(dirname "$0")"

MAIN=notebooks/tbilisi-apartment-prices.ipynb
CACHE=notebooks/.cache

# use the project venv directly if present, otherwise go through Poetry
if [[ -x .venv/bin/jupyter ]]; then JUPYTER=(.venv/bin/jupyter); else JUPYTER=(poetry run jupyter); fi

execute() {
    echo ">> executing $1"
    "${JUPYTER[@]}" nbconvert --to notebook --execute --inplace "$1"
}

render() {
    echo ">> rendering $1"
    quarto render "$1" --to html -M embed-resources:true
}

case "${1:-}" in
    "") execute "$MAIN" ;;
    --fresh) echo ">> clearing $CACHE"; rm -rf "$CACHE"; execute "$MAIN" ;;
    --no-exec) ;;
    *) echo "unknown option: $1 (expected --fresh or --no-exec)" >&2; exit 2 ;;
esac

render "$MAIN"
echo ">> done: ${MAIN%.ipynb}.html"
