// L5 · From information systems to decision support systems.
// Syllabus 1.2 (evolution of information systems; definition of DSS).
// Sources: Vercellis (2009) §2.3–2.4.
// Timing and talking points: manual, L5.

#import "../deck.typ": *

// Vercellis §2.3 as a timeline: each era in a box, oldest on the left. The
// DSS, the subject of the lecture, carries the red.
#let fig-timeline = context {
  let c = fig-colors()
  set text(size: 15pt, fill: c.ink)
  let era(when, what, accent: false) = box(width: 150pt, align(center)[
    #text(font: heading-font, size: 17pt, fill: if accent { c.accent } else { c.soft }, bottom-edge: "descender", when) \
    #what
  ])
  // Two rows that snake back, so the boxes have room for readable text.
  diagram(
    spacing: (26pt, 30pt),
    // Boxes, not fletcher's automatic circles for squarish labels.
    node-shape: rect,
    node-stroke: .8pt + c.line,
    node-inset: 6pt,
    edge-stroke: 1pt + c.soft,
    node((0, 0), era[1950s–60s][Data processing]),
    edge("-|>"),
    node((1, 0), era[1970s][Management information systems]),
    edge("-|>"),
    node((2, 0), era[1980s][PCs, spreadsheets, end-user computing]),
    edge("-|>"),
    node((3, 0), era(accent: true)[1980s][Decision support systems], stroke: 1.5pt + c.accent),
    edge("-|>"),
    node((3, 1), era[Late 1980s][Executive information systems]),
    edge("-|>"),
    node((2, 1), era[1990s][Data warehouses and marts]),
    edge("-|>"),
    node((1, 1), era[Late 1990s][Business intelligence]),
  )
}

// Vercellis's Figure 2.8: a DSS is data, models and an interface, around a
// decision maker.
#let fig-dss = context {
  let c = fig-colors()
  set text(size: 20pt, fill: c.ink)
  diagram(
    spacing: (48pt, 30pt),
    node-shape: rect,
    node-stroke: .8pt + c.line,
    node-inset: 12pt,
    edge-stroke: 1pt + c.soft,
    node((0, 0), [Data], name: <d>, width: 110pt),
    node((0, 1), [Models], name: <m>, width: 110pt),
    node((1, 0.5), [Interface], name: <i>, width: 120pt),
    node((2, 0.5), text(fill: c.accent)[Decision maker], stroke: 1.5pt + c.accent, name: <u>),
    node(enclose: (<d>, <m>, <i>), stroke: (paint: c.soft, thickness: .8pt, dash: "dashed"), inset: 10pt, name: <dss>),
    edge(<d>, <i>, "<|-|>"),
    edge(<m>, <i>, "<|-|>"),
    edge(<i>, <u>, "<|-|>"),
  )
}

