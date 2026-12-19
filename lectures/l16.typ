// L16 · Chart, map and financial reports.
// Syllabus 3.1 (types of reports: chart, map, financial reports).
// Sources: Sharda, Delen & Turban (2014) §4.4; IBM Cognos Analytics 11.1 Reporting
// User Guide, ch. 1, 7 and 9; Kimball & Ross (2013) ch. 7; Schedule III, Companies
// Act 2013 (Division I, Part II); IBCS 2.0 (CC BY-SA), UN 3.2.
// The bar chart is drawn with lilaq.
// Timing and talking points: manual, L16.

#import "../deck.typ": *

// March's operating expenses, ₹ lakh, sorted largest first. Ingredients carry the
// red: they are the line that missed budget.
#let fig-expenses = context {
  let c = fig-colors()
  set text(size: 13pt, fill: c.ink)
  show: lq.set-diagram(fill: none, xaxis: (mirror: false), yaxis: (mirror: false))
  show lq.selector(lq.spine): set line(stroke: c.soft)
  let heads = ([Ingredients], [Staff], [Rent], [Electricity, gas], [Other], [App commissions], [Packaging], [Marketing])
  let vals = (290, 210, 150, 45, 45, 40, 35, 25)
  let ys = range(vals.len()).map(i => vals.len() - 1 - i)
  lq.diagram(
    width: 7.5cm,
    height: 5.4cm,
    xlabel: [₹ lakh, March],
    yaxis: (ticks: ys.zip(heads), subticks: none),
    xlim: (0, 320),
    lq.hbar(vals.slice(1), ys.slice(1), fill: c.soft),
    lq.hbar((vals.at(0),), (ys.at(0),), fill: c.accent),
  )
  v(6pt)
  // The bars are the operating expenses (₹840 lakh); the P&L's ₹880 lakh adds
  // finance costs (10) and depreciation (30).
  text(size: 12pt, fill: c.soft)[Operating expenses, ₹840 lakh; finance costs and depreciation (₹40 lakh) left out.]
}

// Kettle & Kulhad's March P&L in the Schedule III order, with IBCS scenario
// labels: previous year, budget, actual, and the variance against budget.
#let fig-pl = context {
  let c = fig-colors()
  set text(size: 15pt)
  let bad(body) = text(fill: c.accent, weight: "bold", body)
  let good(body) = text(fill: c.soft, body)
  let tot(body) = text(weight: "bold", body)
  table(
    columns: (auto, 1fr, 1fr, 1fr, 1fr),
    align: (left, right, right, right, right),
    inset: (x: 5pt, y: 4pt),
    table.header[₹ lakh][PY][BU][AC][ΔBU],
    [Revenue from operations], [820], [880], [900], good[+20],
    [Other income], [4], [5], [5], [0],
    tot[Total income], tot[824], tot[885], tot[905], good[+20],
    [Cost of materials consumed], [250], [265], [290], bad[+25],
    [Employee benefits expense], [195], [215], [210], good[−5],
    [Finance costs], [12], [10], [10], [0],
    [Depreciation and \ amortisation expense], [28], [30], [30], [0],
    [Other expenses], [300], [330], [340], bad[+10],
    tot[Total expenses], tot[785], tot[850], tot[880], bad[+30],
    tot[Profit before tax], tot[39], tot[35], tot[25], bad[−10],
  )
}

= Chart, map and financial reports <sec:charts-maps-financial>

