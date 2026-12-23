---
name: write-lecture
description: Write one lecture from the outline and take it through review, or revise a lecture after the author's corrections. Use when the author asks for a new lecture, sends corrections or questions about one, or approves one.
argument-hint: "[lecture number or topic]"
---

# Write a lecture

Work on one lecture at a time.
Read `style.md`, `index.qmd` and the most recent lecture before you start, and `figures.md` before you make a figure.

The author's instructions and the outline in `index.qmd` override everything here.
If the lecture isn't in the outline, or the outline doesn't say enough to decide what it covers, ask the author first.

## Scope

Decide what the lecture covers before writing it.

- A lecture covers one topic, and relies only on the lectures before it.
- **Scope list.**
  Write it in an HTML comment at the top of the file: the results the lecture covers, each with what later uses it, and what is left out.
  `01-variational-bayes.qmd` has an example.
  The comment stays in the published page's source, so keep private notes out of it.
- **Placeholders.**
  A section that belongs in the lecture but isn't needed yet is a heading, a sentence on what goes there, and "not written yet".
- **Applications.**
  A particular system or model, such as the variational autoencoder, gets its own lecture after the general ones, and the outline marks it as an application.
  General lectures mention it in one motivating paragraph at most.

## Write and review

Each review in these steps is by a new agent; the `review-lecture` skill says how to run one.

1. **Write.**
   Name the file `NN-name.qmd`, such as `02-gradients.qmd`, because the check for typed lecture numbers looks only at files with such names.
   Add it to `chapters:` in `_quarto.yml`, link it from the outline, and set its status there to *unreviewed*.
   Leave the *opening*, the text before the first section, until step 3.
2. **First full review.**
   Tell the reviewer that the opening is not written yet.
3. **Revise.**
   Decide which findings are valid, and drop those that ask for material outside the scope list.
   Fix a valid one by rewriting the paragraph it concerns, in your own words.
   Don't just append a sentence, and don't paste the reviewer's.
   Then cut what the rewrite makes redundant; a round that lengthens the lecture needs a reason.
   Now write the opening, in about 400 words at most, from the reviewer's reverse outline.
4. **Second full review**, then revise again.
5. **Cut-only review**, then make the cuts you agree with.
6. **Terms review**, last, so that it reads the wording the earlier rounds added.
   If its fixes add new wording, run another terms review on that wording.
7. **Check.**
   Run `make lint` and `make book`, and clear their alerts and warnings (`CLAUDE.md`, "Checks").
   Look at every figure.
   Set the status to *draft, not reviewed by a person*, and say the same in a callout at the top of the lecture, as `01-variational-bayes.qmd` does.
8. **Report to the author.**
   Say that the lecture is ready to read and how to open it, what the reviews changed, and anything you are unsure of.

## Corrections and sign-off

- **Corrections and questions.**
  Answer the question first.
  If the answer clears something up, edit the section that defines the concept, not the sentence that prompted the question.
- **Review of the changes.**
  New or reworded text gets a full review of the section it is in and a terms review of the new wording.
  Text that is only cut or moved needs neither.
- **Status.**
  Once a person has started sending corrections, the status is *partly reviewed by* that person, in the outline and in the callout.
  When they have read the whole lecture and say that they approve it, set it to *signed off by* that person, together with anyone who has already signed it off, and remove the callout.
  Only a person can sign a lecture off, and never assume that they have.
