// L13 · Models and data, and the Module 2 recap.
// Syllabus 2.2 (model and data: data generation, the role of time, data quality).
// Sources: Grossmann & Rinderle-Ma (2015) §2.5–2.6.
// The timeline and the Module 2 map are drawn with fletcher and plain boxes.
// Timing and talking points: manual, L13.

#import "../deck.typ": *

// One café's year as knowledge-based temporal abstraction sees it: the monsoon
// is a context interval, the combo an event, and the same 120 cups of cold
// coffee read as "low" before the monsoon and "normal" during it.
#let fig-timeline = context {
  let c = fig-colors()
  set text(size: 13pt, fill: c.ink)
  let label = 88pt
  let m = 44pt
  let row = 34pt
  let bar(r, from, to, body, fill: none, stroke: none, ink: c.ink) = place(
    dx: label + from * m,
    dy: r * row,
    box(width: (to - from) * m, height: 25pt, fill: fill, stroke: stroke, inset: (x: 4pt), align(center + horizon, text(fill: ink, body))),
  )
  box(width: label + 7 * m, height: 4 * row + 18pt, {
    for (r, name) in ("Context", "Event", "Parameter", "Abstraction").enumerate() {
      place(dy: r * row, box(height: 25pt, align(horizon, text(size: 12pt, fill: c.soft, name))))
    }
    bar(0, 2, 6, [the monsoon], fill: c.fill, stroke: .8pt + c.line)
    bar(1, 3, 4, [combo], fill: c.accent, ink: white)
    bar(2, 0, 6, [120 cups of cold coffee a day], stroke: .8pt + c.line)
    bar(3, 0, 2, [low], stroke: 1.2pt + c.accent, ink: c.accent)
    bar(3, 2, 6, [normal], stroke: .8pt + c.soft)
    for (i, name) in ("Apr", "May", "Jun", "Jul", "Aug", "Sep", "Oct").enumerate() {
      place(dx: label + i * m, dy: 4 * row, box(width: m, align(center, text(size: 11pt, fill: c.soft, name))))
    }
  })
}