// Vercellis's Figure 2.9, as Kettle & Kulhad's roster helper: where each part
// of the DSS gets its data, models and knowledge.
#let fig-dss-extended = context {
  let c = fig-colors()
  set text(size: 15pt, fill: c.ink)
  let head(body) = text(size: 11pt, tracking: .1em, weight: "medium", fill: c.soft, upper(body))
  let cell(label, body, w: 140pt) = box(width: w, align(center)[#head(label) \ #body])
  diagram(
    spacing: (22pt, 16pt),
    node-shape: rect,
    node-stroke: .8pt + c.line,
    node-inset: 7pt,
    edge-stroke: .9pt + c.soft,
    node((0, 0), cell(w: 110pt)[Operational][till, payroll], name: <op>),
    node((0, 1), cell(w: 110pt)[External][IPL matches, festivals], name: <ex>, fill: c.fill),
    node((1, 0.5), cell(w: 100pt)[Warehouse][every bill since 2022], name: <dw>),
    node((2, 0), cell[Data management][hourly demand, staff leave], name: <dm>),
    node((2, 1), cell[Model management][forecast · roster optimiser (external)], name: <mm>),
    node((2, 2), cell[Knowledge][managers' notes], name: <km>, fill: c.fill),
    node((3, 1), cell[Interface][drag shifts, see queues], name: <ui>),
    node((4, 1), text(fill: c.accent)[Café \ manager], stroke: 1.5pt + c.accent, name: <u>),
    edge(<op>, <dw>, "-|>"),
    edge(<ex>, <dw>, "-|>"),
    edge(<dw>, <dm>, "-|>"),
    edge(<dm>, <ui>, "-|>"),
    edge(<mm>, <ui>, "<|-|>"),
    edge(<km>, <ui>, "-|>"),
    edge(<ui>, <u>, "<|-|>"),
  )
}

= From information systems to decision support systems <sec:dss>

#warm-up-slide(
  title: [What do you remember from L3 and L4?],
  time: [4 min],
  ([The five phases of a decision, in order?], [intelligence, design, choice, implementation, control]),
  ([Same puffs, 10% less flour: effectiveness or efficiency?], [efficiency]),
  ([_"Compare the three sites' payback."_ Which phase?], [choice]),
  ([Under the DPDP Act, consent must be given for...?], [a specific, stated purpose]),
)

#case-slide(
  title: [The 6 pm problem],
  facts: (([40], [café managers building rosters by hand]), ([2 hours], [each, every week]), ([6 pm], [the rush that's always short-staffed])),
)[
  Andheri's 6 pm rush (L4) needs a second urn, and the right people on shift. The founder asks: *"Can we give managers something that helps them plan shifts, not just another report?"*
]

#objectives-slide(
  outcome: [CO1],
  [Trace how information systems grew from data processing to BI, and the problem each step solved],
  [Define a decision support system and name its components],
  [Explain what sets a DSS apart from a report or an information system],
)

// ---- Segment 1: how information systems evolved ---------------------------

#slide(title: [From data processing to BI])[
  #v(16pt)
  #align(center, fig-timeline)
  #v(16pt)
  Each step answered a problem the previous one left behind.
  #note[After Vercellis (2009), §2.3. Dates are approximate; the eras overlap.]
]

#slide(title: [What each step solved])[
  #table(
    columns: (auto, 1fr, 1fr),
    table.header[Step][The problem it solved][At Kettle & Kulhad],
    [Data processing], [Routine work done by hand], [The till replaces paper bill books],
    [MIS], [Managers need regular information], [A printed weekly sales report per café],
    [End-user computing], [IT is too slow to change reports], [Managers' own spreadsheets],
    [DSS], [Reports describe; they don't help choose], [A roster helper with a forecast and a model],
    [Executive IS], [Top managers need a quick overview], [The founder's monthly scorecard],
    [Data warehouses], [Analysis slows operations; data is scattered], [The central sales warehouse (L2)],
  )
  #note[Vercellis (2009), §2.3.]
]

#check-slide(
  title: [Which kind of system?],
  [Each café's till records every sale, prints the bill and adds it to the day's total. What kind of system is it?],
  options: ([Data processing (transaction processing)], [Management information system], [Decision support system], [Executive information system]),
  answer: 0,
  why: [*A.* It automates a routine operation: recording transactions.

    *B:* the weekly sales report built _from_ those records is the MIS. *C:* nothing in the till helps anyone choose between options.],
)

#slide(title: [Why reports weren't enough])[
  - MIS promised timely, flexible information, and often didn't deliver it: mainframes, character terminals, long waits for the IT department.
  #pause
  - The models of the time suited operational decisions with *one objective*.
  #pause
  - But most managers' decisions are *semi-structured*: several indicators, partly subjective, hard to reduce to one number.
  #pause
  #v(8pt)
  #boxed(accent: true)[A manager choosing a roster has to balance cost, queues, staff preferences and leave. A report shows last week; it doesn't help weigh next week's options.]
  #note[Vercellis (2009), §2.4.]
]

// ---- Segment 2: what a DSS is ----------------------------------------------

#slide(title: [Decision support system, defined])[
  An *interactive* computer system that helps decision makers *combine data and models* to solve *semi-structured and unstructured* problems.
  #v(4pt)
  #note[Vercellis (2009), §2.4, giving the definition in use since the late 1980s.]
  #v(10pt)
  #align(center, fig-dss)
  #note[After Vercellis (2009), Figure 2.8.]
]

#slide(title: [Inside the roster helper])[
  #v(6pt)
  #align(center, fig-dss-extended)
  #note[After Vercellis (2009), Figure 2.9. *Standard* models (a forecast) come with the DSS; *external* ones (the roster optimiser) are built for a specific job.]
]

