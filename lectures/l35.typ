// L35 · Tools for business intelligence.
// Syllabus 6.1 (tools for business intelligence, role of analytical tools in BI).
// Sources: Sharda, Delen & Turban (2014) §1.7–1.8, §5.6; Vercellis (2009) §1.4.
// The architecture and the three kinds of analytics are drawn with fletcher;
// the poll chart with lilaq.
// Timing and talking points: manual, L35.

#import "../deck.typ": *

// Sharda's four components of a BI system (§1.7, Figure 1.4), with the tools
// Kettle & Kulhad has or could use in each. Analytics, today's subject, is red.
#let fig-components = context {
  let c = fig-colors()
  set text(size: 14pt, fill: c.ink)
  let n(head, body) = box(width: 150pt, align(center)[#text(weight: "bold", head) \ #text(size: 12.5pt, fill: c.soft, body)])
  diagram(
    spacing: (26pt, 18pt),
    node-shape: rect,
    node-stroke: .8pt + c.line,
    node-inset: 8pt,
    edge-stroke: 1pt + c.soft,
    node((0, 0), n[Data warehouse][with its sources and ETL: \ SQL Server, Pentaho], name: <dw>),
    node((1, 0), n[Business analytics][query, OLAP, mining: \ Cognos, KNIME, R], stroke: 1.5pt + c.accent, name: <ba>),
    node((1, 1), n[Performance management][targets and variance: \ budgets in Cognos], name: <bpm>),
    node((0, 1), n[User interface][dashboards, portals: \ the founder's dashboard], name: <ui>),
    edge(<dw>, <ba>, "-|>"),
    edge(<ba>, <bpm>, "-|>"),
    edge(<bpm>, <ui>, "-|>"),
    edge(<dw>, <ui>, "-|>", stroke: (paint: c.soft, dash: "dashed")),
  )
}

// The three kinds of analytics as a staircase: each step needs the one below.
#let fig-ladder = context {
  let c = fig-colors()
  set text(size: 14pt, fill: c.ink)
  let n(head, body) = box(width: 132pt, align(center)[#text(weight: "bold", head) \ #text(size: 12.5pt, fill: c.soft, body)])
  diagram(
    spacing: (10pt, 10pt),
    node-shape: rect,
    node-stroke: .8pt + c.line,
    node-inset: 8pt,
    edge-stroke: 1pt + c.soft,
    node((0, 2), n[Descriptive][What happened? \ Reports, OLAP]),
    node((1, 1), n[Predictive][What will happen? \ Data mining], stroke: 1.5pt + c.accent),
    node((2, 0), n[Prescriptive][What should we do? \ Optimization], stroke: 1.5pt + c.accent),
    edge((0, 2), (1, 1), "-|>"),
    edge((1, 1), (2, 0), "-|>"),
  )
}

// KDnuggets' May 2012 poll (Sharda, Figure 5.13): tools used for a real project
// in the past year, the top eight of 38. Free or open-source tools in red (Rapid-I's
// RapidAnalytics server had a free community edition), commercial in grey.
#let fig-poll = context {
  let c = fig-colors()
  set text(size: 13pt, fill: c.ink)
  show: lq.set-diagram(fill: none, xaxis: (mirror: false), yaxis: (mirror: false))
  show lq.selector(lq.spine): set line(stroke: c.soft)
  let heads = ([R], [Excel], [RapidMiner], [KNIME], [Weka], [Statistica], [SAS], [RapidAnalytics])
  let vals = (245, 238, 213, 174, 118, 112, 101, 83)
  let free = (true, false, true, true, true, false, false, true)
  let ys = range(vals.len()).map(i => vals.len() - 1 - i)
  let pick(f) = range(vals.len()).filter(i => free.at(i) == f)
  lq.diagram(
    width: 9.5cm,
    height: 6.2cm,
    xlabel: [Voters who used it],
    xlim: (0, 270),
    xaxis: (ticks: (0, 100, 200), subticks: none),
    yaxis: (ticks: ys.zip(heads), subticks: none),
    lq.hbar(pick(false).map(i => vals.at(i)), pick(false).map(i => ys.at(i)), fill: c.soft),
    lq.hbar(pick(true).map(i => vals.at(i)), pick(true).map(i => ys.at(i)), fill: c.accent),
  )
}

// The worked example's scores: 1 (poor) to 5 (good) on each criterion,
// times the criterion's weight. Cognos is out before scoring: no mining methods.
#let fig-score = context {
  let c = fig-colors()
  set text(size: 17pt)
  let hot(body) = text(fill: c.accent, weight: "bold", body)
  let out(body) = text(fill: c.soft, body)
  table(
    columns: (auto, auto, auto, auto, auto),
    align: (left, center, center, center, center),
    inset: (x: 5pt, y: 5pt),
    table.header[][Wt][Cognos][SPSS][KNIME],
    [Tasks], [must], out[no], [yes], [yes],
    [Data], [2], out[–], [5], [4],
    [Interface], [2], out[–], [4], [4],
    [People], [2], out[–], [3], [3],
    [Cost], [3], out[–], [1], [5],
    [*Total*], [], out[out], [*27*], hot[37],
  )
}

= Tools for business intelligence <sec:tools>

#warm-up-slide(
  title: [What do you remember from L2 to L34?],
  time: [4 min],
  ([The layers of a BI architecture are...?], [sources, ETL, warehouse and marts, methods, users (L2)]),
  ([Cognos builds...?], [reports: lists, crosstabs, charts (Module 3)]),
  ([A churn model is a...?], [classification model (L28)]),
  ([Apriori finds...?], [frequent itemsets, then strong rules (L34)]),
)

#case-slide(
  title: [Which software?],
  facts: (([2], [analysts]), ([3], [models to build: churn, segments, combos]), ([₹0], [licence budget this year])),
)[
  Kettle & Kulhad already runs Cognos for its Monday reports. Now the analysts must build Module 5's three models, and the founder won't pay for new licences this year. *Predict: can the reporting tool do it, and if not, what can?*
]

