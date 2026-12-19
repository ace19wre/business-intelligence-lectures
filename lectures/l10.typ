// L10 · Graph structures: BPMN.
// Syllabus 2.1 (modelling using graph structures: business process model
// and notation). Sources: Grossmann & Rinderle-Ma (2015) §2.3.
// BPMN shapes are drawn with fletcher: no Typst BPMN package exists, and the
// LaTeX one (tikz-bpmn) needs a TeX install.
// Timing and talking points: manual, L10.

#import "../deck.typ": *

// ---- BPMN shapes, in the slide's colours ---------------------------------------

#let _bpmn-style(c) = (
  node-stroke: .9pt + c.ink,
  node-inset: 7pt,
  edge-stroke: 1pt + c.ink,
)
#let start-event(pos, name: none) = node(pos, [], shape: fletcher.shapes.circle, radius: 10pt, name: name)
#let end-event(c, pos, name: none) = node(pos, [], shape: fletcher.shapes.circle, radius: 10pt, stroke: 3pt + c.ink, name: name)
// A fixed width keeps short task labels from being drawn as circles.
#let task(pos, body, name: none, width: 108pt) = node(pos, body, corner-radius: 6pt, inset: 8pt, name: name, width: width)
#let gateway(pos, mark, name: none, fill: none) = node(pos, text(size: 15pt, weight: "bold", mark), shape: fletcher.shapes.diamond, inset: 7pt, width: 30pt, height: 30pt, name: name, fill: fill)
#let xor(pos, name: none) = gateway(pos, sym.times, name: name)
#let and-gate(pos, name: none) = gateway(pos, [+], name: name)
#let missing(c, pos, name: none) = gateway(pos, text(fill: c.accent)[?], name: name, fill: c.fill)
// A swim lane: a box around the lane's nodes, with the lane's name turned
// sideways at its left. `members` are node names; add invisible anchors to
// stretch a lane to the full width.
#let lane(c, members, label-at, label) = (
  node(enclose: members, stroke: .6pt + c.line, inset: 12pt, snap: false),
  node(label-at, rotate(-90deg, reflow: true, text(size: 12pt, tracking: .08em, fill: c.soft, upper(label))), stroke: none),
)
// Same size as an event, so the lanes' edges line up.
#let anchor(pos, name) = node(pos, [], stroke: none, width: 20pt, height: 20pt, name: name)

// The core elements of BPMN, as a legend.
#let fig-legend = context {
  let c = fig-colors()
  set text(size: 14pt, fill: c.ink)
  let cap(body) = text(size: 13pt, fill: c.soft, body)
  diagram(
    .._bpmn-style(c),
    spacing: (30pt, 10pt),
    start-event((0, 0)),
    end-event(c, (1, 0)),
    task((2, 0))[Task],
    xor((3, 0)),
    and-gate((4, 0)),
    node((5, 0), [], stroke: none, name: <a>),
    node((6, 0), [], stroke: none, name: <b>),
    edge(<a>, <b>, "-|>"),
    node((7, 0), [], stroke: none, name: <c>),
    node((8, 0), [], stroke: none, name: <d>),
    edge(<c>, <d>, "o--|>"),
    node((0, 1), cap[Start], stroke: none),
    node((1, 1), cap[End], stroke: none),
    node((2, 1), cap[Activity], stroke: none),
    node((3, 1), cap[Exclusive \ (one way)], stroke: none),
    node((4, 1), cap[Parallel \ (all ways)], stroke: none),
    node((5.5, 1), cap[Sequence \ flow], stroke: none),
    node((7.5, 1), cap[Message \ flow], stroke: none),
  )
}

