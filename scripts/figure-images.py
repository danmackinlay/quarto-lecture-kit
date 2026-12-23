#!/usr/bin/env python3
"""Convert a rendered lecture's figures to PNG, so that an agent can look at them.

Usage: figure-images.py 01-variational-bayes.qmd
Reads _book/<lecture>.html and writes _figures/<lecture>/<figure label>.png.
"""
import html.parser
import pathlib
import shutil
import sys

import resvg_py

root = pathlib.Path(__file__).resolve().parent.parent


class Figures(html.parser.HTMLParser):
    """Collect the image files inside each <div id="fig-...">."""

    def __init__(self):
        super().__init__()
        self.images, self.label, self.depth = {}, None, 0

    def handle_starttag(self, tag, attrs):
        attrs = dict(attrs)
        if tag == "div":
            if self.label:
                self.depth += 1
            elif (attrs.get("id") or "").startswith("fig-"):
                self.label, self.depth = attrs["id"], 1
                self.images[self.label] = []
        elif tag == "img" and self.label:
            self.images[self.label].append(attrs["src"])

    def handle_endtag(self, tag):
        if tag == "div" and self.label:
            self.depth -= 1
            if not self.depth:
                self.label = None


lecture = pathlib.Path(sys.argv[1]).stem
page = root / "_book" / f"{lecture}.html"
if not page.exists():
    sys.exit(f"{page.relative_to(root)} not found: run `make lecture F={lecture}.qmd` first")

figures = Figures()
figures.feed(page.read_text(encoding="utf-8"))
out = root / "_figures" / lecture
shutil.rmtree(out, ignore_errors=True)
out.mkdir(parents=True)
for label, images in figures.images.items():
    if not images:
        print(f"{label}: no image (an interactive figure?); take a screenshot of the served page")
    for n, src in enumerate(images, 1):
        source = page.parent / src
        target = out / (label + (f"-{n}" if len(images) > 1 else "") + source.suffix)
        if source.suffix == ".svg":
            target = target.with_suffix(".png")
            # Matplotlib gives sizes in points, which resvg needs a resolution to convert.
            target.write_bytes(resvg_py.svg_to_bytes(svg_path=str(source), background="#ffffff", dpi=192))
        else:
            shutil.copy(source, target)
        print(target.relative_to(root))
