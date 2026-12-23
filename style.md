# Writing rules for the lectures

The agents that write and review the lectures follow these rules, and the author can change them.
When two rules conflict, the higher level wins: 3 (definitions and notation) beats 4 (clarity and pacing) beats 5 (surface style).
Correctness and the author's instructions in the current session (level 1) and scope (level 2) beat all of them.

The examples come from `01-variational-bayes.qmd` and its subject.
Replace them, and the tables of typefaces and terms, as your own lectures grow.

## Definitions and notation (level 3)

- **Definitions.**
  Define a term before making claims about it, formally where that explains more, because claims about an undefined term are empty.
  Build a new concept from something the reader has met before giving its formula: derive the evidence lower bound from Bayes' theorem, then name it.
  State a concept in general first, then specialise it (the mean-field family, then its best member for a Gaussian posterior); otherwise it seems to be about the special case.
  Say what a thing is before what it is not: a contrast ("X, not Y") follows the completed definition, and only where confusion is likely.
- **Statements stand alone.**
  A definition, lemma, proposition or theorem says what its objects are, in words as well as symbols, and names or links to each condition it assumes, because readers jump to a numbered result from a link.
  Write "Let $q$ be a probability density for the latent variables $\bz$ of a model with joint density $p(\bz, \bx)$, where $\bx$ is the observed data", not "For every $q$".
- **Vague phrases.**
  Replace a phrase such as "what the bound loses" with the set, map or equation it stands for ($\log p(\boldsymbol{x}) - \mathcal{L}(q)$).
- **Worked calculations.**
  Write a calculation as a display next to the definition it illustrates, not as narrated steps.
- **No overclaiming.**
  A heading or sentence stating a result keeps its hypotheses, or names the object instead: "for a Gaussian posterior, mean-field underestimates the variances", not "mean-field underestimates uncertainty".
  Write "as", or name the map, when one object represents another, and keep "is" for identity or a definition, because a representation depends on choices the identity hides: a Gaussian *as* a mean vector and a covariance matrix.
- **Name the referent.**
  A reader can tell from each sentence alone what it refers to.
  Give every object that later text refers to a symbol whose arguments show what it depends on, define it once, and use it: $\mathcal{L}(q)$, not "the objective's value".
  A back-reference names what it points at: "the KL identity", not "the identity above"; "the mean of $q_2$", not "the other mean".
  Use "the" only for something unique; otherwise "a".
  Check that a new letter clashes with nothing in the book, and put a symbol used in more than one lecture in `_macros.qmd`.
- **Analogies.**
  An analogy names the concept it illustrates, says which part corresponds to which ("the path corresponds to the region where the posterior density is high, and the rug to $q$"), and is named again each time it recurs.
  State its limits once, where it is introduced.