// The order-ahead process: two lanes, a payment loop, and the café's
// parallel work. Gateways and tasks only; no extra notation.
#let fig-order-ahead = context {
  let c = fig-colors()
  set text(size: 15pt, fill: c.ink)
  let cond(body) = text(size: 12pt, fill: c.soft, style: "italic", body)
  diagram(
    .._bpmn-style(c),
    spacing: (24pt, 22pt),
    anchor((0, 1.5), <cl>),
    anchor((8, 1.5), <cr>),
    ..lane(c, (<s>, <order>, <pay>, <paid>, <collect>, <e>), (-0.8, 0), [Member]),
    ..lane(c, (<cl>, <split>, <chai>, <snack>, <join>, <cr>), (-0.8, 1.5), [Café]),
    start-event((0, 0), name: <s>),
    task((1, 0), [Place \ order], name: <order>),
    task((2, 0), [Pay by \ UPI], name: <pay>),
    xor((3, 0), name: <paid>),
    and-gate((4, 1.5), name: <split>),
    task((5, 1), [Make chai], name: <chai>),
    task((5, 2), [Warm snack], name: <snack>),
    and-gate((6, 1.5), name: <join>),
    task((7, 0), [Collect], name: <collect>),
    end-event(c, (8, 0), name: <e>),
    edge(<s>, <order>, "-|>"),
    edge(<order>, <pay>, "-|>"),
    edge(<pay>, <paid>, "-|>"),
    edge(<paid>, <pay>, "-|>", bend: -60deg, cond[failed]),
    edge(<paid>, <split>, "-|>", cond[paid], label-side: right, label-pos: 0.35),
    edge(<split>, <chai>, "-|>"),
    edge(<split>, <snack>, "-|>"),
    edge(<chai>, <join>, "-|>"),
    edge(<snack>, <join>, "-|>"),
    edge(<join>, <collect>, "-|>"),
    edge(<collect>, <e>, "-|>"),
  )
}

// The supplier delivery, with its gateways left blank (solved: false) or
// filled in (solved: true).
#let fig-delivery(solved: false) = context {
  let c = fig-colors()
  set text(size: 15pt, fill: c.ink)
  let cond(body) = if solved { text(size: 12pt, fill: c.accent, style: "italic", body) }
  let g1(pos, name) = if solved { xor(pos, name: name) } else { missing(c, pos, name: name) }
  let g2(pos, name) = if solved { and-gate(pos, name: name) } else { missing(c, pos, name: name) }
  diagram(
    .._bpmn-style(c),
    spacing: (28pt, 26pt),
    start-event((0, 1), name: <s>),
    task((1, 1), [Check milk \ temperature], name: <check>),
    g1((2, 1), <g1>),
    task((3, 0), [Reject and \ photograph], name: <reject>),
    task((4, 0), [Tell the \ supplier], name: <tell>),
    end-event(c, (5, 0), name: <e1>),
    g2((3, 2), <g2>),
    task((4, 1.5), [Update \ stock], name: <stock>),
    task((4, 2.5), [Approve \ invoice], name: <invoice>),
    g2((5, 2), <g3>),
    end-event(c, (6, 2), name: <e2>),
    edge(<s>, <check>, "-|>"),
    edge(<check>, <g1>, "-|>"),
    edge(<g1>, <reject>, "-|>", cond[above 4 °C]),
    edge(<reject>, <tell>, "-|>"),
    edge(<tell>, <e1>, "-|>"),
    edge(<g1>, <g2>, "-|>", cond[4 °C or below]),
    edge(<g2>, <stock>, "-|>"),
    edge(<g2>, <invoice>, "-|>"),
    edge(<stock>, <g3>, "-|>"),
    edge(<invoice>, <g3>, "-|>"),
    edge(<g3>, <e2>, "-|>"),
  )
}

// The van network: the kitchen and four cafés, edges labelled in minutes.
#let fig-routes = context {
  let c = fig-colors()
  set text(size: 15pt, fill: c.ink)
  let mins(body) = text(size: 12pt, fill: c.soft, body)
  diagram(
    node-stroke: .8pt + c.line,
    node-inset: 8pt,
    edge-stroke: 1pt + c.soft,
    spacing: (50pt, 34pt),
    node((0, 1), text(fill: c.accent)[Kitchen], stroke: 1.5pt + c.accent, name: <k>),
    node((1, 0), [Vashi], name: <v>),
    node((1, 2), [Thane], name: <t>),
    node((2, 1), [Dadar], name: <d>),
    node((3, 0), [Andheri], name: <a>),
    edge(<k>, <v>, mins[15]),
    edge(<k>, <t>, mins[35]),
    edge(<v>, <d>, mins[30]),
    edge(<t>, <d>, mins[25]),
    edge(<v>, <t>, mins[25]),
    edge(<d>, <a>, mins[20]),
  )
}

