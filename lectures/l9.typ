// L9 · Logical structures: ontologies and frames.
// Syllabus 2.1 (modelling using logical structures: ontology and frame).
// Sources: Grossmann & Rinderle-Ma (2015) §2.2. Frames' defaults and
// inheritance are from Minsky (1974); Grossmann covers slots and the
// closed-world assumption.
// Timing and talking points: manual, L9.

#import "../deck.typ": *

// A small Kettle & Kulhad ontology in two halves: the "is a" hierarchy of
// classes, and the relations between classes. Member, the concept the hook
// fights over, carries the red.
#let fig-ontology = context {
  let c = fig-colors()
  set text(size: 15pt, fill: c.ink)
  let head(body) = text(size: 11pt, tracking: .1em, weight: "medium", fill: c.soft, upper(body))
  let rel(body) = text(size: 13pt, fill: c.soft, style: "italic", body)
  let member = text(fill: c.accent)[Member]
  let style = (node-shape: rect, node-stroke: .8pt + c.line, node-inset: 8pt, edge-stroke: 1pt + c.soft)
  grid(
    columns: (1.25fr, 1fr),
    column-gutter: 20pt,
    align: center + top,
    {
      head[Is a]
      v(6pt)
      diagram(
        ..style,
        spacing: (18pt, 30pt),
        node((1.5, 0), [Thing], name: <thing>, fill: c.fill),
        node((0.5, 1), [Person], name: <person>),
        node((2.5, 1), [Product], name: <product>),
        node((0, 2), member, stroke: 1.5pt + c.accent, name: <member>),
        node((1, 2), [Staff], name: <staff>),
        node((2, 2), [Snack], name: <snack>),
        node((3, 2), [Beverage], name: <bev>),
        edge(<person>, <thing>, "-|>"),
        edge(<product>, <thing>, "-|>"),
        edge(<member>, <person>, "-|>"),
        edge(<staff>, <person>, "-|>"),
        edge(<snack>, <product>, "-|>"),
        edge(<bev>, <product>, "-|>"),
      )
    },
    {
      head[Relations]
      v(6pt)
      diagram(
        ..style,
        spacing: (44pt, 40pt),
        node((0, 0), member, stroke: 1.5pt + c.accent, name: <m>),
        node((1, 0), [Order], name: <o>),
        node((2, 0), [Café], name: <c>),
        node((1, 1), [Product], name: <p>),
        node((2, 1), [Staff], name: <s>),
        edge(<m>, <o>, "-|>", rel[places]),
        edge(<o>, <c>, "-|>", rel[at]),
        edge(<o>, <p>, "-|>", rel[contains], label-side: left),
        edge(<s>, <c>, "-|>", rel[works at], label-side: right),
      )
    },
  )
}

// Two frames as slot tables, the child inheriting from the parent.
#let frame-box(c, name, slots, accent: false) = block(
  width: 100%,
  stroke: if accent { 1.5pt + c.accent } else { .8pt + c.line },
  inset: 10pt,
  {
    block(below: 8pt, text(font: heading-font, size: 19pt, bottom-edge: "descender", fill: if accent { c.accent } else { c.ink }, name))
    set text(size: 15pt)
    grid(
      columns: (auto, 1fr),
      column-gutter: 12pt,
      row-gutter: 7pt,
      ..slots.map(((slot, value)) => (text(fill: c.soft, slot), value)).flatten(),
    )
  },
)

= Logical structures: ontologies and frames <sec:ontologies>

#warm-up-slide(
  title: [What do you remember from L6 to L8?],
  time: [4 min],
  ([Accepting the first plan that meets every threshold?], [bounded rationality]),
  ([Same data, two analysts, two different lists. Which criterion fails?], [objectivity]),
  ([A model describes global behaviour; a pattern describes...?], [local behaviour: a few events or records]),
  ([Why judge a forecast on a held-out week?], [fitting the past is easy; predicting is the test]),
)

#case-slide(
  title: [How many active members?],
  facts: (([1.4 lakh], [marketing: opened the app in 90 days]), ([1.1 lakh], [operations: visited a café in 60 days]), ([96,000], [finance: paid in the last 30 days])),
)[
  The founder asks three departments one simple question and gets three different answers. *Nobody is wrong. So what's missing?*
]

