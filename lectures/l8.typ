// L8 · Building and judging models.
// Syllabus 2.1 (model building; model assessment and quality of models).
// Sources: Grossmann & Rinderle-Ma (2015) §2.1.3–2.1.6.
// Timing and talking points: manual, L8.

#import "../deck.typ": *

// The worked example's three versions, judged on the weeks the model learned
// from (grey) and on the week held back to test it (red). The classic shape
// of overfitting: the training error keeps falling, the test error turns up.
#let fig-overfit = context {
  let c = fig-colors()
  set text(size: 13pt, fill: c.ink)
  show: lq.set-diagram(fill: none, xaxis: (mirror: false), yaxis: (mirror: false))
  show lq.selector(lq.spine): set line(stroke: c.soft)
  lq.diagram(
    width: 7cm,
    height: 4.6cm,
    ylabel: [Error (vada pav a day)],
    xaxis: (ticks: ((1, [Weekday]), (2, [With rain]), (3, [60 factors])), subticks: none),
    xlim: (0.6, 3.4),
    ylim: (0, 62),
    legend: none,
    lq.plot((1, 2, 3), (38, 20, 3), color: c.soft, stroke: 1.5pt),
    lq.plot((1, 2, 3), (41, 22, 55), color: c.accent, stroke: 2pt),
  )
}

= Building and judging models <sec:building-models>

#warm-up-slide(
  title: [What do you remember from L5 to L7?],
  time: [4 min],
  ([Three ways a model can represent a business?], [models of phenomena, of data, of theories]),
  ([A model structure is a language plus...?], [its elements and its generic questions]),
  ([Which DSS component answers a what-if question?], [model management]),
  ([L7's equation predicted a _negative_ wait for five baristas. Why?], [it was built on 2–4 baristas only]),
)

#case-slide(
  title: [The perfect forecast],
  facts: (([60], [factors in the model]), ([98%], [of last year's ups and downs explained]), ([January], [worse than "same as last week"])),
)[
  An analyst's daily vada pav forecast for Andheri fitted last year almost perfectly: festivals, IPL nights, even the week the urn broke. *In January it did worse than simply repeating last week's sales. Why?*
]

#objectives-slide(
  outcome: [CO2],
  [Describe how a model is built: from the business's concepts and questions into a model structure],
  [Judge a model against quality criteria, including how it does on data it hasn't seen],
  [Tell a model from a pattern],
)

// ---- Segment 1: building a model ---------------------------------------------

#slide(title: [From the business to a model])[
  *Model building* maps part of the business's *domain semantics* (its concepts, and the questions asked about them) into a model structure, so that the data can answer them.
  #v(8pt)
  #table(
    columns: (1fr, 1fr),
    table.header[Question about Kettle & Kulhad][A model structure that fits],
    [Why do members stop coming?], [A statistical model of members (L12)],
    [Do cafés follow the order-ahead steps?], [A process model of events (L10)],
    [How does food get from the kitchen to each café?], [A graph of routes],
    [What must every order record?], [A logical model: an ontology (L9)],
  )
  #note[Grossmann & Rinderle-Ma (2015), §2.1.3. Computer scientists call this mapping conceptual modelling.]
]

#slide(title: [Three things every modelling method must settle])[
  #table(
    columns: (auto, 1fr, 1fr),
    table.header[Topic][What it means][For a vada pav forecast],
    [1. Configuration], [The particular expression in the model structure that turns the goal into a question about the model], [Sales = weekday average + an effect of rain],
    [2. Link to observations], [How the model connects to the data actually available; data can be the limit], [Only daily totals are stored, so the 6 pm rush can't be modelled],
    [3. Variability], [How noise and chance enter the model], [Customers' choices aren't fully known, so add a random term],
  )
  #note[Grossmann & Rinderle-Ma (2015), §2.1.3. A modelling method plus its tools is a modelling technique.]
]

#check-slide(
  title: [Which topic is the problem?],
  [The area manager wants a model of the 6 pm rush at Andheri, but the warehouse only keeps each day's total sales. Which of the three topics is the problem?],
  options: ([Configuration], [The link to observations], [Variability], [None: just build the model]),
  answer: 1,
  why: [*B.* The data available can't support the model wanted: a daily total says nothing about 6 pm. Data are often the limiting factor.

    *A:* the configuration is easy to write; it just can't be connected to the data. The fix is to collect hourly data, or choose a simpler model.],
)

#worked-slide(
  title: [Three versions of a forecast],
  intro: [Twelve weeks of Andheri's daily vada pav sales. Keep the last week back, unseen, to test each version.],
  aside: [#fig-overfit #note[Grey: error on the 11 weeks it learned from. Red: error on the held-out week.]],
  [*Version 1:* the average for each weekday. On the held-out week it's off by about 41 a day.],
  [*Version 2:* add rain: about 6 more for each mm. Off by about 22.],
  [*Version 3:* 60 factors. Near-perfect on the 11 weeks, but off by 55 on the new week.],
  [*Choose version 2:* the simplest model that predicts the unseen week well.],
)

#slide(title: [Why the perfect forecast failed])[
  #grid(
    columns: (1fr, 1fr),
    column-gutter: 18pt,
    boxed[*It learned the noise:* the week the urn broke, one rainy IPL final. Those won't repeat, so they don't help predict.],
    boxed(accent: true)[*Judge a model on data it hasn't seen.* Fitting the past is easy; predicting is the test.],
  )
  #v(10pt)
  This is *overfitting*. Grossmann's criterion of *relevance* asks for both: explain past observations, _and_ predict future ones.
  #note[Grossmann & Rinderle-Ma (2015), §2.1.1 and §2.1.4. Module 5 (classification) returns to testing models properly.]
]

#activity-slide(title: [Judge the churn score], mode: [Groups of four], time: [8 min])[
  A short description of Kettle & Kulhad's churn score is on the next slide. Judge it against the quality criteria, and decide what to do with it.
][
  A verdict for each criterion, and a decision: use it, fix it, or drop it.
]

#materials-slide(title: [Judge the churn score])[
  #whatsapp-text(read("../whatsapp/l8-judge-the-churn-score.txt"))
]

// ---- Segment 2: judging a model ----------------------------------------------

#slide(title: [Five quality criteria for a model])[
  #table(
    columns: (auto, 1fr, 1fr),
    table.header[Criterion][Question to ask][At Kettle & Kulhad],
    [Correctness], [Well formed, and true to the business's meaning?], [A process model with no end event is wrong],
    [Relevance], [Explains the past _and_ predicts the future?], [Version 2 predicts the unseen week],
    [Economic efficiency], [Complexity worth the cost of using it?], [60 factors to collect daily: too costly],
    [Clarity], [Do its users understand it?], ["About 6 more per mm of rain"],
    [Comparability], [Consistent with other models of the process?], [Every café counts "a sale" the same way],
  )
  #note[Grossmann & Rinderle-Ma (2015), §2.1.4, from the Guidelines of Modeling.]
]

