// L4 · Systems and how decisions get made.
// Syllabus 1.2 (definition of system; representation of the decision-making
// process). Sources: Vercellis (2009) §2.1, §2.2.1–2.2.3.
// Timing and talking points: manual, L4.

#import "../deck.typ": *

// Vercellis's Figure 2.1, for one café: inputs, the transformation, outputs,
// and the conditions acting on it. The system itself carries the red.
#let fig-system = context {
  let c = fig-colors()
  set text(size: 15pt, fill: c.ink)
  let head(body) = text(size: 11pt, tracking: .1em, weight: "medium", fill: c.soft, upper(body))
  let cell(label, body, w: 150pt) = box(width: w, align(center)[#head(label) \ #body])
  diagram(
    spacing: (26pt, 24pt),
    node-stroke: .8pt + c.line,
    node-inset: 9pt,
    edge-stroke: 1pt + c.soft,
    node((1, 0), cell(w: 210pt)[External conditions][rain, rivals, festivals, prices], fill: c.fill, name: <ext>),
    node((0, 1), cell[Inputs][milk, tea, flour \ staff hours, orders], name: <in>),
    node((1, 1), cell(w: 210pt, text(fill: c.accent)[System])[*The Thane café* \ brews, cooks, serves], stroke: 1.5pt + c.accent, name: <sys>),
    node((2, 1), cell[Outputs][chai, snacks \ bills, data], name: <out>),
    node((1, 2), cell(w: 210pt)[Internal conditions][staff, recipes, equipment], fill: c.fill, name: <int>),
    edge(<in>, <sys>, "-|>"),
    edge(<sys>, <out>, "-|>"),
    edge(<ext>, <sys>, "-|>"),
    edge(<int>, <sys>, "-|>"),
  )
}

// Vercellis's Figure 2.2, as Kettle & Kulhad's monthly app offers: a closed
// cycle, where each month's results feed the next month's plan.
#let fig-feedback = context {
  let c = fig-colors()
  set text(size: 16pt, fill: c.ink)
  diagram(
    spacing: (60pt, 48pt),
    node-stroke: .8pt + c.line,
    node-inset: 10pt,
    edge-stroke: 1pt + c.soft,
    node((0, 0), [Plan the offer], name: <p>),
    node((1, 0), [Send it in the app], name: <s>),
    node((1, 1), [Members respond], name: <r>),
    node((0, 1), text(fill: c.accent)[Analyse sales], stroke: 1.5pt + c.accent, name: <a>),
    edge(<p>, <s>, "-|>", bend: 20deg),
    edge(<s>, <r>, "-|>", bend: 20deg),
    edge(<r>, <a>, "-|>", bend: 20deg),
    edge(<a>, <p>, "-|>", bend: 20deg, text(size: 12pt, fill: c.soft)[feedback]),
  )
}

