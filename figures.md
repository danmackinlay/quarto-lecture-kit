# Figure recipes

Read this when making or changing a figure in a lecture.
The rules on when to draw a figure are in `style.md`, "Figures and tables".

To look at a lecture's figures, render it and run `make figures F=<lecture>.qmd`.
This writes each figure to `_figures/<lecture>/<label>.png`, such as `_figures/01-variational-bayes/fig-cavi.png`.
For an interactive figure, take a screenshot of the served page instead.

## Static figures

- Use matplotlib for two-dimensional figures.
- `matplotlibrc` sets the font, so don't set one in a lecture.
- Write number sets in figure text as Unicode, ℝ.
- Label vectors with `\boldsymbol{z}` and matrices with `\mathrm{T}`, matching the lectures' typography.
- Give one colour one meaning throughout a lecture: in `01-variational-bayes.qmd`, blue is always the posterior and orange the mean-field approximation.
- Use the same axes and scales in panels that the reader should compare.

## Captions

- Caption a generated figure with a cross-reference div, so the caption is ordinary Markdown, with maths and cross-references: wrap the code cell in `::: {#fig-name}` … `:::`, and write the caption as the div's last paragraph.
  Leave `#| label:` and `#| fig-cap:` out of the cell.
  `@fig-mean-field` in `01-variational-bayes.qmd` is an example.
- `fig-subcap` inside a div is silently dropped, so name panels "(a)" and "(b)" in the figure and the caption.

## Three-dimensional figures

The example lecture has none, so plotly is not installed; add it with `uv add plotly`.

- Use plotly, so the reader can drag to rotate, and end the caption with "Drag the figure to rotate it."
- End the cell with `HTML(fig.to_html(include_plotlyjs="cdn", include_mathjax=False, full_html=False))`, where `HTML` comes from `IPython.display`.
  `fig.show()` loads MathJax, which blanks the page's KaTeX displays.
- The PDF can't show a plotly figure, so if you need the PDF, also draw a static version for it, inside `::: {.content-visible when-format="pdf"}`.
- Plotly's three-dimensional text can't typeset LaTeX.
  Write labels inside the figure as plain text with `<i>` and `<sub>`, and keep the maths in the caption.
- Set `layout.font.family` to `"STIX Two Text, STIXGeneral, serif"`, because the stylesheet can't reach the figure's text.
