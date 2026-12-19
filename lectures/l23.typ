// L23 · Sampling and feature selection.
// Syllabus 4.2 (data reduction: sampling, feature selection).
// Sources: Vercellis (2009) §6.3 (introduction), §6.3.1–6.3.2.
// Timing and talking points: manual, L23.

#import "../deck.typ": *

// A stratified sample of 5,000 keeps the 15% of leavers exactly.
#let fig-strata = context {
  let c = fig-colors()
  set text(size: 18pt)
  table(
    columns: (auto, 1fr, 1fr, 1fr),
    align: (left, right, right, right),
    table.header[Stratum][Members][Share][In 5,000],
    [Left], [31,500], [15%], text(fill: c.accent, weight: "bold")[750],
    [Stayed], [1,78,500], [85%], [4,250],
    [*All*], [*2,10,000*], [*100%*], [*5,000*],
  )
}

// Forward search on the churn data: add the most useful attribute at each step;
// stop when the gain falls below half a point.
#let fig-forward = context {
  let c = fig-colors()
  set text(size: 18pt)
  let stop(body) = text(fill: c.accent, weight: "bold", body)
  table(
    columns: (auto, 1fr, auto),
    align: (center, left, right),
    table.header[Step][Attribute added][Correct],
    [1], [Days since last visit], [71%],
    [2], [Visit trend], [78%],
    [3], [Offers redeemed], [80%],
    [4], [Cafés visited], [81%],
    stop[5], stop[Average bill], stop[81.2%: stop],
  )
}

= Sampling and feature selection <sec:reduction>

#warm-up-slide(
  title: [What do you remember from L11 to L22?],
  time: [4 min],
  ([A z-score of −1 means...?], [one standard deviation below the mean (L22)]),
  ([Why deal with outliers before min-max?], [one extreme sets the maximum and squeezes the rest (L22)]),
  ([A sample is...?], [the units actually observed, from a population (L12)]),
  ([Correlation measures...?], [how well a straight line fits two attributes (L11)]),
)

#case-slide(
  title: [Six hours a try],
  facts: (([2.1 lakh], [members (rows)]), ([40], [attributes (columns), after L22]), ([6 hours], [to train one churn model on all of it])),
)[
  The analytics team wants to try ten different churn models before choosing one: sixty hours of computing, for a question the founder asked yesterday. *Predict: should they cut rows, columns, or neither?*
]

#objectives-slide(
  outcome: [CO4],
  [Explain why and when to reduce data: efficiency, accuracy, simplicity],
  [Draw a simple or a stratified sample, and check a model across samples],
  [Choose filter, wrapper or embedded feature selection; describe forward and backward search],
)

// ---- Segment 1: why reduce, and sampling ---------------------------------------------

#slide(title: [Why reduce the data?])[
  #set text(size: 17pt)
  #table(
    columns: (auto, 1fr, 1fr),
    table.header[Criterion][What it asks][For the churn model],
    [Efficiency], [Most algorithms slow down faster than the data grows, and several are usually tried], [Six hours a try becomes minutes],
    [Accuracy], [Reduction mustn't hurt it, and dropping useless attributes can even help], [Fewer noisy columns to mislead the model],
    [Simplicity], [Rules that experts can read, at a small cost in accuracy], [A rule the marketing team understands],
  )
  #v(6pt)
  Three directions: fewer *rows* (sampling), fewer *columns* (selection today, projection in L24), fewer *values* (discretization, L24).
  #note[Vercellis (2009), §6.3.]
]

#slide(title: [Sampling])[
  A sample large enough for the accuracy needed; *a few thousand rows* trains most models.
  #v(6pt)
  #set text(size: 17pt)
  #table(
    columns: (auto, 1fr, 1fr),
    table.header[Kind][How][When],
    [Simple random], [Every member equally likely], [No category needs protecting],
    [Stratified], [Sample within each group, keeping each group's share], [A critical category: leavers, cities],
  )
  #v(6pt)
  #boxed(accent: true)[Draw *several* independent samples and build the model on each. If the same rules come out every time, the result is robust.]
  #note[Vercellis (2009), §6.3.1. The first 5,000 rows of a table are not a random sample: tables are often sorted, by join date for instance.]
]