// Vercellis's Figure 2.5: the five phases. The dashed frame marks Simon's
// original three; control feeds back to intelligence.
#let fig-phases = context {
  let c = fig-colors()
  set text(size: 16pt, fill: c.ink)
  diagram(
    spacing: (34pt, 30pt),
    node-stroke: .8pt + c.line,
    node-inset: 10pt,
    edge-stroke: 1pt + c.soft,
    node((1, -1), text(size: 12pt, tracking: .1em, weight: "medium", fill: c.accent)[SIMON'S ORIGINAL THREE], stroke: none),
    node((0, 0), [Intelligence], name: <i>),
    node((1, 0), [Design], name: <d>),
    node((2, 0), [Choice], name: <c>),
    node((3, 0), [Implementation], name: <m>),
    node((4, 0), [Control], name: <k>),
    node(enclose: (<i>, <c>), stroke: (paint: c.accent, thickness: 1pt, dash: "dashed"), inset: 8pt),
    edge(<i>, <d>, "-|>"),
    edge(<d>, <c>, "-|>"),
    edge(<c>, <m>, "-|>"),
    edge(<m>, <k>, "-|>"),
    edge(<k>, <i>, "-|>", bend: 22deg, text(size: 12pt, fill: c.soft)[results feed the next decision]),
  )
}

// Vercellis's Figure 2.6 as a grid: most decisions fall on the shaded
// diagonal. Examples from the case sit in those cells.
#let fig-taxonomy = context {
  let c = fig-colors()
  set text(size: 20pt)
  // A stronger shade than the usual panel fill, so the diagonal reads at a glance.
  let shade = if _dark.get() { paper.transparentize(84%) } else { gray-tint }
  let on(body) = table.cell(fill: shade, text(fill: c.ink, body))
  table(
    columns: (auto, 1fr, 1fr, 1fr),
    rows: (auto, 50pt, 50pt, 50pt),
    align: left + horizon,
    // No row stripes: only the diagonal is shaded.
    fill: none,
    stroke: .6pt + c.line,
    inset: 10pt,
    table.header[][Structured][Semi-structured][Unstructured],
    [*Strategic*], [], [], on[Enter Bengaluru?],
    [*Tactical*], [], on[Next quarter's chai price], [],
    [*Operational*], on[Tomorrow's milk order at Dadar], [], [],
  )
}

= Systems and how decisions get made <sec:decisions>

#warm-up-slide(
  title: [What do you remember from L2 and L3?],
  time: [4 min],
  ([Which pyramid levels are _active_?], [data mining and optimisation]),
  ([Where should mismatched café codes be fixed?], [in ETL, the transform step]),
  ([Members consented to loyalty points. Can their numbers be sold to a bank?], [no: purpose limitation, DPDP Act]),
  ([_"Lunch visits"_: a KPI or an influential factor?], [a KPI; the food court is a factor]),
)

#case-slide(
  title: [The 41st café],
  facts: (([3], [candidate sites: Kharghar, Mira Road, Wakad]), ([₹60 lakh], [to fit out one café]), ([18 months], [the founder's payback target])),
)[
  The board meets in a month. *Should Kettle & Kulhad open a 41st café, and if so, where?* Today we watch how a decision like this actually gets made.
]

#objectives-slide(
  outcome: [CO1],
  [Describe a system: its inputs, transformation, outputs, feedback and performance],
  [Walk a decision through the five phases, from intelligence to control],
  [Classify a decision by its nature and its scope],
)

// ---- Segment 1: systems ----------------------------------------------------

#slide(title: [What is a system?])[
  A set of components, connected so as to give *one collective result for a common purpose*. A boundary separates it from its environment.
  #v(8pt)
  #align(center, fig-system)
  #note[After Vercellis (2009), §2.1 and Figure 2.1. *Open* systems exchange materials and information across their boundary; *closed* ones don't.]
]

#slide(title: [Feedback: systems that learn])[
  #grid(
    columns: (auto, 1fr),
    column-gutter: 30pt,
    align: horizon,
    fig-feedback,
    [
      Feedback is an output fed back in as an input.

      Systems that change their own output because of it are *closed-cycle* systems.

      #note[After Vercellis (2009), Figure 2.2: a marketing system where each campaign's sales shape the next campaign.]
    ],
  )
]

#slide(title: [Effective, efficient, or both?])[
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
      side([Effectiveness], [Does the system meet its objectives? Measured on the *outputs*.], [Thane reaches its daily sales target.]),
      side([Efficiency], [How much input does each unit of output take? Measured on the *transformation*.], [Sales per staff hour; puffs wasted per 100 sold.]),
    )
  }
  #v(8pt)
  #align(center)[Effectiveness: doing the *right thing*. Efficiency: doing it *the best way*.]
  #note[Vercellis (2009), §2.1.]
]

#check-slide(
  title: [Effectiveness or efficiency?],
  [The central kitchen makes exactly the same puffs as last month, using 10% less flour. What improved?],
  options: ([Effectiveness], [Efficiency], [Both], [Neither]),
  answer: 1,
  why: [*B. Efficiency:* the same output from less input. The transformation got better.

    *A:* the output didn't change, so the system meets its objectives no better than before.],
)

// ---- Segment 2: how decisions get made -------------------------------------

#slide(title: [A decision is a choice between alternatives])[
  Problem solving closes the gap between how things *are* and how they *should be*: list the alternatives, judge them by criteria, choose.
  #v(6pt)
  #table(
    columns: (auto, 1fr),
    table.header[Criterion][For the 41st café],
    [Economic], [Pays back the ₹60 lakh within 18 months?],
    [Technical], [Room for a kitchen; enough power for the coffee machines?],
    [Legal], [FSSAI food licence and local permits obtainable?],
    [Ethical], [Fair to staff and neighbours?],
    [Procedural], [Can the area manager run it the way other cafés run?],
    [Political], [Which area manager gets it, and who loses out?],
  )
  #note[Vercellis (2009), §2.2.1. Alternatives that fail a constraint are *excluded* first; the rest are *evaluated* against the criteria.]
]

#slide(title: [Five phases of a decision])[
  #align(center, fig-phases)
  #v(4pt)
  #set text(size: 18pt)
  #table(
    columns: (auto, 1fr),
    inset: (x: .6em, y: .3em),
    table.header[Phase][What happens],
    [*Intelligence*], [Find and define the problem],
    [*Design*], [Work out the possible actions],
    [*Choice*], [Evaluate them against the criteria and pick one],
    [*Implementation*], [Turn it into a plan, with people responsible],
    [*Control*], [Check the results against what was expected],
  )
  #note[Vercellis (2009), §2.2.2 and Figure 2.5, extending Herbert Simon's model from the early 1960s.]
]

