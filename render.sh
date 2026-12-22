#!/usr/bin/env bash
# Re-execute the notebook and re-render it to self-contained HTML with Quarto.
#
#   ./render.sh            execute + render the notebook
#   ./render.sh --no-exec  only render, using the outputs already saved in the notebook
#
# Quarto does not execute .ipynb files by default: it renders the outputs stored in the notebook.
# That is why the notebook is executed with nbconvert first.
set -euo pipefail
cd "$(dirname "$0")"

MAIN=notebooks/tbilisi-apartment-prices.ipynb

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

if [[ "${1:-}" != "--no-exec" ]]; then
    execute "$MAIN"
fi

render "$MAIN"
echo ">> done: ${MAIN%.ipynb}.html"
