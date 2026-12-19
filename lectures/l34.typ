// L34 · The Apriori algorithm, and the Module 5 recap.
// Syllabus 5.3 (association rules: Apriori algorithm).
// Sources: Vercellis (2009) §11.2–11.4.
// The itemset lattice and the module map are drawn with fletcher; the count of
// candidates with lilaq.
// Timing and talking points: manual, L34.

#import "../deck.typ": *

// The itemsets of three items, level by level. Vada pav is rare, so every
// itemset that contains it is rare too: greyed and dashed, never counted.
#let fig-lattice = context {
  let c = fig-colors()
  set text(size: 13pt, fill: c.ink)
  let cut = (paint: c.soft, thickness: .8pt, dash: "dashed")
  let n(body) = box(width: 112pt, align(center, body))
  let off(body) = text(fill: c.soft, body)
  diagram(
    spacing: (14pt, 34pt),
    node-shape: rect,
    node-stroke: .8pt + c.line,
    node-inset: 7pt,
    edge-stroke: .8pt + c.line,
    node((0, 0), n[chai], name: <c>),
    node((1, 0), n[samosa], name: <s>),
    node((2, 0), n[*vada pav: 20%*], stroke: 1.5pt + c.accent, name: <v>),
    node((0, 1), n[chai, samosa], name: <cs>),
    node((1, 1), n(off[chai, vada pav]), stroke: cut, name: <cv>),
    node((2, 1), n(off[samosa, vada pav]), stroke: cut, name: <sv>),
    node((1, 2), n(off[all three]), stroke: cut, name: <csv>),
    edge(<c>, <cs>), edge(<s>, <cs>),
    edge(<c>, <cv>, stroke: cut), edge(<v>, <cv>, stroke: cut),
    edge(<s>, <sv>, stroke: cut), edge(<v>, <sv>, stroke: cut),
    edge(<cs>, <csv>, stroke: cut), edge(<cv>, <csv>, stroke: cut), edge(<sv>, <csv>, stroke: cut),
  )
}

// Itemsets possible at each level for the five Andheri items, against those
// Apriori actually counts at minimum support 30%: 11 of 31.
#let fig-counted = context {
  let c = fig-colors()
  set text(size: 13pt, fill: c.ink)
  show: lq.set-diagram(fill: none, xaxis: (mirror: false), yaxis: (mirror: false))
  show lq.selector(lq.spine): set line(stroke: c.soft)
  let ks = (1, 2, 3, 4, 5)
  lq.diagram(
    width: 6.4cm,
    height: 4.6cm,
    xlim: (0.4, 5.6),
    ylim: (0, 11),
    xlabel: [Itemset size],
    ylabel: [Itemsets],
    xaxis: (ticks: ks, subticks: none),
    yaxis: (ticks: (0, 5, 10), subticks: none),
    lq.bar(ks, (5, 10, 10, 5, 1), offset: -0.19, width: 0.36, fill: c.soft),
    lq.bar(ks, (5, 6, 0, 0, 0), offset: 0.19, width: 0.36, fill: c.accent),
  )
}

// Apriori on L33's ten Andheri bills, minimum support 30%.
#let fig-levels = context {
  let c = fig-colors()
  set text(size: 15pt)
  let out(body) = text(fill: c.soft, body)
  let hot(body) = text(fill: c.accent, weight: "bold", body)
  table(
    columns: (auto, 1fr, auto),
    align: (left, left, right),
    table.header[Level][Itemset][Support],
    [1], [chai], [70%],
    [1], [samosa], [50%],
    [1], [puff], [40%],
    [1], [cold coffee], [30%],
    [1], out[vada pav: dropped], out[20%],
    [2], hot[chai, samosa], hot[40%],
    [2], out[five other pairs], out[≤ 20%],
  )
}

// Rules from one frequent triple, {chai, samosa, vada pav}, in a week of
// Bandra bills: supports from phase 1, so no bill is read again.
#let fig-triple = context {
  let c = fig-colors()
  set text(size: 14pt)
  let ok(body) = text(fill: c.accent, weight: "bold", body)
  table(
    columns: (auto, auto),
    align: (left, right),
    table.header[Rule][Confidence],
    [chai, samosa → vada pav], ok[20 ÷ 30 = 67%],
    [chai, vada pav → samosa], ok[20 ÷ 25 = 80%],
    [samosa, vada pav → chai], ok[20 ÷ 22 = 91%],
    [chai → samosa, vada pav], [20 ÷ 70 = 29%],
    [samosa → chai, vada pav], [20 ÷ 40 = 50%],
    [vada pav → chai, samosa], ok[20 ÷ 30 = 67%],
  )
}

