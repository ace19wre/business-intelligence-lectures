// L33 · Association rules.
// Syllabus 5.3 (association rules: structure of association rules).
// Sources: Vercellis (2009) §11.1–11.2.
// The lift chart is drawn with lilaq; the two phases with fletcher.
// Timing and talking points: manual, L33.

#import "../deck.typ": *

// Ten Andheri bills: what each held.
#let fig-bills = context {
  let c = fig-colors()
  set text(size: 15pt)
  table(
    columns: (auto, 1fr),
    table.header[Bill][Items],
    [1], [chai, samosa],
    [2], [chai, samosa, vada pav],
    [3], [chai, puff],
    [4], [cold coffee, puff],
    [5], [chai, samosa],
    [6], [chai, vada pav],
    [7], [cold coffee, samosa],
    [8], [chai, samosa, puff],
    [9], [chai],
    [10], [cold coffee, puff],
  )
}

// The same ten bills as Vercellis's 0/1 matrix: one row per bill, one column
// per item. The chai and samosa columns carry the red, for the worked example.
#let fig-matrix = context {
  let c = fig-colors()
  set text(size: 16pt)
  let rows = (
    (1, 1, 0, 0, 0), (1, 1, 1, 0, 0), (1, 0, 0, 1, 0), (0, 0, 0, 1, 1), (1, 1, 0, 0, 0),
    (1, 0, 1, 0, 0), (0, 1, 0, 0, 1), (1, 1, 0, 1, 0), (1, 0, 0, 0, 0), (0, 0, 0, 1, 1),
  )
  let cell(v, both) = if v == 1 {
    text(fill: if both { c.accent } else { c.ink }, weight: if both { "bold" } else { "regular" })[1]
  } else { text(fill: c.soft)[0] }
  table(
    columns: 6,
    align: center,
    inset: (x: 7pt, y: 3.5pt),
    table.header[Bill][Chai][Samosa][Vada pav][Puff][Cold coffee],
    ..rows.enumerate().map(((i, r)) => {
      let both = r.at(0) == 1 and r.at(1) == 1
      ([#(i + 1)], ..r.enumerate().map(((j, v)) => cell(v, both and j < 2)))
    }).flatten(),
  )
}

// Confidence against the share of bills that hold the head anyway, for three
// rules from the Andheri bills. Lift is the ratio of the two bars.
#let fig-lift = context {
  let c = fig-colors()
  set text(size: 13pt, fill: c.ink)
  show: lq.set-diagram(fill: none, xaxis: (mirror: false), yaxis: (mirror: false))
  show lq.selector(lq.spine): set line(stroke: c.soft)
  let rules = ([samosa → chai], [cold coffee → puff], [puff → chai])
  let conf = (0.80, 0.67, 0.50)
  let base = (0.70, 0.40, 0.70)
  let lift = ([1.14], [1.67], [0.71])
  let ys = (2, 1, 0)
  lq.diagram(
    width: 7.2cm,
    height: 5cm,
    xlim: (0, 1.25),
    ylim: (-0.6, 2.6),
    xlabel: [Share of bills],
    xaxis: (ticks: (0, 0.25, 0.5, 0.75, 1), subticks: none),
    yaxis: (ticks: ys.zip(rules), subticks: none),
    lq.hbar(conf, ys.map(y => y + 0.19), width: 0.36, fill: c.ink),
    lq.hbar(base, ys.map(y => y - 0.19), width: 0.36, fill: c.soft),
    ..range(3).map(i => lq.place(
      calc.max(conf.at(i), base.at(i)) + 0.04,
      ys.at(i),
      align: left,
      text(size: 12pt, fill: if i == 2 { c.accent } else { c.ink }, weight: "bold")[lift #lift.at(i)],
    )),
  )
}

// How fast the possible itemsets and rules grow with the number of items:
// 2^n − 1 itemsets and 3^n − 2^(n+1) + 1 rules (Vercellis, eq. 11.9).
#let fig-growth = context {
  let c = fig-colors()
  set text(size: 16pt)
  let hot(body) = text(fill: c.accent, weight: "bold", body)
  table(
    columns: (auto, auto, auto),
    inset: (x: 14pt, y: 5pt),
    align: (left, right, right),
    table.header[Items][Possible itemsets][Possible rules],
    [5], [31], [180],
    [10], [1,023], [57,002],
    [25 (the menu)], hot[3.4 crore], hot[85,000 crore],
  )
}

