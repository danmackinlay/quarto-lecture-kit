# Quarto lecture kit

A starting point for writing lectures as a [Quarto](https://quarto.org) book with an AI coding agent.
Python code in each lecture draws its figures, and a series of AI reviewers checks each draft for mistakes and unclear passages before you read it.
It makes web pages, and can also make one PDF of all the lectures.

There is a short example lecture on variational Bayes, `01-variational-bayes.qmd`.
An AI agent wrote it, other AI agents reviewed it, and no person has reviewed it yet.

## Install

You need macOS or Linux, and:

- [Quarto](https://quarto.org/docs/get-started/) 1.11.9 or later;
- [uv](https://docs.astral.sh/uv/getting-started/installation/), which installs Python and its packages for you;
- [Vale](https://vale.sh/docs/install) 3.18 or later, which checks the prose;
- `git` and `make`;
- a coding agent. The kit is written for [Claude Code](https://claude.com/claude-code); see "Other agents" for the rest.

For the PDF, you also need LaTeX.
If you don't have it, `quarto install tinytex` installs a small version.

Then clone or fork this repository, and run these commands in it:

```sh
vale sync     # download the rules for checking prose, once
make book     # build the web pages
make serve    # show them at http://localhost:8770; Ctrl-C stops it
```

## Write your own lectures

1. **Describe the series.**
   Put your title and name in `_quarto.yml`.
   In `index.qmd`, say who your reader is and what they already know, and replace the outline with your own, one row for each lecture.
   The agent writes for that reader and keeps to that outline, so it is worth taking care over.
2. **Ask for a lecture.**
   Start Claude Code in the repository and type `/write-lecture` with a topic from your outline or its row number, for example `/write-lecture 1`.
   The agent writes a draft, has it reviewed, corrects it, and tells you when it is ready to read.
   The lecture starts with a notice that no person has reviewed it.
   Five or more review agents read each lecture, so it uses much more of your Claude usage limit than an ordinary request.
   The agent commits its work to git as it goes, and pushes only when you ask.
3. **Read it.**
   Run `make serve`, open http://localhost:8770, and tell the agent in your own words what is wrong or unclear.
   It makes the changes and has the new text reviewed.
   Check the references yourself, because language models sometimes invent them.
4. **Sign it off.**
   When you have read the whole lecture closely and are happy with it, say so.
   The agent records in the outline that you have signed it off, and removes the notice.

Keep the example's file until your first lecture is finished, because the agent uses it as a model.
Then ask the agent to remove it.

To make a PDF of all the lectures, run `make pdf`; it goes in `_pdf/`.
The solutions to the exercises, which start folded on the web pages, are open in the PDF.

To publish the web pages, put the contents of `_book/` on any web host.
That includes every lecture in `chapters:` in `_quarto.yml`, whether or not anyone has reviewed it.

### Lectures you write yourself

You can have the reviews without having an agent write the lecture.

1. Name the file like `01-my-lecture.qmd`, and start it as the example starts, with a list of what it covers and the line that includes `_macros.qmd`.
2. Add it to `chapters:` in `_quarto.yml`, before the example.
3. Type `/review-lecture 01-my-lecture.qmd` in Claude Code.
   The agent reports mistakes, unclear passages and undefined words, and doesn't change your text.
   Add `cut` to the command to look for text you could remove instead.

## The reviews

An agent that has just written a lecture is a poor judge of it: it knows what it meant, so it doesn't notice what the text leaves out.
Every review is therefore by a new agent, which gets the lecture, the ones before it, the outline and the writing rules in `style.md`, but not the conversation that produced them.

A lecture gets two full reviews, for mistakes and unclear passages; one that only looks for text to cut; one that tries the exercises without having read the lecture, to find what they leave out; and one that only looks for words the argument relies on but never defines.
The reviews catch a lot, but they don't replace your own reading.

## Make it yours

| File | What it is for | Who reads it |
|---|---|---|
| `index.qmd` | Your reader, your outline and the status of each lecture | You, your readers and the agent |
| `refs.bib` | Your references | You and the agent |
| `style.md` | How the lectures should be written | The agent and its reviewers |
| `figures.md` | How to make the figures | The agent and its reviewers |
| `.claude/skills/` | The steps for writing and reviewing a lecture | The agent and its reviewers |
| `CLAUDE.md` | Ground rules for any work in the repository | The agent |

You don't need to read the agent's files to use the kit, but you can edit any of them.
`style.md` is the one to change first: it holds one person's taste, and its examples and tables are about variational inference.
Ask the agent to replace those with ones from your subject.
When the agent writes something you dislike, tell it, and ask it to add a rule to `style.md`.

## Useful to know

The agent runs these commands for itself; you need them when you edit files by hand.

- `make lecture F=01-variational-bayes.qmd` builds one lecture, which is quicker than the whole book.
- `make lint` checks the prose against the [vale-human](https://github.com/danmackinlay/vale-human) rules, and looks for lecture numbers typed by hand, which go wrong when the order changes.
- `make book` re-runs a lecture's code only if the lecture's own file has changed.
  After changing `_macros.qmd`, `matplotlibrc` or the Python packages, delete `_freeze/` and run `make book`.
- `uv add <package>` adds a Python package.

The pages load a font and the maths from the web, so they need a network connection to display properly.

### Other agents

The agent's instructions are ordinary Markdown files.
If your agent looks for `AGENTS.md`, copy `CLAUDE.md` to that name.
If it doesn't support skills, ask it to follow `.claude/skills/write-lecture/SKILL.md` or `.claude/skills/review-lecture/SKILL.md`.
If it can't start other agents, it will ask you to open a new session for each review.

## Contributors

- Dan MacKinlay
- Cheng Soon Ong wrote the PDF build and its two filters, `macros-latex.lua` and `pdf-links.lua`.

## Licence

MIT (`LICENSE`), except `chicago-author-date-section.csl`.
That file is a modified copy of the [Citation Style Language project's](https://citationstyles.org) Chicago author-date style, and keeps its [Creative Commons Attribution-ShareAlike 3.0](https://creativecommons.org/licenses/by-sa/3.0/) licence.
The change makes a section locator render as "§2.3" instead of "sec. 2.3".
