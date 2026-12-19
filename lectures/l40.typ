// L40 · BI in finance, banking, telecommunications and salesforce management.
// Syllabus 6.3 (BI applications in finance, banking, telecommunications,
// salesforce management).
// Sources: Sharda, Delen & Turban (2014) §5.3; Vercellis (2009) §13.2–13.3.
// The threshold and response curves are drawn with lilaq; the retention
// project and the salesforce decisions with fletcher.
// Timing and talking points: manual, L40.

#import "../deck.typ": *

// Expected profit of one ₹50 lakh loan against the model's default chance p:
// ₹6 lakh interest if repaid, ₹30 lakh lost on a default. Break-even at 1/6.
#let fig-threshold = context {
  let c = fig-colors()
  set text(size: 13pt, fill: c.ink)
  show: lq.set-diagram(fill: none, xaxis: (mirror: false), yaxis: (mirror: false))
  show lq.selector(lq.spine): set line(stroke: c.soft)
  lq.diagram(
    width: 7.6cm,
    height: 4.8cm,
    xlim: (0, 0.5),
    ylim: (-13, 7),
    xlabel: [Chance of default $p$],
    ylabel: [Expected profit (₹ lakh)],
    xaxis: (ticks: (0, 0.1, 0.2, 0.3, 0.4, 0.5), subticks: none),
    yaxis: (ticks: (-12, -6, 0, 6), subticks: none),
    lq.plot((0, 0.5), (0, 0), mark: none, stroke: (paint: c.soft, thickness: 1pt, dash: "dashed")),
    lq.plot((0, 0.5), (6, -12), mark: none, stroke: 2pt + c.ink),
    lq.scatter((0.05, 0.25), (4.2, -3), color: c.ink, size: (90, 90)),
    lq.place(0.07, 5.6, align: left, text(size: 12pt)[$p = 0.05$]),
    lq.place(0.28, -1.6, align: left, text(size: 12pt)[$p = 0.25$]),
    lq.scatter((1 / 6,), (0,), color: c.accent, size: (130,)),
  )
}

// Vercellis's telecom retention project (§13.3.1), step by step.
#let fig-retention = context {
  let c = fig-colors()
  set text(size: 13pt, fill: c.ink)
  let n(body) = box(width: 200pt, align(center, body))
  diagram(
    spacing: (34pt, 13pt),
    node-shape: rect,
    node-stroke: .8pt + c.line,
    node-inset: 6pt,
    edge-stroke: 1pt + c.soft,
    node((0, 0), n[Data mart: about 100 variables], name: <a>),
    node((0, 1), n[Explore, clean, derive: about 150], name: <b>),
    node((0, 2), n[Define "churning" for prepaid], name: <c>),
    node((0, 3), n[One model per macro-segment], name: <d>),
    node((0, 4), n[*Score → retention offers*], stroke: 1.5pt + c.accent, name: <e>),
    edge(<a>, <b>, "-|>"),
    edge(<b>, <c>, "-|>"),
    edge(<c>, <d>, "-|>"),
    edge(<d>, <e>, "-|>"),
  )
}

// Vercellis's Figure 13.15: the three groups of salesforce decisions.
#let fig-sales = context {
  let c = fig-colors()
  set text(size: 14pt, fill: c.ink)
  let n(head, body) = box(width: 175pt, align(center)[*#head* \ #text(size: 12.5pt, fill: c.soft, body)])
  diagram(
    spacing: (26pt, 30pt),
    node-shape: rect,
    node-stroke: .8pt + c.line,
    node-inset: 9pt,
    edge-stroke: 1pt + c.soft,
    node((0, 0), n[Design][structure, size, territories], name: <d>),
    node((1, 0), n[Planning][calls to customers and segments], stroke: 1.5pt + c.accent, name: <p>),
    node((2, 0), n[Assessment][criteria, rewards, motivation], name: <a>),
    edge(<d>, <p>, "<|-|>"),
    edge(<p>, <a>, "<|-|>"),
  )
}

// Vercellis's response function (13.1), r(x) = r0 + (r_inf - r0) x^s / (g + x^s):
// concave with s = 1, g = 2; sigmoidal with s = 3, g = 27. r0 = 2, r_inf = 12.
#let fig-response = context {
  let c = fig-colors()
  set text(size: 13pt, fill: c.ink)
  show: lq.set-diagram(fill: none, xaxis: (mirror: false), yaxis: (mirror: false))
  show lq.selector(lq.spine): set line(stroke: c.soft)
  let xs = range(121).map(i => i / 10)
  let r(x, s, g) = 2 + 10 * calc.pow(x, s) / (g + calc.pow(x, s))
  lq.diagram(
    width: 7.6cm,
    height: 4.8cm,
    xlim: (0, 12),
    ylim: (0, 13),
    xlabel: [Calls a month],
    ylabel: [Sales],
    xaxis: (ticks: (0, 4, 8, 12), subticks: none),
    yaxis: (ticks: none),
    lq.plot((0, 12), (12, 12), mark: none, stroke: (paint: c.soft, thickness: 1pt, dash: "dashed")),
    lq.plot(xs, xs.map(x => r(x, 3, 27)), mark: none, stroke: (paint: c.soft, thickness: 2pt, dash: "dotted")),
    lq.place(3.1, 4.4, align: left, text(fill: c.soft, size: 12pt)[sigmoidal]),
    lq.plot(xs, xs.map(x => r(x, 1, 2)), mark: none, stroke: 2pt + c.accent),
    lq.place(1.4, 10.6, text(fill: c.accent, size: 12pt)[concave]),
  )
}