#slide(title: [Symptom or problem?])[
  The Andheri café gets three complaints in a week: _"the chai was cold."_
  #v(8pt)
  #pause
  #grid(
    columns: (1fr, 1fr),
    column-gutter: 18pt,
    boxed[*Treat the symptom:* apologise, offer a free chai. The complaints keep coming.],
    boxed(accent: true)[*Find the problem:* one urn can't keep up with the 6 pm rush, so chai sits waiting.],
  )
  #v(8pt)
  The intelligence phase is about the problem, not its symptoms.
  #note[After Vercellis (2009), §2.2.2: a late book delivery that turns out to be an understaffed shipping department.]
]

#worked-slide(
  title: [The 41st café, phase by phase],
  aside: context {
    let c = fig-colors()
    set text(size: 15pt)
    block(width: 100%, inset: 12pt, stroke: .8pt + c.line)[
      #text(size: 12pt, tracking: .1em, weight: "medium", fill: c.soft)[WHERE BI HELPS] \
      Intelligence: reports, exploration \
      Design: data on footfall, rents \
      Choice: models, what-if \
      Control: the warehouse, KPIs
    ]
  },
  [*Intelligence:* app data shows members travelling over 30 minutes to their nearest café from Kharghar, Mira Road and Wakad. Demand is going unserved.],
  [*Design:* three sites: Kharghar, Mira Road, Wakad. A fourth, near Dadar, is excluded: it would take sales from the existing café.],
  [*Choice:* forecast sales and rent for each; Kharghar pays back in 14 months, the others in over 20.],
  [*Implementation:* the Navi Mumbai area manager leads; opening in four months.],
  [*Control:* six months on, compare actual sales with the forecast. The answer feeds the next decision.],
)

#check-slide(
  title: [Which phase is this?],
  [The founder's team lists Kharghar, Mira Road and Wakad as possible sites. Which phase of the decision is this?],
  options: ([Intelligence], [Design], [Choice], [Implementation]),
  answer: 1,
  why: [*B. Design:* working out the possible actions.

    *A:* intelligence was spotting the unserved demand. *C:* choice comes next, when the three are compared and one is picked.],
)

// ---- Segment 3: types of decisions -----------------------------------------

#slide(title: [Two ways to classify a decision])[
  #table(
    columns: (auto, 1fr),
    table.header[By nature][],
    [*Structured*], [A well-defined, recurring procedure; often an algorithm, so it can be automated],
    [*Semi-structured*], [Some phases structured, others not: most managers' decisions],
    [*Unstructured*], [New or rare; no phase reduces to fixed steps],
  )
  #v(6pt)
  #table(
    columns: (auto, 1fr),
    table.header[By scope][],
    [*Strategic*], [The whole organisation, for years; top management],
    [*Tactical*], [One department, up to a year; middle managers],
    [*Operational*], [One activity, short-term; supervisors and staff],
  )
  #note[Vercellis (2009), §2.2.3.]
]

#slide(title: [Nine kinds of decision])[
  #fig-taxonomy
  Most decisions fall on the shaded diagonal. Not all: that's what the activity is about.
  #note[After Vercellis (2009), Figure 2.6, a grid that goes back to Gorry and Scott Morton (1971).]
]

#slide(title: [Different decisions need different information])[
  #table(
    columns: (auto, 1fr, 1fr),
    table.header[][Operational][Strategic],
    [Accuracy], [High], [Lower],
    [Detail], [Detailed], [Aggregate],
    [Time horizon], [Present], [Future],
    [How often used], [Often], [Rarely],
    [Source], [Internal], [External],
    [Nature], [Quantitative], [Qualitative],
  )
  #note[Vercellis (2009), §2.2.3 and Figure 2.7. Tactical decisions sit in between. Dadar's milk order needs yesterday's exact sales; the Bengaluru question needs rough market data from outside.]
]

#activity-slide(title: [Place the nine decisions], mode: [Pairs], time: [8 min])[
  Nine Kettle & Kulhad decisions are on the next slide. Draw the 3 × 3 grid in your notebook and write each number in its cell.
][
  A filled grid, and the decision you placed off the diagonal.
]

#materials-slide(title: [Place the nine decisions])[
  #whatsapp-text(read("../whatsapp/l4-place-the-nine-decisions.txt"))
]

// ---- Close -------------------------------------------------------------------

#slide(title: [L4 in three lines])[
  + A *system* turns inputs into outputs for a purpose; *feedback* lets it learn. Judge it on *effectiveness* (outputs vs objectives) and *efficiency* (outputs vs inputs).
  + A decision moves through *intelligence, design, choice, implementation and control*; find the problem, not the symptom.
  + Decisions differ in *nature* (structured to unstructured) and *scope* (operational to strategic), and each kind needs different information.
  #pause
  #v(8pt)
  #boxed(accent: true)[*Before you go:* give one decision that's hard to classify, and say why.]
]

#reading-slide(
  ([Vercellis (2009)], [§2.1–2.2.3, pp. 21–33], [Systems; the decision-making process; types of decisions]),
  ([Sharda, Delen & Turban (2014)], [ch. 2], [Optional: foundations of decision making, including Simon's phases]),
)