// Module 2 on one page: one box per lecture, with the links worth drawing on
// the board in the recap.
#let fig-module-map = context {
  let c = fig-colors()
  set text(size: 13pt, fill: c.ink)
  let lec(n, body) = box(width: 140pt, align(center)[#text(font: body-font, weight: "medium", size: 16pt, fill: c.accent, bottom-edge: "descender", n) \ #body])
  let link(body) = text(size: 11pt, fill: c.soft, body)
  diagram(
    spacing: (62pt, 52pt),
    node-shape: rect,
    node-stroke: .8pt + c.line,
    node-inset: 7pt,
    edge-stroke: .9pt + c.soft,
    node((0, 0), lec[L7][what a model is; presenting it to its audience], name: <l7>),
    node((1, 0), lec[L8][building and judging a model; its three topics], name: <l8>),
    node((2, 0), lec[L11][probability, Bayes, distributions, correlation], name: <l11>),
    node((3, 0), lec[L12][functions, estimates, tests, regression, Markov], name: <l12>),
    node((0, 1), lec[L9][logic: ontologies and frames], name: <l9>),
    node((1, 1), lec[L10][graphs: BPMN processes], name: <l10>),
    node((2, 1), lec[L13][data: how it's made, time, quality], name: <l13>),
    edge(<l7>, <l8>, "-|>", link[built]),
    edge(<l8>, <l9>, "-|>", link[domain], label-side: right),
    edge(<l8>, <l10>, "-|>", link[process], label-side: left),
    edge(<l8>, <l11>, "-|>", link[variability]),
    edge(<l11>, <l12>, "-|>", link[with data]),
    edge(<l10>, <l13>, "-|>", link[event logs], label-side: left),
    edge(<l12>, <l13>, "-|>", link[fitted to], label-side: left),
  )
}

= Models and data, and the Module 2 recap <sec:models-and-data>

#warm-up-slide(
  title: [What do you remember from L10 to L12?],
  time: [4 min],
  ([A Petri net transition fires when...?], [its input places hold tokens]),
  ([A probability of 0.2 is odds of...?], [1:4]),
  ([Revenue is $p(1200 - 40p)$. The best price?], [₹15, where the slope is zero]),
  ([p = 0.03 means...?], [a result this extreme 3% of the time, if the null were true]),
)

#case-slide(
  title: [Did the monsoon combo work?],
  facts: (([12], [cafés chose to run the combo in July]), ([₹205], [their average bill]), ([₹180], [the other 28 cafés' average])),
)[
  The monsoon combo, masala chai and a plate of pakoras for ₹60, ran at the 12 cafés whose managers asked for it. The founder wants it at all 40. *Predict: did the combo raise bills by ₹25?* Yes · No · Can't tell yet.
]

#objectives-slide(
  outcome: [CO2],
  [Explain how BI data is generated, and how its variables are measured],
  [Explain why time is hard to model, and read temporal operators],
  [Judge data by its quality dimensions, and say how quality is managed],
  [Connect Module 2's lectures, and answer a 10-mark question on them],
)

// ---- Segment 1: data generation ------------------------------------------------------

#slide(title: [Where BI data comes from])[
  #set text(size: 17pt)
  #table(
    columns: (auto, 1fr, 1fr),
    table.header[Type][What it is][At Kettle & Kulhad],
    [Internal secondary], [Routine records, kept for other purposes such as accounts], [Till bills, app orders, loyalty sign-ups],
    [External secondary], [From outside: statistics offices, suppliers, the internet], [IMD rainfall, census wards, competitors' menus],
    [Survey], [Asked of a sample, for this question], [The app's satisfaction survey (L12)],
    [Observational study], [Recorded by a rule, for a specific question], [Timing every Dadar order, till to counter, for two weeks],
  )
  #v(6pt)
  #boxed(accent: true)[Most BI data is *secondary*: collected for something else. Treat it as a sample of a population, and know how it was made.]
  #note[Grossmann & Rinderle-Ma (2015), §2.5.1.]
]

#slide(title: [Association or cause?])[
  Secondary data, surveys and observational studies all show *associations*. To show a *cause*, choose the units at random _and_ split them into two groups at random: one gets the change, the other doesn't.
  #v(8pt)
  #grid(
    columns: (1fr, 1fr),
    column-gutter: 18pt,
    boxed[*What happened:* 12 managers chose the combo. \ Busy cafés near colleges and stations opted in. The ₹25 mixes the combo with the café.],
    boxed(accent: true)[*A fair test:* take 20 cafés and toss a coin for each. \ Heads runs the combo, tails doesn't. Now the groups differ only by the combo, and by chance.],
  )
  #note[Grossmann & Rinderle-Ma (2015), §2.5.1: such experiments are rarely run in BI. Online, the same design is called an A/B test.]
]

#check-slide(
  title: [Which plan shows a cause?],
  [Which plan lets the founder say the combo *caused* higher bills?],
  options: (
    [Compare the 12 cafés' July bills with their bills last July],
    [Take 20 cafés, toss a coin for each to decide which run the combo, and compare],
    [Ask members in the app whether the combo made them spend more],
    [Run the combo again at the 12 cafés, for longer],
  ),
  answer: 1,
  why: [*B.* Random assignment makes the two groups alike in everything except the combo.

    *A* mixes the combo with a year of change. *C* measures opinions, not bills. *D* keeps the self-chosen cafés.],
)

#slide(title: [Measuring the variables])[
  *Representational* measurement, as in science: know the scale, because it decides which methods are allowed.
  #v(4pt)
  #set text(size: 17pt)
  #table(
    columns: (auto, 1fr, 1fr),
    table.header[Scale][What it allows][At Kettle & Kulhad],
    [Nominal], [Names only: equal or not], [Café, item],
    [Ordinal], [Order, but no distances], [Spice level: mild, medium, hot],
    [Interval], [Differences, but no true zero], [Temperature in °C],
    [Ratio], [A true zero, so ratios mean something], [Bill in ₹, cups, minutes waited],
  )
  #v(6pt)
  #boxed[*Operational* measurement: the instrument shapes the answer. "My chai was worth the price", from _strongly disagree_ to _strongly agree_, is a Likert scale: treat it as ordinal.]
  #note[Grossmann & Rinderle-Ma (2015), §2.5.1.]
]

// ---- Segment 2: time and quality --------------------------------------------------------

#slide(title: [Time in the order process])[
  Every event in a business happens in time. *Linear temporal logic* extends L9's predicate logic with five operators:
  #v(6pt)
  #table(
    columns: (auto, auto, 1fr),
    table.header[Operator][Reads][In the app],
    [$X phi$], [next], [After _Pay_, the next state is _Confirmed_],
    [$G phi$], [always], [A bill's total is never negative],
    [$F phi$], [eventually], [Every order is, at some point, collected or refunded],
    [$phi thin U thin psi$], [until], [An order stays _Preparing_ until it is _Ready_],
    [$phi thin R thin psi$], [release], [An order is held until it is collected; if never, it is held for ever],
  )
  #note[Grossmann & Rinderle-Ma (2015), §2.5.2. Ideally, BI data sits in *temporal databases* that record when each fact held.]
]

#slide(title: [Why time is hard to measure])[
  #table(
    columns: (auto, 1fr),
    table.header[Problem][At Kettle & Kulhad],
    [Granularity], [Bills stamped only by date can't say which came first that day],
    [Indeterminacy], [When did a member decide to leave? We only see the last visit],
    [Absolute or relative], ["In July" against "within 30 days of joining"],
    [Point or interval], [A ten-minute power cut, inside an hourly sales figure],
    [Delays], [A newspaper ad on Monday shows in sales a week later],
  )
  #v(6pt)
  #boxed(accent: true)[*Valid time* is when a fact was true; *transaction time* is when it was entered. Paper bills keyed in next morning: a day apart.]
  #note[Grossmann & Rinderle-Ma (2015), §2.5.2 and §2.5.3.]
]

