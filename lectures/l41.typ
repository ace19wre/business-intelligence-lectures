// L41 · Course conclusion.
// Syllabus II (course conclusion: recap of modules, outcomes, applications,
// and summarization).
// Sources: the whole course; Vercellis (2009) §1.4 for the architecture and
// the cycle of a BI analysis.
// The course map, architecture and cycle are drawn with fletcher; Thane's
// lunch sales with lilaq.
// Timing and talking points: manual, L41.

#import "../deck.typ": *

// The course on one page: six modules and how each feeds the next.
#let fig-course = context {
  let c = fig-colors()
  set text(size: 13pt, fill: c.ink)
  let mod(n, body) = box(width: 160pt, align(center)[#text(font: body-font, weight: "medium", size: 16pt, fill: c.accent, bottom-edge: "descender", n) \ #body])
  let link(body) = text(size: 11pt, fill: c.soft, body)
  diagram(
    spacing: (40pt, 44pt),
    node-shape: rect,
    node-stroke: .8pt + c.line,
    node-inset: 7pt,
    edge-stroke: .9pt + c.soft,
    node((0, 0), mod[Module 1][DSS and BI: data to decisions], name: <m1>),
    node((1, 0), mod[Module 2][models: logic, graphs, probability], name: <m2>),
    node((2, 0), mod[Module 3][reports, OLAP, scheduling], name: <m3>),
    node((0, 1), mod[Module 4][preparing and exploring data], name: <m4>),
    node((1, 1), mod[Module 5][classify, cluster, find rules], name: <m5>),
    node((2, 1), mod[Module 6][tools and applications], name: <m6>),
    edge(<m1>, <m2>, "-|>", link[how]),
    edge(<m2>, <m3>, "-|>", link[show]),
    edge(<m3>, (2, 0.5), (0, 0.5), <m4>, "-|>", link[deeper], label-pos: 0.5, label-side: left),
    edge(<m4>, <m5>, "-|>", link[learn]),
    edge(<m5>, <m6>, "-|>", link[use]),
  )
}

// L2's architecture (Vercellis Figure 1.2, extended to decisions), with the
// module that taught each part underneath.
#let fig-architecture = context {
  let c = fig-colors()
  set text(size: 14pt, fill: c.ink)
  let n(body) = box(width: 92pt, align(center, body))
  let tag(body) = text(size: 12pt, fill: c.soft, body)
  diagram(
    spacing: (16pt, 12pt),
    node-shape: rect,
    node-stroke: .8pt + c.line,
    node-inset: 8pt,
    edge-stroke: 1pt + c.soft,
    node((0, 0), n[Sources \ tills, app, ERP], name: <s>),
    node((1, 0), n[ETL and preparation], name: <e>),
    node((2, 0), n[Warehouse and marts], name: <w>),
    node((3, 0), n[Reports and OLAP], name: <r>),
    node((4, 0), n[Models], name: <m>),
    node((5, 0), n[*Decisions*], stroke: 1.5pt + c.accent, name: <d>),
    edge(<s>, <e>, "-|>"),
    edge(<e>, <w>, "-|>"),
    edge(<w>, <r>, "-|>"),
    edge(<r>, <m>, "-|>"),
    edge(<m>, <d>, "-|>"),
    node((0, 1), n[#tag[L37 (ERP)]], stroke: none),
    node((1, 1), n[#tag[L2, Module 4]], stroke: none),
    node((2, 1), n[#tag[L2, L14]], stroke: none),
    node((3, 1), n[#tag[Module 3]], stroke: none),
    node((4, 1), n[#tag[Modules 2, 5]], stroke: none),
    node((5, 1), n[#tag[Modules 1, 6]], stroke: none),
  )
}

// Thane's weekly lunch sales, February and March: down 31% from the week of
// 4 March, when the mall food court opened.
#let fig-thane = context {
  let c = fig-colors()
  set text(size: 13pt, fill: c.ink)
  show: lq.set-diagram(fill: none, xaxis: (mirror: false), yaxis: (mirror: false))
  show lq.selector(lq.spine): set line(stroke: c.soft)
  let weeks = range(1, 9)
  let sales = (182, 178, 185, 180, 125, 124, 126, 125)
  lq.diagram(
    width: 7.4cm,
    height: 4.6cm,
    xlim: (0.5, 8.5),
    ylim: (0, 200),
    xlabel: [Week (from 4 Feb)],
    ylabel: [Lunch sales (₹ thousand)],
    xaxis: (ticks: (1, 2, 3, 4, 5, 6, 7, 8), subticks: none),
    yaxis: (ticks: (0, 50, 100, 150, 200), subticks: none),
    lq.bar(weeks.slice(0, 4), sales.slice(0, 4), fill: c.soft, width: 0.6),
    lq.bar(weeks.slice(4), sales.slice(4), fill: c.accent, width: 0.6),
  )
}

// Vercellis's Figure 1.5: the cycle of a BI analysis.
#let fig-cycle = context {
  let c = fig-colors()
  set text(size: 15pt, fill: c.ink)
  let n(body) = box(width: 110pt, align(center, body))
  diagram(
    spacing: (60pt, 40pt),
    node-shape: rect,
    node-stroke: .8pt + c.line,
    node-inset: 9pt,
    edge-stroke: 1pt + c.soft,
    node((0, 0), n[Analysis], name: <a>),
    node((1, 0), n[Insight], name: <i>),
    node((1, 1), n[*Decision*], stroke: 1.5pt + c.accent, name: <d>),
    node((0, 1), n[Evaluation], name: <e>),
    edge(<a>, <i>, "-|>"),
    edge(<i>, <d>, "-|>"),
    edge(<d>, <e>, "-|>"),
    edge(<e>, <a>, "-|>"),
  )
}

= Course conclusion <sec:conclusion>

#warm-up-slide(
  title: [One question from each module],
  time: [5 min],
  ([BI turns data into...?], [information, then knowledge, then decisions (L1)]),
  ([A Bayesian network's arcs are...?], [dependencies that experts allow (L30)]),
  ([A crosstab shows...?], [a measure across two dimensions (L15)]),
  ([Before min-max scaling, deal with...?], [outliers (L22)]),
)

#case-slide(
  title: [Back to Thane],
  facts: (([1], [question in L1: why did Thane fall 12%?]), ([40], [lectures since]), ([6], [modules of answers])),
)[
  In L1 the founder asked why Thane's sales fell 12% in March, and nobody could answer by Friday. Since then Kettle & Kulhad has built a warehouse, reports, a prepared member table, a churn model and a festival plan. *Predict: how would the analytics team answer the founder today?*
]

#objectives-slide(
  outcome: [CO1–CO6],
  [Connect the six modules into one story from data to decision],
  [Match each course outcome to the lectures that built it],
  [Answer an exam question that draws on several modules],
)

// ---- Segment 1: the course as one system ------------------------------------------------

#slide(title: [The course on one page])[
  #v(6pt)
  #align(center, fig-course)
  #note[Before showing it: ask the class for one thing each module added to Kettle & Kulhad.]
]

#slide(title: [Where each module sits])[
  #v(4pt)
  #align(center, fig-architecture)
  #v(10pt)
  #set text(size: 17pt)
  Data flows left to right; every module built one part of the same system. Module 6's tools (L35–L36) run along the whole row.
  #v(4pt)
  #boxed(accent: true)[Without the decision at the right end, the rest is an expensive archive.]
  #note[Vercellis (2009), §1.4, pp. 9–11, Figure 1.2: sources, ETL, warehouse and marts, then the methods that serve decision makers (L2).]
]

#slide(title: [Course outcomes])[
  #set text(size: 16pt)
  #table(
    columns: (auto, 1fr, auto),
    table.header[Outcome][You can now][Built in],
    [CO1], [Execute the fundamentals of decision support systems and BI], [Module 1],
    [CO2], [Design and apply BI modelling concepts], [Module 2],
    [CO3], [Perform data provisioning, reporting and visualization to create BI dashboards], [Module 3],
    [CO4], [Apply preprocessing, transformation and analytical techniques to prepare business data], [Module 4],
    [CO5], [Implement machine learning algorithms and predictive models for business decisions], [Module 5; tools in L35–L36],
    [CO6], [Analyze the role of BI applications in management, inventory, production, logistics, finance, marketing and enterprise operations], [L37–L40],
  )
  #note[The syllabus's six course outcomes, without the sports phrases. Its module table maps Module 6 to CO5; CO6 describes L37–L40, marked CO5 · CO6.]
]

// ---- Segment 2: one question, every module -------------------------------------------------

#worked-slide(
  title: [The Thane question, answered],
  intro: [L1's question, through every module.],
  aside: fig-thane,
  [*Report* (Module 3): lunch sales fell from ₹181,000 to ₹125,000 a week from 4 March: *31%*.],
  [*Explore* (Module 4): members within 1 km fell most; box plots by distance show it.],
  [*Model* (Module 5): the churn model flags 600 Thane members; clustering puts them in one segment, lunch regulars.],
  [*Act* (Modules 1 and 6): a ₹149 thali for that segment, tracked on the dashboard for four weeks.],
)

#check-slide(
  title: [Which module?],
  [The analysts find that 18% of members have no age recorded. Which module's methods deal with it?],
  options: (
    [Module 3: put it in a report],
    [Module 4: choose a treatment for missing values],
    [Module 5: cluster the members without age],
    [Module 6: buy a better tool],
  ),
  answer: 1,
  why: [*B.* L21: eliminate, inspect, identify or substitute, after looking at who is missing.

    *A* only shows the gap. *C* skips the preparation. *D*: no tool fixes missing data by itself.],
)

#activity-slide(title: [Trace one decision], mode: [Groups of four], time: [10 min])[
  Three Kettle & Kulhad decisions are on the next slide. Trace one through all six modules.
][
  For your decision: what each module contributes, in one line each.
]

#materials-slide(title: [Trace one decision])[
  #whatsapp-text(read("../whatsapp/l41-trace-one-decision.txt"))
]

#slide(title: [The cycle, not a line])[
  #grid(
    columns: (auto, 1fr),
    column-gutter: 30pt,
    align: horizon,
    fig-cycle,
    [
      #set text(size: 17pt)
      *Analysis:* spell out the problem; explore cubes and reports.
      #v(6pt)
      *Insight:* understand why: Thane's lunch regulars went to the food court.
      #v(6pt)
      *Decision:* act on it: the ₹149 thali.
      #v(6pt)
      *Evaluation:* did lunch sales recover? The answer starts the next analysis.
    ],
  )
  #note[Vercellis (2009), §1.4.1, pp. 11–13, Figure 1.5: the cycle of a business intelligence analysis.]
]

#check-slide(
  title: [Which method?],
  [For Diwali, the founder asks which items customers buy together, to price festival combos. Which method fits?],
  options: (
    [Classification],
    [K-means clustering],
    [Association rules],
    [Logistic regression],
  ),
  answer: 2,
  why: [*C.* "Bought together" is a rule between items in the same bill: support, confidence and lift (L33), found with Apriori (L34).

    *A* and *D* need a target to predict. *B* groups members or bills, not items into rules.],
)

