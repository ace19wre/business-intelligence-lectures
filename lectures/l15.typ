// L15 · List, crosstab and statistics reports.
// Syllabus 3.1 (types of reports: list, crosstab, statistics).
// Sources: IBM Cognos Analytics 11.1 Reporting User Guide, ch. 3 (lists) and ch. 5
// (crosstabs); Volitich & Ruppert (2012), ch. 13 (statistical reporting).
// The control chart is drawn with lilaq.
// Timing and talking points: manual, L15.

#import "../deck.typ": *

// A list report, grouped by café, with a footer total per group and overall.
#let fig-list = context {
  let c = fig-colors()
  set text(size: 18pt)
  let tot(body) = text(weight: "bold", body)
  table(
    columns: (auto, auto, auto, auto, auto),
    align: (left, left, left, left, right),
    table.header[Café][Bill][Time][Staff][₹],
    [Dadar], [B-3105], [08:42], [Ravi], [60],
    [], [B-3188], [13:15], [Neha], [210],
    [], [B-3240], [18:03], [Ravi], [90],
    table.cell(colspan: 4, tot[Dadar total]), tot[360],
    [Thane], [B-4012], [09:30], [Imran], [40],
    [], [B-4077], [19:48], [Sana], [180],
    table.cell(colspan: 4, tot[Thane total]), tot[220],
    table.cell(colspan: 4, text(fill: c.accent, weight: "bold")[Overall total]), text(fill: c.accent, weight: "bold")[580],
  )
}