#slide(title: [Context changes what a number means])[
  #grid(
    columns: (1.2fr, 1fr),
    column-gutter: 18pt,
    align: horizon,
    fig-timeline,
    [
      #set text(size: 17pt)
      *Knowledge-based temporal abstraction* (KBTA) separates:
      - *events*: actions someone takes (the combo)
      - *parameters*: what is measured (cups)
      - *contexts*: intervals that change the reading (the monsoon)
      - *abstractions*: readings such as "low", aimed at a goal, much like a KPI
    ],
  )
  #note[Grossmann & Rinderle-Ma (2015), §2.5.2. The context comes from understanding the business and its data before modelling.]
]

#slide(title: [Data quality: fit for use])[
  #set text(size: 16pt)
  #table(
    columns: (auto, 1fr, 1fr),
    table.header[Dimension][Means][A threat at Kettle & Kulhad],
    [Relevance], [Useful for the question], [Judging walk-in customers by app ratings],
    [Accuracy], [Close to the true value], [A typing slip: ₹400 for two chais],
    [Completeness], [All the data needed, for the right population], [The app survey reaches app users only],
    [Timeliness], [Up to date when used], [Last year's competitor prices],
    [Consistency], [The same value wherever it is stored], [Two addresses for one member],
    [Coherence], [Can be combined reliably], [Cafés coded by name in the till, by number in the app],
    [Reliability], [Stored and retrieved safely and fast], [The till server down at lunch],
  )
  #note[Grossmann & Rinderle-Ma (2015), §2.5.3, after the ISO definition of quality: meeting stated or implied needs.]
]

#check-slide(
  title: [Which dimension?],
  [Member M-58213 lives in Andheri, says the loyalty system. The delivery app says Dadar. Which quality dimension is at stake first?],
  options: ([Accuracy], [Consistency], [Timeliness], [Relevance]),
  answer: 1,
  why: [*B.* One attribute, two databases, two values: that is consistency.

    Either value may also be inaccurate or out of date (*A*, *C*): she may have moved, or have two homes. Finding out which is the next step.],
)

#slide(title: [Improving and managing quality])[
  #grid(
    columns: (1fr, 1fr),
    column-gutter: 18pt,
    boxed[*Data cleaning:* detect and remove errors and inconsistencies.
      - Database methods: *record linkage*, matching one member across systems
      - Statistical methods: missing values and outliers (Module 4)
    ],
    boxed(accent: true)[*Managing quality:* a process for the whole life of the data.
      - Owners and *master data management*
      - KPIs for quality: the share of bills with no amount
      - *Metadata*: what the data means, how it was made and checked
    ],
  )
  #note[Grossmann & Rinderle-Ma (2015), §2.5.3.]
]

#activity-slide(title: [Audit the extract], mode: [Groups of four], time: [10 min])[
  Twelve bills from a July order extract are on the next slide. Find the six problems.
][
  Six problems, each with its quality dimension and what you'd do about it.
]

#materials-slide(title: [Audit the extract])[
  #whatsapp-text(read("../whatsapp/l13-audit-the-extract.txt"))
]

#myth-slide(
  [Data is cleaned once, before the analysis, and then it's clean.],
  [Errors enter wherever data is made: at the till, in the app, in every new source. Quality is managed for the whole life of the data, with owners, quality KPIs and metadata.],
)

// ---- Module 2 recap -----------------------------------------------------------

#slide(title: [Module 2 on one page])[
  #v(6pt)
  #align(center, fig-module-map)
  #note[Before showing it: ask the class for one link between any two lectures.]
]

#slide(title: [Exam practice], repeat: 2, self => {
  let (uncover, ..) = utils.methods(self)
  _tab([Exam-style · 10 marks], time: [5 min to outline])
  v(14pt, weak: true)
  [*Kettle & Kulhad wants a model of why members stop visiting. (a) Explain the three key topics of modelling for it. (b) Which model structures suit its domain knowledge, its order process and member behaviour? (c) Name four data quality dimensions, with a threat to each.*]
  v(8pt)
  uncover("2-", {
    set text(size: 16pt)
    table(
      columns: (1fr, auto),
      table.header[What earns the marks][Marks],
      [(a) Configuration, link to data and variability, each tied to churn], [3],
      [(b) Ontology or frames; BPMN; probability or regression, each justified], [3],
      [(c) Four dimensions, each with a real threat in members' data], [4],
    )
  })
})

#slide(title: [L13 in three lines])[
  + Most BI data is *secondary*; surveys and observational studies show associations, and only randomised experiments show causes. Know each variable's *scale*.
  + *Time* is hard: granularity, indeterminacy, delays, valid against transaction time. *Context* changes what a number means.
  + *Data quality* has dimensions, from relevance to reliability, and is managed for the whole life of the data.
  #pause
  #v(8pt)
  #boxed(accent: true)[*Before you go:* name one quality problem you'd expect in the order-ahead app's data, and the dimension it breaks.]
]

#reading-slide(
  ([Grossmann & Rinderle-Ma (2015)], [§2.5, pp. 74–82], [Data generation, the role of time, data quality]),
  ([Grossmann & Rinderle-Ma (2015)], [§2.6, pp. 82–83, and ch. 2], [Lessons of chapter 2; to revise all of Module 2]),
)
