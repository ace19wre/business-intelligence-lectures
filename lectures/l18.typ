// L18 · Conditional formatting, summaries and drilling.
// Syllabus 3.2 (conditional formatting, summary lines, drill-up, drill-down,
// drill-through capabilities).
// Sources: IBM Cognos Analytics 11.1 Reporting User Guide, ch. 11 (summaries),
// ch. 12 (drilling up and down), ch. 16 (conditional styles), ch. 20 (drill-through);
// Volitich & Ruppert (2012), ch. 9, 10, 12.
// The drill diagram is drawn with fletcher.
// Timing and talking points: manual, L18.

#import "../deck.typ": *

// L17's Monday report with one conditional style: growth below −5% in red.
#let fig-styled = context {
  let c = fig-colors()
  set text(size: 15pt)
  // White on solid red: red text on a red tint vanishes in the dark variant.
  let red(body) = table.cell(fill: c.accent, text(fill: white, weight: "bold", body))
  table(
    columns: (auto, 1fr, 1fr, 1fr),
    align: (left, right, right, right),
    table.header[₹ lakh][Week before][Last week][Growth],
    [Andheri], [6.2], [6.1], [−1.6%],
    [Dadar], [5.3], [5.4], [+1.9%],
    [Vashi], [4.6], [4.7], [+2.2%],
    [Thane], [5.1], [4.2], red[−17.6%],
    [*Total*], [*21.2*], [*20.4*], [*−3.8%*],
  )
}

