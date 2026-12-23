# Quarto lecture kit

A starting point for writing lectures as a [Quarto](https://quarto.org) book with an AI coding agent.
Python code in each lecture draws its figures, and a rigorous review workflow helps to keep the content accurate and well organised.
Quarto can make web pages, slides and PDFs; the kit is set up for web pages.

There is a short example lecture on variational Bayes, `01-variational-bayes.qmd`.
An AI agent wrote it, other AI agents reviewed it, and no person has reviewed it yet.

## Install

You need macOS or Linux, and:

- [Quarto](https://quarto.org/docs/get-started/) 1.11 or later (preferably the newest release);
- [uv](https://docs.astral.sh/uv/getting-started/installation/), which installs Python and its packages for you;
- [Vale](https://vale.sh/docs/install) 3.18 or later, which checks the prose;
- `make`;
- a coding agent. The kit is written for [Claude Code](https://claude.com/claude-code); see "Other agents" for the rest.

Then, in the repository:

```sh
vale sync     # download the prose rules, once
make book     # build the web pages
make serve    # show them at http://localhost:8770; Ctrl-C stops it
```

## Write your own lectures

1. **Describe the series.**
   Put your title and name in `_quarto.yml`.
   In `index.qmd`, say who your reader is and what they already know, and write an outline with one row for each lecture.
   The agent writes for that reader and keeps to that outline, so it is worth taking care over.
2. **Ask for a lecture.**
   Start Claude Code in the repository and type `/write-lecture` with a topic from your outline or its row number, for example `/write-lecture 2`.
   The agent writes a draft, has it reviewed, corrects it, and tells you when it is ready to read.
   This uses at least four review agents, so expect it to take a while.
3. **Read it.**
   Build and open the book as above, and tell the agent in your own words what is wrong or unclear.
   It makes the changes and has the new text reviewed.
4. **Sign it off.**
   When you are happy with the whole lecture, say so.
   The agent records your name in the outline and removes the notice saying that no person has reviewed it.

If you would rather write a lecture yourself, `/review-lecture 02-my-lecture.qmd` gets you the same reviews without changing your text.
Give the file a name of that form, and add it to `chapters:` in `_quarto.yml`.

Keep the example until your first lecture is finished, because the agent uses it as a model.
Then ask the agent to remove it.

## The reviews

An agent that has just written a lecture is a poor judge of it: it knows what it meant, so it doesn't notice what the text leaves out.
Every review is therefore by a new agent, which gets the lecture, the outline and the writing rules, but not the conversation that produced them.

A lecture gets two full reviews, for mistakes and unclear passages; one that only looks for text to cut; and one that only looks for words the argument relies on but never defines.
The reviews catch a lot, but they don't replace your own reading.

## Make it yours

| File | What it is for | Who reads it |
|---|---|---|
| `index.qmd` | Your reader, your outline and the status of each lecture | You, your readers and the agent |
| `style.md` | How the lectures should be written | The agent and its reviewers |
| `figures.md` | How to make the figures | The agent |
| `.claude/skills/` | The steps for writing and reviewing a lecture | The agent |
| `CLAUDE.md` | Ground rules for any work in the repository | The agent |

You don't need to read the agent's files to use the kit, but you can edit any of them.
`style.md` is the one to change first: it holds one person's taste, with examples from variational inference.
When the agent does something you dislike, tell it, and ask it to add a rule there.

## Useful to know

- `make lecture F=01-variational-bayes.qmd` builds one lecture, which is quicker than the whole book.
- `make lint` checks the prose against the [vale-human](https://github.com/danmackinlay/vale-human) rules, and looks for lecture numbers typed by hand.
- `make book` re-runs a lecture's code only if the lecture's own file has changed.
  After changing `_macros.qmd`, `matplotlibrc` or the Python packages, delete `_freeze/` and run `make book`.
- `uv add <package>` adds a Python package.
- The pages load a font and the maths from the web, so they need a network connection to display properly.

### Other agents

The agent's instructions are ordinary Markdown files.
If your agent looks for `AGENTS.md`, rename `CLAUDE.md`.
If it doesn't support skills, ask it to follow `.claude/skills/write-lecture/SKILL.md`.

## Licence

MIT (`LICENSE`), except `chicago-author-date-section.csl`.
That file is a modified copy of the [Citation Style Language project's](https://citationstyles.org) Chicago author-date style, and keeps its [Creative Commons Attribution-ShareAlike 3.0](https://creativecommons.org/licenses/by-sa/3.0/) licence.
The change makes a section locator render as "§2.3" instead of "sec. 2.3".
