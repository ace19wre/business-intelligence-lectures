// L2 · BI architecture and the role of mathematical models.
// Syllabus 1.1 (components, architecture, role of mathematical models).
// Sources: Vercellis (2009) §1.3–1.4.
// Timing and talking points: manual, L2.

#import "../deck.typ": *

// Vercellis's Figure 1.2, redrawn for Kettle & Kulhad: sources, ETL, the
// warehouse and its marts, the methods, and who uses them. The warehouse is
// the piece everything passes through, so it carries the red.
#let fig-architecture = context {
  let c = fig-colors()
  set text(size: 13pt, fill: c.ink)
  let head(body) = text(size: 10pt, tracking: .1em, weight: "medium", fill: c.soft, upper(body))
  let box-of(body, w: 96pt) = box(width: w, align(center, body))
  diagram(
    spacing: (20pt, 12pt),
    node-stroke: .8pt + c.line,
    node-inset: 7pt,
    edge-stroke: .9pt + c.soft,
    node((0, -1), head[Sources], stroke: none),
    node((1, -1), head[ETL], stroke: none),
    node((2, -1), head[Warehouse], stroke: none),
    node((3, -1), head[Marts], stroke: none),
    node((4, -1), head[Methods], stroke: none),
    node((5, -1), head[Users], stroke: none),
    node((0, 0), box-of[Till and UPI], name: <s1>),
    node((0, 1), box-of[Loyalty app], name: <s2>),
    node((0, 2), box-of[Supplier portal], name: <s3>),
    node((0, 3), box-of[Weather, festivals #text(fill: c.soft)[(external)]], name: <s4>, fill: c.fill),
    node((1, 1.5), box-of(w: 56pt)[ETL], name: <etl>),
    node((2, 1.5), box-of(w: 84pt, text(fill: c.accent, weight: "medium")[Data \ warehouse]), name: <dw>, stroke: 1.5pt + c.accent),
    node((3, 0.75), box-of(w: 84pt)[Operations mart], name: <m1>),
    node((3, 2.25), box-of(w: 84pt)[Marketing mart], name: <m2>),
    node((4, 1.5), box-of(w: 100pt)[Reports, cubes \ exploration \ data mining \ optimisation], name: <bi>),
    node((5, 0.75), box-of(w: 84pt)[Area managers], name: <u1>),
    node((5, 2.25), box-of(w: 84pt)[Marketing, founder], name: <u2>),
    edge(<s1>, <etl>, "-|>"),
    edge(<s2>, <etl>, "-|>"),
    edge(<s3>, <etl>, "-|>"),
    edge(<s4>, <etl>, "-|>"),
    edge(<etl>, <dw>, "-|>"),
    edge(<dw>, <m1>, "-|>"),
    edge(<dw>, <m2>, "-|>"),
    edge(<m1>, <bi>, "-|>"),
    edge(<m2>, <bi>, "-|>"),
    edge(<bi>, <u1>, "-|>"),
    edge(<bi>, <u2>, "-|>"),
  )
}

// Vercellis's Figure 1.3: the BI pyramid, via the typart package. Tiers are
// neutral grey in both variants; decisions, the point of it all, are red.
// The descriptions sit in a grid whose rows match the tiers as drawn:
// typart scales the pyramid, so the rows come from its measured height.
#let fig-pyramid = context {
  let c = fig-colors()
  // The apex is too narrow for a label, so "Decisions" is named beside it.
  let tiers = ([], [Optimisation], [Data mining], [Data exploration], [Warehouse and marts], [Data sources])
  let notes = (
    [*Decisions:* the choice, made by people],
    [Choosing the best alternative #text(fill: c.accent)[· active]],
    [Models that learn from data #text(fill: c.accent)[· active]],
    [Queries, reports, statistics, charts · passive],
    [Multidimensional cube analysis],
    [Operational data, documents, external data],
  )
  let figure = pyramid(
    tiers.enumerate().map(((i, t)) => (t, if i == 0 { power-red } else { cool-gray })),
    width: 12.5,
    height: 8.4,
    size: 30pt,
    gap: 0.18,
  )
  let h = measure(figure).height
  let gap = h * 0.18 / 8.4
  let tier = (h - 5 * gap) / 6
  grid(
    columns: (auto, 1fr),
    column-gutter: 18pt,
    align: horizon,
    figure,
    grid(
      rows: (tier,) * 6,
      row-gutter: gap,
      align: left + horizon,
      ..notes.map(n => text(size: 14pt, fill: c.ink, n)),
    ),
  )
}

// Vercellis's Figure 1.5: the cycle of a BI analysis.
#let fig-cycle = context {
  let c = fig-colors()
  set text(size: 19pt, fill: c.ink)
  diagram(
    spacing: (70pt, 64pt),
    node-stroke: .8pt + c.line,
    node-inset: 10pt,
    edge-stroke: 1pt + c.soft,
    node((0, 0), [Analysis], name: <a>),
    node((1, 0), [Insight], name: <i>),
    node((1, 1), [Decision], name: <d>),
    node((0, 1), [Evaluation], name: <e>),
    edge(<a>, <i>, "-|>", bend: 25deg),
    edge(<i>, <d>, "-|>", bend: 25deg),
    edge(<d>, <e>, "-|>", bend: 25deg),
    edge(<e>, <a>, "-|>", bend: 25deg),
  )
}

= BI architecture and the role of mathematical models <sec:architecture>

#warm-up-slide(
  title: [What do you remember from L1?],
  time: [4 min],
  ([Complete: BI turns available data into ... for ...], [information and knowledge, for complex decisions]),
  ([_"Lunch sales at Thane are down 31%."_ Data, information or knowledge?], [information: processed, meaningful, not yet acted on]),
  ([The two words for what BI decisions should be?], [effective and timely]),
  ([BI vs knowledge management: which deals mostly in structured data?], [BI]),
)