// Module 5 on one page.
#let fig-module-map = context {
  let c = fig-colors()
  set text(size: 13pt, fill: c.ink)
  let lec(n, body) = box(width: 150pt, align(center)[#text(font: body-font, weight: "medium", size: 16pt, fill: c.accent, bottom-edge: "descender", n) \ #body])
  let link(body) = text(size: 11pt, fill: c.soft, body)
  diagram(
    spacing: (84pt, 46pt),
    node-shape: rect,
    node-stroke: .8pt + c.line,
    node-inset: 7pt,
    edge-stroke: .9pt + c.soft,
    node((0, 0), lec[L28][classification: target, phases, families], name: <l28>),
    node((1, 0), lec[L29][evaluation: confusion matrix, ROC, lift], name: <l29>),
    node((2, 0), lec[L30][naive Bayes; logistic regression], name: <l30>),
    node((0, 1), lec[L31][clustering: distances, #box[K-means]], name: <l31>),
    node((1, 1), lec[L32][hierarchies, dendrograms, silhouette], name: <l32>),
    node((2, 1), lec[L33–L34][association rules; Apriori], name: <l33>),
    edge(<l28>, <l29>, "-|>", link[judge]),
    edge(<l29>, <l30>, "-|>", link[two methods]),
    edge(<l28>, <l31>, "-|>", link[no target], label-side: right),
    edge(<l31>, <l32>, "-|>", link[how many?]),
    edge(<l32>, <l33>, "-|>", link[bills]),
  )
}

= The Apriori algorithm, and the Module 5 recap <sec:apriori>

#warm-up-slide(
  title: [What do you remember from L28 to L33?],
  time: [4 min],
  ([Support of X → Y is...?], [the share of bills with both X and Y (L33)]),
  ([A lift of 1 means...?], [X makes Y no more likely than chance (L33)]),
  ([A cross-validation tests each member...?], [exactly once (L29)]),
  ([K-medoids uses as centres...?], [real members (L31)]),
)

#case-slide(
  title: [Too many itemsets],
  facts: (([25], [menu items]), ([3.4 crore], [possible itemsets]), ([60 lakh], [bills to scan for each])),
)[
  With 25 items there are about 3.4 crore possible itemsets. Counting the support of every one, across 60 lakh bills, is hopeless. *Predict: which itemsets could you skip without counting them?*
]

#objectives-slide(
  outcome: [CO5],
  [State the Apriori principle, and use it to skip itemsets],
  [Run Apriori level by level, then split frequent itemsets into strong rules],
  [Connect Module 5's lectures, and answer a 10-mark question on them],
)

// ---- Segment 1: Apriori ------------------------------------------------------------

#slide(title: [The Apriori principle])[
  #grid(
    columns: (1fr, auto),
    column-gutter: 22pt,
    align: horizon,
    [
      #set text(size: 17pt)
      #boxed(accent: true)[If an itemset is frequent, *every subset* of it is frequent. So if an itemset is rare, every *superset* is rare too.]
      #v(8pt)
      Vada pav is in only 20% of bills, below the 30% minimum. Every set that holds vada pav is in at most 20%: skip them all, uncounted.
    ],
    fig-lattice,
  )
  #note[Vercellis (2009), §11.3, Theorem 11.1. Frequent means at or above the minimum support.]
]

#slide(title: [Apriori, step by step])[
  #grid(
    columns: (1fr, auto),
    column-gutter: 20pt,
    align: horizon,
    [
      #set text(size: 16pt)
      + *Level 1:* count each item; keep the frequent ones.
      + *Level k + 1:* build candidates only from frequent itemsets of level k; drop any with a rare subset.
      + *Count* the candidates' support; keep the frequent ones.
      + Stop when no candidates are left.
      + *Rules:* split each frequent itemset into X → Y; keep those above the minimum confidence.
    ],
    stack(
      dir: ttb,
      spacing: 6pt,
      fig-counted,
      text(size: 13pt)[Grey: possible itemsets. Red: counted, 11 of 31.],
    ),
  )
  #note[Vercellis (2009), §11.3.1–11.3.2, Procedures 11.1 and 11.2. To go faster still: better data structures, splitting the bills into parts, or a sample (L23).]
]

#worked-slide(
  title: [Apriori on the Andheri bills],
  intro: [Minimum support 30%, minimum confidence 60%.],
  aside: fig-levels,
  [*Level 1:* vada pav (20%) is dropped; four items stay.],
  [*Level 2:* six pairs of the four; only *{chai, samosa}* reaches 30%.],
  [*Level 3:* one frequent pair can't form a triple: stop.],
  [*Rules:* samosa → chai 80% ✓; chai → samosa 57% ✗. One strong rule.],
)

#check-slide(
  title: [Which candidate to skip?],
  [In another week, every pair is frequent except {puff, samosa}. Which level-3 candidate can Apriori skip without counting?],
  options: (
    [{chai, samosa, cold coffee}],
    [{chai, puff, samosa}],
    [{chai, cold coffee, puff}],
    [None: every triple must be counted],
  ),
  answer: 1,
  why: [*B.* It contains the rare pair {puff, samosa}, so it is rare too.

    *A* and *C* contain only frequent pairs, so they must be counted. *D* ignores the Apriori principle.],
)