// Extra corporate contracts from each sales call, by territory: each call adds
// less than the one before.
#let fig-calls = context {
  let c = fig-colors()
  set text(size: 16pt)
  let hot(body) = text(fill: c.accent, weight: "bold", body)
  table(
    columns: (auto, 1fr, 1fr, 1fr, 1fr),
    align: (left, right, right, right, right),
    table.header[Territory][1st call][2nd][3rd][4th],
    [BKC], hot[5], hot[3], [2], [1],
    [Andheri East], hot[4], hot[3], [2], [1],
  )
}

= BI in finance, banking, telecom and sales <sec:finance-sales>

#warm-up-slide(
  title: [What do you remember from L16 to L39?],
  time: [4 min],
  ([A missed leaver is a...?], [false negative (L29)]),
  ([ΔBU in the P&L shows...?], [actual minus budget (L16)]),
  ([Outliers on a box plot lie...?], [beyond the outer edges (L25)]),
  ([Stock lets a kitchen...?], [make ahead of a peak it can't make on the day (L39)]),
)

#case-slide(
  title: [A loan, a phone company and a sales team],
  facts: (([10], [new cafés planned]), ([1], [bank loan to win]), ([6], [people selling office chai contracts])),
)[
  Kettle & Kulhad applies for a loan for ten new cafés. Its mobile operator wants to sell it bulk SMS. Its six-person sales team signs up offices for daily chai. Each of the three runs on BI. *Predict: what would the bank's model look at before saying yes?*
]

#objectives-slide(
  outcome: [CO5 · CO6],
  [Describe BI in finance and banking, and set a credit threshold from the cost of each mistake],
  [Describe BI in telecommunications: churn models and usage segments],
  [Explain salesforce decisions, and allocate calls using response functions],
)

// ---- Segment 1: finance and banking -------------------------------------------------

#slide(title: [BI in finance and banking])[
  #set text(size: 17pt)
  #table(
    columns: (auto, 1fr, 1fr),
    table.header[Use][Question][Method],
    [*Credit scoring*], [Will this borrower repay?], [Classification (L28–L30)],
    [*Fraud*], [Is this card payment unusual?], [Outliers (L21, L25), classification],
    [*Cross-selling*], [Which customers want a credit card next?], [Rules, classification],
    [*Cash forecasting*], [How much cash will each ATM or branch need?], [Forecasting (L8)],
    [*Finance at any firm*], [Are we on budget?], [Reports and variance (L16), dashboards],
  )
  #note[Sharda, Delen & Turban (2014), §5.3, p. 231: banking's four uses; brokerage and insurance, p. 232. The last row is Module 3's.]
]

#check-slide(
  title: [Which mistake costs more?],
  [A bank's model predicts "will default" or "will repay". Which mistake usually costs the bank more?],
  options: (
    [Lending to someone who then defaults],
    [Refusing someone who would have repaid],
    [They always cost the same],
    [Neither: accuracy is what matters],
  ),
  answer: 0,
  why: [*A.* A default loses much of the money lent; a refusal loses only the interest that would have been earned.

    *B* is a real cost, but smaller. *C* and *D* ignore L29: errors carry different costs.],
)

#worked-slide(
  title: [Where to set the threshold],
  intro: [A ₹50 lakh loan earns ₹6 lakh if repaid; a default loses ₹30 lakh after recovery.],
  aside: fig-threshold,
  [*Expected profit* $= 6 times (1 - p) - 30 times p = 6 - 36 p$ lakh.],
  [It is zero at $p = 6 \/ 36 approx$ *0.17*: lend only below a 17% chance of default.],
  [*Kettle & Kulhad,* $p = 0.05$: 5.7 − 1.5 = *+₹4.2 lakh*: lend.],
  [*A second applicant,* $p = 0.25$: 4.5 − 7.5 = *−₹3 lakh*: refuse, though repaying is three times likelier.],
)

