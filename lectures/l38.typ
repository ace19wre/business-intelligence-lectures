// L38 · BI in operations, inventory, HR and CRM.
// Syllabus 6.2 (BI in operations management, inventory management, HR management, CRM).
// Sources: Sharda, Delen & Turban (2014) §5.3; Vercellis (2009) §13.1.
// The charts are drawn with lilaq.
// Timing and talking points: manual, L38.

#import "../deck.typ": *

// Bills an hour at Andheri on an ordinary Tuesday and on an IPL match night;
// the match night (red) needs four baristas at its peak, not two.
#let fig-hours = context {
  let c = fig-colors()
  set text(size: 13pt, fill: c.ink)
  show: lq.set-diagram(fill: none, xaxis: (mirror: false), yaxis: (mirror: false))
  show lq.selector(lq.spine): set line(stroke: c.soft)
  let hrs = (5, 6, 7, 8, 9, 10)
  lq.diagram(
    width: 9.4cm,
    height: 5.6cm,
    xlim: (4.5, 11.8),
    ylim: (0, 125),
    xlabel: [Evening hour (pm)],
    ylabel: [Bills an hour],
    xaxis: (ticks: hrs, subticks: none),
    yaxis: (ticks: (0, 30, 60, 90, 120), subticks: none),
    lq.plot(hrs, (40, 55, 60, 50, 35, 20), color: c.soft, stroke: 1.6pt, mark-size: 6pt),
    lq.plot(hrs, (35, 50, 85, 110, 95, 45), color: c.accent, stroke: 2pt, mark-size: 6pt),
    lq.place(10.2, 20, align: left, text(size: 12pt, fill: c.soft)[Tuesday]),
    lq.place(10.2, 45, align: left, text(size: 12pt, fill: c.accent)[IPL night]),
  )
}

// Milk stock at Andheri over nine days: 120 litres used a day, an order of
// 360 litres placed at the reorder point (150) arrives a day later. The
// safety stock (30) is what is left when each delivery arrives.
#let fig-sawtooth = context {
  let c = fig-colors()
  set text(size: 13pt, fill: c.ink)
  show: lq.set-diagram(fill: none, xaxis: (mirror: false), yaxis: (mirror: false))
  show lq.selector(lq.spine): set line(stroke: c.soft)
  lq.diagram(
    width: 9.4cm,
    height: 5.6cm,
    xlim: (0, 12),
    ylim: (0, 420),
    xlabel: [Day],
    ylabel: [Milk in stock (litres)],
    xaxis: (ticks: (0, 3, 6, 9), subticks: none),
    yaxis: (ticks: (0, 150, 390), subticks: none),
    lq.plot((0, 9), (150, 150), mark: none, stroke: (paint: c.accent, thickness: 1.6pt, dash: "dashed")),
    lq.plot((0, 9), (30, 30), mark: none, stroke: (paint: c.soft, thickness: 1pt, dash: "dotted")),
    lq.plot((0, 3, 3, 6, 6, 9), (390, 30, 390, 30, 390, 30), mark: none, stroke: 2pt + c.ink),
    lq.scatter((2, 5, 8), (150, 150, 150), color: c.accent, size: (90, 90, 90)),
    lq.place(9.2, 150, align: left + horizon, text(size: 12pt, fill: c.accent)[reorder point]),
    lq.place(9.2, 30, align: left + horizon, text(size: 12pt, fill: c.soft)[safety stock]),
  )
}

// The milk reorder point for one café.
#let fig-reorder = context {
  let c = fig-colors()
  set text(size: 16pt)
  let hot(body) = text(fill: c.accent, weight: "bold", body)
  table(
    columns: (1fr, auto),
    align: (left, right),
    table.header[Andheri, milk][Litres],
    [Average use a day], [120],
    [Days for a delivery to arrive], [× 1],
    [Use while waiting], [120],
    [Safety stock, for a busy day], [\+ 30],
    [*Reorder point*], hot[150],
  )
}

// A member's cumulative value to the company over time, after Vercellis's
// Figure 13.10: a loss while being won, profit once a member, flat after leaving.
#let fig-lifetime = context {
  let c = fig-colors()
  set text(size: 13pt, fill: c.ink)
  show: lq.set-diagram(fill: none, xaxis: (mirror: false), yaxis: (mirror: false))
  show lq.selector(lq.spine): set line(stroke: c.soft)
  lq.diagram(
    width: 9.4cm,
    height: 5.6cm,
    xlim: (0, 10),
    ylim: (-5, 10),
    xlabel: [Time],
    ylabel: [Value so far],
    xaxis: (ticks: none),
    yaxis: (ticks: ((0, [0]),), subticks: none),
    lq.plot((0, 10), (0, 0), mark: none, stroke: (paint: c.soft, thickness: 1pt)),
    lq.plot((0, 1, 2, 3, 5, 7, 8.5, 10), (0, -1.2, -2, -1.2, 2.5, 6, 8, 8), mark: none, stroke: 2pt + c.ink),
    lq.scatter((2, 8.5), (-2, 8), color: c.accent, size: (90, 90)),
    lq.place(2.6, -2.5, align: left, text(size: 12pt)[joins]),
    lq.place(0.25, -3.9, align: left, text(size: 12pt, fill: c.soft)[acquisition]),
    lq.place(5.2, 5.6, align: right, text(size: 12pt, fill: c.soft)[cross-selling, retention]),
    lq.place(8.5, 9.3, text(size: 12pt, fill: c.accent)[leaves]),
  )
}