#objectives-slide(
  outcome: [CO2],
  [Write simple facts and rules about a business in propositional and predicate logic],
  [Build a small ontology, and say why BI uses ontologies],
  [Describe a frame (slots, defaults, inheritance) and the closed-world assumption],
)

// ---- Segment 1: logic --------------------------------------------------------

#slide(title: [Propositional logic])[
  Simple statements that are true or false, joined by *and*, *or*, *not*, *if... then* and *if and only if*.
  #v(8pt)
  #table(
    columns: (auto, 1fr),
    table.header[In logic][At Kettle & Kulhad],
    [$p$], [It rains in Mumbai today],
    [$q$], [Pakora orders double],
    [$p => q$], [If it rains, pakora orders double],
    [$p and not q$], [It rained, but pakora orders didn't double: the rule failed today],
  )
  #note[Grossmann & Rinderle-Ma (2015), §2.2.1. Truth values pass through the operators by the usual rules.]
]

#slide(title: [Predicate logic])[
  Adds the things the statements are _about_.
  #v(6pt)
  #table(
    columns: (auto, 1fr),
    table.header[Element][Example],
    [Constants (names)], [Andheri, M-58213, vada pav],
    [Variables], [$m$ for a member, $c$ for a café],
    [Functions], [$"spend"(m, "March")$: a member's spending in March],
    [Predicates], [$"Visits"(m, c)$: member $m$ visits café $c$],
    [Quantifiers], [$forall$ for all, $exists$ there exists],
  )
  #v(6pt)
  $exists m space forall c space "Visits"(m, c)$: some member has visited every café.
  #note[Grossmann & Rinderle-Ma (2015), §2.2.1.]
]

#slide(title: [When is a logical model true?])[
  Give every name a meaning in the business, then check every statement against the facts. If all of them come out true, that interpretation is a *model*.
  #v(10pt)
  #boxed(accent: true)[The *generic question* a logical model answers: is this statement true for our data? \ "Is there a member who has visited every café?" becomes a query on the warehouse.]
  #v(8pt)
  That is why logic sits under every database query you have written.
  #note[Grossmann & Rinderle-Ma (2015), §2.2.1.]
]

#check-slide(
  title: [Which formula says it?],
  [Translate: _"Every café sells masala chai."_],
  options: (
    [$exists c space "Sells"(c, "masala chai")$],
    [$forall c space "Sells"(c, "masala chai")$],
    [$"Sells"("Andheri", "masala chai")$],
    [$forall c space not "Sells"(c, "masala chai")$],
  ),
  answer: 1,
  why: [*B:* "for all $c$" is "every café".

    *A* says only that _some_ café sells it. *C* is a fact about one café. *D* says no café sells it.],
)

// ---- Segment 2: ontologies -----------------------------------------------------

#slide(title: [Ontology])[
  #boxed(accent: true)[An ontology is "a specification of a conceptualization". #h(4pt) #text(size: 15pt)[(Gruber, 1993)]]
  #v(10pt)
  In practice: a shared vocabulary of *classes* and *relations*, with *instances* and *rules*, that fixes what each term means, independent of how any one system stores the data.
  #v(8pt)
  #table(
    columns: (1fr, 1fr, 1fr),
    table.header[Communication][Inference][Organisation and reuse],
    [Systems and people use terms the same way], [Software can reason over the definitions], [Knowledge is kept in one place and reused],
  )
  #note[Grossmann & Rinderle-Ma (2015), §2.2.2: the reasons for using ontologies.]
]

#worked-slide(
  title: [An ontology for Kettle & Kulhad],
  [*Classes:* Person, Product, Café, Order.],
  [*Is-a hierarchy:* Member and Staff are Persons; Snack and Beverage are Products.],
  [*Relations:* a Member _places_ an Order; an Order is _at_ a Café and _contains_ Products.],
  [*Instances:* M-58213 is a Member; Andheri is a Café.],
  [*A rule* settles the hook: an _active member_ is a Member who placed an Order in the last 60 days. Every department now counts the same thing.],
)

#slide(title: [The ontology, drawn])[
  #align(center, fig-ontology)
  #note[Left: every class _is a_ kind of its parent; Café and Order are Things too. Right: how instances of the classes relate.]
]

