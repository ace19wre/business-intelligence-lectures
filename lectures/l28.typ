// L28 · Classification problems.
// Syllabus 5.1 (classification problems).
// Sources: Vercellis (2009) §10.1.
// The phases are drawn with fletcher; the score chart with lilaq.
// Timing and talking points: manual, L28.

#import "../deck.typ": *

// Vercellis's Figure 10.2 for the churn model: last year's members split into a
// training set and a test set; the rules are tested, then used on this year's members.
#let fig-phases = context {
  let c = fig-colors()
  set text(size: 15pt, fill: c.ink)
  let box-of(title, sub) = box(width: 112pt, align(center)[*#title* \ #text(size: 12pt, fill: c.soft, sub)])
  let lab(body) = text(size: 12pt, fill: c.soft, body)
  // Gaps wide enough for the phase names to sit clear of the boxes.
  diagram(
    spacing: (72pt, 30pt),
    node-shape: rect,
    node-stroke: .8pt + c.line,
    node-inset: 8pt,
    edge-stroke: 1pt + c.soft,
    node((0, 0), box-of[Last year's members][left or stayed: known], name: <d>),
    node((1, 0), box-of[Training set][about 70% of them], name: <t>),
    node((2, 0), box-of[Classifier][learns the rules], stroke: 1.5pt + c.accent, name: <r>),
    node((3, 0), box-of[This year's members][left or stayed: unknown], name: <p>),
    node((1, 1), box-of[Test set][the other 30%], name: <v>),
    node((2, 1), box-of[Accuracy][predicted against known], name: <a>),
    edge(<d>, <t>, "-|>"),
    edge(<d>, <v>, "-|>"),
    edge(<t>, <r>, "-|>", lab[training]),
    edge(<v>, <a>, "-|>"),
    edge(<r>, <a>, "-|>", lab[test], label-side: left),
    edge(<r>, <p>, "-|>", text(size: 12pt, fill: c.accent)[prediction], stroke: 1.4pt + c.accent),
  )
}

// Ten held-out members and the rule "leaves if more than 30 days since the last
// visit": eight right, one false alarm (C), one missed leaver (F).
#let fig-holdout = context {
  let c = fig-colors()
  set text(size: 15pt)
  let no(body) = text(fill: c.accent, weight: "bold", body)
  table(
    columns: (auto, 1fr, 1fr, 1fr, auto),
    align: (left, right, center, center, center),
    table.header[Member][Days][Left?][Rule says][Right?],
    [A], [52], [yes], [yes], [✓],
    [B], [8], [no], [no], [✓],
    [C], [35], [no], [yes], no[✗],
    [D], [3], [no], [no], [✓],
    [E], [41], [yes], [yes], [✓],
    [F], [17], [yes], [no], no[✗],
    [G], [26], [no], [no], [✓],
    [H], [64], [yes], [yes], [✓],
    [I], [11], [no], [no], [✓],
    [J], [33], [yes], [yes], [✓],
  )
}

// Churn scores for twelve test members, by what actually happened, with the
// threshold at 0.5: four of five leavers caught, one voucher wasted.
#let fig-scores = context {
  let c = fig-colors()
  set text(size: 14pt, fill: c.ink)
  show: lq.set-diagram(fill: none, xaxis: (mirror: false), yaxis: (mirror: false))
  show lq.selector(lq.spine): set line(stroke: c.soft)
  let left = (0.91, 0.84, 0.72, 0.58, 0.43)
  let stayed = (0.66, 0.41, 0.31, 0.22, 0.15, 0.09, 0.05)
  lq.diagram(
    width: 15cm,
    height: 3.4cm,
    xlabel: [Churn score],
    xlim: (0, 1),
    ylim: (-0.6, 1.9),
    xaxis: (ticks: (0, 0.2, 0.4, 0.6, 0.8, 1), subticks: none),
    yaxis: (ticks: ((0, [Stayed]), (1, [Left])), subticks: none),
    lq.plot((0.5, 0.5), (-0.6, 1.5), mark: none, stroke: (paint: c.ink, thickness: 1.2pt, dash: "dashed")),
    lq.place(0.5, 1.72, text(size: 12pt)[threshold 0.5]),
    lq.scatter(stayed, stayed.map(_ => 0), color: c.soft, size: stayed.map(_ => 120)),
    lq.scatter(left, left.map(_ => 1), color: c.accent, size: left.map(_ => 120)),
  )
}

= Classification problems <sec:classification>

#warm-up-slide(
  title: [What do you remember from L8 to L27?],
  time: [4 min],
  ([Why did L8 test its forecasts on a held-out week?], [to see how they do on data they haven't seen (L8)]),
  ([Standardization puts visits and rupees...?], [on one scale, so neither swamps the other (L22)]),
  ([Two attributes correlate 0.85. So...?], [they're redundant: keep one (L27)]),
  ([Bayes' theorem turns a prior and an observation into...?], [a posterior (L11)]),
)

#case-slide(
  title: [Who gets the voucher?],
  facts: (([2.1 lakh], [members]), ([15%], [left last year]), ([₹3.15 crore], [a ₹150 voucher for every member])),
)[
  The founder wants a ₹150 win-back voucher to reach members _before_ they leave. Sending it to everyone is too expensive. Module 4 left a clean member table, with last year's outcome for every member. *Predict: how could last year's members tell you which of this year's will leave?*
]

#objectives-slide(
  outcome: [CO5],
  [Describe a classification problem: examples, explanatory attributes, a target class; binary or multiclass],
  [Explain the training, test and prediction phases, and why the test set is kept apart],
  [Place a classifier in one of four families, and turn its score into a class],
)

// ---- Segment 1: what a classification problem is ----------------------------------------

#slide(title: [A classification problem])[
  #set text(size: 17pt)
  Past examples with a *categorical target* that is known; a model learns rules that predict the target for new examples.
  #v(4pt)
  #table(
    columns: (auto, auto, 1fr),
    table.header[Term][Also called][In the churn data],
    [Examples], [observations, instances], [Last year's 2.1 lakh members],
    [Explanatory attributes], [predictive variables], [Days since last visit, visit trend, offers redeemed, cafés visited, average bill],
    [Target], [class, label], [Left: yes or no],
  )
  #v(4pt)
  Two classes: *binary*. More than two: *multiclass*, such as next month's visits banded light, regular or heavy (L24).
  #note[Vercellis (2009), §10.1. Unlike regression (L12), the target takes a finite number of values.]
]

#check-slide(
  title: [Which is a classification problem?],
  [Four questions the analysts have been asked. Which one is a classification problem?],
  options: (
    [How many cups of cutting chai will Dadar sell tomorrow?],
    [Will a member redeem the Diwali offer?],
    [Which members are alike, with no outcome to learn from?],
    [Which snacks go in the same bill?],
  ),
  answer: 1,
  why: [*B.* A categorical target, redeemed or not, known for past members.

    *A* has a numerical target: regression (L12). *C* has no target at all: clustering (L31). *D* looks for items bought together: association rules (L33).],
)

// ---- Segment 2: training, test, prediction ----------------------------------------------

#slide(title: [Three phases])[
  #align(center, fig-phases)
  #v(6pt)
  #set text(size: 17pt)
  *Training:* learn rules from the training set. *Test:* apply them to the test set, whose classes are known, and compare. *Prediction:* apply them to new members.
  #note[Vercellis (2009), §10.1 and Figure 10.2. The two sets must not overlap. Some methods also hold back a small tuning set.]
]

#worked-slide(
  title: [A rule on ten held-out members],
  aside: fig-holdout,
  [*Training:* on 70% of last year's members, the rule found is "leaves if more than 30 days since the last visit".],
  [*Test:* apply it to members held back, whose outcome is known. Ten of them are on the right.],
  [*Compare:* 8 of 10 right, *80%*. C was a false alarm; F left unnoticed.],
  [*Predict:* this year, M-71820 hasn't visited for 47 days. The rule says "leaves": send the voucher.],
)

#check-slide(
  title: [Which accuracy to report?],
  [The rule scores 95% on the members it was trained on, and 80% on the held-back members. Which figure should the team report?],
  options: (
    [95%: it used more members],
    [80%: the held-back members are new to the rule, as this year's will be],
    [The average, 87.5%],
    [Neither: wait a year and see who leaves],
  ),
  answer: 1,
  why: [*B.* Tested on the members it learned from, a rule looks better than it is. L8's 60-factor forecast was nearly perfect on the weeks it learned from and worst on the new week.

    *C* still counts the inflated figure. *D* is the prediction phase, not a test: too late to decide.],
)

#activity-slide(title: [Test the rule], mode: [Pairs], time: [8 min])[
  Three questions to frame, and a rule to test on eight held-out members, are on the next slide.
][
  A target, classes and two attributes for each question; the rule's right and wrong answers; which mistake costs more.
]

#materials-slide(title: [Test the rule])[
  #whatsapp-text(read("../whatsapp/l28-test-the-rule.txt"))
]

// ---- Segment 3: families of classifier and scores ---------------------------------------

#slide(title: [Four families of classifier])[
  #set text(size: 17pt)
  #table(
    columns: (auto, 1fr, 1fr),
    table.header[Family][How it decides][Examples],
    [Heuristic], [Simple, intuitive procedures], [Nearest neighbour: the closest past members, on L22's scaled attributes. Classification trees: a split at each step (L23)],
    [Separation], [Divides the attributes' space into a region for each class], [Discriminant analysis, neural networks, support vector machines (with L22's kernels)],
    [Regression], [Assumes a form for the chance of each class], [*Logistic regression* (L30)],
    [Probabilistic], [Bayes' theorem on each class's attribute pattern (L11)], [*Naive Bayes*, Bayesian networks (L30)],
  )
  #note[Vercellis (2009), §10.1.1. The syllabus asks for the two in red; the others are named so you can place them.]
]

