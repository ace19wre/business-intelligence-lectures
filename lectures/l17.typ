// L17 · Grouping, sorting, filtering and calculations.
// Syllabus 3.2 (data grouping and sorting, report filtering, calculations).
// Sources: IBM Cognos Analytics 11.1 Reporting User Guide, ch. 11 (relational
// reporting: grouping, focusing, sorting, calculations) and ch. 13 (prompts);
// Volitich & Ruppert (2012), ch. 10.
// Timing and talking points: manual, L17.

#import "../deck.typ": *

// The finished Monday report: four cafés, filtered, grouped, calculated and
// sorted. The same figures as L14's crosstab, weeks 3 and 4.
#let fig-monday = context {
  let c = fig-colors()
  set text(size: 15pt)
  let hot(body) = text(fill: c.accent, weight: "bold", body)
  table(
    columns: (auto, 1fr, 1fr, 1fr),
    align: (left, right, right, right),
    table.header[₹ lakh][Week before][Last week][Growth],
    [Andheri], [6.2], [6.1], [−1.6%],
    [Dadar], [5.3], [5.4], [+1.9%],
    [Vashi], [4.6], [4.7], [+2.2%],
    hot[Thane], hot[5.1], hot[4.2], hot[−17.6%],
    [*Total*], [*21.2*], [*20.4*], [*−3.8%*],
  )
}

= Grouping, sorting, filtering and calculations <sec:shaping>

#warm-up-slide(
  title: [What do you remember from L14 to L16?],
  time: [4 min],
  ([A cost line shows ΔBU = +25. Good or bad?], [bad: over budget on a cost (L16)]),
  ([Which chart shows change over time?], [a line chart (L16)]),
  ([In a crosstab, what sits in the cells?], [the measure (L15)]),
  (["Business logic" in a reporting system means...?], [the rules that turn transactions into metrics, such as net sales (L14)]),
)

#case-slide(
  title: [The Monday report, from scratch],
  facts: (([11,200], [bills a week from the four busiest cafés]), ([4], [rows she wants, one per café]), ([1], [page, ranked, with each café's change])),
)[
  In L14 the operations head kept the 16-cell crosstab. Now she wants one page every Monday: her cafés ranked by last week's net sales, each with its change on the week before. *Predict: in what order do you filter, group, calculate and sort?*
]

#objectives-slide(
  outcome: [CO3],
  [Group and sort a list so the reader finds things fast],
  [Filter a report with detail filters, summary filters and prompts],
  [Add calculations, per row and on totals],
)

// ---- Segment 1: grouping and sorting -------------------------------------------------

#slide(title: [Grouping and sorting])[
  #set text(size: 17pt)
  #table(
    columns: (auto, 1fr, 1fr),
    table.header[Operation][What it does][In the Monday report],
    [Group], [Shows each value once, spanning its rows, so they sit together], [Each café once, with its bills under it],
    [Group in levels], [Groups inside groups], [Area, then café],
    [Custom groups], [Puts values into bands or teams you define], [Bills as small, medium or large],
    [Sort], [Orders rows by a value or a label, up or down], [Cafés by net sales, highest first],
    [Sort within groups], [Orders the rows inside each group], [Each café's bills by time],
  )
  #note[IBM, Cognos Analytics 11.1 Reporting User Guide, ch. 11. Grouping every column of a list gives a single-edge crosstab (L15).]
]

#check-slide(
  title: [Small, medium or large?],
  [The founder wants every bill shown as small (under ₹100), medium (₹100 to ₹300) or large (over ₹300). What does the author do?],
  options: (
    [Filter to bills over ₹300],
    [Sort the bills by amount],
    [Create custom groups from ranges of the amount],
    [Type the band into a new column by hand],
  ),
  answer: 2,
  why: [*C.* Custom groups turn ranges of a number into named bands, and the report can then group or sort by them.

    *A* throws away two bands. *B* orders the bills but doesn't name the bands. *D* breaks the moment new bills arrive.],
)

// ---- Segment 2: filtering -----------------------------------------------------------

