---
name: review-lecture
description: Have new agents check a lecture for mistakes and unclear passages, and report them without editing it. Use when the author asks for a lecture or a section to be checked or reviewed, or when the write-lecture skill calls for a review. Not for an agent that is itself the reviewer.
argument-hint: "[lecture file] [section] [full | cut | terms | exercise]"
---

# Review a lecture

There are four reviews, and each has its instructions in a file beside this one.

| Review | Instructions | What it finds |
|---|---|---|
| full | `full-review.md` | mistakes, gaps, unclear passages, broken style rules |
| cut | `cut-review.md` | text that can go |
| terms | `terms-review.md` | words that carry the argument without being defined |
| exercise | `exercise-review.md` | exercises that a reader can't start, or solutions they can't follow, without hunting through the lecture |

If the author doesn't say which they want, run the full review, the terms review and, if the lecture has exercises, the exercise review.
They can run at the same time, because none of them changes the lecture.

## Who reviews

Start a new agent for every review, with the strongest model you have.
In Claude Code, use the Agent tool, and don't use a fork, which inherits this conversation.
If you can't start an agent, write the brief and ask the author to paste it into a new session.
Never review the lecture yourself, and never resume an earlier reviewer.
Somebody who has seen the plan and the conversation can't tell what a reader without them would miss.

## Material for the reviewer

Render the lecture with `make lecture F=<lecture>.qmd`, then run `make figures F=<lecture>.qmd`, which writes an image of each figure to `_figures/`.
Tell the reviewer that it is the reviewer, and that it must do the review itself, without using a skill or starting another agent.
Then tell it to read these files, and no others in the repository:

- its instructions, `.claude/skills/review-lecture/<review>-review.md`;
- `index.qmd`, which describes the reader and the outline;
- the earlier lectures in the outline, which the reader has already read (if there are none, say so);
- the lecture's `.qmd` file, including the scope list at the top;
- the rendered page, `_book/<lecture>.html`, for the numbers that the lecture's code computes;
- the images of its figures, which are named after their labels;
- `style.md`, and for a full review `figures.md`, `_macros.qmd` and `refs.bib`.

Name the files in the brief, and say that the reviewer must not edit anything.
Don't give it your opinion of the lecture, or what earlier reviewers said.

For an exercise review, first copy the exercises to two files outside the repository, one with the solutions and one without:

```sh
sed -n '/^## Exercises/,$p' <lecture>.qmd > <folder>/with-solutions.qmd
sed '/^::: {.callout-tip/,/^:::$/d' <folder>/with-solutions.qmd > <folder>/exercises.qmd
```

Name the two files in the brief, and tell the reviewer to open each file only at the step that asks for it.

To review only a section, say which one, and give the rest of the lecture as context.

## Findings

If the write-lecture skill asked for the review, go back to its steps.

Otherwise report to the author, and don't change the lecture unless they ask.
Check each finding against the text first.
Merge those that two reviews share, and leave out any that are wrong, trivial, only a preference, or ask for material outside the scope list.
Decide for yourself how serious each one is.
Put mistakes in the mathematics first, then passages a reader would get stuck on, then matters of style.
Say where each one is, what is wrong, and what you suggest.
The reviewers also return lists, such as an outline or the terms they checked; report only the problems those reveal.
A review on its own doesn't change the lecture's status.
