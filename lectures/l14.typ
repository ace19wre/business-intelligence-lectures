// L14 · Business reports and their data.
// Syllabus 3.1 (building reports with relational vs multidimensional data models).
// Sources: Sharda, Delen & Turban (2014) §4.2 and §3.6; Grossmann & Rinderle-Ma
// (2015) §3.4.1; IBM Cognos Analytics 11.1 Reporting User Guide, ch. 1.
// Diagrams are drawn with fletcher.
// Timing and talking points: manual, L14.

#import "../deck.typ": *

// The parts of a business reporting system (Sharda §4.2), as a U: from the tills
// along the top, down into storage, and back along the bottom to the reader.
#let fig-system = context {
  let c = fig-colors()
  set text(size: 15pt, fill: c.ink)
  let part(name, example) = box(width: 190pt, align(center)[*#name* \ #text(size: 12pt, fill: c.soft, example)])
  diagram(
    spacing: (34pt, 40pt),
    node-shape: rect,
    node-stroke: .8pt + c.line,
    node-inset: 8pt,
    edge-stroke: 1pt + c.soft,
    node((0, 0), part[Transactions (OLTP)][tills, app, payroll], name: <oltp>),
    node((1, 0), part[Data supply][uploaded every night], name: <supply>),
    node((2, 0), part[ETL][checked, converted, loaded], name: <etl>),
    node((2, 1), part[Data storage][warehouse, marts, cubes], name: <store>),
    node((1, 1), part[Business logic][how "net sales" is worked out], name: <logic>),
    node((0, 1), part[Publication][the Monday PDF to managers], name: <pub>),
    edge(<oltp>, <supply>, "-|>"),
    edge(<supply>, <etl>, "-|>"),
    edge(<etl>, <store>, "-|>"),
    edge(<store>, <logic>, "-|>"),
    edge(<logic>, <pub>, "-|>"),
  )
}

// A star schema for Kettle & Kulhad's sales: one fact table in the middle, one
// table per dimension, each dimension with the levels a report can move along.
#let fig-star = context {
  let c = fig-colors()
  set text(size: 14pt, fill: c.ink)
  let dim(name, levels) = box(width: 180pt, align(center)[*#name* \ #text(size: 12pt, fill: c.soft, levels)])
  diagram(
    spacing: (22pt, 34pt),
    node-shape: rect,
    node-stroke: .8pt + c.line,
    node-inset: 8pt,
    edge-stroke: 1pt + c.soft,
    node((0, 0), dim[Café][café → area → region], name: <cafe>),
    node((1, 0), box(width: 130pt, align(center)[#text(fill: c.accent)[*Sales*] \ #text(size: 12pt, fill: c.soft)[₹ amount · quantity]]), stroke: 1.5pt + c.accent, name: <sales>),
    node((2, 0), dim[Item][item → category], name: <item>),
    node((1, 1), dim[Date][day → week → month → quarter], name: <date>),
    edge(<sales>, <cafe>),
    edge(<sales>, <item>),
    edge(<sales>, <date>),
  )
}

// The worked example's crosstab: four Mumbai cafés by week, ₹ lakh. Thane's
// last week is the one cell that matters.
#let fig-crosstab = context {
  let c = fig-colors()
  set text(size: 18pt)
  let hot(body) = text(fill: c.accent, weight: "bold", body)
  table(
    columns: (auto, 1fr, 1fr, 1fr, 1fr),
    align: (left, right, right, right, right),
    table.header[₹ lakh][Wk 1][Wk 2][Wk 3][Wk 4],
    [Andheri], [6.1], [6.0], [6.2], [6.1],
    [Dadar], [5.4], [5.5], [5.3], [5.4],
    [Thane], [5.0], [4.9], [5.1], hot[4.2],
    [Vashi], [4.6], [4.7], [4.6], [4.7],
    [*Total*], [*21.1*], [*21.1*], [*21.2*], [*20.4*],
  )
}

= Business reports and their data <sec:reports>

#warm-up-slide(
  title: [What do you remember from Modules 1 and 2?],
  time: [4 min],
  ([ETL stands for...?], [extract, transform, load (L2)]),
  ([One member, two addresses in two systems: which quality dimension?], [consistency (L13)]),
  ([Valid time against transaction time?], [when a fact was true, against when it was entered (L13)]),
  ([A dummy variable takes the values...?], [1 or 0, such as weekend or not (L12)]),
)

#case-slide(
  title: [Which café fell behind?],
  facts: (([11,200], [rows in Analyst A's report: every bill]), ([16], [cells in Analyst B's: 4 cafés × 4 weeks]), ([1], [question from the operations head])),
)[
  Monday, 9 am. The operations head asks: which of our four busiest cafés fell behind last week? Two analysts answer from the same warehouse, with the same data. *Predict: whose report does she keep, and why?*
]

#objectives-slide(
  outcome: [CO3],
  [Explain what a business report is, what it is for, and the parts of a reporting system],
  [Tell transaction processing (OLTP) from analytical processing (OLAP), and describe facts, dimensions and the cube],
  [Choose a relational or a dimensional reporting style for a question],
)

// ---- Segment 1: business reports -------------------------------------------------

#slide(title: [What a business report is])[
  A *report* gets information to whoever needs it, when and where they need it: as text, tables or charts; *recurring* (every Monday) or *ad hoc* (once, for one question).
  #set text(size: 17pt)
  #table(
    columns: (auto, 1fr),
    table.header[What reports are for][At Kettle & Kulhad],
    [Checking that each part of the business works], [Each café's daily sales against its target],
    [Informing], [How the new monsoon menu sold in its first week],
    [Giving the results of an analysis], [L12's best price for masala chai],
    [Persuading people to act], [The case for the 41st café (L4)],
    [Keeping the organisation's memory], [Last Diwali's orders, to plan this Diwali's],
  )
  #boxed(accent: true)[A good report is *clear*, *brief*, *complete* and *correct*.]
  #note[Sharda, Delen & Turban (2014), §4.2.]
]

#slide(title: [Three kinds of management report])[
  #table(
    columns: (auto, 1fr, 1fr),
    table.header[Kind][What it shows][At Kettle & Kulhad],
    [Metric management], [Results against agreed targets: KPIs inside the business, service-level agreements with outsiders], [Each café's weekly sales against target],
    [Dashboard], [Many indicators on one page, often coloured red, amber or green], [The area manager's Monday page],
    [Balanced scorecard], [Financial results, plus customers, processes, and learning and growth (Kaplan and Norton)], [The founder's quarterly scorecard],
  )
  #note[Sharda, Delen & Turban (2014), §4.2. Their §4.6–4.9 treat dashboards and scorecards in depth.]
]

#slide(title: [Inside a reporting system])[
  #v(4pt)
  #align(center, fig-system)
  #v(8pt)
  #boxed[*Assurance* runs along the whole chain: the right information, to the right people, at the right time, in the right form.]
  #note[Sharda, Delen & Turban (2014), §4.2. Compare L2's architecture: data sources, warehouse, analysis.]
]

#check-slide(
  title: [Which part failed?],
  [The Monday report arrives on time, and every number matches the warehouse. But its "net sales" still include cancelled app orders, because nobody defined how net sales is worked out. Which part failed?],
  options: ([Transactions: the tills and the app], [ETL], [Business logic], [Publication]),
  answer: 2,
  why: [*C. Business logic:* the rules that turn recorded transactions into metrics. The data is right; the definition is missing.

    *B* would be bad data reaching the warehouse, but the data is right. *D* is delivery, and delivery worked.],
)

// ---- Segment 2: relational and multidimensional data --------------------------------

#slide(title: [Two jobs for data: OLTP and OLAP])[
  #table(
    columns: (auto, 1fr, 1fr),
    table.header[][OLTP: transaction processing][OLAP: analytical processing],
    [Job], [Run the business, one transaction at a time], [Support decisions with questions across many records],
    [Data], [Transaction database, normalised], [Warehouse or mart, often as cubes],
    [Reports], [Routine and narrow: today's bills], [Ad hoc and multidimensional: sales by café by week],
    [At Kettle & Kulhad], [The till records each bill], [The area manager compares cafés],
  )
  #v(6pt)
  Each needs the other: OLAP reads what OLTP records, and OLTP runs the business that OLAP's decisions steer.
  #note[Sharda, Delen & Turban (2014), §3.6, Table 3.5.]
]