#worked-slide(
  title: [Andheri plans next Friday],
  aside: context {
    let c = fig-colors()
    set text(size: 15pt)
    block(width: 100%, inset: 12pt, stroke: .8pt + c.line)[
      #text(size: 12pt, tracking: .1em, weight: "medium", fill: c.soft)[WHICH COMPONENT] \
      Step 1: data management \
      Step 2: model (standard) \
      Step 3: model (external) \
      Step 4: interface, what-if \
      Step 5: knowledge
    ]
  },
  [The helper pulls Andheri's bills by hour for the last 13 Fridays, and who's on leave.],
  [A forecast: 140 customers between 6 and 7 pm; it's an IPL match night.],
  [The optimiser proposes the cheapest roster with one barista per 30 customers an hour.],
  [The manager drags Ravi to the 6 pm shift and asks: what if Priya calls in sick? The queue estimate updates.],
  [She adds a note for next time: "IPL nights: the 6 pm rush starts at 5:30."],
)

#slide(title: [What a DSS should be])[
  #table(
    columns: (auto, 1fr),
    table.header[Feature][What it means],
    [Effective], [Better decisions, even if they take _more_ time to reach],
    [Built on models], [Models from operations research and statistics turn data into knowledge: *this sets a DSS apart from a simple information system*],
    [Part of the process], [Serves different users and levels; users adapt it to their own preferences],
    [An organisational role], [Links levels of the company; keeps track of the analysis behind a decision],
    [Flexible], [Easy to change as conditions change; easy to use],
  )
  #note[Vercellis (2009), §2.4.]
]

#check-slide(
  title: [Which component answers it?],
  [The Andheri manager asks the helper: "What happens to the queue if two staff call in sick on Friday?" Which component works out the answer?],
  options: ([Data management], [Model management], [The interface], [Knowledge management]),
  answer: 1,
  why: [*B. Model management:* a what-if question is answered by re-running a model with changed inputs.

    *C:* the interface carries the question and shows the answer, but doesn't compute it. *A:* the data says who is on leave, not what the queue will be.],
)

#myth-slide(
  [A DSS makes decisions faster.],
  [Its aim is _better_ decisions. A careful analysis may take a manager more time than gut feel did; Vercellis is explicit that a DSS improves effectiveness, not necessarily efficiency.],
)

#slide(title: [What a DSS gives an organisation])[
  #grid(
    columns: (1fr, 1fr),
    column-gutter: 24pt,
    [
      - More alternatives considered
      - More effective decisions
      - Deeper understanding of the problem
      - What-if and scenario analysis
      - Faster reaction to the unexpected
    ],
    [
      - More value from data already collected
      - Better communication between departments
      - Better teamwork
      - Decisions that can be checked later, because the reasoning is recorded
    ],
  )
  #note[Vercellis (2009), §2.4, the advantages of adopting a DSS.]
]

#activity-slide(title: [Take the roster helper apart], mode: [Groups of four], time: [8 min])[
  Eight features of Kettle & Kulhad's roster helper are on the next slide. For each, name the DSS component it belongs to: data, models, interface or knowledge.
][
  A component for each feature, and the one feature your group argued about.
]

#materials-slide(title: [Take the roster helper apart])[
  #whatsapp-text(read("../whatsapp/l5-take-the-roster-helper-apart.txt"))
]

// ---- Close -------------------------------------------------------------------

#slide(title: [L5 in three lines])[
  + Information systems grew from automating routine work, to reporting, to spreadsheets, DSS, executive systems, warehouses and BI: each step fixed what the last left behind.
  + A *DSS* is interactive and combines *data and models* for *semi-structured and unstructured* decisions; its parts are data, models, interface and knowledge.
  + Models are what set a DSS apart from an information system; its aim is *more effective* decisions, not necessarily faster ones.
  #pause
  #v(8pt)
  #boxed(accent: true)[*Before you go:* what makes a DSS different from a report?]
]

#reading-slide(
  ([Vercellis (2009)], [§2.3–2.4, pp. 35–40], [How information systems evolved; what a DSS is]),
  ([Sharda, Delen & Turban (2014)], [ch. 1], [Optional: DSS and BI frameworks]),
)
