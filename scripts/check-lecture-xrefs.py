#!/usr/bin/env python3
"""Flag hard-coded lecture numbers in the lectures (style.md, "Cross-references").

@sec-<chapter id> renders as "Lecture N" (crossref-ch-prefix in _quarto.yml). A typed "Lecture 4",
or link text such as [4](04-slug.qmd), goes stale when the outline is renumbered. Comments and
code are checked too. Exits with status 1 if anything is found.
"""
import pathlib
import re
import sys

root = pathlib.Path(__file__).resolve().parent.parent
files = [pathlib.Path(a) for a in sys.argv[1:]] or sorted(root.glob("[0-9][0-9]-*.qmd"))
pattern = re.compile(r"\bLectures? \d+|\[\d+\]\(\d\d-[a-z0-9-]+\.qmd")

found = 0
for path in files:
    for n, line in enumerate(path.read_text(encoding="utf-8").splitlines(), 1):
        for match in pattern.finditer(line):
            found += 1
            print(f"{path.name}:{n}: hard-coded lecture number '{match.group(0)}'; "
                  "use @sec-<chapter id> or the item's own label")
sys.exit(1 if found else 0)