#activity-slide(title: [Apriori by hand], mode: [Pairs], time: [8 min])[
  L33's ten Dadar bills are on the next slide. Run Apriori and generate the strong rules.
][
  The frequent itemsets at each level, what was skipped, and the strong rules.
]

#materials-slide(title: [Apriori by hand])[
  #whatsapp-text(read("../whatsapp/l34-apriori-by-hand.txt"))
]

#worked-slide(
  title: [Six rules from one triple],
  intro: [A week of Bandra bills. Minimum support 20%, minimum confidence 60%. Phase 1 found {chai, samosa, vada pav} in 20% of bills.],
  aside: fig-triple,
  [A frequent itemset of $k$ items splits into $2^k - 2$ rules: *six* for three items.],
  [Confidence = the triple's support ÷ the body's support: chai, samosa in 30% of bills, so 20 ÷ 30 = 67%.],
  [Every support is known from phase 1: *no bill is read again*.],
  [Four rules reach 60% (red). Chai alone, or samosa alone, says too little about the other two.],
)

#check-slide(
  title: [How many rules?],
  [Phase 1 finds {chai, samosa, puff, cold coffee} frequent. How many rules can be split from it, before confidence is checked?],
  options: (
    [6],
    [8],
    [14],
    [16],
  ),
  answer: 2,
  why: [*C.* $2^4 - 2 = 14$: every way to put the four items into a non-empty body and a non-empty head.

    *A* counts the pairs inside it. *B* and *D* forget to drop the two splits with an empty side, or drop too few.],
)

#slide(title: [General association rules])[
  #set text(size: 17pt)
  So far, rules were *binary*, *asymmetric* and *one-dimensional*. Rules can also use:
  #table(
    columns: (auto, 1fr),
    table.header[Kind][Example at Kettle & Kulhad],
    [Categories], [Each city becomes its own yes-or-no item: {Pune} → {cold coffee}],
    [Numbers], [Banded first (L24): {bill over ₹300} → {app order}],
    [*Several dimensions*], [{Pune, evening, rain} → {cold coffee}],
    [*Levels of a hierarchy*], [{fried snack} → {chai}, when no single snack is frequent],
    [Sequences], [Bills in order: a member who buys cold coffee in May buys it in June],
  )
  #v(4pt)
  #boxed(accent: true)[Lower minimum support finds more rules, and more noise; set it from what the business can act on.]
  #note[Vercellis (2009), §11.4: each kind is turned into yes-or-no items, then mined with Apriori or a variant.]
]

// ---- Module 5 recap ------------------------------------------------------------

#slide(title: [Module 5 on one page])[
  #v(6pt)
  #align(center, fig-module-map)
  #note[Before showing it: ask the class which method fits each question: who leaves, which segments, what goes together.]
]

#slide(title: [Exam practice], repeat: 2, self => {
  let (uncover, ..) = utils.methods(self)
  _tab([Exam-style · 10 marks], time: [5 min to outline])
  v(14pt, weak: true)
  [*Kettle & Kulhad wants to (i) predict which members will leave, (ii) group members into segments, and (iii) design combos. (a) Name a suitable technique for each and say why. (b) How would you evaluate the churn model? (c) Explain the Apriori principle with an example.*]
  v(8pt)
  uncover("2-", {
    set text(size: 16pt)
    table(
      columns: (1fr, auto),
      table.header[What earns the marks][Marks],
      [(a) Classification (naive Bayes or logistic regression), clustering (K-means or hierarchical), association rules, each with a reason], [3],
      [(b) A held-out test set or cross-validation; the confusion matrix; recall and precision; ROC or lift], [4],
      [(c) Subsets of frequent itemsets are frequent; a worked skip on bills], [3],
    )
  })
})

#myth-slide(
  [Apriori finds the best rules.],
  [It finds every rule above the thresholds you set, quickly. Whether a rule is useful, or just obvious, is still for people to judge: check the lift.],
)

// ---- Close -------------------------------------------------------------------

#slide(title: [L34 in three lines])[
  + The *Apriori principle*: subsets of frequent itemsets are frequent, so supersets of rare ones can be skipped.
  + Apriori counts level by level, then splits frequent itemsets into rules above a minimum confidence.
  + Module 5: *classify* with a target, *cluster* without one, find *rules* in transactions.
  #pause
  #v(8pt)
  #boxed(accent: true)[*Before you go:* which Module 5 method would you use first at Kettle & Kulhad, and on what question?]
]

#reading-slide(
  ([Vercellis (2009)], [§11.3–11.4, pp. 284–290], [The Apriori principle; generating frequent itemsets and strong rules; general association rules]),
  ([Vercellis (2009)], [ch. 10–12], [To revise all of Module 5]),
)
