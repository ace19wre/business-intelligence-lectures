// L6 · Building a DSS, how decision makers decide, and the Module 1 recap.
// Syllabus 1.2 (DSS development; common strategies and approaches of
// decision makers). Sources: Vercellis (2009) §2.5 and §2.2.4.
// Timing and talking points: manual, L6.

#import "../deck.typ": *

// Vercellis's Figure 2.10: the phases of DSS development. Solid arrows are
// the logical flow; dashed ones going back are revisions.
#let fig-development = context {
  let c = fig-colors()
  set text(size: 20pt, fill: c.ink)
  diagram(
    spacing: (48pt, 34pt),
    node-shape: rect,
    node-stroke: .8pt + c.line,
    node-inset: 10pt,
    edge-stroke: 1pt + c.soft,
    node((0, 0), [Planning], name: <p>),
    node((1, 0), [Analysis], name: <a>),
    node((2, 0), [Design], name: <d>),
    node((3, 0), text(fill: c.accent)[Implementation], stroke: 1.5pt + c.accent, name: <i>),
    edge(<p>, <a>, "-|>"),
    edge(<a>, <d>, "-|>"),
    edge(<d>, <i>, "-|>"),
    edge(<a>, <p>, "-|>", bend: 40deg, stroke: (paint: c.soft, dash: "dashed")),
    edge(<d>, <a>, "-|>", bend: 40deg, stroke: (paint: c.soft, dash: "dashed")),
    edge(<i>, <d>, "-|>", bend: 40deg, stroke: (paint: c.soft, dash: "dashed"), text(size: 12pt, fill: c.soft)[revisions]),
  )
}

// Module 1 on one page: one box per lecture, with the links worth drawing
// on the board in the recap.
#let fig-module-map = context {
  let c = fig-colors()
  set text(size: 14pt, fill: c.ink)
  let lec(n, body) = box(width: 168pt, align(center)[#text(font: body-font, weight: "medium", size: 16pt, fill: c.accent, bottom-edge: "descender", n) \ #body])
  let link(body) = text(size: 12pt, fill: c.soft, body)
  diagram(
    spacing: (64pt, 46pt),
    node-shape: rect,
    node-stroke: .8pt + c.line,
    node-inset: 8pt,
    edge-stroke: .9pt + c.soft,
    node((0, 0), lec[L1][data → information → knowledge; effective, timely decisions], name: <l1>),
    node((1, 0), lec[L2][architecture, ETL, warehouse; the pyramid; models; the BI cycle], name: <l2>),
    node((2, 0), lec[L3][users and KPIs; the future of BI; ethics, DPDP], name: <l3>),
    node((0, 1), lec[L4][systems; five phases of a decision; types of decision], name: <l4>),
    node((1, 1), lec[L5][from data processing to DSS; data, models, interface], name: <l5>),
    node((2, 1), lec[L6][building a DSS; rational and bounded decisions], name: <l6>),
    edge(<l1>, <l2>, "-|>", link[needs]),
    edge(<l2>, <l3>, "-|>", link[serves]),
    edge(<l1>, <l4>, "-|>", link[knowledge feeds], label-side: left),
    edge(<l4>, <l5>, "-|>", link(align(center)[supported \ by])),
    edge(<l5>, <l6>, "-|>", link[built by]),
    edge(<l2>, <l5>, "-|>", link[DSS sits on], label-side: left),
  )
}

= Building a DSS, how decision makers decide, and the Module 1 recap <sec:building-and-recap>

#warm-up-slide(
  title: [What do you remember from L4 and L5?],
  time: [4 min],
  ([The three parts of a basic DSS?], [data, models, interface]),
  ([What sets a DSS apart from an information system?], [mathematical models]),
  ([_"Whether to open in Bengaluru."_ Nature and scope?], [unstructured, strategic]),
  ([The till that records each sale is which kind of system?], [data (transaction) processing]),
)

#case-slide(
  title: [11 pm at the central kitchen],
  facts: (([40], [cafés to supply by 7 am]), ([6], [items: pav, puffs, samosas and more]), ([₹18,000], [of snacks thrown away on an average day])),
)[
  Every night the kitchen manager decides how much of each item to make, from memory and a notebook. *The founder wants a DSS for it. How do you build one?*
]

#objectives-slide(
  outcome: [CO1],
  [Describe the phases of developing a DSS, and why DSS projects succeed or fail],
  [Compare rational and political approaches, and absolute and bounded rationality],
  [Connect the ideas of Module 1, and answer an exam question on them],
)