#objectives-slide(
  outcome: [CO5],
  [Place BI tools in the components and layers of a BI system],
  [Explain the role of analytical tools: descriptive, predictive, prescriptive],
  [Compare commercial and free tools, and choose one for a job with stated criteria],
)

// ---- Segment 1: tools and their place ------------------------------------------------

#slide(title: [Four components of a BI system])[
  #grid(
    columns: (auto, 1fr),
    column-gutter: 24pt,
    align: horizon,
    fig-components,
    [
      #set text(size: 17pt)
      BI is an umbrella: architectures, tools, databases, analytical tools, applications and methods.
      #v(6pt)
      Each component has its own tools. Few products cover all four well.
      #v(6pt)
      #boxed(accent: true)[Cognos covers reporting and OLAP; today's question is the red box's mining tools.]
    ],
  )
  #note[Sharda, Delen & Turban (2014), §1.7, Figure 1.4: data warehouse, business analytics, business performance management, user interface.]
]

#slide(title: [Tools across the architecture])[
  #set text(size: 17pt)
  #table(
    columns: (auto, 1fr, 1fr),
    table.header[Layer (L2)][Job][Examples],
    [Sources, ETL], [Extract, clean, load (L2, Module 4)], [Informatica, SQL Server Integration Services, Pentaho],
    [Warehouse, marts], [Store integrated history], [Teradata, Oracle, SQL Server],
    [Reporting, OLAP], [Reports, cubes, dashboards (Module 3)], [*Cognos*, Tableau, Power BI],
    [Analytics, mining], [Models that learn and predict (Module 5)], [SPSS Modeler, SAS Enterprise Miner; free: *R, KNIME, Weka, RapidMiner*],
  )
  #note[Sharda, Delen & Turban (2014), §5.6: BI suites have some data mining built in, but focus on multidimensional modelling and visualization. Vercellis (2009), §1.4: the same layers as L2's pyramid.]
]

#slide(title: [The role of analytical tools])[
  #grid(
    columns: (auto, 1fr),
    column-gutter: 24pt,
    align: horizon,
    fig-ladder,
    [
      #set text(size: 17pt)
      *Descriptive:* the Monday report; Thane's dip (L1, Module 3).
      #v(4pt)
      *Predictive:* who will leave; tomorrow's pav (L8, Module 5).
      #v(4pt)
      *Prescriptive:* the best chai price; tonight's production plan (L12, L39).
      #v(6pt)
      #boxed(accent: true)[Reporting tools answer the first step. Analytical tools carry BI up the other two.]
    ],
  )
  #note[Sharda, Delen & Turban (2014), §1.8, Figure 1.5: INFORMS's three levels of analytics.]
]

#check-slide(
  title: [Which tool for which job?],
  [The operations head needs the Monday report; the analyst needs the churn model. Which pairing fits?],
  options: (
    [Cognos for both],
    [Cognos for the report; a data mining tool for the churn model],
    [A data mining tool for both],
    [A spreadsheet for both],
  ),
  answer: 1,
  why: [*B.* Each tool does its component's job: reporting for the report, mining for the model.

    *A*: Cognos reports and analyses cubes, but has few learning methods. *C* can work, but loses scheduling and bursting (L19). *D* breaks at 2.1 lakh rows and 40 attributes.],
)

// ---- Segment 2: choosing ------------------------------------------------------------