= Graph structures: BPMN <sec:bpmn>

#warm-up-slide(
  title: [What do you remember from L7 to L9?],
  time: [4 min],
  ([Three things every modelling method must settle?], [configuration, link to data, variability]),
  ([_"Every café sells masala chai"_ in predicate logic?], [$forall c space "Sells"(c, "masala chai")$]),
  ([A frame has a default; a value is given. Which wins?], [the given value]),
  ([Closed world: no record of a birthday means...?], [no birthday: what can't be proved is false]),
)

#case-slide(
  title: [Ready, but not collected],
  facts: (([18%], [of order-ahead orders collected late]), ([6 min], [average wait for orders marked "ready"]), ([0], [written descriptions of the process])),
)[
  Members complain that order-ahead chai is cold by the time they get it. *Where in the process does it get stuck?* Nobody can say, because nobody has drawn the process.
]

#objectives-slide(
  outcome: [CO2],
  [Describe a graph and the generic questions graphs answer],
  [Read and draw a simple BPMN process: events, tasks, gateways, flows and lanes],
  [Tell an exclusive gateway from a parallel one, and follow a process instance through a model],
)

// ---- Segment 1: graphs -----------------------------------------------------------

#slide(title: [Graphs])[
  #grid(
    columns: (1fr, 1fr),
    column-gutter: 22pt,
    align: horizon,
    [
      A graph is *nodes* joined by *edges*: $G = (V, E)$.
      - Edges can be *directed* (an order, a dependency) or not
      - *Labels* on edges: costs, times, capacities
      - A *path* is a chain of edges from one node to another
      - Store it as a picture to communicate, or as an *adjacency matrix* to compute
    ],
    align(center, fig-routes),
  )
  #note[Grossmann & Rinderle-Ma (2015), §2.3.1. Edges here are van travel times in minutes.]
]

#slide(title: [Special graphs, and the questions they answer])[
  #table(
    columns: (auto, 1fr, 1fr),
    table.header[Graph][What it is][At Kettle & Kulhad],
    [Tree], [One root, no cycles], [Product categories (L9)],
    [Series-parallel], [Built by joining graphs in series and in parallel], [A process's control flow: BPMN],
    [Bipartite], [Two sets of nodes; edges only between the sets], [Members and the cafés they visit],
  )
  #v(6pt)
  *Generic questions:* the shortest path; is it connected?; the cheapest spanning tree; the maximum flow; the best matching.
  #note[Grossmann & Rinderle-Ma (2015), §2.3.1. Shortest path on the van network: Kitchen to Andheri is 65 minutes via Vashi and Dadar.]
]

// ---- Segment 2: BPMN -------------------------------------------------------------

#slide(title: [Business Process Model and Notation])[
  The de facto standard for drawing business processes, maintained by the Object Management Group (BPMN 2.0). At heart, a BPMN model is a *directed series-parallel graph*: activities are nodes, sequence flows are edges.
  #v(12pt)
  #align(center, fig-legend)
  #v(8pt)
  Plus *lanes* for who does what, and *data objects* for what is read and written.
  #note[Grossmann & Rinderle-Ma (2015), §2.3.2. BPMN has many more elements; these are the core.]
]

#worked-slide(
  title: [Drawing the order-ahead process],
  [Two *lanes*: the Member and the Café.],
  [A *start event*, then the tasks *Place order* and *Pay by UPI*.],
  [An *exclusive gateway*: paid, or failed and back to pay.],
  [A *parallel gateway*: make the chai _and_ warm the snack, then join.],
  [*Collect*, then an *end event*.],
)