// ---- Segment 3: exam practice and close -----------------------------------------------------

#slide(title: [Exam practice], repeat: 2, self => {
  let (uncover, ..) = utils.methods(self)
  _tab([Exam-style · 10 marks], time: [5 min to outline])
  v(14pt, weak: true)
  [*Kettle & Kulhad wants to cut wastage at its central kitchen. (a) Describe a BI architecture that would support this. (b) Which data preparation steps would you apply to the sales history? (c) Which analytical method would you use to plan production, and how would you judge it?*]
  v(8pt)
  uncover("2-", {
    set text(size: 16pt)
    table(
      columns: (1fr, auto),
      table.header[What earns the marks][Marks],
      [(a) Sources (tills, ERP, weather), ETL, warehouse, reports and dashboards, users (Module 1, L37)], [3],
      [(b) Missing values and outliers, standardization, feature extraction such as day of week and festivals (Module 4)], [3],
      [(c) Forecasting plus a production plan within capacity (L8, L39); judged on a held-out period and by wastage against stock-outs (L29)], [4],
    )
  })
})

#slide(title: [Writing a 10-mark answer])[
  #set text(size: 17pt)
  #table(
    columns: (auto, 1fr),
    table.header[Part][What it looks like],
    [*Define*], [One or two exact sentences: the term as the books use it],
    [*Draw*], [A labelled diagram: the architecture, a dendrogram, a confusion matrix],
    [*Work*], [Numbers with every step shown: support and lift, K-means rounds, a threshold],
    [*Apply*], [One business example, worked through: Kettle & Kulhad is yours to use],
    [*Compare*], [A table when the question says "differentiate" or "compare"],
  )
  #note[Ten clear points with a diagram beat three pages of prose. Each part ties to a lecture's "in three lines" slide.]
]

#myth-slide(
  [BI is a software product: buy the dashboards and the decisions follow.],
  [BI is a way of deciding: a question, prepared data, the right model, an action and a check. Tools help at each step, but people ask the question and act on the answer.],
)

#slide(title: [The course in three lines])[
  + BI turns data into decisions: sources, warehouse, reports, models, people (Modules 1–3).
  + Good decisions need prepared data and the right model: describe, predict, prescribe (Modules 4–5).
  + Tools and applications differ by industry, but the method is the same: question, data, model, action, check (Module 6).
  #pause
  #v(8pt)
  #boxed(accent: true)[*Before you go:* which lecture changed how you think about data, and why?]
]

#reading-slide(
  ([Vercellis (2009)], [ch. 1–2, 6–7, 10–14], [Modules 1, 4, 5 and 6]),
  ([Grossmann & Rinderle-Ma (2015)], [ch. 2], [Module 2]),
  ([Sharda, Delen & Turban (2014)], [ch. 1, 3–5], [Modules 3 and 6]),
)