// ---- Segment 1: building a DSS ----------------------------------------------

#slide(title: [Four phases of DSS development])[
  #v(8pt)
  #align(center, fig-development)
  #v(10pt)
  #table(
    columns: (auto, 1fr),
    table.header[Phase][The question it answers],
    [Planning], [*Why* build it? A feasibility study: objectives, users, benefits, time, cost],
    [Analysis], [*What* should it do, and who uses it, when and how?],
    [Design], [*How* will it work? Architecture, screens, and whether to make or buy],
    [Implementation], [Build, test, install, and manage the change],
  )
  #note[After Vercellis (2009), §2.5 and Figure 2.10.]
]

#slide(title: [Build it in small pieces])[
  *Rapid prototyping:* instead of the whole system at once, build a series of small, working subsystems, one after another.
  #v(8pt)
  #pause
  - Each piece is ready sooner, and users can test it for real
  - Design mistakes show up early, when they're cheap to fix
  - If the prototype misses what users need, the project can stop early
  #pause
  #v(8pt)
  #boxed(accent: true)[Week 1: tomorrow's puffs for five cafés. Week 4: all items, five cafés. Week 8: all 40 cafés.]
  #note[Vercellis (2009), §2.5. Agile methods follow the same idea.]
]

#slide(title: [Why DSS projects succeed or fail])[
  #context {
    let c = fig-colors()
    let part(label, body, example) = block(width: 100%, height: 100%, inset: 12pt, stroke: .8pt + c.line)[
      #block(below: 10pt, text(font: heading-font, bottom-edge: "descender", size: 22pt, fill: c.accent, label))
      #block(below: 10pt, text(size: 16pt, body))
      #text(size: 14pt, fill: c.soft, example)
    ]
    grid(
      columns: (1fr,) * 3,
      rows: 224pt,
      column-gutter: 14pt,
      part([Integration], [Many tools, models and people must fit together; a *system integrator* who understands all of them is essential.], [Someone who knows the till data, the forecast model _and_ the kitchen.]),
      part([Involvement], [The people who will use it must help build it, or they'll reject it as alien.], [The kitchen manager tests every prototype.]),
      part([Uncertainty], [Cost is rarely the problem; uncertainty is. Prototypes and early tests reduce it.], [Five cafés first, not forty.]),
    )
  }
  #note[Vercellis (2009), §2.5: the critical success factors.]
]

#check-slide(
  title: [What went wrong?],
  [The IT team built the kitchen DSS on its own and handed it over. Three months later, the kitchen manager still plans from her notebook. Which success factor was missed?],
  options: ([Integration], [Involvement], [Uncertainty], [Cost]),
  answer: 1,
  why: [*B. Involvement:* she wasn't part of building it, so she sees it as someone else's tool.

    *D:* Vercellis notes cost is rarely the deciding factor; better decisions usually outweigh it. Treating a DSS as "just an IT project" is the classic mistake.],
)

#activity-slide(title: [Plan the kitchen DSS], mode: [Groups of four], time: [8 min])[
  Four questions, one per development phase, are on the next slide. Answer them for a DSS that plans tonight's cooking for 40 cafés.
][
  Four short answers in your notebook, and the first prototype you'd build.
]

#materials-slide(title: [Plan the kitchen DSS])[
  #whatsapp-text(read("../whatsapp/l6-plan-the-kitchen-dss.txt"))
]

#slide(title: [One answer: the kitchen DSS])[
  #table(
    columns: (auto, 1fr),
    table.header[Phase][For the central kitchen],
    [Planning], [Cut waste and sell-outs; users: the kitchen manager, area managers. Worth it if waste falls by a third],
    [Analysis], [The plan is made at 11 pm, from tomorrow's forecast per café; data: bills by hour, weather, festivals, oven capacity],
    [Design], [One screen: quantities per café and item, which the manager can change. Buy the forecasting tool; build the planner],
    [Implementation], [Start with puffs for five cafés; involve the kitchen manager from day one],
  )
  #note[Compare it with your group's plan. There is more than one good answer.]
]

// ---- Segment 2: how decision makers decide ----------------------------------

