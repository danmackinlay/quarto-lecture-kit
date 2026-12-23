# The lectures are a Quarto book; Python comes from pyproject.toml through uv.
.PHONY: book lecture pdf figures serve lint

# The whole book, into _book/. Needed when _quarto.yml or the chapter list changes.
book:
	uv run scripts/render.py --to html

# One lecture, leaving the other pages alone: make lecture F=01-variational-bayes.qmd
lecture:
	@test -n "$(F)" || { echo "usage: make lecture F=<lecture>.qmd"; exit 2; }
	uv run scripts/render.py $(F) --to html

# The whole book as one PDF, into _pdf/ so that the web pages in _book/ survive. Needs LaTeX.
pdf:
	uv run scripts/render.py --to pdf --output-dir _pdf

# A rendered lecture's figures as PNG files in _figures/, for agents to look at: make figures F=01-variational-bayes.qmd
figures:
	@test -n "$(F)" || { echo "usage: make figures F=<lecture>.qmd"; exit 2; }
	@uv run scripts/figure-images.py $(F)

# Serve the rendered book at http://localhost:8770. Ctrl-C stops it.
serve:
	uv run python -m http.server 8770 --bind 127.0.0.1 --directory _book

# Prose lint (Vale; run `vale sync` once first), then the cross-reference check. Runs both, fails if either does.
lint:
	@vale *.qmd *.md .claude/skills; status=$$?; uv run scripts/check-lecture-xrefs.py || status=1; exit $$status
