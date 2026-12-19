// L39 · BI in marketing, logistics and production.
// Syllabus 6.3 (BI applications in marketing, logistics, production).
// Sources: Vercellis (2009) §13.1, §14.1–14.3; Sharda, Delen & Turban (2014) §5.3.
// The diagrams are drawn with fletcher; the demand chart with lilaq.
// Timing and talking points: manual, L39.

#import "../deck.typ": *

// Revenue management after Vercellis's Figure 14.2: segments and response
// models feed an optimization that sets the levers.
#let fig-revenue = context {
  let c = fig-colors()
  set text(size: 14pt, fill: c.ink)
  let n(body) = box(width: 132pt, align(center, body))
  diagram(
    spacing: (24pt, 22pt),
    node-shape: rect,
    node-stroke: .8pt + c.line,
    node-inset: 8pt,
    edge-stroke: 1pt + c.soft,
    node((0, 0), n[Segments \ (clustering, L31)], name: <seg>),
    node((0, 1), n[Demand forecast \ (regression, L12)], name: <fc>),
    node((0, 2), n[Response to price \ and offers], name: <resp>),
    node((1, 1), n[*Optimize*], stroke: 1.5pt + c.accent, name: <opt>),
    node((2, 1), n[Prices, offers, \ combos, channels], name: <lev>),
    edge(<seg>, <opt>, "-|>"),
    edge(<fc>, <opt>, "-|>"),
    edge(<resp>, <opt>, "-|>"),
    edge(<opt>, <lev>, "-|>"),
  )
}

// Kettle & Kulhad's supply chain, after Vercellis's Figure 14.1.
#let fig-chain = context {
  let c = fig-colors()
  set text(size: 16pt, fill: c.ink)
  diagram(
    spacing: (34pt, 20pt),
    node-shape: rect,
    node-stroke: .8pt + c.line,
    node-inset: 8pt,
    edge-stroke: 1pt + c.soft,
    node((0, 0), [Suppliers], name: <sup>),
    node((1, 0), [*Central kitchen*], stroke: 1.5pt + c.accent, name: <kit>),
    node((2, 0), [Vans], name: <van>),
    node((3, 0), [40 cafés], name: <cafe>),
    node((4, 0), [Customers], name: <cus>),
    edge(<sup>, <kit>, "-|>"),
    edge(<kit>, <van>, "-|>"),
    edge(<van>, <cafe>, "-|>"),
    edge(<cafe>, <cus>, "-|>"),
  )
}

// Diwali week: demand by day against the kitchen's capacity (red line).
#let fig-demand = context {
  let c = fig-colors()
  set text(size: 13pt, fill: c.ink)
  show: lq.set-diagram(fill: none, xaxis: (mirror: false), yaxis: (mirror: false))
  show lq.selector(lq.spine): set line(stroke: c.soft)
  lq.diagram(
    width: 8.6cm,
    height: 5.6cm,
    xlim: (-0.6, 3.6),
    ylim: (0, 4000),
    ylabel: [Samosas],
    xaxis: (ticks: ((0, [Mon]), (1, [Tue]), (2, [Wed]), (3, [Thu])), subticks: none),
    yaxis: (ticks: (0, 1000, 2000, 3000, 4000), subticks: none),
    lq.bar(range(4), (2400, 2600, 3400, 3600), width: 0.6, fill: c.fill, stroke: .8pt + c.ink),
    lq.plot((-0.6, 3.6), (3000, 3000), mark: none, stroke: (paint: c.accent, thickness: 2pt, dash: "dashed")),
    lq.place(-0.5, 3330, align: left, text(size: 12pt, fill: c.accent)[capacity 3,000]),
  )
}

// Diwali week at the central kitchen: demand above capacity on Wednesday and
// Thursday, met by making ahead and carrying stock.
#let fig-plan = context {
  let c = fig-colors()
  set text(size: 16pt)
  let hot(body) = text(fill: c.accent, weight: "bold", body)
  table(
    columns: (auto, 1fr, 1fr, 1fr),
    align: (left, right, right, right),
    table.header[Day][Demand][Make][Stock after],
    [Mon], [2,400], [3,000], [600],
    [Tue], [2,600], [3,000], [1,000],
    [Wed], hot[3,400], [3,000], [600],
    [Thu], hot[3,600], [3,000], [0],
    [*Total*], [*12,000*], [*12,000*], [],
  )
}