#warm-up-slide(
  title: [What do you remember from L13 to L15?],
  time: [4 min],
  ([Grouping a list does what?], [arranges the rows: each group's rows together (L15)]),
  ([A point outside a control chart's limits means...?], [something was different: find the cause (L15)]),
  ([₹ amount: a fact or a dimension?], [a fact (L14)]),
  ([Temperature in °C is on which scale?], [interval: no true zero (L13)]),
)

#case-slide(
  title: [Did March make money?],
  facts: (([40], [tabs in finance's spreadsheet, one per café]), ([8], [slices in one pie chart of expenses]), ([3], [days to put it together])),
)[
  The founder asks two questions: did we make money in March, and where did it go? Finance sends a 40-tab spreadsheet and a pie chart. *Predict: what should the founder get instead?*
]

#objectives-slide(
  outcome: [CO3],
  [Choose a chart for the message: comparison, trend, share, relationship, distribution or progress],
  [Use a map report when location matters, and say what location data it needs],
  [Build a financial report: statement lines down, scenarios across, totals and variances],
)

// ---- Segment 1: charts -------------------------------------------------------------

#slide(title: [Pick the chart for the message])[
  #set text(size: 17pt)
  #table(
    columns: (auto, auto, 1fr),
    table.header[The message][Chart][At Kettle & Kulhad],
    [Compare categories], [Bar or column], [Sales by café],
    [Change over time], [Line], [Daily chai sales through a month],
    [Parts of one whole (four or fewer)], [Pie], [Orders by channel: counter, app, delivery],
    [Relationship between two measures], [Scatter (bubble adds a third)], [Temperature and cold coffee (L12)],
    [Distribution], [Histogram], [Bill amounts],
    [Progress towards a goal], [Bullet], [Sales this month against target],
  )
  #note[Sharda, Delen & Turban (2014), §4.4. IBM's guide (ch. 7) adds gauges, Pareto and waterfall ("progressive column") charts.]
]

#worked-slide(
  title: [The expense pie, redrawn],
  aside: fig-expenses,
  [The message is "where did the money go?": a *comparison*, not parts of a whole.],
  [Eight slices are too many to compare by angle: use *bars*.],
  [Sort largest first, label the axis, one colour.],
  [Colour only what matters: *ingredients*, the line that missed budget.],
)

#slide(title: [Map reports: when the question is "where"])[
  #set text(size: 17pt)
  #table(
    columns: (auto, 1fr, 1fr),
    table.header[Kind][Shows][At Kettle & Kulhad],
    [Region map], [Areas coloured by a measure], [Members per 1,000 residents, by ward],
    [Point map], [One point per place, sized or coloured by a measure], [Each café as a dot, sized by sales],
    [Both], [Regions with points on top], [Where members live but no café stands: L4's 41st café],
  )
  #v(6pt)
  #boxed(accent: true)[A map needs *location data* that matches it: names spelled the map's way, or latitude and longitude. "Thane", the city or the district? Ambiguous names land in the wrong place.]
  #note[IBM, Cognos Analytics 11.1 Reporting User Guide, ch. 9; Sharda, Delen & Turban (2014), §4.4, on geographic maps.]
]

#check-slide(
  title: [Which chart?],
  [Marketing wants to show how the share of orders placed through the app has grown, month by month, over the past year. Which chart?],
  options: ([Twelve pie charts, one per month], [A line chart of the app's share by month], [A map of app orders], [A scatter of app orders against counter orders]),
  answer: 1,
  why: [*B.* The message is change over time: a line.

    *A* asks readers to compare angles across twelve pies. *C* answers "where", not "when". *D* shows a relationship and loses the months.],
)

// ---- Segment 2: financial reports ----------------------------------------------------

#slide(title: [Financial reports])[
  Statements such as the *profit and loss account* (P&L) and the *balance sheet*, built from the *general ledger*.
  #v(4pt)
  #set text(size: 17pt)
  #table(
    columns: (auto, 1fr, 1fr),
    table.header[Piece][What it is][At Kettle & Kulhad],
    [Chart of accounts], [Every account, coded and grouped by type], [5100 Ingredients → cost of materials → expenses],
    [Ledger snapshot], [One row per account per period], [March, account 5100: ₹290 lakh],
    [Scenarios], [Actual, previous year, budget, forecast], [March actual against March's budget],
    [Statement lines], [Accounts mapped to the lines of a set layout], [Schedule III: "Cost of materials consumed"],
  )
  #v(4pt)
  #boxed(accent: true)[So a financial report is a *dimensional crosstab*: statement lines down, scenarios or periods across, calculated rows for totals and profit.]
  #note[Kimball & Ross (2013), ch. 7; Companies Act 2013, Schedule III. IBM's own example of the dimensional reporting style is a balance sheet (Reporting Guide, ch. 1).]
]

