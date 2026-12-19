// L30 · Bayesian methods and logistic regression.
// Syllabus 5.1 (Bayesian methods, logistic regression).
// Sources: Vercellis (2009) §10.4–10.5.
// The network is drawn with fletcher; the logistic curve with lilaq.
// Timing and talking points: manual, L30.

#import "../deck.typ": *

// Naive Bayes for one member: the prior times three class-conditional
// probabilities, for each class. Silver shares follow L26's tier table.
#let fig-naive = context {
  let c = fig-colors()
  set text(size: 16pt)
  let hot(body) = text(fill: c.accent, weight: "bold", body)
  table(
    columns: (auto, 1fr, 1fr),
    align: (left, right, right),
    table.header[][Left][Stayed],
    [Prior], [0.15], [0.85],
    [No visit in 30 days], [0.70], [0.10],
    [Never uses the app], [0.60], [0.30],
    [Silver tier], [0.80], [0.64],
    [*Product*], hot[0.050], [0.016],
  )
}

// A small Bayesian network: arcs are the dependencies experts allow; each node
// holds a table of its chances given its parents.
#let fig-network = context {
  let c = fig-colors()
  set text(size: 15pt, fill: c.ink)
  let n(body) = box(width: 120pt, align(center, body))
  diagram(
    spacing: (60pt, 34pt),
    node-shape: rect,
    node-stroke: .8pt + c.line,
    node-inset: 9pt,
    edge-stroke: 1pt + c.soft,
    node((0, 0), n[App use], name: <app>),
    node((1, 0), n[Visits a month], name: <vis>),
    node((0, 1), n[Tier], name: <tier>),
    node((1, 1), n[*Leaves*], stroke: 1.5pt + c.accent, name: <left>),
    edge(<app>, <vis>, "-|>"),
    edge(<vis>, <left>, "-|>"),
    edge(<tier>, <left>, "-|>"),
  )
}

// The logistic (sigmoid) curve: any score z becomes a probability between 0 and 1.
#let fig-sigmoid = context {
  let c = fig-colors()
  set text(size: 13pt, fill: c.ink)
  show: lq.set-diagram(fill: none, xaxis: (mirror: false), yaxis: (mirror: false))
  show lq.selector(lq.spine): set line(stroke: c.soft)
  let zs = range(121).map(i => -6 + i / 10)
  lq.diagram(
    width: 8cm,
    height: 4.6cm,
    xlim: (-6, 6),
    ylim: (0, 1.02),
    xlabel: [Score $z$],
    ylabel: [Chance of leaving],
    xaxis: (ticks: (-6, -4, -2, 0, 2, 4, 6), subticks: none),
    yaxis: (ticks: (0, 0.5, 1), subticks: none),
    lq.plot((-6, 6), (0.5, 0.5), mark: none, stroke: (paint: c.soft, thickness: 1pt, dash: "dashed")),
    lq.plot(zs, zs.map(z => 1 / (1 + calc.exp(-z))), mark: none, stroke: 2pt + c.accent),
  )
}

// A fitted churn model's coefficients and three members worked through it.
#let fig-members = context {
  let c = fig-colors()
  set text(size: 16pt)
  let hot(body) = text(fill: c.accent, weight: "bold", body)
  table(
    columns: (auto, auto, auto, auto, auto),
    align: (left, right, right, right, right),
    table.header[Member][Days][Trend][$z$][Chance],
    [A], [40], [0.5], [−0.30], [0.43],
    [B], [60], [0.3], [1.14], hot[0.76],
    [C], [10], [1.1], [−2.82], [0.06],
  )
}

= Bayesian methods and logistic regression <sec:bayes>

#warm-up-slide(
  title: [What do you remember from L11 to L29?],
  time: [4 min],
  ([Precision divides by...?], [everyone predicted to leave (L29)]),
  ([Recall divides by...?], [everyone who actually left (L29)]),
  ([A prior is...?], [how common the state is before any evidence (L11)]),
  ([A regression line predicts...?], [a number from the explanatory variables (L12)]),
)