#slide(title: [Detail filters, summary filters and prompts])[
  #set text(size: 17pt)
  #table(
    columns: (auto, 1fr, 1fr),
    table.header[Filter][Tests][In the Monday report],
    [Detail filter], [Each row, before it is added up: kept if the condition is true], [Last two weeks; the four cafés; not cancelled],
    [Summary filter], [Each group's total: keeps or drops whole groups], [Only cafés whose sales fell],
    [Prompt], [A filter whose value the reader picks when the report runs], ["Which area?": one report for every area manager],
  )
  #v(6pt)
  Conditions combine with *AND*, *OR* and *NOT*; by default, all must hold.
  #note[IBM, Cognos Analytics 11.1 Reporting User Guide, ch. 11 ("Focusing relational data") and ch. 13: a prompt is a parameter, a control to ask it, and the value given.]
]

#check-slide(
  title: [Detail or summary?],
  [Show only the cafés whose net sales last week were below ₹5 lakh. Which filter?],
  options: (
    [A detail filter: net sales < ₹5 lakh],
    [A summary filter on each café's total: net sales < ₹5 lakh],
    [Sort by net sales, lowest first],
    [A prompt asking for the café],
  ),
  answer: 1,
  why: [*B.* The condition is about a café's *total*, so it tests groups.

    *A* tests each bill, and every bill is below ₹5 lakh, so nothing is removed. *C* orders the cafés but keeps them all. *D* leaves the choice to the reader.],
)

// ---- Segment 3: calculations --------------------------------------------------------

#slide(title: [Calculations])[
  #set text(size: 17pt)
  #table(
    columns: (auto, 1fr, 1fr),
    table.header[Kind][In the Monday report][Worked out as],
    [Per row], [Net amount of each bill], [Amount − discount],
    [Summary], [Each café's net sales last week], [Total of net amount, per café],
    [% growth], [Change on the week before], [(Last week − week before) ÷ week before],
    [% of total], [Each café's share of the area], [Café ÷ area total],
    [Rank], [Each café's position], [Rank of net sales, highest = 1],
  )
  #v(6pt)
  #boxed(accent: true)[Used in many reports? Ask for the calculation to be defined once, in the model: that is L14's *business logic*.]
  #note[IBM, Cognos Analytics 11.1 Reporting User Guide, ch. 11, "Using relational calculations"; the guide gives the same advice about shared calculations and filters.]
]

#worked-slide(
  title: [The Monday report, built],
  aside: fig-monday,
  [*Detail filters:* the last two weeks, the four cafés, cancelled bills out.],
  [*Per row:* net amount = amount − discount.],
  [*Group* by café; *summaries* for each week.],
  [*% growth*, then *sort* by last week, highest first. Thane's −17.6% now stands out.],
)

#activity-slide(title: [The cancellations report], mode: [Pairs], time: [8 min])[
  The operations head's request and the data items you can use are on the next slide. Write the specification.
][
  The filters, grouping, sorting, calculations, summary filter and prompt, in order.
]

#materials-slide(title: [The cancellations report])[
  #whatsapp-text(read("../whatsapp/l17-the-cancellations-report.txt"))
]

#myth-slide(
  [Filtering just hides rows, so it can be done at the end.],
  [A detail filter decides which rows are added up. Filter too late and the totals include what you meant to leave out; filter too early and a percentage can lose the figure it divides by.],
)

// ---- Close -------------------------------------------------------------------

#slide(title: [L17 in three lines])[
  + *Group* so each value shows once with its rows; *sort* so the reader finds the answer first; *custom groups* make bands.
  + *Detail filters* test rows, *summary filters* test group totals, and *prompts* let the reader choose.
  + *Calculations* work per row or on totals: net amount, % growth, % of total, rank. Shared ones belong in the model.
  #pause
  #v(8pt)
  #boxed(accent: true)[*Before you go:* write the filter that keeps only the cafés whose sales fell by more than 5%, and say whether it is a detail or a summary filter.]
]

#reading-slide(
  ([Volitich & Ruppert (2012)], [ch. 10, pp. 233–251], [List reports: grouping, filtering, query calculations, summary lines, prompts]),
  ([IBM, Cognos Analytics 11.1 Reporting User Guide], [ch. 11, pp. 272–273, 283–290, 299–301], [Optional: grouping, detail and summary filters, sorting, calculations]),
)