#slide(title: [Commercial or free?])[
  #set text(size: 17pt)
  #table(
    columns: (auto, 1fr, 1fr),
    table.header[][Commercial][Free or open source],
    [Examples], [SPSS Modeler, SAS Enterprise Miner, Statistica], [R, KNIME, Weka, RapidMiner],
    [Cost], [Licences, often per user], [None, or free for non-commercial use],
    [Large data], [Built for it], [Can be slow, or run out of memory],
    [Support], [Vendor support and training], [Communities, forums, documentation],
  )
  #v(6pt)
  The main difference, says Sharda, is *computational efficiency* on large data, not the methods.
  #note[Sharda, Delen & Turban (2014), §5.6. The big statistics firms (SPSS, SAS, StatSoft) make the most popular commercial tools.]
]

#slide(title: [What analysts used in 2012])[
  #grid(
    columns: (auto, 1fr),
    column-gutter: 24pt,
    align: horizon,
    fig-poll,
    [
      #set text(size: 17pt)
      A poll of analysts: "Which tools did you use for a real project in the past year?"
      #v(6pt)
      For the first time, users of free tools outnumbered users of commercial ones. 41% used both.
      #v(6pt)
      #context text(fill: fig-colors().accent)[*Red:*] free tools. Grey: commercial.
    ],
  )
  #note[Sharda, Delen & Turban (2014), §5.6, Figure 5.13: KDnuggets' May 2012 software poll, top eight of 38 tools. SPSS Modeler, in the worked example, came eleventh with 54.]
]

#slide(title: [Choosing a tool])[
  #set text(size: 17pt)
  - *Tasks:* does it have the methods needed (classification, clustering, rules)?
  - *Data:* how many rows and attributes; can it read the warehouse directly?
  - *Interface:* visual workflows, or code?
  - *People:* who will use it, and what can they already do?
  - *Cost and support:* licences, training, help when it breaks.
  #v(6pt)
  #boxed(accent: true)[Treat a missing method as a must-have: rule the tool out first, then weigh the rest.]
  #note[Sharda, Delen & Turban (2014), §5.6, review question 5 asks for "your top five selection criteria".]
]

#worked-slide(
  title: [Choosing the churn tool],
  intro: [Three candidates for Module 5's models; weights reflect the ₹0 budget.],
  aside: fig-score,
  [*Must-haves first:* Cognos has no clustering or rule mining: *out*.],
  [*Weigh the rest:* cost counts 3, the others 2. Score each tool 1 to 5.],
  [*SPSS Modeler:* 10 + 8 + 6 + 3 = *27*. *KNIME:* 8 + 8 + 6 + 15 = *37*.],
  [*KNIME*, tested on a 10% sample (L23) before the full 2.1 lakh rows.],
)

#check-slide(
  title: [Which kind of analytics?],
  [An alert emails the Dadar manager when the café's cup stock falls below 200. Which kind of analytics is that?],
  options: (
    [Descriptive],
    [Predictive],
    [Prescriptive],
    [Not analytics at all],
  ),
  answer: 0,
  why: [*A.* It reports what is happening now; Sharda counts alerts among reporting's levels.

    *B*: nothing is forecast. *C*: it recommends no order quantity; an optimized reorder plan would (L38). *D*: alerts are the first steps on the ladder.],
)

#activity-slide(title: [Match the tool], mode: [Pairs], time: [8 min])[
  Six jobs at Kettle & Kulhad are on the next slide. Match each to a layer, a kind of analytics and a tool.
][
  A layer, a kind of analytics and a tool for each job, with one reason.
]

#materials-slide(title: [Match the tool])[
  #whatsapp-text(read("../whatsapp/l35-match-the-tool.txt"))
]

#myth-slide(
  [Buying a BI tool gives a company BI.],
  [Tools need clean data (Module 4), clear questions (L1) and people who can use them (L2). A licence buys none of these.],
)

// ---- Close -------------------------------------------------------------------

#slide(title: [L35 in three lines])[
  + BI tools sit in components and layers: ETL, warehouse, reporting and OLAP, analytics and mining, the user interface.
  + *Analytical tools* move BI from describing what happened to *predicting* and *prescribing*.
  + Choose by tasks first, then data size, interface, people and cost; free tools (R, RapidMiner, KNIME, Weka) are widely used.
  #pause
  #v(8pt)
  #boxed(accent: true)[*Before you go:* which Kettle & Kulhad question is still only descriptive, and how could it become predictive?]
]

#reading-slide(
  ([Sharda, Delen & Turban (2014)], [§5.6, pp. 258–264], [Data mining software tools; the 2012 poll]),
  ([Sharda, Delen & Turban (2014)], [§1.7–1.8, pp. 44–57], [A framework for BI; business analytics: descriptive, predictive, prescriptive]),
)
