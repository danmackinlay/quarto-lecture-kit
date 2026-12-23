---
name: review-lecture
description: Have new agents review a lecture and report what is wrong or unclear, without editing it. Use when the author asks for a review of a lecture or a section, or when the write-lecture skill calls for a review round.
argument-hint: "[lecture file] [full | cut | terms]"
---

# Review a lecture

There are three reviews, and each has its instructions in a file beside this one.

| Review | Instructions | What it finds |
|---|---|---|
| full | `full-review.md` | mistakes, gaps, unclear passages, broken style rules |
| cut | `cut-review.md` | text that can go |
| terms | `terms-review.md` | words that carry the argument without being defined |

If the author doesn't say which they want, run the full review and the terms review.
They can run at the same time, because neither changes the lecture.

## Who reviews

Start a new agent for every review, with the strongest model you have.
In Claude Code, use the Agent tool, and don't use a fork, which inherits this conversation.
Never review the lecture yourself if you helped to write it, and never resume an earlier reviewer.
Somebody who has seen the plan and the conversation can't tell what a reader without them would miss.

## Material for the reviewer

Render the lecture first, so that its figures are up to date.
Then tell the reviewer to read these, and nothing else:

- its instructions, `.claude/skills/review-lecture/<review>-review.md`;
- `index.qmd`, which describes the reader and the outline;
- the earlier lectures, which the reader has already read;
- the lecture's `.qmd` file, including the scope list at the top;
- images of the lecture's figures (`figures.md` says where they are);
- `style.md`.

Name the files in the brief, and say that the reviewer must not edit anything.
Don't give it your opinion of the lecture, or what earlier reviewers said.
To review only a section, say which one, and give the rest of the lecture as context.

## Findings

If the write-lecture skill asked for the review, go back to its steps.

Otherwise report to the author, and don't change the lecture unless they ask.
Check each finding against the text first, and leave out those that are wrong.
Put mistakes in the mathematics first, then passages a reader would get stuck on, then matters of style.
Say where each one is, what is wrong, and what you suggest.