// Tonight's kitchen sheet as a nested crosstab: van routes and cafés down,
// snacks across, pieces in the cells, with subtotals and totals.
#let fig-kitchen = context {
  let c = fig-colors()
  set text(size: 15pt)
  let sub(body) = text(weight: "bold", body)
  let hot(body) = text(fill: c.accent, weight: "bold", body)
  table(
    // Samosa is the longest header: its column gets the extra width, so it
    // stands clear of Puffs.
    columns: (auto, 1fr, 1fr, 1.35fr, 1fr),
    align: (left, right, right, right, right),
    table.header[Pieces][Pav][Puffs][Samosa][Total],
    table.cell(colspan: 5, sub[Route A]),
    [#h(8pt)Thane], [240], [120], [90], [450],
    [#h(8pt)Vashi], [200], [100], [80], [380],
    sub[Route A total], sub[440], sub[220], sub[170], sub[830],
    table.cell(colspan: 5, sub[Route B]),
    [#h(8pt)Andheri], [300], [150], [110], [560],
    [#h(8pt)Dadar], [260], [130], [100], [490],
    sub[Route B total], sub[560], sub[280], sub[210], sub[1,050],
    hot[To bake], hot[1,000], hot[500], hot[380], hot[1,880],
  )
}

// Order-ahead at Dadar: average minutes from payment to "ready", one point per
// day, with the centre line and control limits from the café's own history.
// Day 17 is outside the upper limit.
#let fig-control = context {
  let c = fig-colors()
  set text(size: 13pt, fill: c.ink)
  show: lq.set-diagram(fill: none, xaxis: (mirror: false), yaxis: (mirror: false))
  show lq.selector(lq.spine): set line(stroke: c.soft)
  let ys = (6.1, 5.8, 6.3, 5.6, 6.0, 6.4, 5.9, 6.2, 5.7, 6.1, 6.5, 5.8, 6.0, 6.3, 5.9, 6.2, 8.1, 6.1, 5.8, 6.0)
  let xs = range(1, 21)
  lq.diagram(
    width: 12cm,
    height: 5cm,
    xlabel: [Day],
    ylabel: [Minutes to ready],
    ylim: (4, 9),
    lq.hlines(6.0, stroke: (paint: c.soft, thickness: 1pt)),
    lq.hlines(4.8, 7.2, stroke: (paint: c.soft, dash: "dashed")),
    lq.plot(xs, ys, color: c.ink, stroke: 1pt, mark-size: 5pt),
    lq.scatter((17,), (8.1,), color: c.accent, size: (110,)),
  )
}

= List, crosstab and statistics reports <sec:report-types>

#warm-up-slide(
  title: [What do you remember from L12 to L14?],
  time: [4 min],
  ([The till recording a bill: OLTP or OLAP?], [OLTP (L14)]),
  ([Rolling up from day to month means...?], [moving to less detail by adding up (L14)]),
  (["Sales by café by week": list or crosstab?], [crosstab (L14)]),
  ([A standard error tells you...?], [how much an estimate varies from sample to sample (L12)]),
)

#case-slide(
  title: [Tonight's kitchen sheet],
  facts: (([40], [cafés send orders every evening]), ([6], [snacks the kitchen makes overnight]), ([240], [lines in tonight's order list])),
)[
  At 11 pm the central kitchen gets tonight's orders as a list: one line per café per snack. The kitchen head needs two answers: how much of each snack to make, and what goes in each café's crate. *Predict: what should the report look like?*
]

#objectives-slide(
  outcome: [CO3],
  [Build a list report: columns, grouping, sorting, and totals in headers and footers],
  [Build a crosstab: rows, columns, measures, nesting and totals],
  [Explain what a statistics report adds, and when a manager needs one],
)

// ---- Segment 1: lists -------------------------------------------------------------

#slide(title: [The list report])[
  #grid(
    columns: (1fr, 1.1fr),
    column-gutter: 20pt,
    align: horizon,
    [
      Rows and columns of *detail*: each column is a data item or a calculation.
      #v(6pt)
      + Add the columns
      + *Group* a column: each café shows once, its bills together
      + *Sort* within each group
      + Add *summaries*: a footer per group, and an overall total
    ],
    [
      #text(size: 14pt, weight: "medium")[Yesterday's cancelled bills]
      #v(2pt)
      #fig-list
    ],
  )
  #note[IBM, Cognos Analytics 11.1 Reporting User Guide, ch. 3 and ch. 11. A list's job is detail you act on, row by row.]
]

#check-slide(
  title: [What does grouping do?],
  [The author groups the cancelled-bills list by café. What changes?],
  options: (
    [Each café's bills are added up into one row],
    [Each café's name shows once, its bills sit together, and a total can follow each group],
    [The list becomes a crosstab],
    [Bills from other cafés disappear],
  ),
  answer: 1,
  why: [*B.* Grouping arranges rows; every bill is still there.

    *A* is summarising without the detail: a different report. *C* needs a second dimension across the top. *D* is filtering (L17).],
)

// ---- Segment 2: crosstabs ---------------------------------------------------------

#slide(title: [The crosstab report])[
  Also called a *matrix*: one item down the *rows*, another across the *columns*, a *measure* in the cells where they meet.
  #v(4pt)
  #table(
    columns: (auto, 1fr),
    table.header[Part][What it does],
    [Rows and columns (the edges)], [The two things you compare: cafés and snacks],
    [Measure], [The number in each cell: pieces ordered],
    [Totals], [A summary at the end of a row or column edge],
    [Nesting], [One item inside another on the same edge: cafés inside van routes],
    [Swap rows and columns], [Turns the crosstab round: L14's pivot],
  )
  #note[IBM, Cognos Analytics 11.1 Reporting User Guide, ch. 5. A crosstab with items on one edge only is a single-edge crosstab, which looks like a list.]
]

#worked-slide(
  title: [Tonight's kitchen sheet, built],
  aside: fig-kitchen,
  [*Start:* 240 lines: café, snack, pieces.],
  [*Crosstab:* cafés down, snacks across, pieces in the cells (an extract, right).],
  [*Nest* cafés inside van routes, so each van's cafés sit together.],
  [*Totals:* a row total per café fills its crate; route subtotals load each van; the bottom row says what to bake.],
)

// ---- Segment 3: statistics reports ------------------------------------------------

#slide(title: [Statistics reports])[
  Some questions need more than a total: _is this difference real? is the process steady?_ Cognos puts statistical tests inside ordinary reports.
  #v(4pt)
  #set text(size: 17pt)
  #table(
    columns: (auto, 1fr, 1fr),
    table.header[Family][Gives][At Kettle & Kulhad],
    [Descriptive statistics], [Mean, median, spread; histogram, boxplot], [Waiting times at the Dadar counter],
    [Means comparison], [t-tests, ANOVA], [Did the ₹149 thali raise lunch bills? (L12)],
    [Nonparametric tests], [Chi-square tests], [Do drink choices depend on age group?],
    [Correlation and regression], [How variables move together; prediction], [Temperature and cold coffee (L11, L12)],
    [Control charts], [Is a process behaving as usual?], [Minutes until an order-ahead is ready],
  )
  #note[Volitich & Ruppert (2012), ch. 13: Cognos Statistics, built on IBM SPSS.]
]