#slide(title: [Two approaches to deciding])[
  #context {
    let c = fig-colors()
    let side(label, body, dss) = block(width: 100%, inset: 12pt, stroke: .8pt + c.line)[
      #block(below: 12pt, text(font: heading-font, bottom-edge: "descender", size: 24pt, fill: c.accent, label))
      #block(below: 12pt, text(size: 17pt, body))
      #text(size: 15pt, fill: c.soft, dss)
    ]
    grid(
      columns: (1fr, 1fr),
      column-gutter: 18pt,
      side([Rational], [Weighs economic, technical, legal, ethical, procedural and political factors; sets criteria; picks the best option.], [A DSS helps actively, with models, and passively, with information.]),
      side([Political-organisational], [More instinctive, less systematic: no clearly defined alternatives or criteria, much negotiation.], [A DSS can only help passively: timely information, support for discussion.]),
    )
  }
  #note[Vercellis (2009), §2.2.4.]
]

#slide(title: [Absolute or bounded rationality?])[
  #table(
    columns: (auto, 1fr, 1fr),
    table.header[][Absolute rationality][Bounded rationality],
    [Idea], [All indicators reduce to *one* criterion, usually money], [Several criteria that can't be merged; an option is *good enough* if each meets its threshold],
    [Method], [Optimisation: find the best], [Check thresholds: accept a satisfactory option],
    [Kitchen plan], [Put a rupee cost on waste and on each sell-out; minimise the total], [Any plan with waste under 5%, no café sold out before 5 pm, within oven capacity],
  )
  #v(6pt)
  Most real decisions in companies are made with *bounded* rationality.
  #note[Vercellis (2009), §2.2.4. Herbert Simon called accepting the first good-enough option "satisficing".]
]

#check-slide(
  title: [Which kind of rationality?],
  [The kitchen manager accepts the first plan where waste is under 5% and no café sells out before 5 pm, without looking for a cheaper one. Which approach is this?],
  options: ([Absolute rationality], [Bounded rationality], [Political-organisational], [No rationality at all]),
  answer: 1,
  why: [*B. Bounded:* several criteria, each with a threshold; the first plan that meets them all is accepted.

    *A* would turn waste and sell-outs into one rupee figure and search for the minimum. *D:* thresholds are a rational method, just not an optimising one.],
)

#slide(title: [Beyond the syllabus: three traps])[
  #table(
    columns: (auto, 1fr, 1fr),
    table.header[Bias][What happens][In the kitchen],
    [Anchoring], [The first number you see drags your estimate towards it], [Last Diwali's order shapes this Diwali's, whatever the forecast says],
    [Confirmation], [You look for evidence that agrees with you], [Only the cafés that sold out get noticed, never the ones that wasted],
    [Overconfidence], [You trust your judgement more than its record deserves], ["I don't need the forecast; I know these cafés"],
  )
  #note[From behavioural decision research, not the syllabus textbooks. A DSS that records forecasts and results is one defence against all three.]
]

// ---- Module 1 recap ----------------------------------------------------------

#slide(title: [Module 1 on one page])[
  #v(6pt)
  #align(center, fig-module-map)
  #note[Before showing it: ask the class for one link between any two lectures.]
]

#slide(title: [Exam practice], repeat: 2, self => {
  let (uncover, ..) = utils.methods(self)
  _tab([Exam-style · 5 marks], time: [4 min to outline])
  v(14pt, weak: true)
  [*Define a decision support system. Explain its structure with a neat diagram and an example.*]
  v(10pt)
  uncover("2-", {
    set text(size: 17pt)
    table(
      columns: (1fr, auto),
      table.header[What earns the marks][Marks],
      [Definition: interactive; combines data and models; semi-structured and unstructured problems], [1],
      [Diagram: data, models and interface around the decision maker (knowledge management for full credit)], [2],
      [What each component does], [1],
      [A worked example, such as a roster or kitchen-planning DSS], [1],
    )
  })
})

#slide(title: [L6 in three lines])[
  + A DSS is developed through *planning, analysis, design and implementation*, best in small prototypes, with its users *involved* throughout.
  + Decision makers take a *rational* or a *political-organisational* approach; most rational decisions are made with *bounded* rationality, accepting what is good enough.
  + Module 1 runs from data to knowledge, through BI architectures and decisions, to the DSS that supports them.
  #pause
  #v(8pt)
  #boxed(accent: true)[*Before you go:* which idea from Module 1 would you use first if you ran Kettle & Kulhad?]
]

#reading-slide(
  ([Vercellis (2009)], [§2.2.4, pp. 33–35; §2.5, pp. 40–43], [Approaches to deciding; developing a DSS]),
  ([Vercellis (2009)], [ch. 1–2], [To revise for Test-1: all of Module 1]),
)
