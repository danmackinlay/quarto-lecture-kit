# Lecture notes

This repository holds a series of lectures, written as a Quarto book with figures drawn by Python.
These are instructions for coding agents; `README.md` is for people.

If you were started as a reviewer, read only the files your brief names, and skip the rest of this one.

## Skills and rules

- To write a lecture, or to change one after the author's corrections, use the `write-lecture` skill (`.claude/skills/write-lecture/SKILL.md`).
- To review a lecture without changing it, use the `review-lecture` skill (`.claude/skills/review-lecture/SKILL.md`).
- Follow `style.md` for all prose in a lecture, and `figures.md` for figures.

## Always

- Write a lecture only when the author asks for it.
- The status in `index.qmd` says what has happened, not what is planned.
  Never describe text as reviewed if it hasn't been.
- Commit finished steps as you go, but push only when the author asks.
- Commit by path, `git commit -m "…" -- <path> <path>`, because other sessions may have staged files in this checkout.
  A new file needs `git add <path>` first.

## Commands and checks

- Render one lecture with `make lecture F=<lecture>.qmd`, or the whole book with `make book` when `_quarto.yml` or `index.qmd` changes.
  Look at every figure you changed: `make figures F=<lecture>.qmd` turns a rendered lecture's figures into PNG files.
  `make book` re-runs a lecture's code only if the lecture's own file has changed.
  After changing `_macros.qmd`, `matplotlibrc` or the Python packages, delete `_freeze/` and run it.
  An "Unable to resolve crossref" warning doesn't stop the render, but it needs fixing.
- `make pdf` builds one PDF of all the lectures, in `_pdf/`.
  Run it after changing `_macros.qmd`, because a macro that only KaTeX understands breaks it.
  The PDF's font has no Greek, so a Greek letter typed outside maths is silently left out: write `$\alpha$`.
- `make serve` shows the book at http://localhost:8770.
- Add a Python package with `uv add <package>`.
- Run `make lint` before each commit.
  It needs `vale sync` to have been run once.
  It fails only on errors, so read its output for warnings too.
  Rephrase to clear both, unless the alert's own message allows a technical use and this is one.
  A suggestion is a prompt to check what you meant.
- Don't use `quarto preview`: it renders outside the queue that keeps several agents from overwriting each other's pages.
