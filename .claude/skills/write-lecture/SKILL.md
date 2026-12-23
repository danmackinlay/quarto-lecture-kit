---
name: write-lecture
description: Write a lecture from the outline and take it through review, or change an existing one. Use when the author asks for a new lecture, says that a passage is wrong or confusing, asks a question about a lecture or for a change to it, or approves it.
argument-hint: "[lecture number or topic]"
---

# Write a lecture

Work on one lecture at a time.
Read `style.md`, `index.qmd` and the most recent lecture before you start, and `figures.md` before you make a figure.

The author's instructions and the outline in `index.qmd` override everything here.
If the lecture isn't in the outline, or the outline doesn't say enough to decide what it covers, ask the author first.

## The example lecture

`01-variational-bayes.qmd` came with the kit, as a model of a finished lecture.
If the outline doesn't list it, it isn't part of the author's series: put new lectures before it in `chapters:`, don't rely on what it teaches, and don't give it to reviewers as an earlier lecture.

When the author asks you to remove it:

1. Delete the file, its line in `_quarto.yml`, and the entries in `refs.bib` and `_macros.qmd` that no other lecture uses.
2. Delete this section, and the sentences in `README.md` about the example.
3. Run `git grep -n -i -E "variational|example lecture|the example"`, and check every remaining mention.
   Where it only needs a file name or a figure label, use one from a finished lecture.
   Where it says something about the example's content, reword it so that it is true, or delete it.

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
   Write the body from the scope list, following `style.md`.
   Leave the *opening*, the text before the first section, until step 3.
   Name the file `NN-name.qmd`, such as `02-gradients.qmd`, because the check for typed lecture numbers looks only at files with such names.
   Add it to `chapters:` in `_quarto.yml`, link it from the outline, and set its status there to *unreviewed*.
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
6. **Exercise review**, then fix the exercises.
   Then get a cut-only review of the exercises, because the fixes make them longer.
7. **Terms review**, last, so that it reads the wording the earlier rounds added.
   If its fixes add new wording, run another terms review on that wording.
8. **Check.**
   Set the status to *draft, not reviewed by a person*, and put this notice at the top of the lecture:

   ```markdown
   ::: {.callout-note}
   ## Not reviewed by a person

   An AI agent wrote this lecture, and other AI agents reviewed it.
   No person has reviewed it yet.
   :::
   ```

   If the author wrote the lecture, reword the notice to say so.
   Then run `make lint` and `make book`, clear their alerts and warnings (`CLAUDE.md`, "Commands and checks"), and look at every figure.
9. **Report to the author.**
   Say that the lecture is ready to read and how to open it, what the reviews changed, and anything you are unsure of.

## Corrections and sign-off

- **Corrections and questions.**
  Answer the question first.
  If the answer clears something up, edit the section that defines the concept, not the sentence that prompted the question.
- **Review of the changes.**
  Before you commit new or reworded text, get a full review of the section it is in and a terms review of the new wording, and revise as in step 3.
  New or changed exercises also get an exercise review, then a cut-only review.
  Text that is only cut or moved needs no review, and nor does a corrected spelling, number or label.
  Then run the checks in step 8, leaving the status alone, and show the author the new wording.
- **Status.**
  `index.qmd` defines the statuses, and only a person's reading can earn the last two.
  Change a status in the outline and in the lecture's notice together.
  A single correction doesn't show that somebody is reading the whole lecture closely; if you can't tell, ask.
- **Sign-off.**
  Finish any outstanding corrections and their reviews first, and show the author any new wording they haven't read.
  If the author approves the lecture without saying that they have read all of it closely, ask whether they have.
  Then set the status to *signed off by* that person, together with anyone who has already signed it off, remove the notice, and run `make book`.
  If you don't know the person's name, ask.