#slide(title: [Ontologies in practice])[
  - Written in languages such as *OWL*, the Web Ontology Language behind the Semantic Web
  - Edited with tools such as *Protégé*, a free, open-source ontology editor
  - Shared across organisations: health records between hospitals, orders between business partners
  #v(10pt)
  #boxed[OWL makes the *open-world assumption*: if something isn't stated, it is *unknown*, not false. That suits the web, where no one has all the facts.]
  #note[Grossmann & Rinderle-Ma (2015), §2.2.2.]
]

// ---- Segment 3: frames ---------------------------------------------------------

#slide(title: [Frames])[
  A *frame* describes an object as a set of *slots*. A slot holds a value, a default, or a procedure that works the value out.
  #v(10pt)
  #context {
    let c = fig-colors()
    grid(
      columns: (1fr, 1.2fr),
      column-gutter: 18pt,
      frame-box(c, [Person], (
        ([Name], [—]),
        ([Phone], [—]),
        ([Home café], [—]),
      )),
      frame-box(c, accent: true, [Loyalty Member], (
        ([Is a], [Person: inherits its slots]),
        ([Points], [_procedure:_ 1 per ₹10 spent]),
        ([Tier], [_default:_ Silver]),
        ([Offers consent], [_default:_ no]),
      )),
    )
  }
  #note[Frames are Minsky's (1974) idea; defaults and inheritance come from him. Grossmann & Rinderle-Ma (2015), §2.2.2.]
]

#check-slide(
  title: [Default or value?],
  [Member M-58213's frame has _Tier: Gold_ filled in. The Loyalty Member frame's default is Silver. What is M-58213's tier?],
  options: ([Silver: the default always applies], [Gold: a given value overrides the default], [Both: the slot holds two values], [Unknown until the default is removed]),
  answer: 1,
  why: [*B:* a default only fills a slot when nothing else does. A given value replaces it.

    *A* would make defaults useless for anyone who isn't typical, which is exactly when you record a value.],
)

#slide(title: [Closed world or open world?])[
  _Does member M-58213 have a birthday on file?_ The system has no record of one.
  #v(8pt)
  #pause
  #grid(
    columns: (1fr, 1fr),
    column-gutter: 18pt,
    boxed(accent: true)[*Closed world* (frames): what can't be proved is false. \ No birthday, so no birthday offer.],
    boxed[*Open world* (OWL): what isn't stated is unknown. \ Maybe there is a birthday; we just don't know it.],
  )
  #v(10pt)
  Closed-world reasoning suits a company's own systems, which hold partial knowledge but must still act on it.
  #note[Grossmann & Rinderle-Ma (2015), §2.2.2, with their example: "all birds can fly" is true in a closed world that contains no penguins.]
]

#activity-slide(title: [Write a frame], mode: [Pairs], time: [8 min])[
  A Person frame and the rules of the loyalty scheme are on the next slide. Write the Loyalty Member frame, then use it to answer a question about one member.
][
  A frame with at least one default and one procedure, and your answer.
]

#materials-slide(title: [Write a frame])[
  #whatsapp-text(read("../whatsapp/l9-write-a-frame.txt"))
]

#myth-slide(
  [An ontology is just a database schema.],
  [A schema says how one system stores data. An ontology says what the terms _mean_, for every system and person that uses them, independent of storage.],
)

// ---- Close -------------------------------------------------------------------

#slide(title: [L9 in three lines])[
  + *Logic* states facts and rules as true-or-false statements; predicate logic adds names, predicates and quantifiers, and asks whether a statement holds for the data.
  + An *ontology* fixes a shared vocabulary of classes, relations, instances and rules, so every system and department means the same thing.
  + A *frame* describes an object by slots, with defaults and inheritance, and reasons under the *closed-world* assumption.
  #pause
  #v(8pt)
  #boxed(accent: true)[*Before you go:* in one line, how would an ontology have settled the three "active member" numbers?]
]

#reading-slide(
  ([Grossmann & Rinderle-Ma (2015)], [§2.2–2.2.3, pp. 46–51], [Logical structures; ontologies; frames]),
  ([Gruber (1993)], ["A translation approach to portable ontology specifications"], [Optional: the paper behind the definition of ontology]),
  ([Minsky (1974)], ["A framework for representing knowledge", MIT AI Memo 306], [Optional: where frames, slots and defaults come from]),
)