// One regular's value, and what the win-back voucher costs against it.
#let fig-value = context {
  let c = fig-colors()
  set text(size: 16pt)
  let hot(body) = text(fill: c.accent, weight: "bold", body)
  table(
    columns: (1fr, auto),
    align: (left, right),
    table.header[A Gold regular][₹],
    [Visits a month × bill], [8 × 150],
    [Margin at 40%], [480 a month],
    [A year], [5,760],
    [*Three more years*], hot[17,280],
    [Win-back voucher (L28)], [150],
  )
}

= BI in operations, inventory, HR and CRM <sec:functions>

#warm-up-slide(
  title: [What do you remember from L6 to L37?],
  time: [4 min],
  ([An ERP is built to...?], [run the day's transactions (L37)]),
  ([The kitchen DSS decided...?], [how many pav, puffs and samosas to make tonight (L6)]),
  ([Recall in the churn model counts...?], [leavers caught (L29)]),
  ([A dashboard shows...?], [many indicators on one page, often red, amber or green (L14)]),
)

#case-slide(
  title: [Four managers, one warehouse],
  facts: (([4], [managers with questions]), ([1], [warehouse]), ([0], [new data to collect])),
)[
  The operations head, the kitchen manager, the HR manager and the loyalty manager each bring the analytics team a question. All four can be answered from data the company already has. *Predict: what would each of them ask?*
]

#objectives-slide(
  outcome: [CO5 · CO6],
  [Match questions in operations, inventory, HR and CRM to data and methods],
  [Work out a reorder point for inventory],
  [Describe CRM's analytics: acquisition, retention, cross-selling, lifetime value],
)

// ---- Segment 1: operations and inventory -----------------------------------------------

#slide(title: [BI in four functions])[
  #set text(size: 16pt)
  #table(
    columns: (auto, 1fr, 1fr, 1fr),
    table.header[Function][Question][Data][Method],
    [*Operations*], [How many staff at each café during IPL evenings?], [Bills by hour, match fixtures], [Forecasting (L8), dashboards (L14)],
    [*Inventory*], [How much milk and pav to hold?], [Sales, wastage, deliveries], [Forecasts, reorder points],
    [*HR*], [Which baristas are likely to quit?], [Rosters, pay, attendance, exit records], [Classification, as for churn (L28–L30)],
    [*CRM*], [Who will leave, in what segments, buying what?], [Members, bills, app], [Module 5: churn, clusters, rules],
  )
  #note[Sharda, Delen & Turban (2014), §5.3: CRM, inventory levels in retailing, and employee attrition are among their examples.]
]

#slide(title: [Operations: staff to the forecast])[
  #grid(
    columns: (auto, 1fr),
    column-gutter: 24pt,
    align: horizon,
    fig-hours,
    [
      #set text(size: 17pt)
      Bills by hour, from the tills, joined with the IPL fixture list.
      #v(6pt)
      One barista handles about 30 bills an hour: two at Tuesday's peak, *four* at 8 pm on a match night.
      #v(6pt)
      #boxed(accent: true)[Forecast the hour, then roster for it: no long queues, no idle staff.]
    ],
  )
  #note[Sharda, Delen & Turban (2014), §5.3: forecast demand at different locations to allocate limited resources.]
]

#slide(title: [Inventory: the reorder point])[
  #grid(
    columns: (auto, 1fr),
    column-gutter: 24pt,
    align: horizon,
    fig-sawtooth,
    [
      #set text(size: 17pt)
      Stock falls as milk is used. When it reaches the *reorder point* (red dots), order.
      #v(6pt)
      The order arrives just as stock reaches the *safety stock*, kept for a busier day than average.
      #v(6pt)
      Too high: milk spoils. Too low: no chai.
    ],
  )
  #note[Sharda, Delen & Turban (2014), §5.3: predict sales at each location to set inventory levels. The reorder point itself is standard inventory practice, not from the books.]
]

#worked-slide(
  title: [When to order milk],
  aside: fig-reorder,
  [Andheri uses about 120 litres a day; a delivery takes a day to arrive.],
  [So it uses 120 litres while waiting for an order.],
  [Add 30 litres of safety stock for a busier day than average.],
  [*Reorder* when stock falls to *150 litres*. BI keeps the 120 and the 30 up to date.],
)

// ---- Segment 2: HR -----------------------------------------------------------------