- **Words used as terms.**
  An ordinary word is a term wherever the argument depends on its exact meaning.
  Use the word already defined for that thing ("factor", not "component"); otherwise, by default, the field's standard word, checked in the source you cite ("evidence", not "total probability").
  Depart from the standard word only for a reason, such as a clash with another term in the book or a standard name that misleads, and give the reason where you define yours.
  Define your own term in italics, in the sentence that first uses it, after checking that it has no other sense for this reader ("bias" already means the error of an estimator's mean).
  Then keep one word for one thing.
- **Notation and macros.**
  Start each lecture with `{{< include _macros.qmd >}}` and use its macros; add a new one there with `\gdef`, because KaTeX forgets a `\newcommand` after one formula.
  Type punctuation after inline maths outside the dollars (`$q(z)$,`); the filter `math-punct.lua` keeps it on the same line.
- **Typography.**
  One typeface for each kind of object lets the reader tell a vector from its entries.

  | Object | Typeface | Example |
  |---|---|---|
  | Vector | bold italic, via a `_macros.qmd` macro | $\boldsymbol{z}$, $\boldsymbol{\mu}$ |
  | Entry, scalar | plain italic | $z_j$, $\mu_j$ |
  | Matrix | upright capital | $\mathrm{T}$, $\Sigma$ |
  | Entry of a matrix | the matrix's letter with two subscripts | $\Sigma_{12}$ |
  | Function, density | plain italic | $q(\boldsymbol{z})$ |
  | Number set | blackboard bold | $\mathbb{R}$ |

- **Say which space.**
  Say which space a direction, vector, contour or arrow is in, because figures of different spaces look alike: "contours in the space of latent variables", not "contours".
- **Expectations.**
  Write the variable and its distribution under an expectation, $\mathbb{E}_{\boldsymbol{z} \sim q}[\cdot]$, because an expectation under $q$ and one under the posterior are easy to confuse.
- **Terminology.**

  | Use | Avoid | Because |
  |-----|-------|---------|
  | *evidence*, for $p(\boldsymbol{x})$ | marginal likelihood, normalising constant | One object, one name, and "evidence" is in "evidence lower bound". |
  | *factor*, for $q_j$ | marginal, component | "Marginal" is kept for the posterior's marginals. |
  | real number, integer, probability, or the quantity's name | `a number` | The kind matters; `human.BareNumber` flags the usual forms. |
  | takes as input, is applied to, receives | `handed`, `hand it to` | Say what happens; `human.Handed` flags it. |

## Clarity and pacing (level 4)

- **Audience and pacing.**
  Write for the reader described in `index.qmd`.
  Give precise definitions and real proofs, or sketches that say what they skip.
  Recap what this reader knows briskly, and spend the length on what is new to them.
- **Say what the relation is.**
  Don't write that one thing is `read as` or `read through` another: say what holds ("the gap is a KL divergence"), what we do ("we treat"), or what corresponds to what.
  "Read" stays for reading text or values off a figure; `human.ReadAs` flags the usual forms.
- **Short, direct sentences.**
  Split a sentence that stacks subordinate clauses into two or three, or into a list when the parts are alike, because stacked clauses are harder to follow.
- **Literal subjects.**
  Make the subject of a sentence the thing that acts or has the property, not something associated with it: "the posterior is Gaussian", not "the model is Gaussian".
  A loose subject invites a second meaning, often a wrong one.
- **Intuition pumps.**
  Give a re-used, non-intuitive concept an intuition pump where it is introduced, with a diagram where possible.
  Three things often help, and none is required: a familiar object the concept behaves like; its simplest example; and a near-miss, an object that fails one condition of the concept, with what that changes.
  Write unlike parts (an analogy, an example, a contrast) as short paragraphs, not a list, because a list implies items of a like kind.
- **Cross-references.**
  Refer to material elsewhere by linking to its label, never with a summary or preview, because the book is hypertext.
  Never write a lecture or section number by hand, since they go stale: `@sec-<chapter id>` renders "Lecture N", and an item's label renders its own number.
  Link the most specific item the sentence relies on: "@prp-identity shows why", not "@sec-elbo shows why".
  Name the content, never the layout ("the variances in @eq-update", not "the formula at the top of the section"); naming a figure's panels, "panel (a)", is fine.
- **Figures and tables.**
  Draw a figure when a picture carries the point (geometry, contours, convergence), and look at every rendered figure before showing it to anyone.
  Code is hidden by default; show a cell with `#| echo: true` when the code teaches something.
  Give every figure and table a caption and a label (`#fig-…`, `#tbl-…`), so text can link to it by content.
  The outline table in `index.qmd` is an exception.
  Recipes are in `figures.md`.
- **Margin notes.**
  Put a remark that the argument doesn't need, such as another field's name for the same thing, in a margin note, `::: {.column-margin}` … `:::`, so that it doesn't interrupt the text.
  Place it directly after the paragraph it is about: the web page prints it beside the start of that paragraph.
  Never define a term or make a step of the argument there, because readers skip margin notes.
- **Numbers from code.**
  Write a computed value in the text with inline code, `` `{python} f"{rho:.2f}"` ``, not by hand, so the text and the figures can't disagree.
  Where a formula and a computation should agree, assert it in a cell, which stops the render if they don't.
- **Exercises.**
  End each lecture with 3–6 exercises, each followed by its own solution in a callout that starts collapsed (as in `01-variational-bayes.qmd`), not one box of solutions at the end, so that a reader can check one answer without scrolling past the other questions or seeing their solutions.
  Start each part, "(a)", "(b)", on its own line, with a blank line before "(a)" and later lines of a part indented by four spaces, in solutions too; without the blank line, the page runs the parts together in one paragraph.
  Don't start a later line with a bracketed letter, such as "(a) shows that", which the page turns into a nested list; write "Part (a) shows that".
  Say in the exercise, or link to, what each symbol and named example is, and do the same in the solution, because readers go straight to an exercise without rereading the lecture: "the straight-line model of @eq-line, with intercept $z_1$ and slope $z_2$", not "our model".
  Say set-up that several exercises share once, in a short paragraph at the head of the section, give the heading a label, as in `## Exercises {#sec-gradients-exercises}`, and link to it from each exercise that uses it ("In the set-up of @sec-gradients-exercises, take ...").
  Where a link goes straight to a formula or definition, don't restate it as well, least of all in a solution.
- **Citations.**
  Cite `[@key]` from `refs.bib`, with a place where it helps, `[@key, §2.3]`.
  Check every entry against Crossref or the publisher's page, because language models invent plausible references.

## Surface style (level 5)

- **Headings** name their subject as a noun phrase ("The direction of the KL divergence"), never a teaser that holds it back ("What the bound hides"); `human.TeaserHeading` catches the question-word kind.
- **Titled passages** get a heading with an anchor, or a definition or theorem block, rather than a bold run-in title (a preference, not a ban).
  A test: if the passage runs past a paragraph or two, or another place might link to it, give it a heading.
- **Lectures don't act** (a soft preference): write "we show that" or "we saw why in @sec-elbo", not "this lecture answers" or "this section studies"; theorems, proofs and figures as subjects ("@fig-cavi shows") are fine.
- **Section openers** are optional: open a section with a sentence saying what it does only if that says something the heading doesn't.
- **Source text.**
  One sentence per line, however long, and a blank line between paragraphs, because diffs then show which sentences changed.

## Changing these rules

- Add a rule only for a problem that has occurred.
- State it as a short instruction in general form, under the level it belongs to, with its reason and one example.
- If it conflicts with an existing rule, change the older rule in the same edit.
