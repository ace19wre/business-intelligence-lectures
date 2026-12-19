// L37 · Data analytics, business analytics, ERP and BI.
// Syllabus 6.2 (data analytics, business analytics, ERP and BI).
// Sources: Sharda, Delen & Turban (2014) §1.8, §3.3, §3.6; Vercellis (2009) §3.1.
// The diagrams are drawn with fletcher.
// Timing and talking points: manual, L37.

#import "../deck.typ": *

// From data to a decision: data analytics produces the finding, business
// analytics turns it into a decision. L11's pakoras.
#let fig-flow = context {
  let c = fig-colors()
  set text(size: 14pt, fill: c.ink)
  let n(head, body) = box(width: 120pt, align(center)[#text(weight: "bold", head) \ #text(size: 12.5pt, fill: c.soft, body)])
  let lab(body) = text(size: 13pt, fill: c.soft, body)
  diagram(
    spacing: (128pt, 20pt),
    node-shape: rect,
    node-stroke: .8pt + c.line,
    node-inset: 8pt,
    edge-stroke: 1pt + c.soft,
    node((0, 0), n[Data][bills, weather], name: <data>),
    node((1, 0), n[Finding][rainy days: Dadar sells 30% more pakoras], name: <find>),
    node((2, 0), n[Decision][a second fryer at Dadar for the monsoon], stroke: 1.5pt + c.accent, name: <dec>),
    edge(<data>, <find>, "-|>", label: lab[data analytics], label-side: left),
    edge(<find>, <dec>, "-|>", label: lab[business analytics], label-side: left),
  )
}

// An ERP: one shared database behind every department's transactions.
#let fig-modules = context {
  let c = fig-colors()
  set text(size: 14pt, fill: c.ink)
  let n(body) = box(width: 92pt, align(center, body))
  diagram(
    spacing: (16pt, 22pt),
    node-shape: rect,
    node-stroke: .8pt + c.line,
    node-inset: 7pt,
    edge-stroke: 1pt + c.soft,
    node((1, 1), box(width: 110pt, align(center)[*One shared database*]), stroke: 1.5pt + c.accent, name: <db>),
    node((0, 0), n[Finance], name: <fin>),
    node((1, 0), n[Purchasing], name: <pur>),
    node((2, 0), n[Inventory], name: <inv>),
    node((0, 2), n[Sales], name: <sal>),
    node((1, 2), n[HR, payroll], name: <hr>),
    node((2, 2), n[Kitchen production], name: <pro>),
    edge(<fin>, <db>, "-"),
    edge(<pur>, <db>, "-"),
    edge(<inv>, <db>, "-"),
    edge(<sal>, <db>, "-"),
    edge(<hr>, <db>, "-"),
    edge(<pro>, <db>, "-"),
  )
}

// The founder's monsoon question, against Vercellis's four reasons for keeping
// the warehouse apart from the operational (ERP) systems.
#let fig-reasons = context {
  let c = fig-colors()
  set text(size: 16pt)
  let hot(body) = text(fill: c.accent, weight: "bold", body)
  table(
    columns: (auto, 1fr, 1fr),
    align: (left, left, left),
    inset: (x: 5pt, y: 5pt),
    table.header[Reason][ERP][Warehouse],
    [Integration], [Own data only], hot[With rainfall],
    [History], [18 months], hot[All years],
    [Efficiency], [Slows the tills], hot[Apart],
    [Quality], [Codes differ], hot[Cleaned once],
  )
}