// Three ways to find Wednesday's and Thursday's extra 1,000 samosas, costed.
#let fig-options = context {
  let c = fig-colors()
  set text(size: 15pt)
  let hot(body) = text(fill: c.accent, weight: "bold", body)
  table(
    columns: (auto, auto, auto),
    align: (left, left, right),
    table.header[Option][Cost][₹],
    [*Stock*], [2,200 samosa-nights × ₹0.50], hot[1,100],
    [Overtime], [1,000 extra × ₹3], [3,000],
    [Lost sales], [1,000 × ₹8 margin], [8,000],
  )
}

= BI in marketing, logistics and production <sec:marketing-logistics>

#warm-up-slide(
  title: [What do you remember from L10 to L38?],
  time: [4 min],
  ([Lift in L29 told marketing...?], [how much better the ranked list finds leavers than chance (L29)]),
  ([A reorder point is...?], [use while waiting for delivery, plus safety stock (L38)]),
  ([The van routes in L10 were drawn as...?], [a graph: the kitchen and cafés as nodes, minutes on edges (L10)]),
  ([Prescriptive analytics asks...?], [what should we do? (L35)]),
)

#case-slide(
  title: [Diwali week],
  facts: (([12,000], [samosas wanted, Monday to Thursday]), ([3,000], [the kitchen can make a day]), ([3,600], [wanted on Thursday alone])),
)[
  Marketing plans a Diwali offer; the central kitchen must feed 40 cafés; the vans must get it all there. Thursday's demand is more than the kitchen can make in a day. *Predict: how can the kitchen still meet it?*
]

#objectives-slide(
  outcome: [CO5 · CO6],
  [Describe BI in marketing: targeting, market baskets and revenue management],
  [Describe BI in logistics: the supply chain and its total cost],
  [Plan production across days with capacity, stock, overtime or backlog, at the lowest cost],
)

// ---- Segment 1: marketing ---------------------------------------------------------

#slide(title: [BI in marketing])[
  #set text(size: 17pt)
  #table(
    columns: (auto, 1fr),
    table.header[Use][At Kettle & Kulhad],
    [*Targeting*], [Send the Diwali offer to the members the model ranks highest (lift, L29)],
    [*Market basket*], [Build the festive combo from strong rules (L33–L34)],
    [*Web and app*], [Which app screens lead to orders (L12's Markov chain)],
    [*Revenue management*], [Price by time: happy-hour chai, festival pricing (L12)],
  )
  #note[Vercellis (2009), §13.1.8–13.1.9 (market basket, web mining) and §14.3; Sharda, Delen & Turban (2014), §5.3 on retailing.]
]

#slide(title: [Revenue management])[
  #set text(size: 17pt)
  #align(center, fig-revenue)
  #v(6pt)
  The right offer, to the right segment, through the right channel, at the right time and price. It suits products that *perish*, cost little to serve once more, and can be *priced by time*: airline seats, hotel rooms, tonight's samosas.
  #note[Vercellis (2009), §14.3–14.3.1 and Figure 14.2. Sharda's travel-industry example calls it yield management.]
]

#check-slide(
  title: [Where does revenue management fit?],
  [Which Kettle & Kulhad product suits revenue management best?],
  options: (
    [Packaged tea leaves, which keep for a year],
    [Fresh samosas at 9 pm, which are thrown away at closing],
    [Bottled water, sold at the printed price],
    [Gift cards, sold at face value],
  ),
  answer: 1,
  why: [*B.* It perishes tonight, one more costs almost nothing to sell, and its price can change by the hour: a 9 pm discount earns something instead of nothing.

    *A* keeps, so there is no hurry to sell. *C* and *D* have fixed prices.],
)

// ---- Segment 2: logistics and production -----------------------------------------------

#slide(title: [BI in logistics])[
  #set text(size: 17pt)
  #align(center, fig-chain)
  #v(4pt)
  Every link adds a cost: buying, making, holding stock, transport. The plan minimizes their *total*.
  #v(4pt)
  #table(
    columns: (auto, 1fr),
    table.header[Decision][BI's part],
    [How much to make and hold], [Forecast demand by café and day; plan within capacity],
    [Which van goes where], [Shortest routes over the café graph (L10)],
    [Perishable stock], [Track shelf life; move stock before it expires],
  )
  #note[Vercellis (2009), §14.1, Figure 14.1: optimizing each phase alone does not give the lowest total cost of the chain.]
]