#worked-slide(
  title: [A sample that keeps the leavers],
  aside: fig-strata,
  [15% of all members left: 31,500.],
  [A simple sample of 5,000 *expects* 750 leavers, but usually lands anywhere from about 700 to 800.],
  [*Stratify* by left or stayed: draw 750 leavers and 4,250 stayers, exactly 15%.],
  [Repeat with three independent samples, and compare the models.],
)

#check-slide(
  title: [Which sample keeps Pune at 30%?],
  [30% of members are in Pune. A simple random sample of 1,000 came out with 270 Pune members. Which sampling guarantees 300?],
  options: (
    [Stratified by city],
    [A bigger simple random sample],
    [Mumbai members only],
    [The first 1,000 rows of the table],
  ),
  answer: 0,
  why: [*A.* Sampling within each city keeps each city's share exactly.

    *B* gets closer on average but guarantees nothing. *C* removes Pune. *D* isn't random at all.],
)

// ---- Segment 2: feature selection ----------------------------------------------------

#slide(title: [Three kinds of feature selection])[
  #set text(size: 17pt)
  #table(
    columns: (auto, 1fr, 1fr),
    table.header[Kind][How it chooses][Trade-off],
    [Filter], [Ranks each attribute *before* modelling, for example by its correlation with the target], [Fast, works with any model; misses attributes useful only together],
    [Wrapper], [Tries subsets of attributes *with the model itself*, keeps the most accurate], [Accurate, but slow: every subset means training again],
    [Embedded], [Selection happens *inside* learning: a classification tree picks an attribute at each split (Module 5)], [Comes free with the model],
  )
  #note[Vercellis (2009), §6.3.2: filters for very large data; wrappers or embedded methods when the problem is moderate, for better accuracy.]
]

#slide(title: [Searching for a good subset])[
  #grid(
    columns: (1fr, 1fr),
    column-gutter: 18pt,
    align: horizon,
    [
      #set text(size: 17pt)
      40 attributes make $2^40$, about a trillion, subsets: too many to try. So wrappers search *greedily*:
      - *Forward:* start empty; add the best attribute each step
      - *Backward:* start with all; drop the worst each step
      - *Forward–backward:* add the best and drop the worst each step
      Each stops at a threshold.
    ],
    [
      #text(size: 14pt, weight: "medium")[Forward search, churn model]
      #v(2pt)
      #fig-forward
    ],
  )
  #note[Vercellis (2009), §6.3.2. "Correct" is the share of members whose leaving or staying the model predicts right; Module 5 measures it properly.]
]

#check-slide(
  title: [Which method today?],
  [The team has 40 attributes and 2.1 lakh rows, and must choose attributes today, before deciding on the model. Which method?],
  options: ([A filter method], [A wrapper that tries every subset], [An embedded method], [Keep all 40]),
  answer: 0,
  why: [*A.* Filters are fast and don't depend on the model, which isn't chosen yet.

    *B* means a trillion training runs. *C* needs the model first. *D* keeps the six-hour runs and the noise.],
)

#activity-slide(title: [Pick the features], mode: [Pairs], time: [8 min])[
  A filter has scored ten attributes by their correlation with leaving. The scores are on the next slide. Choose what to keep.
][
  A ranked list, the attributes kept, one duplicate removed, one attribute rejected outright, and the next method.
]

#materials-slide(title: [Pick the features])[
  #whatsapp-text(read("../whatsapp/l23-pick-the-features.txt"))
]

#myth-slide(
  [More attributes always make a better model.],
  [Attributes that don't matter slow learning, add noise, and make the model harder to read. Models built after dropping them are often more accurate.],
)

// ---- Close -------------------------------------------------------------------

#slide(title: [L23 in three lines])[
  + Reduce data for *efficiency*, *accuracy* and *simplicity*: fewer rows, columns or values.
  + *Sample* a few thousand rows; *stratify* to keep a critical category's share; check across several samples.
  + Select attributes by *filter*, *wrapper* or *embedded* methods; wrappers search *forward* or *backward*.
  #pause
  #v(8pt)
  #boxed(accent: true)[*Before you go:* when would you choose a wrapper method over a filter method?]
]

#reading-slide(
  ([Vercellis (2009)], [§6.3–6.3.2, pp. 100–104], [Data reduction: criteria, sampling, feature selection, forward and backward search]),
)