#slide(title: [Scores and thresholds])[
  #align(center, fig-scores)
  #v(4pt)
  #set text(size: 17pt)
  Most classifiers give each member a *score*; a *threshold* turns it into a class. At 0.5, four of five leavers are caught and one voucher is wasted. At 0.4, all five are caught and two are wasted.
  #note[Vercellis (2009), §10.1.1: the score can often be read as a probability. Where to set the threshold is L29's question.]
]

#myth-slide(
  [A churn model that is 85% accurate is a good one.],
  [85% of members stay. A model that says "nobody leaves" is 85% accurate and catches no one. L29 looks past accuracy.],
)

// ---- Close -------------------------------------------------------------------

#slide(title: [L28 in three lines])[
  + A *classification* problem predicts a categorical *target*, binary or multiclass, from *explanatory attributes*, learning from past examples whose class is known.
  + *Train* on one set, *test* on a separate set with known classes, then *predict* for new examples.
  + Classifiers are heuristic, separation, regression or probabilistic; most give a *score*, and a *threshold* turns it into a class.
  #pause
  #v(8pt)
  #boxed(accent: true)[*Before you go:* name a Kettle & Kulhad decision that is a classification problem: its target, its classes, and two attributes you'd use.]
]

#reading-slide(
  ([Vercellis (2009)], [§10.1, pp. 221–226], [Classification problems: the three phases, the taxonomy of classifiers, score functions]),
  ([Vercellis (2009)], [§5.4, pp. 90–94], [Optional: supervised and unsupervised learning, and the tasks Module 5 covers]),
)
