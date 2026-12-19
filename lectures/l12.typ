// L12 · Analytical structures.
// Syllabus 2.2 (modelling using analytical structures).
// Sources: Grossmann & Rinderle-Ma (2015) §2.4.1, §2.4.3–2.4.5.
// Charts are drawn with lilaq; the Markov chain with fletcher.
// Timing and talking points: manual, L12.

#import "../deck.typ": *

// Revenue from masala chai at one café: demand q = 1200 − 40p, so revenue
// R(p) = p·q. The best price, ₹15, is marked in red; today's ₹20 in grey.
#let fig-revenue = context {
  let c = fig-colors()
  set text(size: 13pt, fill: c.ink)
  show: lq.set-diagram(fill: none, xaxis: (mirror: false), yaxis: (mirror: false))
  show lq.selector(lq.spine): set line(stroke: c.soft)
  let ps = range(0, 31)
  lq.diagram(
    width: 7cm,
    height: 4.6cm,
    xlabel: [Price of a cup (₹)],
    ylabel: [Revenue a day (₹ thousand)],
    lq.plot(ps, ps.map(p => p * (1200 - 40 * p) / 1000), mark: none, color: c.ink, stroke: 1.5pt),
    lq.scatter((15,), (9,), color: c.accent, size: (90,)),
    lq.scatter((20,), (8,), color: c.soft, size: (90,)),
  )
}

// A Markov chain of screens in the order-ahead app; each state's outgoing
// probabilities add to 1. The path to payment carries the red.
#let fig-markov = context {
  let c = fig-colors()
  set text(size: 15pt, fill: c.ink)
  let pr(body) = text(size: 13pt, fill: c.soft, body)
  let hot(body) = text(size: 13pt, fill: c.accent, weight: "medium", body)
  let red = 1.4pt + c.accent
  diagram(
    node-stroke: .8pt + c.line,
    node-inset: 9pt,
    edge-stroke: 1pt + c.soft,
    spacing: (50pt, 62pt),
    node((0, 0), [Home], name: <h>),
    node((1, 0), [Menu], name: <m>),
    node((2, 0), [Cart], name: <c>),
    node((3, 0), text(fill: c.accent)[Pay], stroke: 1.5pt + c.accent, name: <p>),
    node((1.5, 1), [Exit], name: <x>),
    edge(<h>, <m>, "-|>", hot[0.6], stroke: red),
    edge(<m>, <c>, "-|>", hot[0.5], stroke: red),
    edge(<c>, <p>, "-|>", hot[0.7], stroke: red),
    edge(<m>, <h>, "-|>", pr[0.2], bend: -45deg),
    edge(<c>, <m>, "-|>", pr[0.2], bend: -45deg),
    edge(<h>, <x>, "-|>", pr[0.4], label-side: right, label-pos: 0.3),
    edge(<m>, <x>, "-|>", pr[0.3], label-side: right, label-pos: 0.3),
    edge(<c>, <x>, "-|>", pr[0.1], label-side: left, label-pos: 0.3),
    edge(<p>, <x>, "-|>", pr[1.0], label-side: left, label-pos: 0.3),
  )
}

= Analytical structures <sec:analytical>