#slide(title: [Tactical planning])[
  #grid(
    columns: (auto, 1fr),
    column-gutter: 24pt,
    align: horizon,
    fig-demand,
    [
      #set text(size: 17pt)
      Decide how much to *make* each day, and how much to *hold*:
      #v(4pt)
      - Make + last night's stock − tonight's stock = today's demand.
      - Make ≤ capacity.
      - Lowest total cost of making and holding.
      #v(4pt)
      Wednesday and Thursday are above the line.
    ],
  )
  #note[Vercellis (2009), §14.2.1, model (14.1): a linear optimization, solved quickly even with millions of variables.]
]

#worked-slide(
  title: [Planning Diwali week],
  aside: fig-plan,
  [Demand totals 12,000, exactly four days at 3,000: enough, if spread out.],
  [Make 3,000 every day. Monday and Tuesday build *stock*.],
  [Wednesday and Thursday draw it down: 600 left, then 0.],
  [This is the *only* plan with stock alone: every day runs at capacity.],
)

#worked-slide(
  title: [Three ways to meet the peak],
  intro: [Wednesday and Thursday need 1,000 more than they can make. Holding a samosa overnight costs ₹0.50; overtime, ₹3 a samosa; a lost sale, the ₹8 margin.],
  aside: fig-options,
  [*Stock:* 600 + 1,000 + 600 + 0 = 2,200 samosa-nights: *₹1,100*.],
  [*Overtime:* make 400 extra on Wednesday and 600 on Thursday: ₹3,000.],
  [*Turn customers away:* 1,000 lost sales: ₹8,000.],
  [Stock wins *here*, because frozen samosas keep. Fresh chai can't be stocked.],
)

#check-slide(
  title: [Backlog or lost sale?],
  [Andheri runs out of samosas at 6 pm on Thursday. The customer buys a vada pav next door instead. What has happened?],
  options: (
    [A backlog: the order is met the next day],
    [A lost sale: the demand is gone],
    [Extra capacity was used],
    [The safety stock was used],
  ),
  answer: 1,
  why: [*B.* A customer walking out is a lost sale, the usual case when selling to consumers.

    *A* happens with business orders that can wait (a catering order delivered Friday). *C* would have made more. *D* ran out: it was already used.],
)

#slide(title: [BI in production])[
  #set text(size: 17pt)
  - *Tactical planning:* how much to make each period, within capacity, at the lowest cost (the worked examples).
  - *Bill of materials:* each samosa needs flour, potato, oil: plan the ingredients from the production plan.
  - *Machines:* sensor data predicts a fryer failure before it happens.
  - *Quality:* find patterns behind batches that come out wrong.
  #note[Vercellis (2009), §14.2.6 (bill of materials); Sharda, Delen & Turban (2014), §5.3 on manufacturing and production.]
]

#activity-slide(title: [Plan the festival week], mode: [Pairs], time: [8 min])[
  Demand for five days and the kitchen's capacity are on the next slide. Make a plan.
][
  How much to make each day, the stock each night, and one marketing step.
]

#materials-slide(title: [Plan the festival week])[
  #whatsapp-text(read("../whatsapp/l39-plan-the-festival-week.txt"))
]

#myth-slide(
  [A plan is only as good as a perfect forecast.],
  [Forecasts are always a little wrong. Plans keep safety stock and are rerun as new sales come in, each day.],
)

// ---- Close -------------------------------------------------------------------

#slide(title: [L39 in three lines])[
  + Marketing uses BI to target, bundle and price: lift, rules, *revenue management* for what perishes.
  + Logistics plans the whole supply chain at the lowest *total* cost: what to make and hold, and which van goes where.
  + Production plans within capacity, using *stock*, *extra capacity* or *backlogging*, whichever costs least.
  #pause
  #v(8pt)
  #boxed(accent: true)[*Before you go:* how would a better forecast change the Diwali plan?]
]

#reading-slide(
  ([Vercellis (2009)], [§14.1–14.3, pp. 361–376], [Supply chain optimization; logistics planning models; revenue management]),
  ([Vercellis (2009)], [§13.1, pp. 320–338], [Relational marketing]),
  ([Sharda, Delen & Turban (2014)], [§5.3, pp. 231–234], [Data mining applications: retailing and logistics, manufacturing]),
)