#slide(title: [Facts and dimensions])[
  Kimball: dimensional modelling is "dividing the world into measurements and context". *Facts* are the numbers you add up; *dimensions* are the context you group by, each with levels a report can move along.
  #v(10pt)
  #align(center, fig-star)
  #v(6pt)
  One fact table, with one table per dimension around it: a *star schema*.
  #note[Grossmann & Rinderle-Ma (2015), §3.4.1, quoting Kimball; Sharda, Delen & Turban (2014), §3.6.]
]

#slide(title: [The cube and its operations])[
  Facts arranged by their dimensions make a *cube*: café × date × item, with ₹ in every cell.
  #set text(size: 17pt)
  #table(
    columns: (auto, 1fr, 1fr),
    table.header[Operation][What it does][At Kettle & Kulhad],
    [Slice], [Fixes one dimension to one value], [March only],
    [Dice], [Cuts out a smaller cube, on two or more dimensions], [Mumbai cafés, beverages, the first quarter],
    [Drill down], [Moves to more detail along a hierarchy], [Region → area → café],
    [Roll up], [Moves to less detail, by adding up], [Day → week → month],
    [Pivot], [Turns the report: rows become columns], [Cafés across, months down],
  )
  #note[Sharda, Delen & Turban (2014), §3.6; Grossmann & Rinderle-Ma (2015), §3.4.1. Drilling returns in L18.]
]

