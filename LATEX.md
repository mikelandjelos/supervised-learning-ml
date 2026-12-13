# Adding a LaTeX report or presentation

Add these directories only when the assignment requires them:

```text
report/main.tex
report/figures/
presentation/main.tex
presentation/figures/
```

Use `article` or the required course style for a report, and Beamer or the required style for slides. Keep the source, bibliography, and figures next to the document. Record the TeX distribution, engine (`pdflatex`, `xelatex`, or `lualatex`), bibliography tool, and exact build command in [ENVIRONMENT.md](ENVIRONMENT.md). A PDF should be generated from the committed source, and committed too when required for submission.

LaTeX is a system toolchain, separate from Poetry. Quarto is only for viewing the notebooks. If the project has no report or presentation requirement, these directories and their build dependencies are unnecessary.
