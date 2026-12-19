// L7 · What a model is and how it's presented.
// Syllabus 2.1 (models and modelling in BI; model presentation).
// Sources: Grossmann & Rinderle-Ma (2015) §2.1 intro, §2.1.1–2.1.2.
// Timing and talking points: manual, L7.

#import "../deck.typ": *

// A model in BI, after Grossmann §2.1: a business process is represented as
// a model, questions are analysed in the model, and the answers go back to
// the business. The model carries the red.
#let fig-representation = context {
  let c = fig-colors()
  set text(size: 17pt, fill: c.ink)
  let lab(body) = text(size: 13pt, fill: c.soft, body)
  diagram(
    spacing: (96pt, 26pt),
    node-shape: rect,
    node-stroke: .8pt + c.line,
    node-inset: 11pt,
    edge-stroke: 1pt + c.soft,
    node((0, 0), [Business process \ #lab[the Andheri café]], name: <p>),
    node((1, 0), text(fill: c.accent)[Model], stroke: 1.5pt + c.accent, name: <m>),
    node((2, 0), [Answers \ #lab[to precise questions]], name: <a>),
    edge(<p>, <m>, "-|>", lab[represent]),
    edge(<m>, <a>, "-|>", lab[analyse]),
    edge(<a>, <p>, "-|>", bend: 30deg, lab[act]),
  )
}

// The worked example's data: rainfall and puffs sold at Andheri on six
// weekdays, with the model's line, puffs ≈ 120 + 2 × rainfall.
#let rain = (0, 5, 12, 20, 30, 45)
#let puffs = (122, 129, 147, 161, 178, 212)
#let fig-rain = context {
  let c = fig-colors()
  set text(size: 13pt, fill: c.ink)
  show: lq.set-diagram(fill: none, xaxis: (mirror: false), yaxis: (mirror: false))
  show lq.selector(lq.spine): set line(stroke: c.soft)
  lq.diagram(
    width: 7cm,
    height: 4.6cm,
    xlabel: [Rainfall (mm)],
    ylabel: [Puffs sold],
    lq.plot((0, 45), (120, 210), mark: none, stroke: (paint: c.soft, dash: "dashed")),
    lq.scatter(rain, puffs, color: c.accent, size: rain.map(_ => 70)),
  )
}

= What a model is and how it's presented <sec:models>

#warm-up-slide(
  title: [What do you remember from Module 1?],
  time: [4 min],
  ([The three parts of a basic DSS?], [data, models, interface]),
  ([What sets a DSS apart from an information system?], [mathematical models]),
  ([Which pyramid level finds patterns without a hypothesis?], [data mining: an active method]),
  ([Accepting the first plan that meets every threshold is...?], [bounded rationality]),
)

#slide(title: [The map in every local train], repeat: 2, self => {
  let (uncover, ..) = utils.methods(self)
  _tab([Think · pair], time: [1 min])
  v(14pt, weak: true)
  set text(size: 19pt)
  [On the Mumbai local's route map, stations are evenly spaced and the lines are straight. Real distances and curves are nothing like that. *Why don't commuters get lost?*]
  v(12pt)
  uncover("2-", {
    grid(
      columns: (1fr, 1fr),
      column-gutter: 18pt,
      boxed[*It keeps* the order of stations, which lines meet where, and where to change.],
      boxed(accent: true)[*It drops* distance, curves and geography, because the question is "which train, and where do I change?", not "how far?"],
    )
    v(8pt)
    [A model: a picture of reality for a purpose, wrong in ways that don't matter for it. As George Box put it, "all models are wrong, but some are useful".]
  })
})

#objectives-slide(
  outcome: [CO2],
  [Explain what a model is in BI, and three ways a model can represent a business],
  [Name the parts of a model structure: language, elements, generic questions],
  [Choose how to present a model for the question and the audience],
)

// ---- Segment 1: what a model is --------------------------------------------

#slide(title: [Models everywhere])[
  #text(size: 17pt)[Business process models, organisational models, regression models, classification models, graphical models, data models, software models...]
  #v(8pt)
  #boxed(accent: true)[In BI, a model *represents part of a business process* so that precise questions about it can be asked and analysed.]
  #v(4pt)
  #align(center, fig-representation)
  #note[Grossmann & Rinderle-Ma (2015), §2.1. Next: how to represent the business, and how to present the model.]
]

#slide(title: [Three ways to represent a business])[
  #table(
    columns: (auto, 1fr, 1fr),
    table.header[Approach][What it does][At Kettle & Kulhad],
    [Models of *phenomena*], [Picks out the features of interest and pictures reality through them, so questions can be asked], [The order-ahead process as a diagram; "members leave because of price and distance" as a formula],
    [Models of *data*], [Has no theory first: *learns* the model from the data. Data mining], [Let an algorithm find which of 40 member attributes predict leaving],
    [Models of *theories*], [Defines a formal structure first; the data are one realisation of it], [The database design for Customer, Order, Café: every row fits it (L9)],
  )
  #note[Grossmann & Rinderle-Ma (2015), §2.1.1.]
]