#slide(title: [Criteria for models built from data])[
  #table(
    columns: (auto, 1fr, 1fr),
    table.header[Criterion][Meaning][Fails when...],
    [Objectivity], [Results don't depend on who runs the model or how data were measured], [Two analysts get different lists from the same data],
    [Reliability], [Results can be reproduced under similar conditions], [Rerun next week on similar data, the answer swings wildly],
    [Validity], [Results are close to reality and useful in practice], [Flagged members don't actually leave],
  )
  #v(6pt)
  #text(size: 17pt)[Validity comes in kinds: *content* (it captures the phenomenon), *criterion* (it agrees with other measures) and *construct* (new results can be derived from it).]
  #note[Grossmann & Rinderle-Ma (2015), §2.1.4, from the social sciences.]
]

#check-slide(
  title: [Which criterion fails?],
  [Two analysts run the same churn model on the same data and hand marketing two different lists of members to call. Which criterion fails?],
  options: ([Objectivity], [Reliability], [Validity], [Clarity]),
  answer: 0,
  why: [*A. Objectivity:* the result depends on the person running the model, not only on the data.

    *B* would be one analyst getting a very different list when rerunning on similar data. *C* asks whether the list matches who actually leaves.],
)

#slide(title: [Models and patterns])[
  #grid(
    columns: (1fr, 1fr),
    column-gutter: 18pt,
    boxed[*A model* describes *global* behaviour: the whole process. \ #v(2pt) Vada pav sales on every day, by weekday and rain.],
    boxed(accent: true)[*A pattern* describes *local* behaviour: a few events or records. \ #v(2pt) Members who order cold coffee on Mondays also order bun maska; a few accounts that buy 20 chai at 9 am.],
  )
  #v(10pt)
  Patterns are worth finding because important events often hide in local behaviour: those 20-chai accounts are offices, a new market.
  #note[Grossmann & Rinderle-Ma (2015), §2.1.5. Association rules (Module 5) are a way of finding patterns.]
]

#myth-slide(
  [The model that fits the past best is the best model.],
  [A model can fit the past perfectly by learning its noise. Judge it on data it hasn't seen, and on clarity, cost and consistency too.],
)

// ---- Close -------------------------------------------------------------------

#slide(title: [L8 in three lines])[
  + Building a model maps the business's concepts and questions into a model structure; settle the *configuration*, the *link to data* and the *variability*.
  + Judge a model on *correctness, relevance, economic efficiency, clarity and comparability*, and, if built from data, on *objectivity, reliability and validity*; always test it on unseen data.
  + A *model* describes the whole process; a *pattern* describes local behaviour.
  #pause
  #v(8pt)
  #boxed(accent: true)[*Before you go:* what's one question you would ask before trusting a model?]
]

#reading-slide(
  ([Grossmann & Rinderle-Ma (2015)], [§2.1.3–2.1.6, pp. 41–46], [Model building; quality criteria; models and patterns; summary]),
)