// The two phases of mining strong rules: frequent itemsets by support, then
// rules by confidence; lift and people judge what is left.
#let fig-phases = context {
  let c = fig-colors()
  set text(size: 14pt, fill: c.ink)
  let n(head, how) = box(width: 140pt, align(center)[#head \ #text(size: 12pt, fill: c.soft, how)])
  diagram(
    spacing: (26pt, 20pt),
    node-shape: rect,
    node-stroke: .8pt + c.line,
    node-inset: 8pt,
    edge-stroke: 1pt + c.soft,
    node((0, 0), n[Bills][all transactions], name: <b>),
    node((1, 0), n[*Frequent itemsets*][support ≥ minimum], stroke: 1.5pt + c.accent, name: <f>),
    node((2, 0), n[Strong rules][confidence ≥ minimum], name: <r>),
    node((3, 0), n[Rules to act on][lift, judgement], name: <a>),
    edge(<b>, <f>, "-|>"),
    edge(<f>, <r>, "-|>"),
    edge(<r>, <a>, "-|>"),
  )
}

= Association rules <sec:association>

#warm-up-slide(
  title: [What do you remember from L11 to L32?],
  time: [4 min],
  ([A dendrogram is cut to give...?], [clusters: the branches below the cut (L32)]),
  ([A negative silhouette means...?], [the member is closer to another cluster (L32)]),
  ([$P(A | B)$ is...?], [the chance of A among the cases where B happened (L11)]),
  ([Lift in L29 compared...?], [a ranked list with picking at random (L29)]),
)

#case-slide(
  title: [What goes with chai?],
  facts: (([60 lakh], [bills a year]), ([25], [items on the menu]), ([1], [monsoon combo to design])),
)[
  The menu team wants a monsoon combo at a small discount. It should pair items people already buy together, so the combo feels natural. *Predict: how would you find, in 60 lakh bills, which items go together?*
]

#objectives-slide(
  outcome: [CO5],
  [Describe transactions, itemsets and rules of the form X → Y],
  [Compute a rule's support, confidence and lift, and say which rules are strong],
  [Explain why rules are mined in two phases, and tell one-dimension rules from rules over several],
)

// ---- Segment 1: structure -----------------------------------------------------------

#slide(title: [Transactions and rules])[
  #grid(
    columns: (1fr, auto),
    column-gutter: 22pt,
    align: horizon,
    [
      #set text(size: 16pt)
      #table(
        columns: (auto, 1fr),
        table.header[Term][At Kettle & Kulhad],
        [Item], [One thing on the menu],
        [Transaction], [One bill: the items bought together],
        [Itemset], [Any set of items: {chai, samosa}],
        [Rule X → Y], [Bills with X tend to have Y: {samosa} → {chai}],
      )
      #v(4pt)
      X and Y share no items. A rule says items go *together*, not that one *causes* the other (L13).
    ],
    fig-matrix,
  )
  #note[Vercellis (2009), §11.1: the dataset as a 0/1 matrix, one row per transaction (his Table 11.2). His examples: shopping baskets, web visits, card purchases, insurance fraud.]
]

#slide(title: [Support, confidence, lift])[
  #set text(size: 17pt)
  #table(
    columns: (auto, 1fr, 1fr),
    table.header[Measure][Asks][Computed as],
    [*Support*], [How often do X and Y appear together?], [Bills with X and Y ÷ all bills],
    [*Confidence*], [When X is bought, how often is Y too?], [Bills with X and Y ÷ bills with X],
    [*Lift*], [Does X make Y more likely than usual?], [Confidence ÷ share of bills with Y],
  )
  #v(6pt)
  A *strong* rule passes a minimum support and a minimum confidence. A lift above 1 means the items go together more than chance would put them.
  #note[Vercellis (2009), §11.2, eq. 11.4, 11.6 and 11.10. Confidence is L11's conditional probability $P(Y | X)$.]
]

#worked-slide(
  title: [Samosa → chai],
  aside: fig-bills,
  [*Support:* chai and samosa together in bills 1, 2, 5 and 8: 4 of 10, *40%*.],
  [*Confidence:* samosa is in 5 bills; 4 have chai: *80%*.],
  [*Lift:* chai is in 7 of 10 bills anyway: 0.8 ÷ 0.7 = *1.14*. Only a little above chance.],
  [Cold coffee → puff: support 20%, confidence 67%, but lift 0.67 ÷ 0.4 = *1.67*: a pair worth a combo.],
)