#slide(title: [Labels that read the same everywhere])[
  #table(
    columns: (auto, 1fr, 1fr),
    table.header[Label][Scenario][Drawn as],
    [AC], [Actual: what happened], [Solid, dark],
    [PY], [Previous year's actual], [Solid, lighter],
    [PL, BU], [Plan, budget: what was intended], [Outlined],
    [FC], [Forecast: what is now expected], [Hatched],
    [ΔPY, ΔBU], [Variance against PY or BU], [Coloured by effect: good or bad for profit],
  )
  #note[IBCS 2.0 (CC BY-SA), section UN 3.2, aligned with ISO 24896. The labels let any reader tell measured figures from planned ones at a glance.]
]

#worked-slide(
  title: [March's P&L, built],
  aside: fig-pl,
  [*Rows:* the Schedule III lines, in their order.],
  [*Columns:* PY, BU and AC, with IBCS labels.],
  [*Calculated rows:* total income, total expenses, profit before tax. No exceptional items, so profit before tax follows directly.],
  [*Variance:* ΔBU = AC − BU, red where it hurts profit. Revenue beat budget by ₹20 lakh; profit missed by ₹10 lakh.],
)

#check-slide(
  title: [Why is +25 red?],
  [Cost of materials: AC ₹290 lakh, BU ₹265 lakh. The ΔBU column shows +25 in red. Why red, when the number is positive?],
  options: ([Red marks a data error], [For a cost, more than budget hurts profit: bad news], [IBCS colours every positive number red], [The figure is from the previous year]),
  answer: 1,
  why: [*B.* Variances are coloured by their effect on the business, not by their sign. +20 on revenue is good; +25 on a cost is bad.

    *A*: the figure is right; it's just unwelcome. *C* would make revenue's +20 red too.],
)

#activity-slide(title: [The Andheri P&L], mode: [Pairs], time: [8 min])[
  Andheri's March ledger, account by account, is on the next slide. Lay it out as a P&L and find the story.
][
  A P&L in Schedule III order with a ΔBU column, the bad variances marked, and one chart for the founder.
]

#materials-slide(title: [The Andheri P&L])[
  #whatsapp-text(read("../whatsapp/l16-the-andheri-pl.txt"))
]

#myth-slide(
  [A pie chart is the safe default.],
  [Pies only show parts of one whole, and only a few parts. Most business messages compare or show change over time: bars and lines.],
)

// ---- Close -------------------------------------------------------------------

#slide(title: [L16 in three lines])[
  + *Choose the chart for the message:* bars compare, lines show change, pies show a few parts of a whole.
  + *Map reports* answer "where", and need location data that matches the map.
  + A *financial report* is a dimensional crosstab: statement lines down, scenarios across, totals, and *variances* coloured by their effect.
  #pause
  #v(8pt)
  #boxed(accent: true)[*Before you go:* name a Kettle & Kulhad question that needs a map, and the location data it would need.]
]

#reading-slide(
  ([Sharda, Delen & Turban (2014)], [§4.4, pp. 180–184], [Basic and specialised charts, and what each answers]),
  ([Kimball & Ross (2013)], [ch. 7, pp. 203–204, 209–211], [General ledger, chart of accounts, financial statements, budgets]),
  ([IBCS 2.0], [section UN 3.2, pp. 42–45], [Optional: scenario labels: actual, previous year, plan, budget, forecast]),
)