#slide(title: [The order-ahead process])[
  #v(4pt)
  #align(center, fig-order-ahead)
  #note[An exclusive gateway can loop back, as payment does here: an extension of the series-parallel structure that BPMN allows.]
]

#slide(title: [Follow the token], repeat: 3, self => {
  let (uncover, ..) = utils.methods(self)
  set text(size: 18pt)
  [Put a token on the start event and move it along the flows. Each run of the process is one *instance*.]
  v(6pt)
  boxed[*Exclusive gateway:* the token takes exactly one outgoing path: paid, or failed.]
  v(4pt)
  uncover("2-", boxed[*Parallel split:* the token splits into two; chai and snack go ahead at the same time.])
  v(4pt)
  uncover("3-", boxed(accent: true)[*Parallel join:* waits until _both_ tokens arrive. A snack still warming holds the chai at the counter: the hook's cold chai.])
})

#check-slide(
  title: [Which gateway waits?],
  [The barista finishes the chai at 8:05. The snack is ready at 8:09. The two branches meet at a gateway before *Collect*. When can the member collect?],
  options: ([8:05, if it's an exclusive gateway], [8:09, if it's a parallel gateway], [8:05, whatever the gateway], [It depends only on when the member arrives]),
  answer: 1,
  why: [*B.* A parallel join waits for every incoming branch, so the order is ready at 8:09, and the chai cools for four minutes.

    *A* would be true of an exclusive merge, but then only one branch would ever have run.],
)

#slide(title: [Petri nets, briefly])[
  Another graph model of processes, and a *bipartite* one:
  - *Transitions* are activities; *places* are the states a process can be in
  - Edges only join a transition to a place, or a place to a transition
  - *Tokens* sit in places; a transition _fires_ when its input places hold tokens, consuming them and producing new ones
  #v(8pt)
  #boxed[No gateway symbols: a transition with two output places is a parallel split; a place feeding two transitions is an exclusive choice.]
  #note[Grossmann & Rinderle-Ma (2015), §2.3.2. Event-driven process chains (EPCs) are a third notation, used in ARIS tools.]
]

#activity-slide(title: [Complete the delivery process], mode: [Pairs], time: [8 min])[
  The milk delivery process is described on the next slide and drawn on the one after, with its gateways missing. Decide what each gateway should be, and the condition on each branch.
][
  The completed process in your notebook.
]

#materials-slide(title: [Complete the delivery process])[
  #whatsapp-text(read("../whatsapp/l10-complete-the-delivery-process.txt"))
]

#slide(title: [The delivery process, partly drawn])[
  #v(6pt)
  #align(center, fig-delivery(solved: false))
  #note[Each red question mark is a gateway to decide. The two on the right are a pair.]
]

#slide(title: [One answer: the delivery process])[
  #v(6pt)
  #align(center, fig-delivery(solved: true))
  #note[Exclusive first: a delivery is either accepted or rejected. Parallel after: stock and invoice are updated in any order, and the process ends when both are done.]
]

#myth-slide(
  [A process diagram shows how the process actually runs.],
  [It shows how the process _should_ run: an idealised model (L7). Real instances skip steps and wait. Comparing the model with logged instances is how the cold-chai delay is found.],
)

// ---- Close -------------------------------------------------------------------

#slide(title: [L10 in three lines])[
  + A *graph* is nodes and edges; trees, series-parallel and bipartite graphs answer generic questions such as shortest path and connectivity.
  + *BPMN* draws a process as a directed series-parallel graph: events, tasks, gateways, sequence and message flows, lanes and data objects.
  + An *exclusive* gateway sends a token one way; a *parallel* one sends it all ways, and its join *waits for all*.
  #pause
  #v(8pt)
  #boxed(accent: true)[*Before you go:* name one thing about the order-ahead process that BPMN can't show well.]
]

#reading-slide(
  ([Grossmann & Rinderle-Ma (2015)], [§2.3, pp. 51–58], [Graph structures; BPMN; Petri nets]),
  ([Object Management Group], [BPMN 2.0.2 specification, bpmn.org], [Optional: the full notation]),
)