#slide(title: [HR: churn, for staff])[
  #set text(size: 17pt)
  #table(
    columns: (auto, 1fr, 1fr),
    table.header[][Members (L28)][Baristas],
    [Target], [Left last year, or stayed?], [Resigned, or stayed?],
    [Attributes], [Visits, trend, app use, tier], [Shifts, pay, commute, months served, manager],
    [Action], [₹150 win-back voucher], [A talk, a rota change, a raise],
  )
  #v(6pt)
  #boxed(accent: true)[Same method, same evaluation (L29). Ask *why* they leave too: the root causes, not only the names.]
  #note[Sharda, Delen & Turban (2014), §5.3: "identifying and acting on the root causes for attrition" of employees.]
]

#check-slide(
  title: [Which method?],
  [The HR manager asks: "Which baristas are likely to resign in the next three months?" Which Module 5 method fits?],
  options: (
    [Clustering],
    [Classification, trained on past staff who stayed or left],
    [Association rules],
    [A dashboard of current headcount],
  ),
  answer: 1,
  why: [*B.* A target (resigned or stayed) is known for past staff: the same problem as member churn.

    *A* finds groups but predicts nothing. *C* finds things that occur together. *D* describes today, it doesn't predict.],
)

// ---- Segment 3: CRM ---------------------------------------------------------------

#slide(title: [CRM: relational marketing])[
  #set text(size: 17pt)
  #table(
    columns: (auto, 1fr, 1fr),
    table.header[Aim][Question][Module 5 tool],
    [*Acquisition*], [Which prospects will join?], [Classification (L28–L30)],
    [*Retention*], [Who is about to leave?], [The churn model (L28–L30)],
    [*Cross-selling, up-selling*], [What else will a member buy?], [Classification, rules (L33–L34)],
    [*Segmentation*], [Which members are alike?], [Clustering (L31–L32)],
    [*Lifetime value*], [What is a member worth over the years?], [Visits × bill × margin × years],
  )
  #note[Vercellis (2009), §13.1: relational marketing, lifetime value, acquisition, retention, cross-selling and market basket analysis.]
]

#slide(title: [A member's lifetime])[
  #grid(
    columns: (auto, 1fr),
    column-gutter: 24pt,
    align: horizon,
    fig-lifetime,
    [
      #set text(size: 17pt)
      Winning a member costs money first: offers, ads, a free first chai.
      #v(6pt)
      Once a member, each visit adds value; cross-selling and retention keep the curve rising.
      #v(6pt)
      #boxed(accent: true)[CRM's aim: a longer, steeper curve for each member.]
    ],
  )
  #note[Vercellis (2009), §13.1.3, Figure 13.10: the lifetime of a customer, from prospect to churner.]
]

#worked-slide(
  title: [What is a regular worth?],
  aside: fig-value,
  [A Gold member visits 8 times a month, at ₹150 a bill.],
  [At a 40% margin, that is ₹480 a month, *₹5,760 a year*.],
  [If she stays three more years: *₹17,280*.],
  [Against that, a ₹150 voucher to keep her is cheap: score by risk *and* value.],
)

#check-slide(
  title: [Where should the money go?],
  [Marketing has ₹1 lakh for next month. Which use is usually the best value?],
  options: (
    [Ads to win new members],
    [Offers to valuable members the churn model says are at risk],
    [The same offer to all 2.1 lakh members],
    [Win-back offers to members who left last year],
  ),
  answer: 1,
  why: [*B.* Keeping a member at risk usually costs far less than winning a new one or winning one back: Vercellis puts it at 5 to 9 times less.

    *A* and *D* are the costly routes. *C* spends most of it on members who would stay anyway.],
)

#activity-slide(title: [Brief the four managers], mode: [Pairs], time: [8 min])[
  Four managers' questions are on the next slide. Plan an answer to each.
][
  For each: the data, the method, and one measure to track.
]

#materials-slide(title: [Brief the four managers])[
  #whatsapp-text(read("../whatsapp/l38-brief-the-four-managers.txt"))
]

#myth-slide(
  [BI is for sales and marketing.],
  [The same data and methods schedule staff, set stock levels and warn of resignations. Churn is churn, whether the one leaving is a member or a barista.],
)

// ---- Close -------------------------------------------------------------------

#slide(title: [L38 in three lines])[
  + Operations, inventory, HR and CRM each turn a question into data and a method: staff to the forecast, predict who resigns.
  + Inventory: reorder at expected use while waiting plus safety stock; BI keeps the numbers current.
  + CRM is Module 5 in practice: acquisition, retention, cross-selling, segments, and *lifetime value* to decide whom to keep.
  #pause
  #v(8pt)
  #boxed(accent: true)[*Before you go:* which of the four functions would you start with at Kettle & Kulhad, and why?]
]

#reading-slide(
  ([Sharda, Delen & Turban (2014)], [§5.3, pp. 231–234], [Data mining applications, by industry]),
  ([Vercellis (2009)], [§13.1, pp. 320–338], [Relational marketing: lifetime value, acquisition, retention, cross-selling]),
)