#worked-slide(
  title: [Same bills, two reports],
  aside: fig-crosstab,
  [*The data:* one row per bill: bill, café, date, item, quantity, ₹. Four Mumbai cafés, four weeks: about 45,000 rows; last week alone, about 11,200.],
  [*Relational style:* a *list*. Filter to last week, group by café, add a total under each café. The four totals sit among 11,200 rows.],
  [*Dimensional style:* a *crosstab*. Cafés down, weeks across, ₹ in the cells: 16 numbers.],
  [Thane's last week stands out: ₹4.2 lakh against about ₹5 lakh. *Next:* drill down Thane to days, then to items.],
)

#slide(title: [Relational or dimensional style?])[
  #table(
    columns: (auto, 1fr, 1fr),
    table.header[][Relational style][Dimensional style],
    [You think of data as], [Tables and columns], [Dimensions meeting at cells],
    [Report], [List], [Crosstab],
    [Focus with], [Filters], [Chosen members and sets],
    [Summarise with], [Totals in headers and footers], [Totals over sets of members],
    [Drill], [Through to another report], [Up and down a hierarchy, and through],
  )
  #v(6pt)
  #boxed(accent: true)[Choose by the question. Checking items one by one: a list. Comparing totals across two dimensions: a crosstab.]
  #note[IBM, Cognos Analytics 11.1 Reporting User Guide, ch. 1. Both styles can read the same warehouse.]
]

#check-slide(
  title: [Which style fits?],
  [The Dadar café manager wants to check every bill over ₹1,000 from last night, with its time, staff member and items, for mistakes. Which report fits?],
  options: (
    [A crosstab: cafés down, hours across],
    [A list of last night's Dadar bills over ₹1,000, with time, staff and items],
    [A cube rolled up to monthly sales],
    [A balanced scorecard],
  ),
  answer: 1,
  why: [*B.* She will check bills one by one: a filtered list, the relational style.

    *A* and *C* add bills up, which hides the ones she needs. *D* is for strategy, not for checking bills.],
)

#activity-slide(title: [List or crosstab?], mode: [Pairs], time: [8 min])[
  Eight report requests from Kettle & Kulhad staff are on the next slide. For each, choose a list or a crosstab, and say what goes in it.
][
  Eight decisions, each with its rows (and columns), and what the reader will do next.
]

#materials-slide(title: [List or crosstab?])[
  #whatsapp-text(read("../whatsapp/l14-list-or-crosstab.txt"))
]

#myth-slide(
  [A good report shows all the data, so nothing is missing.],
  [A report serves a decision. 11,200 rows hid the answer that 16 cells showed. Keep the detail one drill-down away, not on the first page.],
)

// ---- Close -------------------------------------------------------------------

#slide(title: [L14 in three lines])[
  + A *business report* gets information to the people who decide; a reporting system runs from transactions, through ETL and storage and *business logic*, to publication.
  + *OLTP* records the business; *OLAP* analyses it as *facts* by *dimensions*, in a cube you can slice, dice, drill and pivot.
  + The *relational* style builds *lists*; the *dimensional* style builds *crosstabs*. Choose by the question.
  #pause
  #v(8pt)
  #boxed(accent: true)[*Before you go:* name one Kettle & Kulhad report that should be a list, and one that should be a crosstab, and say why.]
]

#reading-slide(
  ([Sharda, Delen & Turban (2014)], [§4.2, pp. 169–175], [What a business report is; kinds of report; the reporting system]),
  ([Sharda, Delen & Turban (2014)], [§3.6, pp. 139–142], [OLTP and OLAP; the cube and its operations]),
  ([Grossmann & Rinderle-Ma (2015)], [§3.4.1, pp. 100–104], [Facts and dimensions; star schema; roll up, drill down, slice, dice]),
)