// Two ways to go deeper from the Monday report: down Thane's hierarchy inside
// the same report, or through to a separate report that opens already filtered.
#let fig-drill = context {
  let c = fig-colors()
  set text(size: 15pt, fill: c.ink)
  let box-of(title, sub) = box(width: 190pt, align(center)[*#title* \ #text(size: 12pt, fill: c.soft, sub)])
  let lab(body) = text(size: 12pt, fill: c.soft, body)
  diagram(
    spacing: (200pt, 22pt),
    node-shape: rect,
    node-stroke: .8pt + c.line,
    node-inset: 8pt,
    edge-stroke: 1pt + c.soft,
    node((0, 0), box-of[Monday report][four cafés, two weeks], name: <m>),
    node((0, 1), box-of[Thane, by day][same report, one level down], name: <d>),
    node((0, 2), box-of[Thane, by item][one more level down], name: <i>),
    node((1, 0), box-of[Thane's bills][a separate report], stroke: 1.5pt + c.accent, name: <b>),
    edge(<m>, <d>, "<|-|>", lab[down / up], label-side: left),
    edge(<d>, <i>, "<|-|>", lab[down / up], label-side: left),
    edge(<m>, <b>, "-|>", text(size: 12pt, fill: c.accent)[through: café = Thane, week = last], stroke: 1.4pt + c.accent, label-side: left),
  )
}

= Conditional formatting, summaries and drilling <sec:drilling>

#warm-up-slide(
  title: [What do you remember from L15 to L17?],
  time: [4 min],
  (["Cafés below ₹5 lakh": detail or summary filter?], [summary: it tests each café's total (L17)]),
  ([A prompt is...?], [a filter whose value the reader picks when the report runs (L17)]),
  ([In IBCS, a variance's colour depends on...?], [its effect on profit, not its sign (L16)]),
  ([Nesting in a crosstab means...?], [one item inside another on the same edge (L15)]),
)

#case-slide(
  title: [Why did Thane fall?],
  facts: (([−17.6%], [Thane's change, in the same black type as the rest]), ([2 days], [for the analyst to send Thane's detail]), ([0], [clicks the report allows])),
)[
  The Monday report from L17 works, but Thane's fall hides among other numbers, and the operations head can't ask it anything. To find out why, she emails the analyst and waits. *Predict: what should the report let her do herself?*
]

#objectives-slide(
  outcome: [CO3],
  [Use conditional formatting to make exceptions stand out],
  [Add summary lines to lists and crosstabs, with the right summary for each column],
  [Let readers drill up and down a hierarchy, and drill through to another report],
)

// ---- Segment 1: conditional formatting -----------------------------------------------

#slide(title: [Conditional styles])[
  #grid(
    columns: (1fr, 1.05fr),
    column-gutter: 20pt,
    align: horizon,
    [
      #set text(size: 17pt)
      A *conditional style* is a format (a colour, an icon) applied only when a condition is true.
      #v(4pt)
      - Conditions on numbers, dates or text
      - Several styles on one item: the last wins
      - *Conditional rendering* shows or hides a whole object: "No cancellations this week"
    ],
    [
      #text(size: 14pt, weight: "medium")[Growth below −5% shows red]
      #v(2pt)
      #fig-styled
    ],
  )
  #note[IBM, Cognos Analytics 11.1 Reporting User Guide, ch. 16. Keep L16's meaning: red where it needs action.]
]

#check-slide(
  title: [Which style helps?],
  [Which conditional style makes the Monday report most useful to the operations head?],
  options: (
    [A different colour for every café],
    [Red when growth is below −5%],
    [Red when sales are below the area's average],
    [Bold for the biggest café],
  ),
  answer: 1,
  why: [*B.* It fires only on an exception that needs action.

    *C* turns about half the cafés red every week, so red stops meaning anything. *A* and *D* decorate; they don't flag anything.],
)

// ---- Segment 2: summary lines ------------------------------------------------------

#slide(title: [Summary lines])[
  #set text(size: 17pt)
  #table(
    columns: (auto, 1fr),
    table.header[Where][What it adds],
    [List: group header or footer], [A total (or count, average, minimum, maximum) for each group],
    [List: overall footer], [The same for the whole report],
    [Crosstab: end of an edge], [Totals for each row and column (L15)],
  )
  #v(6pt)
  #boxed(accent: true)[Choose the summary for each column. Add up ₹ and bills; *recompute* ratios from the totals. Average bill = total ₹ ÷ total bills, never the average of the cafés' averages.]
  #note[IBM, Cognos Analytics 11.1 Reporting User Guide, ch. 11 ("Summarizing data relationally"); Volitich & Ruppert (2012), ch. 10.]
]

#check-slide(
  title: [What goes in the total row?],
  [The Monday report's growth column reads −1.6%, +1.9%, +2.2% and −17.6%. What belongs in its total row?],
  options: (
    [Their sum: −15.1%],
    [Growth worked out from the totals: (20.4 − 21.2) ÷ 21.2 = −3.8%],
    [Nothing: growth can't be totalled],
    [Thane's −17.6%, the largest change],
  ),
  answer: 1,
  why: [*B.* A ratio's total is the ratio of the totals.

    *A* adds percentages of different bases, which means nothing. *C* leaves out the area's own result. *D* is one café, not the total.],
)

// ---- Segment 3: drilling ---------------------------------------------------------------

#slide(title: [Drill up and drill down])[
  Move to more or less detail *along a hierarchy*, inside the same report. It needs dimensional data whose hierarchies are defined in the model (L14).
  #v(6pt)
  #set text(size: 17pt)
  #table(
    columns: (auto, 1fr),
    table.header[Hierarchy][Drill down from the Monday report],
    [Place], [Area → café → counter or app],
    [Time], [Week → day → hour],
    [Product], [All items → category → item],
  )
  #v(4pt)
  Drilling up goes back the other way: Thane's days add up to Thane's week.
  #note[IBM, Cognos Analytics 11.1 Reporting User Guide, ch. 12; Sharda, Delen & Turban (2014), §3.6 (L14).]
]

#slide(title: [Drill-through: from report to report])[
  #align(center, fig-drill)
  #v(10pt)
  #boxed(accent: true)[Down and up stay in one report. *Through* opens another report, already filtered: its *parameters* (L17's prompts) receive the values clicked.]
  #note[IBM, Cognos Analytics 11.1 Reporting User Guide, ch. 20; Volitich & Ruppert (2012), ch. 12.]
]

#activity-slide(title: [Make the Monday report clickable], mode: [Pairs], time: [8 min])[
  The Monday report's columns, its hierarchies and the other reports available are on the next slide. Add styles, summaries and drill paths.
][
  Two conditional styles, the total row, a drill-down path, and two drill-through links.
]

#materials-slide(title: [Make the Monday report clickable])[
  #whatsapp-text(read("../whatsapp/l18-make-the-monday-report-clickable.txt"))
]

#myth-slide(
  [More colour makes a report easier to read.],
  [Colour works by contrast. When every cell is coloured, nothing stands out. Save red for what needs action.],
)

// ---- Close -------------------------------------------------------------------

#slide(title: [L18 in three lines])[
  + *Conditional styles* format only the exceptions: red where action is needed, and nowhere else.
  + *Summary lines* add totals to groups, reports and crosstab edges; ratios are *recomputed* from the totals.
  + *Drill down and up* move along a hierarchy in the same report; *drill through* opens another report, passing the values clicked.
  #pause
  #v(8pt)
  #boxed(accent: true)[*Before you go:* name one drill-through link you would add to a Kettle & Kulhad report: from which report, to which, passing what?]
]

#reading-slide(
  ([Volitich & Ruppert (2012)], [pp. 219–220, 243–244, 255–256, 297–301], [Drilling down and up; summary lines; conditional highlighting; drill-through access]),
  ([IBM, Cognos Analytics 11.1 Reporting User Guide], [ch. 16, pp. 403–405; ch. 20, pp. 443–447], [Optional: conditional styles; drill-through concepts]),
)
