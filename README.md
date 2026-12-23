# Quarto lecture kit

A starting point for writing lectures as a [Quarto](https://quarto.org) book with an AI coding agent.
Python code inside each lecture draws its figures, and fresh agents review each lecture before a person reads it.
The example is one short lecture on variational Bayes, `01-variational-bayes.qmd`.
An AI agent wrote it, other AI agents reviewed it, and no person has reviewed it yet.

This file is the process.
The writing rules are in `style.md`, and figure recipes are in `figures.md`.

## Quick start

Install [Quarto](https://quarto.org/docs/get-started/) 1.11 or later (preferably the newest release), [uv](https://docs.astral.sh/uv/getting-started/installation/), [Vale](https://vale.sh/docs/install) 3.18 or later, and `make`.
The kit is for macOS and Linux.
Then, from the repository root:

```sh
vale sync     # fetch the prose lint rules, once
make lint     # lint the prose and look for typed lecture numbers
make book     # render the whole book into _book/
make serve    # serve it at http://localhost:8770; Ctrl-C stops it
```

The first `make` command installs the Python packages.
Quarto stores each lecture's results, so later runs of `make book` re-run only the lectures whose files have changed.
Search works only when the book is served, not when its files are opened directly.

To run and render one lecture, and leave the other pages alone:

```sh
make lecture F=01-variational-bayes.qmd
```

To replace the example with your own lectures:

1. In `_quarto.yml`, set the title and author.
2. In `index.qmd`, describe your reader and write your outline.
3. Start an agent in the repository and ask it for the first lecture.
   `CLAUDE.md` points it at these files; if your agent looks for `AGENTS.md`, rename it.
4. Keep `01-variational-bayes.qmd` as a model until your first lecture is finished.
   Then delete it, along with its line in `_quarto.yml`, its entry in `refs.bib` and the macros you don't use.
   `grep -n variational *.md Makefile` finds the places that still mention it.
5. Replace the examples and tables in `style.md` with your own as your lectures grow.

Name each lecture `NN-name.qmd`, such as `02-gradients.qmd`; the check for typed lecture numbers looks only at files with such names.

## Changing the rules

The opening of `style.md` says which rule wins when two conflict.
To add a rule, state it in general form as a short imperative at its level, with its reason and one example.
Add one only for a problem that has occurred, and if it conflicts with an existing rule, edit the older rule in the same change.

## Scope

Each lecture covers one topic, and the lectures come in dependency order, as a textbook would have them.

- **Scope list.**
  Before writing a lecture, write its scope list in an HTML comment at the top of the file: the results it covers, each with what later uses it, and what is left out.
  The comment stays in the published page's source, so keep private notes out of it.
  `01-variational-bayes.qmd` has an example.
- **Placeholders.**
  A section that belongs in the lecture but isn't needed yet stays as a heading, a sentence on what goes there, and "not written yet".
- **Applications.**
  A particular system or model, such as the variational autoencoder, gets its own lecture after the general ones, and the outline marks it as an application.
  General lectures mention it in one motivating paragraph at most.

## The loop

Write one lecture at a time, and take it through these steps.
Commit whenever it helps, as long as the status in `index.qmd` is true.

1. **Write.**
   Write the lecture from its scope list, following `style.md`, add it to `chapters:` in `_quarto.yml`, and set its status in `index.qmd` to *unreviewed*.
   Write the body first, and the *opening* (the text before the first section, about 400 words at most) after the first review round, from that round's reverse outline.
2. **Review round.**
   A new agent does the review tasks below.
   Tell it that the opening is not written yet.
3. **Triage, then revise.**
   Check each criticism against the scope list, and drop those that ask for material outside it.
   Fix a valid criticism by rewriting the paragraph it concerns, in your own words.
   Don't just append a sentence, and don't paste the reviewer's.
   Then cut what the rewrite makes redundant.
   A round that lengthens the lecture needs a reason.
4. **Second review round**, with another new agent, then triage and revise again.
5. **Cut-only round.**
   A third new agent does the cut-only task below; make the cuts you agree with.
6. **Terms review.**
   A fourth new agent does the terms review task below and nothing else.
   It comes last, so that it reads the wording the earlier rounds added.
   If its fixes add new wording, another new agent does a terms review of that wording.
7. **Check.**
   Run `make lint` and `make book`.
   Fix the lint alerts ("Lint" below), and fix any "Unable to resolve crossref" warning, which doesn't stop the render.
   Look at every figure, and set the lecture's status to *draft, not reviewed by a person*.
   Say the same in a callout at the top of the lecture, as `01-variational-bayes.qmd` does.
8. **Read.**
   A person reviews the lecture: they read it closely, ask questions and give corrections.
   Set the status to *partly reviewed by* that person, and say so in the callout.
   When an answer clears something up, edit the section that defines the concept, not the sentence that prompted the question.
   Before you commit new or reworded text, one new AI agent does the review tasks on the changed section, with the whole lecture as context, and another does a terms review of the new wording.
   Text that is only cut or moved needs neither.
   Once a person has read the whole lecture closely, their corrections have been made and they approve it, set the status to *signed off by* that person, together with anyone who has already signed it off, and remove the "Not reviewed by a person" callout.

### Fresh reviewers

Every review is by a new agent, never the writer and never a resumed reviewer.
The writer has seen the plan, the sources and the conversation, so it can't tell what a cold reader would miss; a resumed reviewer has the same problem with its own earlier comments.
In Claude Code, the Agent tool starts one; elsewhere, open a new session.
Use the strongest model you have.

Give the reviewer only:

- the earlier lectures, introduced as "the reader has read these";
- the outline in `index.qmd`;
- the lecture's `.qmd` file, including its scope list, and images of its rendered figures (`figures.md` says where they are);
- `style.md`;
- one of the three task blocks below.

Don't give it this file, the conversation, or your own opinion of the lecture.

### Review tasks

```text
Read the lecture as its intended reader, who is described in the outline and has
read only the earlier lectures listed above. Treat code cells as figures. Flag
every place that breaks style.md, and also:

1. Anything wrong: check each derivation, and each claim about a figure.
   Anything used before it is defined, here or in an earlier lecture; a symbol
   used in two senses; anything that assumes context the reader lacks.
2. Prose: clipped or poorly explained, a run-on carrying two ideas, written for
   the author rather than the reader. Pacing and teaching: rushed hard steps,
   laboured easy ones, too much to carry at once, a section whose purpose is
   unclear, mistimed examples, figures the text does not explain, exercises that
   do not match what was taught.
3. Names: list every coined term naming a mathematical object, and whether it has
   a defined symbol with its dependencies as explicit arguments.
   Referents: list every back-reference and analogy ("this", "the same ...",
   "the ... above", "as before", "like ...") with what it refers to, and flag any
   whose referent the reader cannot name from the sentence itself.
4. Repetition and padding: write a reverse outline, one line per paragraph saying
   what it establishes, and mark lines that repeat another or belong elsewhere,
   and passages longer than their content needs.
5. Intuition pumps: list each re-used concept that is not intuitive to this
   reader, and whether the text makes it intuitive (an analogy, examples, a
   near-miss: whatever helps, not a fixed form) and has a diagram.
6. Scope: a passage teaching material the outline gives to another lecture or the
   scope list does not name. In the opening (the text before the first section):
   a claim repeated in the body, or more than about 400 words.
7. Dependencies: list every definition, theorem, proposition, example, exercise
   and numbered equation with what it uses. Flag an item that depends on
   something defined later, and an item in a general lecture that depends on an
   application (the outline marks them).

Do not edit any file. End with a short overall verdict.
```

### Cut-only task

```text
Read the lecture as its intended reader, who is described in the outline and has
read only the earlier lectures listed above. Write a reverse outline, one line per
paragraph saying what it establishes. Mark lines that repeat another or belong
elsewhere, passages longer than their content needs, and, in the opening (the text
before the first section), any claim repeated in the body.

Propose only cuts and merges, never additions, and only where the reader loses
nothing. Do not edit any file.
```

### Terms review task

This is the reviewer's only job: don't combine it with the tasks above.
Say first who the reader is and what they have read, then paste:

```text
Words used as terms: an ordinary word is a term wherever the argument depends on
its exact meaning. Go through the text and list every noun, verb or phrase that
recurs in claims, or that a claim turns on, and that a dictionary would not
settle. Do not skip a word because it looks ordinary, or because you could work
out what it means. For each, give:
(a) what it denotes here, as a set, map, number or property;
(b) the sentence that defines it, quoted, or "none";
(c) the word already defined in the text, or standard in the field, for the same
    thing, or "none";
(d) any other sense this reader would attach to it.
Flag it if (b) is "none", if (c) is not, or if (d) could mislead, and say which
word or definition to use instead. Do not edit any file.
```

## Lint

`make lint` runs Vale with the [vale-human](https://github.com/danmackinlay/vale-human) rules, then `scripts/check-lecture-xrefs.py`.
It fails only on errors, so read its output for warnings too.
Rephrase to clear every error and warning, unless the alert's own message allows a technical use and this is one; treat a suggestion as a prompt to check what you meant.
Lint catches habits of wording, not mistakes, so it doesn't replace a review.

## Rendering

- Renders queue: `scripts/render.py` waits for any other render to finish, so several agents can work at once.
- `make book` doesn't notice changes outside a lecture's own file.
  After editing `_macros.qmd`, `matplotlibrc` or the Python packages, delete `_freeze/` and run `make book`.
- Add a Python package with `uv add <package>`.
- Avoid `quarto preview` when several agents share the repository, because it renders outside the queue.
- The pages load their text font from Google Fonts and KaTeX from a public server, so they need a network connection to display properly.

## Licence

MIT (`LICENSE`), except `chicago-author-date-section.csl`.
That file is a modified copy of the [Citation Style Language project's](https://citationstyles.org) Chicago author-date style, and keeps its [Creative Commons Attribution-ShareAlike 3.0](https://creativecommons.org/licenses/by-sa/3.0/) licence.
The change makes a section locator render as "§2.3" instead of "sec. 2.3".