#warm-up-slide(
  title: [What do you remember from L9 to L11?],
  time: [4 min],
  ([80% of leavers went quiet. Is $P("leave" | "quiet") = 0.8$?], [no: that reverses it; 0.30 with the base rate]),
  ([A correlation of 0.85 shows that...?], [a strong linear relation, not a cause]),
  ([Counts of returning members: which distribution?], [binomial]),
  ([Frames reason in a closed world, meaning...?], [what can't be proved is false]),
)

#case-slide(
  title: [What should a cup of chai cost?],
  facts: (([₹20], [today's price for masala chai]), ([400], [cups a day at that price]), ([₹8,000], [revenue a day])),
)[
  Testing prices across cafés suggests a typical café sells about *1,200 − 40 × price* cups a day. The founder asks: should we charge more, or less? *Predict the best price before we work it out.*
]

#objectives-slide(
  outcome: [CO2],
  [Use functions to model a business: response and explanatory variables, distance, optimisation],
  [Explain estimation, confidence intervals and significance tests],
  [Read a regression model $Y = f(X) + epsilon$, and describe a Markov chain],
)

// ---- Segment 1: calculus -----------------------------------------------------------

#slide(title: [Functions as models])[
  $ y = f(x_1, x_2, dots, x_p) $
  #v(4pt)
  #table(
    columns: (auto, 1fr),
    table.header[Term][At Kettle & Kulhad],
    [Response (dependent, output)], [Cups of cold coffee sold in a day],
    [Explanatory (independent, input)], [Temperature, weekend or not, price],
    [Linear function $w_1 x_1 + dots + w_p x_p$], [Each input's *weight* says how much it matters],
  )
  #v(6pt)
  #boxed[*Distance* between two members as vectors (visits a month, average bill): M-58213 is (8, ₹180), M-60117 is (7, ₹215). $d = sqrt(1^2 + 35^2) approx 35$. The bill swamps the visits, unless both are put on the same scale first (Module 4).]
  #note[Grossmann & Rinderle-Ma (2015), §2.4.1.]
]

#worked-slide(
  title: [The best price for masala chai],
  aside: fig-revenue,
  [Demand: $q = 1200 - 40p$. Revenue: $R(p) = p times q = 1200 p - 40 p^2$.],
  [The maximum is where the slope is zero: $R'(p) = 1200 - 80 p = 0$.],
  [So $p = 15$: 600 cups a day, and $R = ₹9,000$.],
  [Today's ₹20 sells 400 cups, ₹8,000. Raising the price would earn _less_.],
)

#check-slide(
  title: [So charge ₹15?],
  [The model says ₹15 a cup maximises revenue. Should the café charge ₹15 tomorrow?],
  options: ([Yes: the maths settles it], [Only if ₹15 also suits the other goals: profit, costs, the brand], [No: models can't set prices], [Yes, but only on weekends]),
  answer: 1,
  why: [*B.* The model optimises one criterion, revenue. Profit subtracts the cost of 200 extra cups; the brand may suffer from a cheaper chai. The decision stays with people (L4's criteria).

    *A* treats the model as the decision. *C* throws away useful evidence.],
)

// ---- Segment 2: statistical structures ------------------------------------------------

#slide(title: [Population and sample])[
  #grid(
    columns: (1fr, 1fr),
    column-gutter: 18pt,
    boxed[*Population:* everyone the conclusions are about, fixed in place and time. \ All Kettle & Kulhad members, in Mumbai and Pune, in 2026.],
    boxed(accent: true)[*Sample:* the units actually observed. \ 400 members who answered the app's satisfaction survey.],
  )
  #v(10pt)
  The sample's numbers are _estimates_ of the population's. BI learns from the sample to act on the population: the next members, the next quarter.
  #note[Grossmann & Rinderle-Ma (2015), §2.4.3. Statistics writes sample values in Latin letters, population parameters in Greek.]
]

#slide(title: [Estimates and how sure we are])[
  Of 200 members sent a win-back voucher, *63 came back*.
  #v(6pt)
  #table(
    columns: (auto, 1fr),
    table.header[Idea][Here],
    [*Estimate* of the chance $theta$], [$hat(theta) = 63 \/ 200 = 0.315$],
    [*Standard error*: how much it varies across samples], [$sqrt(0.315 times 0.685 \/ 200) approx 0.033$],
    [*95% confidence interval*: 95 in 100 such intervals cover the true $theta$], [$0.315 plus.minus 2 times 0.033$: 0.25 to 0.38],
  )
  #note[Grossmann & Rinderle-Ma (2015), §2.4.3. The proportion is the maximum likelihood estimate.]
]

#slide(title: [Testing a claim])[
  _Did the ₹149 thali raise Thane's lunch bills?_
  #v(6pt)
  #table(
    columns: (auto, 1fr),
    table.header[Step][Here],
    [1. Hypotheses], [Null: the thali changed nothing. Alternative: it changed lunch bills],
    [2. Test statistic], [Computed from four weeks of bills before and after],
    [3. p-value], [How likely a result this extreme is _if the null were true_: 0.01],
    [4. Decide], [0.01 is below 0.05, so reject the null: the change is unlikely to be chance],
  )
  #note[Grossmann & Rinderle-Ma (2015), §2.4.3, with their analogy: a judge presumes innocence and convicts only on overwhelming evidence.]
]