#case-slide(
  title: [Three warning signs],
  facts: (([15%], [of members left last year]), ([3], [warning signs for one member]), ([?], [the chance this member leaves])),
)[
  In L11, one signal changed the chance that a member leaves. Member M-90311 shows three: no visit in 30 days, never uses the app, and a Silver card. *Predict: should three warning signs add up, multiply, or something else?*
]

#objectives-slide(
  outcome: [CO5],
  [Classify with naive Bayes: priors, class-conditional probabilities, the most probable class],
  [Explain the naive independence assumption, and what Bayesian networks relax],
  [Read a logistic regression: the S-shaped curve, the score, and the sign of a coefficient],
)

// ---- Segment 1: Bayesian classifiers ----------------------------------------------------

#slide(title: [Bayes, for classification])[
  #set text(size: 17pt)
  For each class, multiply how common the class is by how common this member's pattern is within it. The larger product wins.
  #v(4pt)
  #table(
    columns: (auto, auto, 1fr),
    table.header[Part][Written][For the churn model],
    [Prior], [$P(y)$], [Share of each class in the training set: 15% left],
    [Class-conditional], [$P(x | y)$], [How common this member's pattern is among leavers, and among stayers],
    [Posterior], [$P(y | x)$], [The chance of each class, given the pattern: proportional to the two above multiplied],
  )
  #v(4pt)
  The catch: 50 yes-or-no attributes make $2^50$, about $10^15$, patterns, too many to count.
  #note[Vercellis (2009), §10.4. Picking the class with the largest posterior is the "maximum a posteriori" rule. L11's Bayes' theorem, applied to every class at once.]
]

#slide(title: [The naive assumption])[
  #set text(size: 17pt)
  Assume the attributes are *independent within each class*. Then the pattern's chance is a product of one-attribute chances, each a simple count:
  #v(4pt)
  #align(center)[$P(x | y) = P(x_1 | y) times P(x_2 | y) times dots.c times P(x_n | y)$]
  #v(6pt)
  - *Categorical attribute:* the share of that class's training members with that value.
  - *Numerical attribute:* read from a normal curve fitted to that class (L11).
  #v(4pt)
  #boxed(accent: true)[The assumption is rarely true, yet naive Bayes is often as accurate as far more complex classifiers.]
  #note[Vercellis (2009), §10.4.1–10.4.2. His worked example is the same churn problem, with eleven attributes.]
]

#worked-slide(
  title: [Naive Bayes for M-90311],
  aside: fig-naive,
  [*Priors:* 15% left last year, 85% stayed.],
  [*Leave:* 0.15 × 0.70 × 0.60 × 0.80 = *0.050*. *Stay:* 0.85 × 0.10 × 0.30 × 0.64 = 0.016.],
  [The larger product is "leave": *predict leaves*.],
  [*As a score:* 0.050 ÷ (0.050 + 0.016) ≈ *0.76*, the kind of score L28 thresholded.],
)

#check-slide(
  title: [Counting twice?],
  [Visits last month and visits the month before both go into a naive Bayes churn model. They correlate 0.85 (L27). What goes wrong?],
  options: (
    [Nothing: more attributes always help],
    [The same evidence is counted twice, so the model is overconfident],
    [The prior changes],
    [Naive Bayes can't use numerical attributes],
  ),
  answer: 1,
  why: [*B.* Naive Bayes multiplies the two as if they were independent, so one signal counts double. Drop one (L27) or let a Bayesian network link them.

    *A* is L23's myth. *C*: the prior is the share of leavers, untouched. *D*: numerical attributes use a normal curve.],
)

#slide(title: [Bayesian networks])[
  #grid(
    columns: (auto, 1fr),
    column-gutter: 28pt,
    align: horizon,
    fig-network,
    [
      #set text(size: 17pt)
      Experts draw the dependencies they believe in: app use affects visits, and visits and tier affect leaving.
      #v(6pt)
      Each node keeps a table: its chances given its parents only.
      #v(6pt)
      #boxed(accent: true)[Relaxes the naive assumption, but each extra arrow means more to count: keep them few.]
    ],
  )
  #note[Vercellis (2009), §10.4.3: an acyclic graph of dependencies plus a table of conditional probabilities for each variable.]
]