#case-slide(
  title: [Every Monday, by 9 am],
  facts: (([4 days], [to answer the Thane question by hand]), ([5], [systems copied into one spreadsheet]), ([40], [cafés that want the same answer weekly])),
)[
  The founder liked the Thane analysis. *"Can every area manager get this every Monday morning, without anyone copying spreadsheets?"*
]

#objectives-slide(
  outcome: [CO1],
  [Describe the three components of a BI architecture, and what ETL does],
  [Place a BI method on the BI pyramid, and say whether it is passive or active],
  [Explain the role of mathematical models and the four phases of a BI analysis],
)

// ---- Segment 1: the architecture -------------------------------------------

#slide(title: [Three components of every BI system])[
  #context {
    let c = fig-colors()
    let part(n, label, body) = block(width: 100%, inset: 12pt, stroke: .8pt + c.line)[
      #block(below: 10pt, text(font: heading-font, bottom-edge: "descender", size: 22pt)[#text(fill: c.accent, n) #label])
      #text(size: 16pt, body)
    ]
    grid(
      columns: (1fr,) * 3,
      column-gutter: 14pt,
      part[1][Data sources][Operational systems (till, app, payroll), documents, and data bought or fetched from outside. Different in origin and format.],
      part[2][Warehouse and marts][Databases built for analysis, filled by *ETL* tools: one central warehouse, smaller marts for departments.],
      part[3][BI methods][Reports, cubes, exploration, time series, data mining, optimisation: what turns the stored data into answers.],
    )
  }
  #note[Vercellis (2009), §1.4.]
]

#slide(title: [Kettle & Kulhad, as a BI architecture])[
  #v(4pt)
  #align(center, fig-architecture)
  #note[After Vercellis (2009), Figure 1.2.]
]

#slide(title: [ETL: extract, transform, load])[
  #table(
    columns: (auto, 1fr, 1.15fr),
    table.header[Step][What it does][At Kettle & Kulhad, every night],
    [*Extract*], [Copy the new data out of each source], [Today's bills from 40 tills; new app sign-ups; supplier deliveries],
    [*Transform*], [Clean it and make it consistent], [The till says `THN-01`, payroll says `Thane W`: both become café 07. Dates to one format. Duplicates removed],
    [*Load*], [Write it into the warehouse], [Append today's rows to the sales tables before 6 am],
  )
  #note[Most of the effort in a BI project goes here: integrating sources that were never designed to fit together (Vercellis §1.4, ch. 3).]
]