#check-slide(
  title: [What does p = 0.03 mean?],
  [Another test of the thali gives p = 0.03. What does that mean?],
  options: (
    [There is a 3% chance the null hypothesis is true],
    [If the thali changed nothing, a result this extreme would turn up 3% of the time],
    [There is a 97% chance the thali works],
    [The thali raised bills by 3%],
  ),
  answer: 1,
  why: [*B.* A p-value is computed _assuming_ the null is true.

    *A* and *C* treat it as the probability of a hypothesis, which it isn't. *D* confuses evidence with the size of the effect.],
)

// ---- Segment 3: modelling methods -----------------------------------------------------

#slide(title: [Regression: $Y = f(X) + epsilon$])[
  #table(
    columns: (auto, 1fr),
    table.header[Part][Meaning],
    [$Y$], [The response: often a KPI, such as daily cold-coffee sales],
    [$f(X)$], [The average behaviour of $Y$, given the explanatory variables],
    [$epsilon$], [The noise: everything the inputs don't explain],
  )
  #v(6pt)
  #text(size: 17pt)[*Linear*, *nonlinear* or *nonparametric* $f$. For a yes-or-no response, model the log of the odds: *logistic regression* (Module 5). A *dummy variable* is 1 or 0: weekend or not. A category with $k$ values needs $k - 1$ dummies.]
  #note[Grossmann & Rinderle-Ma (2015), §2.4.4. This combines L8's three topics: configuration $f$, link to data $X$, variability $epsilon$.]
]

#slide(title: [Markov chains])[
  #grid(
    columns: (1.4fr, 1fr),
    column-gutter: 18pt,
    align: horizon,
    fig-markov,
    [
      States, and the *chance of moving* from each to the next. The next screen depends only on the current one: the *Markov property*.
      #v(6pt)
      #boxed(accent: true)[Home → Menu → Cart → Pay: \ $0.6 times 0.5 times 0.7 = 0.21$. \ About 1 session in 5 goes straight to payment.]
    ],
  )
  #note[Grossmann & Rinderle-Ma (2015), §2.4.4, with web browsing as their example. Each state's outgoing probabilities add to 1.]
]

#activity-slide(title: [Read the regression], mode: [Pairs], time: [8 min])[
  A regression of cold-coffee sales at the FC Road café is on the next slide. Answer its six questions.
][
  Six short answers, including one prediction.
]

#materials-slide(title: [Read the regression])[
  #whatsapp-text(read("../whatsapp/l12-read-the-regression.txt"))
]

#myth-slide(
  [A statistically significant result is a big effect.],
  [Significant means unlikely to be chance alone. With enough data, a 1-rupee change in bills can be significant. How big an effect is, and whether it matters, are separate questions.],
)

// ---- Close -------------------------------------------------------------------

#slide(title: [L12 in three lines])[
  + *Functions* model a response through explanatory variables; calculus finds the *optimum*, such as the ₹15 chai; vectors give *distances* between members.
  + *Statistics* links models to data: estimate from a sample, say how sure you are (*standard error*, *confidence interval*), and *test* claims with p-values.
  + *Regression*, $Y = f(X) + epsilon$, and *Markov chains* combine functions and probability into models of a business.
  #pause
  #v(8pt)
  #boxed(accent: true)[*Before you go:* name a Kettle & Kulhad decision where a deterministic model, with no $epsilon$, is good enough.]
]

#reading-slide(
  ([Grossmann & Rinderle-Ma (2015)], [§2.4.1, pp. 58–61], [Calculus: functions, distances, optimisation]),
  ([Grossmann & Rinderle-Ma (2015)], [§2.4.3–2.4.5, pp. 67–74], [Statistical structures; Markov chains; regression models; summary]),
)