#activity-slide(title: [Naive Bayes by hand], mode: [Pairs], time: [8 min])[
  Counts from twenty training members, and two new members to classify, are on the next slide.
][
  The priors, the class-conditional probabilities you need, a class for each new member, and one member's score.
]

#materials-slide(title: [Naive Bayes by hand])[
  #whatsapp-text(read("../whatsapp/l30-naive-bayes-by-hand.txt"))
]

// ---- Segment 2: logistic regression ---------------------------------------------------

#slide(title: [Logistic regression])[
  #grid(
    columns: (auto, 1fr),
    column-gutter: 24pt,
    align: horizon,
    fig-sigmoid,
    [
      #set text(size: 17pt)
      Add up the attributes with weights, as L12's regression did, to get a score $z$.
      #v(6pt)
      The S-shaped *logistic* curve turns any $z$ into a chance between 0 and 1: $P = 1 \/ (1 + e^(-z))$.
      #v(6pt)
      $z = 0$ gives 0.5; large positive $z$, almost certain to leave.
    ],
  )
  #note[Vercellis (2009), §10.5. Equivalently, the log of the odds, $log(P \/ (1 - P))$, is a straight line in the attributes.]
]

#worked-slide(
  title: [Reading a churn model],
  intro: [Fitted model; all three members are Silver: \ $z = -2.5 + 0.06 times "days" - 1.2 times "trend" + 0.4 times "Silver"$],
  aside: fig-members,
  [*Positive coefficient:* more days since the last visit, more likely to leave.],
  [*Negative coefficient:* a rising visit trend makes leaving less likely.],
  [*B:* −2.5 + 3.6 − 0.36 + 0.4 = 1.14, so a chance of *0.76*.],
  [Each extra day multiplies the odds of leaving by about 1.06: 6% more.],
)

#check-slide(
  title: [What does −1.2 say?],
  [In the churn model, visit trend has the coefficient −1.2. What does that tell you?],
  options: (
    [Members whose visits are rising are less likely to leave],
    [A rising trend causes members to stay],
    [1.2% fewer members leave],
    [The model is wrong: chances can't be negative],
  ),
  answer: 0,
  why: [*A.* A negative coefficient lowers $z$, so it lowers the chance of leaving.

    *B* is a causal claim no model of past data can make (L13). *C* reads the coefficient as a percentage. *D*: $z$ can be negative; the curve keeps the chance between 0 and 1.],
)

#myth-slide(
  [Naive Bayes is useless, because its assumption is false.],
  [Attributes are rarely independent, yet naive Bayes often matches far more complex classifiers. It needs only counts, so it is fast and easy to explain.],
)

// ---- Close -------------------------------------------------------------------

#slide(title: [L30 in three lines])[
  + *Naive Bayes* multiplies each class's prior by its one-attribute chances, and picks the class with the larger product.
  + It assumes the attributes are *independent within each class*; *Bayesian networks* let experts draw the dependencies instead.
  + *Logistic regression* adds up weighted attributes into a score and bends it into a chance with the *S-shaped curve*; a coefficient's sign says which way it pushes.
  #pause
  #v(8pt)
  #boxed(accent: true)[*Before you go:* why is naive Bayes "naive", and when could that hurt the churn model?]
]

#reading-slide(
  ([Vercellis (2009)], [§10.4–10.5, pp. 251–258], [Bayesian methods: naive Bayes, his churn example, Bayesian networks; logistic regression]),
  ([Grossmann & Rinderle-Ma (2015)], [§2.4.2, pp. 61–67], [Optional: L11's Bayes' theorem, to revise]),
)