// ERP as one of several sources feeding the warehouse through ETL.
#let fig-erp = context {
  let c = fig-colors()
  set text(size: 14pt, fill: c.ink)
  let n(body) = box(width: 118pt, align(center, body))
  diagram(
    spacing: (40pt, 14pt),
    node-shape: rect,
    node-stroke: .8pt + c.line,
    node-inset: 7pt,
    edge-stroke: 1pt + c.soft,
    node((0, 0), n[*ERP* \ finance, purchasing, inventory, HR], stroke: 1.5pt + c.accent, name: <erp>),
    node((0, 1), n[Tills (POS)], name: <pos>),
    node((0, 2), n[Loyalty app], name: <app>),
    node((0, 3), n[Weather, festivals], name: <ext>),
    node((1, 1.5), n[ETL], name: <etl>),
    node((2, 1.5), n[Warehouse], name: <dw>),
    node((3, 1.5), n[Reports, models, dashboards], name: <bi>),
    edge(<erp>, <etl>, "-|>"),
    edge(<pos>, <etl>, "-|>"),
    edge(<app>, <etl>, "-|>"),
    edge(<ext>, <etl>, "-|>"),
    edge(<etl>, <dw>, "-|>"),
    edge(<dw>, <bi>, "-|>"),
  )
}

= Data analytics, business analytics, ERP and BI <sec:erp>

#warm-up-slide(
  title: [What do you remember from L2 to L36?],
  time: [4 min],
  ([Operational systems are built to...?], [run the business: record each transaction (L2)]),
  ([ETL stands for...?], [extract, transform, load (L2)]),
  ([Descriptive, predictive and...?], [prescriptive analytics (L35)]),
  ([KNIME builds models as...?], [visual workflows of nodes (L36)]),
)

#case-slide(
  title: [The ERP will do it],
  facts: (([1], [new ERP for finance, purchasing, stock, HR]), ([5], [years of bills in the warehouse]), ([1], [question from the founder])),
)[
  Kettle & Kulhad is installing an ERP. The founder asks: "Once the ERP is live, do we still need the warehouse, the reports and the models?" *Predict: what can the ERP answer, and what can't it?*
]

#objectives-slide(
  outcome: [CO5 · CO6],
  [Tell data analytics from business analytics, with the three kinds of analytics],
  [Explain what an ERP system does, and how it differs from BI],
  [Show how ERP data feeds BI],
)

// ---- Segment 1: analytics -------------------------------------------------------------

#slide(title: [Data analytics and business analytics])[
  #align(center, fig-flow)
  #v(8pt)
  #set text(size: 17pt)
  #table(
    columns: (auto, 1fr),
    table.header[Term][Means],
    [*Data analytics*], [Techniques that turn data into findings: summaries, charts, models (Modules 4–5)],
    [*Business analytics*], [Using those findings to decide and act: descriptive, predictive and prescriptive (L35)],
  )
  #note[Sharda, Delen & Turban (2014), §1.8: analytics is developing actionable decisions from insights in historical data; "analytics" has largely replaced older labels, and many use it in place of "BI".]
]

#check-slide(
  title: [Which step decides?],
  [The analyst finds that on rainy days Dadar sells 30% more pakoras. The area manager then sends Dadar a second fryer for the monsoon. Which step is business analytics?],
  options: (
    [Counting pakoras against rainfall],
    [Drawing the chart of the 30%],
    [Sending the fryer because of the finding],
    [Storing the bills in the warehouse],
  ),
  answer: 2,
  why: [*C.* Business analytics is the finding put to work in a business decision.

    *A* and *B* are data analytics: they produce and show the finding. *D* is data management (Module 4), before any analytics.],
)

// ---- Segment 2: ERP -----------------------------------------------------------------

#slide(title: [What an ERP does])[
  #grid(
    columns: (auto, 1fr),
    column-gutter: 26pt,
    align: horizon,
    fig-modules,
    [
      #set text(size: 17pt)
      An *enterprise resource planning* system runs the day's transactions for the whole company on one shared database.
      #v(6pt)
      A purchase order, a goods receipt, a payslip: each is entered once and seen by every department.
      #v(6pt)
      #boxed(accent: true)[In L2's terms, an ERP is the operational system; BI sits on top of it.]
    ],
  )
  #note[Vercellis (2009), §3.1: the transactional applications that run administration, accounting, production and logistics are termed ERP.]
]