#slide(title: [Warehouse or mart?])[
  #context {
    let c = fig-colors()
    let side(label, body, example) = block(width: 100%, inset: 12pt, stroke: .8pt + c.line)[
      #block(below: 12pt, text(font: heading-font, bottom-edge: "descender", size: 24pt, label))
      #block(below: 12pt, text(size: 17pt, body))
      #text(size: 15pt, fill: c.soft, example)
    ]
    grid(
      columns: (1fr, 1fr),
      column-gutter: 18pt,
      side([Data warehouse], [One central store of cleaned, integrated data from every source, kept for analysis.], [Every bill, member and delivery since 2022, all cafés.]),
      side([Data mart], [A smaller store cut from the warehouse for one department or purpose.], [Marketing mart: members, visits and offers for the last 13 months.]),
    )
  }
  #v(8pt)
  Operational systems _run_ the business; the warehouse and marts are for _analysing_ it.
]

#worked-slide(
  title: [One vada pav, till to dashboard],
  intro: [Sunday 8:12 am: the Thane café sells a vada pav for ₹30, paid by UPI.],
  aside: context {
    let c = fig-colors()
    set text(size: 15pt)
    block(width: 100%, inset: 12pt, stroke: .8pt + c.line)[
      #text(size: 12pt, tracking: .1em, weight: "medium", fill: c.soft)[WHICH COMPONENT] \
      Step 1: data source \
      Step 2: ETL \
      Steps 3–4: warehouse, mart \
      Step 5: BI method, delivered
    ]
  },
  [The *till* records a row: café, time, item, price, UPI reference, member ID.],
  [At 2 am on Monday, *ETL* extracts it, turns `THN-01` into café 07, and loads it.],
  [The *warehouse* adds it to daily sales by café, item and hour.],
  [The *operations mart* keeps the last 13 months for area managers.],
  [At 9 am, a *report* on the area manager's phone shows Thane's Sunday breakfast.],
)

#check-slide(
  title: [Which component fixes it?],
  [The till calls the café `THN-01`; payroll calls it `Thane W`. Sales per staff hour come out wrong. Where should this be fixed?],
  options: ([In the till system], [In ETL], [In the dashboard], [In the area manager's head]),
  answer: 1,
  why: [*B. ETL:* making codes consistent across sources is the "transform" step, done once for everyone.

    *A:* the till works fine for running the café. *C, D:* fixing it at the end means every report and every person fixes it again, differently.],
)

#slide(title: [The BI pyramid])[
  #v(2pt)
  #fig-pyramid
  #note[After Vercellis (2009), Figure 1.3.]
]

#slide(title: [Passive and active])[
  #context {
    let c = fig-colors()
    let side(label, body, example) = block(width: 100%, inset: 12pt, stroke: .8pt + c.line)[
      #block(below: 12pt, text(font: heading-font, bottom-edge: "descender", size: 24pt, fill: c.accent, label))
      #block(below: 12pt, text(size: 17pt, body))
      #text(size: 15pt, fill: c.soft, example)
    ]
    grid(
      columns: (1fr, 1fr),
      column-gutter: 18pt,
      side([Passive], [_You_ bring the hypothesis; queries, reports and statistics confirm or reject it.], [Is Thane's lunch drop real? Query lunch bills by week, test the difference.]),
      side([Active], [Models find what you didn't think to ask, or pick the best of many options.], [Data mining: which members look likely to leave? Optimisation: which van routes cover 40 cafés fastest?]),
    )
  }
  #pause
  #v(10pt)
  Up the pyramid, the people change too: database administrators at the bottom, analysts in the middle, *decision makers at the top*. The decision stays theirs.
  #note[Vercellis (2009), §1.4.]
]

#activity-slide(title: [Draw the architecture], mode: [Groups of four], time: [8 min])[
  Eight Kettle & Kulhad systems are on the next slide. Draw them as an architecture in your notebook: boxes from sources to users, with arrows. Label each with its pyramid level.
][
  One drawing per group; one group draws theirs on the board.
]

#materials-slide(title: [Draw the architecture])[
  #whatsapp-text(read("../whatsapp/l2-draw-the-architecture.txt"))
]

// ---- Segment 2: models and the BI cycle ------------------------------------

#slide(title: [Why mathematical models?])[
  A BI system gets its answers through models, from a simple total to an optimisation. Even a spreadsheet model makes you write down how the problem works.
  #v(10pt)
  #table(
    columns: (auto, 1fr),
    table.header[The rational approach][At the central kitchen: puffs for each café],
    [1. Objective and indicators], [Fewer leftover puffs _and_ fewer sell-outs: count both, every day],
    [2. A model], [Links what you decide (*control variables*: puffs sent), what you don't (*parameters*: demand, one-day shelf life) and the indicators],
    [3. What-if analysis], [Heavy rain tomorrow: demand rises about 20%. How many more puffs, and to which cafés?],
  )
  #note[Vercellis (2009), §1.3.]
]