// ---- Segment 2: telecommunications ----------------------------------------------------

#slide(title: [BI in telecommunications])[
  #grid(
    columns: (auto, 1fr),
    column-gutter: 26pt,
    align: horizon,
    fig-retention,
    [
      #set text(size: 17pt)
      *Churn* is telecom's first data mining problem: a prepaid SIM costs little to change.
      #v(6pt)
      Every step is this course: explore and clean (Module 4), classify and segment (Module 5).
      #v(6pt)
      Also: usage segments for plans, faults, data packs.
      #v(6pt)
      #boxed(accent: true)[Kettle & Kulhad's churn model is the same problem, with chai for SIM cards.]
    ],
  )
  #note[Vercellis (2009), §13.3.1, pp. 352–354: retention in telecommunications. With no notice of leaving, churn is defined from falling outgoing and incoming calls.]
]

// ---- Segment 3: salesforce management -------------------------------------------------

#slide(title: [Salesforce management])[
  #align(center, fig-sales)
  #v(10pt)
  #set text(size: 17pt)
  - *Design:* how the team is organized, how many people, which territory is whose: balanced so no one gets all the potential.
  - *Planning:* how many calls go to which customers and segments. Optimization models help most here.
  - *Assessment:* judge each person fairly, net of an easy or hard territory.
  #note[Vercellis (2009), §13.2.1, pp. 339–342 and his Figure 13.15. Contacts, orders and agendas are operational: salesforce automation (SFA) software.]
]

#slide(title: [Response functions])[
  #grid(
    columns: (auto, 1fr),
    column-gutter: 24pt,
    align: horizon,
    fig-response,
    [
      #set text(size: 17pt)
      A *response function* says how sales grow with effort, such as calls a month.
      #v(6pt)
      *Concave:* each extra call adds less: diminishing returns. Even zero calls leave some sales, from past effort.
      #v(6pt)
      *Sigmoidal:* slow at first, fast in the middle, then flat.
      #v(6pt)
      Estimated by regression on past calls and sales (L12), plus the agents' own estimates.
    ],
  )
  #note[Vercellis (2009), §13.2.3, pp. 343–346, Figures 13.17–13.18. His formula (13.1) gives both shapes; the dashed line is the most sales any effort can bring.]
]

#worked-slide(
  title: [Four calls, two territories],
  aside: fig-calls,
  [Each cell: extra contracts from that call. Each call adds less: *diminishing returns*.],
  [Give each call to the territory with the largest next gain.],
  [BKC 1st (5), Andheri East 1st (4), then a 2nd call in each (3 and 3).],
  [*15 contracts.* All four calls in BKC would win only 11.],
)

#check-slide(
  title: [Sales are flat],
  [Office contracts have been flat for three months. Which change does Vercellis's chapter expect to work best?],
  options: (
    [Cut the team from six to four to save costs],
    [Hire four more salespeople],
    [Move the existing calls to where the next call gains most],
    [Double every salesperson's bonus],
  ),
  answer: 2,
  why: [*C.* A better allocation of the people you have usually beats changing the team's size.

    *A*: cutting the team usually cuts sales too. *B* may help, but costs more and adds calls with falling returns. *D* is assessment, not planning: it doesn't say where the effort goes.],
)

#activity-slide(title: [Allocate the calls], mode: [Pairs], time: [8 min])[
  Three territories' response to sales calls are on the next slide. Allocate six calls.
][
  Where each call goes, the contracts won, and a comparison with an even split.
]

#materials-slide(title: [Allocate the calls])[
  #whatsapp-text(read("../whatsapp/l40-allocate-the-calls.txt"))
]

#myth-slide(
  [More sales calls always mean proportionally more sales.],
  [Each extra call to the same territory wins less than the last. Past a point, effort pays more somewhere else.],
)

// ---- Close -------------------------------------------------------------------

#slide(title: [L40 in three lines])[
  + Banks use BI for *credit scoring*, fraud, cross-selling and cash; the threshold comes from what each mistake costs.
  + Telecom's *churn* models and usage segments are Module 5's problems, on Module 4's prepared data.
  + Salesforce management *designs, plans and assesses*; planning gives each call where the *response function* gains most.
  #pause
  #v(8pt)
  #boxed(accent: true)[*Before you go:* name one decision in each of the four areas that Kettle & Kulhad faces too.]
]

#reading-slide(
  ([Vercellis (2009)], [§13.2–13.3, pp. 338–360], [Salesforce management; response functions; business case studies, including telecom retention]),
  ([Sharda, Delen & Turban (2014)], [§5.3, pp. 231–234], [Data mining applications in banking and other industries]),
)