#slide(title: [A control chart: is the process behaving?])[
  #grid(
    columns: (1.25fr, 1fr),
    column-gutter: 18pt,
    align: horizon,
    fig-control,
    [
      Dadar's order-ahead: average minutes to ready, day by day.
      #v(6pt)
      Inside the dashed *control limits*: ordinary variation. Leave it alone.
      #v(6pt)
      #boxed(accent: true)[Outside: something was different that day. Find out what.]
    ],
  )
  #note[Volitich & Ruppert (2012), ch. 13. The limits come from the process's own history; an X-bar chart plots averages like these.]
]

#check-slide(
  title: [What does day 17 tell you?],
  [On day 17 Dadar's average was 8.1 minutes, above the upper control limit of 7.2. What should the café manager do?],
  options: (
    [Nothing: averages always vary],
    [Find out what was different on day 17],
    [Retrain all the staff at once],
    [Raise the limit so that day 17 fits],
  ),
  answer: 1,
  why: [*B.* A point outside the limits signals a cause worth finding: perhaps two baristas on leave, or the urn broken.

    *A* is right for points *inside* the limits. *C* overreacts to one day. *D* hides the signal.],
)

#activity-slide(title: [Pune's weekend], mode: [Pairs], time: [8 min])[
  Six lines from the Pune area's weekend sales are on the next slide. Turn them into a crosstab, and say what it shows.
][
  A sketched crosstab with totals, one finding, and one reader who would still want the list.
]

#materials-slide(title: [Pune's weekend])[
  #whatsapp-text(read("../whatsapp/l15-punes-weekend.txt"))
]

#myth-slide(
  [Statistics belong to analysts, not to everyday reports.],
  [Reporting tools put tests and control charts inside ordinary reports, so a café manager can see whether a change is real, not just whether a number moved.],
)

// ---- Close -------------------------------------------------------------------

#slide(title: [L15 in three lines])[
  + A *list* shows detail row by row: group, sort, and add totals in headers and footers.
  + A *crosstab* compares totals across two edges: rows, columns, a measure in the cells, with *nesting* and *totals*.
  + A *statistics report* asks whether a difference is real or a process is steady: descriptive statistics, tests and *control charts*.
  #pause
  #v(8pt)
  #boxed(accent: true)[*Before you go:* name a Kettle & Kulhad process you would watch with a control chart, and what a point outside the limits might mean.]
]

#reading-slide(
  ([IBM, Cognos Analytics 11.1 Reporting User Guide], [ch. 3, pp. 57–59; ch. 5, pp. 67–74], [Lists; crosstabs: nodes, nesting, single-edge crosstabs]),
  ([Volitich & Ruppert (2012)], [ch. 13, pp. 357–363], [Statistical reporting: the five families of analysis and a worked scenario]),
)