#slide(title: [What a model gives you, beyond the answer])[
  + *Understanding.* Building it forces you to focus on what really drives the problem.
  #pause
  + *Memory.* The knowledge stays in the company when the person who built it leaves.
  #pause
  + *Reuse.* A model built for puffs works, with new numbers, for samosas and pav.
  #note[Vercellis (2009), §1.3.]
]

#slide(title: [The cycle of a BI analysis])[
  #grid(
    columns: (auto, 1fr),
    column-gutter: 30pt,
    align: horizon,
    fig-cycle,
    {
      set text(size: 20pt)
      table(
        columns: (auto, 1fr),
        table.header[Phase][The Thane question],
        [Analysis], [State the problem: lunch sales down~31%],
        [Insight], [Why: the food court. Information becomes knowledge],
        [Decision], [Launch the ₹149 thali],
        [Evaluation], [Lunch bills, visits, member returns after four weeks],
      )
    },
  )
  #note[After Vercellis (2009), Figure 1.5. BI makes the loop faster, so decisions get more effective and more timely.]
]

#check-slide(
  title: [Which phase is this?],
  [Four weeks after the thali launch, the area manager compares lunch bills, visits and member returns with February's. Which phase of the cycle is this?],
  options: ([Analysis], [Insight], [Decision], [Evaluation]),
  answer: 3,
  why: [*D. Evaluation:* measuring the result of a decision, with indicators beyond money alone.

    *A:* analysis is spelling out the problem _before_ deciding. The cycle then starts again: if lunch hasn't recovered, that's the next analysis.],
)

#slide(title: [What makes a BI project work])[
  #context {
    let c = fig-colors()
    let part(label, body, example) = block(width: 100%, height: 100%, inset: 12pt, stroke: .8pt + c.line)[
      #block(below: 10pt, text(font: heading-font, bottom-edge: "descender", size: 22pt, fill: c.accent, label))
      #block(below: 10pt, text(size: 16pt, body))
      #text(size: 14pt, fill: c.soft, example)
    ]
    grid(
      columns: (1fr,) * 3,
      rows: 190pt,
      column-gutter: 14pt,
      part([Technologies], [Faster, cheaper computing and storage; networks; systems that connect.], [A cloud warehouse instead of a laptop full of spreadsheets.]),
      part([Analytics], [Models that go beyond charts: learning and optimisation.], [A churn model, not just a members-by-month chart.]),
      part([People], [Skills to analyse and interpret, and a culture willing to change how it decides.], [Area managers who act on Monday's report.]),
    )
  }
  #note[Vercellis (2009), §1.4.2: the three enabling factors.]
]

#myth-slide(
  [Buy a good BI tool and the job is done.],
  [A tool covers one of three factors. Without clean, integrated data (ETL), models worth running, and people who act on the results, the dashboards just look nice.],
)

#slide(title: [Building one: four phases])[
  #table(
    columns: (auto, 1fr),
    table.header[Phase][Main work],
    [Analysis], [Interview knowledge workers; set objectives, priorities, costs and benefits],
    [Design], [Assess existing systems and the decisions to support; draw up the project plan],
    [Planning], [Detail the functions; check what data exists; design the warehouse and marts; choose the models; build a cheap *prototype*],
    [Implementation and control], [Build the warehouse and marts, metadata and ETL; build the applications; release and test],
  )
  #note[Vercellis (2009), §1.4.3. L6 returns to this for decision support systems.]
]

// ---- Close -------------------------------------------------------------------

#slide(title: [L2 in three lines])[
  + A BI system has three components: *data sources*, a *warehouse and marts* filled by ETL, and *BI methods*.
  + The pyramid climbs from data to decisions: exploration is *passive*, data mining and optimisation are *active*; people make the decision.
  + Models make assumptions explicit and allow what-if questions; each analysis cycles through *analysis, insight, decision, evaluation*.
  #pause
  #v(8pt)
  #boxed(accent: true)[*Before you go:* Monday's dashboard still shows Saturday's sales. Which component do you check first, and why?]
]

#reading-slide(
  ([Vercellis (2009)], [§1.3–1.4, pp. 8–17], [Mathematical models; architecture; the pyramid; the BI cycle]),
  ([Vercellis (2009)], [§3.1–3.2, pp. 45–55], [Optional: data warehouses and ETL in more depth]),
)