#slide(title: [Strong is not enough])[
  #grid(
    columns: (auto, 1fr),
    column-gutter: 24pt,
    align: horizon,
    fig-lift,
    [
      #set text(size: 17pt)
      Each rule's *confidence* (top bar) against the share of all bills that hold the head *anyway* (bottom bar).
      #v(6pt)
      Puff → chai: half the puff bills have chai, but 70% of all bills do. Buying a puff makes chai *less* likely.
      #v(6pt)
      #boxed(accent: true)[Lift below 1: the items are *negatively* associated, however high the confidence.]
    ],
  )
  #note[Vercellis (2009), §11.2, "Lift of a rule": his strong rule {camera} → {printer} has confidence 0.66 while 75% of buyers take a printer anyway.]
]

#check-slide(
  title: [High confidence, low lift],
  [A rule {bun maska} → {chai} has 90% confidence. Chai is in 92% of all bills. What does the lift say?],
  options: (
    [Bun maska strongly drives chai sales],
    [About 0.98: buying bun maska barely changes the chance of chai],
    [The rule is wrong, because confidence is high],
    [Lift can't be computed without support],
  ),
  answer: 1,
  why: [*B.* 0.90 ÷ 0.92 ≈ 0.98: chai is in nearly every bill whatever else is bought.

    *A* reads confidence as influence. *C*: high confidence and low lift often go together for popular items. *D*: lift needs confidence and Y's share only.],
)

#activity-slide(title: [Score the rules], mode: [Pairs], time: [8 min])[
  Ten Dadar bills are on the next slide. Work out support, confidence and lift for three rules.
][
  Three rules' support, confidence and lift; which are strong; the pair for the combo.
]

#materials-slide(title: [Score the rules])[
  #whatsapp-text(read("../whatsapp/l33-score-the-rules.txt"))
]

// ---- Segment 2: mining rules at scale ----------------------------------------------

#slide(title: [Why not score every rule?])[
  #set text(size: 17pt)
  #align(center, fig-growth)
  #v(8pt)
  Too many to score one by one. Support depends only on the items in the rule, not on which side they sit, so mining runs in *two phases*:
  #v(4pt)
  #align(center, fig-phases)
  #note[Vercellis (2009), §11.2: $N_T = 3^n - 2^(n+1) + 1$ possible rules for $n$ items (eq. 11.9); the first phase is the costly one. L34's Apriori does it.]
]

#check-slide(
  title: [Which measure stays the same?],
  [Turn {cold coffee} → {puff} around into {puff} → {cold coffee}. Which measures stay the same?],
  options: (
    [Support only],
    [Confidence only],
    [Support and lift],
    [All three],
  ),
  answer: 2,
  why: [*C.* Both rules count the same bills, 20%. Lift is both-together ÷ (X's share × Y's share): 0.2 ÷ (0.3 × 0.4) = 1.67 either way.

    *A* misses lift. *B*: confidence changes: 67% one way, 50% the other (bills with puff, 4). *D*: confidence divides by the body's count.],
)

#slide(title: [One dimension or several])[
  #set text(size: 17pt)
  #table(
    columns: (auto, 1fr, 1fr),
    table.header[Kind][Uses][Example],
    [*Single-dimension*], [One attribute: the items in the bill], [{samosa} → {chai}],
    [Several dimensions], [Other attributes too: café, time, weather], [{Pune, evening} → {cold coffee}],
  )
  #v(6pt)
  Today's rules are *binary* (an item is in the bill or not) and *asymmetric*: a purchase matters, a non-purchase doesn't. Numbers are first cut into bands (L24).
  #note[Vercellis (2009), §11.2 and §11.4; rules with several attributes return in L34.]
]

#myth-slide(
  [A rule with 90% confidence shows a strong link between the items.],
  [Not if Y is in most bills anyway. Chai is in 7 of 10 bills, so almost anything "predicts" chai. Check the lift.],
)

// ---- Close -------------------------------------------------------------------

#slide(title: [L33 in three lines])[
  + Association rules X → Y find items that appear in the same *transactions*.
  + *Support* counts how often they appear together, *confidence* how often Y follows X, *lift* whether that beats chance.
  + Rules are mined in two phases: *frequent itemsets* by support, then *strong rules* by confidence.
  #pause
  #v(8pt)
  #boxed(accent: true)[*Before you go:* propose a combo from today's numbers, and justify it with support, confidence and lift.]
]

#reading-slide(
  ([Vercellis (2009)], [§11.1–11.2, pp. 277–283], [Motivation and structure of association rules; single-dimension rules; lift]),
)
