# Lecture notes

This repository holds a series of lectures, written as a Quarto book with figures drawn by Python.

- If you were started as a reviewer, read only what your brief lists, and skip the rest of this file.
- Before writing anything, read `README.md` (the process) and `style.md` (the writing rules).
  Read `figures.md` before touching a figure, and the newest lecture before writing the next one.
- Write only one lecture at a time, and only when the author asks for it.
- Never commit unreviewed text as reviewed.
  The status in `index.qmd` says what has happened, not what is planned, and only a person who has read a lecture can sign it off.
- Commit by path, `git commit -m "…" -- <path> <path>`, because other sessions may have staged files in this checkout.
  A new file needs `git add <path>` first.
- Render with `make lecture F=<lecture>.qmd`, or `make book` when `_quarto.yml` or `index.qmd` changes, and look at every figure you changed.
- Run `make lint` before each commit.