#slide(title: [ERP and BI side by side])[
  #set text(size: 17pt)
  #table(
    columns: (auto, 1fr, 1fr),
    table.header[][ERP (OLTP)][BI (OLAP)],
    [Purpose], [Run the business], [Analyse it],
    [Data], [Current, detailed, one company's], [History, integrated, plus outside data],
    [Time span], [Recent; older records archived], [All past years, labelled by period],
    [Users], [Clerks, accountants, store staff], [Managers and analysts],
    [Questions], [Fixed screens: post this invoice], [New questions every week],
  )
  #note[Sharda, Delen & Turban (2014), §3.6, "OLAP versus OLTP": transaction systems such as ERP are not designed for ad hoc analysis; OLAP uses the data OLTP captures. Vercellis (2009), §3.1.]
]

#slide(title: [ERP feeds BI])[
  #align(center, fig-erp)
  #v(6pt)
  #set text(size: 17pt)
  The ERP is one source among several. ETL combines it with the tills, the app and outside data, keeps the history, and hands BI a single picture.
  #note[Sharda, Delen & Turban (2014), §3.3: warehouse data "may also come from an OLTP or ERP system". Many ERP vendors also sell BI modules.]
]

#worked-slide(
  title: [Why not ask the ERP?],
  intro: [The founder: "How much did the last three monsoons cut sales at the open-air cafés?"],
  aside: fig-reasons,
  [*Integration:* rainfall is outside data; the ERP holds only Kettle & Kulhad's own transactions.],
  [*History:* the ERP keeps 18 months of bills online; three monsoons need three years.],
  [*Efficiency:* a query over three years of bills, run on the ERP at lunch, slows every till.],
  [*Quality:* cafés code kulhad chai differently; ETL fixes it once. *Ask the warehouse.*],
)

#check-slide(
  title: [Which needs BI?],
  [Which of these needs BI rather than the ERP's own screens?],
  options: (
    [Post today's milk invoice],
    [Print a barista's payslip],
    [Compare three years of monsoon sales across cafés, with rainfall],
    [Record a stock transfer from the kitchen to Thane],
  ),
  answer: 2,
  why: [*C.* It needs years of history, combined with outside data, for a new question: BI's job.

    *A*, *B* and *D* are single transactions: exactly what the ERP is for.],
)

#activity-slide(title: [ERP or BI?], mode: [Pairs], time: [8 min])[
  Eight needs at Kettle & Kulhad are on the next slide. Sort them.
][
  ERP or BI for each need, and the kind of analytics for the BI ones.
]

#materials-slide(title: [ERP or BI?])[
  #whatsapp-text(read("../whatsapp/l37-erp-or-bi.txt"))
]

#myth-slide(
  [Once a company has an ERP, it doesn't need BI.],
  [The ERP records transactions well, but holds little history, no outside data and no models. It is BI's best source, not its replacement.],
)

// ---- Close -------------------------------------------------------------------

#slide(title: [L37 in three lines])[
  + *Data analytics* produces findings; *business analytics* uses them to decide: descriptive, predictive, prescriptive.
  + An *ERP* runs the day's transactions on one shared database; BI analyses history for new questions.
  + ERP data reaches BI through ETL, alongside the tills, the app and outside data: integration, history, efficiency and quality keep them apart.
  #pause
  #v(8pt)
  #boxed(accent: true)[*Before you go:* name one ERP report and one BI analysis Kettle & Kulhad's finance team would use.]
]

#reading-slide(
  ([Sharda, Delen & Turban (2014)], [§1.7–1.8, pp. 44–57], [A framework for BI; business analytics]),
  ([Sharda, Delen & Turban (2014)], [§3.3, pp. 117–120], [The data warehousing process: ERP among the sources]),
  ([Vercellis (2009)], [§3.1, pp. 45–50], [Why the warehouse is kept apart from the operational (ERP) systems]),
)