#slide(title: [Three kinds of models of phenomena])[
  #table(
    columns: (auto, 1fr, 1fr),
    table.header[Kind][Idea][Example],
    [Idealised], [Rules of how things _should_ go, like a caricature of a person], [The order-ahead process: order, pay, prepare, collect],
    [Analogical], [Borrows an idea from another field], [Members are "pulled" to the nearest café, like gravity pulls by distance],
    [Phenomenological], [Postulates a relation in what's observed, plus a random term for everything else], [Churn depends on visits, age and price, plus chance],
  )
  #note[Grossmann & Rinderle-Ma (2015), §2.1.1. The line between idealised and analogical isn't always clear.]
]

#check-slide(
  title: [Which approach is this?],
  [The analysts give an algorithm 40 member attributes and let it find, without deciding in advance, which ones predict that a member will stop coming. Which approach to modelling is this?],
  options: ([Model of phenomena], [Model of data], [Model of theories], [Not a model at all]),
  answer: 1,
  why: [*B. Model of data:* no theory first; the model is learned from the observed data.

    *A* would start from a postulated relation, such as "price and distance drive churn", and test it. *C* is a formal structure, like a database design.],
)

// ---- Segment 2: presenting a model ------------------------------------------

#slide(title: [Iconic or linguistic?])[
  #grid(
    columns: (1fr, 1fr),
    column-gutter: 18pt,
    boxed[*Iconic:* looks like the thing it models. A floor plan of the Andheri café; a scale model of the new kitchen.],
    boxed(accent: true)[*Linguistic:* written in a model *language*, with a syntax, a meaning (semantics) and a notation. Most BI models are this kind.],
  )
  #v(10pt)
  Different questions need different languages, which is why BI uses so many of them.
  #note[Grossmann & Rinderle-Ma (2015), §2.1.2.]
]

#slide(title: [The language depends on the question])[
  #table(
    columns: (auto, 1fr, 1fr),
    table.header[Interest][Language][At Kettle & Kulhad],
    [Describing data, finding records], [A data language, such as UML or tables], [Which members visited Thane in March?],
    [How a process flows], [A process language (L10: BPMN)], [Can a member collect before paying?],
    [Customer behaviour], [Mathematics and statistics], [How strongly does price affect churn?],
    [Who works with whom], [A graph language], [Which cafés can the van reach in 45 minutes?],
  )
  #note[Grossmann & Rinderle-Ma (2015), §2.1.2.]
]

#slide(title: [A model structure])[
  #table(
    columns: (auto, 1fr),
    table.header[Part][What it is],
    [Model language], [Basic elements and a syntax for building expressions; semantics give them meaning; a notation writes them down],
    [Model elements], [Expressions in the language that describe facts: a start event, a regression line, a distance between nodes],
    [Generic questions], [Questions any model in that language can ask: can two events happen at once? how strong is the relation? can B be reached from A?],
  )
  #v(6pt)
  *Model structure* = language + elements + generic questions, supported by software tools.
  #note[Grossmann & Rinderle-Ma (2015), §2.1.2. Sections 2.2–2.4 of the book, and L9–L12 here, take the main structures one at a time.]
]

#worked-slide(
  title: [One question, three languages],
  intro: [Do rainy days sell more puffs at Andheri? Six weekdays of data.],
  aside: fig-rain,
  [*Table + query:* rainy days (10 mm or more) average about 175 puffs; drier days, about 126.],
  [*Equation:* puffs ≈ 120 + 2 × rainfall (mm).],
  [*Scatterplot:* the dots climb with the rain, close to the dashed line.],
  [*Sentence* for the manager: every 10 mm of rain sells about 20 more puffs.],
)

#activity-slide(title: [One relation, three audiences], mode: [Pairs], time: [8 min])[
  A small Kettle & Kulhad data set is on the next slide. Present the relation it shows three ways: a sentence, a table or chart, and an equation.
][
  Three presentations, and who each one is for.
]

#materials-slide(title: [One relation, three audiences])[
  #whatsapp-text(read("../whatsapp/l7-one-relation-three-audiences.txt"))
]

#check-slide(
  title: [Which language fits?],
  [The area manager asks: "Which cafés can the van reach from the central kitchen within 45 minutes?" Which model language suits this question best?],
  options: ([A data language (tables)], [A process language], [Mathematics and statistics], [A graph language]),
  answer: 3,
  why: [*D. Graph:* cafés and roads are nodes and edges, and "can B be reached from A, and how fast?" is a generic question of graphs, answered by path-finding.

    *A* could list travel times, but finding routes through a network is what graph models are for.],
)

#myth-slide(
  [A model has to be a mathematical equation.],
  [A process diagram, a database design, a table and even a carefully worded sentence are models too. BI uses many model languages because different questions need different ones.],
)

// ---- Close -------------------------------------------------------------------

#slide(title: [L7 in three lines])[
  + A model *represents part of a business* so that precise questions can be asked and analysed; it leaves out, on purpose, what doesn't matter.
  + Models represent *phenomena*, *data* or *theories*; most BI models are *linguistic*, written in a model language.
  + A *model structure* is a language, its elements and its generic questions; choose the language that fits the question and the audience.
  #pause
  #v(8pt)
  #boxed(accent: true)[*Before you go:* name one thing the local train map leaves out on purpose, and why that makes it more useful.]
]

#reading-slide(
  ([Grossmann & Rinderle-Ma (2015)], [§2.1–2.1.2, pp. 35–41], [Models in BI; the representation function; model presentation]),
  ([Vercellis (2009)], [§1.3, pp. 8–9], [Optional: recap of the role of mathematical models (L2)]),
)
