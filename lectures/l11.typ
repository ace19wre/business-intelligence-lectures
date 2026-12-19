// L11 · Probabilistic structures.
// Syllabus 2.2 (modelling using probabilistic structures).
// Sources: Grossmann & Rinderle-Ma (2015) §2.4.2.
// Charts are drawn with lilaq.
// Timing and talking points: manual, L11.

#import "../deck.typ": *

// The worked example's 1,000 members as an icon array, 25 rows of 40: left and went quiet (red), left without going quiet (pale red),
// stayed but went quiet (grey), stayed and stayed active (faint).
// The 570 who neither left nor went quiet, much fainter than the 280 grey
// ones, so the quiet stayers stand out.
#let _faint(c) = c.ink.transparentize(84%)
#let fig-icons(c) = {
  let n = 1000
  let cols = 40
  let colour(i) = if i < 120 { c.accent } else if i < 150 { c.accent.lighten(55%) } else if i < 430 { c.soft } else { _faint(c) }
  let xs = range(n).map(i => calc.rem(i, cols))
  let ys = range(n).map(i => -calc.quo(i, cols))
  lq.diagram(
    width: 13cm,
    height: 6.2cm,
    xaxis: (hidden: true),
    yaxis: (hidden: true),
    grid: none,
    lq.scatter(xs, ys, color: range(n).map(colour), size: xs.map(_ => 95), stroke: none),
  )
}

#let fig-icons-slide = context {
  let c = fig-colors()
  show: lq.set-diagram(fill: none, xaxis: (mirror: false), yaxis: (mirror: false))
  set text(size: 14pt, fill: c.ink)
  let key(colour, body) = box[#box(width: 10pt, height: 10pt, fill: colour, baseline: 1pt) #h(4pt) #body]
  fig-icons(c)
  v(6pt)
  align(center)[
    #key(c.accent)[left, went quiet first: 120] #h(14pt)
    #key(c.accent.lighten(55%))[left, stayed active: 30] #h(14pt)
    #key(c.soft)[stayed, but went quiet: 280] #h(14pt)
    #key(_faint(c))[the other 570]
  ]
}

// Binomial: 20 win-back vouchers, each member returning with chance 0.3.
#let fig-binomial = context {
  let c = fig-colors()
  set text(size: 13pt, fill: c.ink)
  show: lq.set-diagram(fill: none, xaxis: (mirror: false), yaxis: (mirror: false))
  show lq.selector(lq.spine): set line(stroke: c.soft)
  let ks = range(0, 21)
  lq.diagram(
    width: 6.6cm,
    height: 3.3cm,
    xlabel: [Members who come back (of 20)],
    ylabel: [Probability],
    lq.bar(ks, ks.map(k => calc.binom(20, k) * calc.pow(0.3, k) * calc.pow(0.7, 20 - k)), fill: c.accent),
  )
}

// Normal: daily masala chai sales at Andheri, mean 600, standard deviation 60.
#let fig-normal = context {
  let c = fig-colors()
  set text(size: 13pt, fill: c.ink)
  show: lq.set-diagram(fill: none, xaxis: (mirror: false), yaxis: (mirror: false))
  show lq.selector(lq.spine): set line(stroke: c.soft)
  let xs = range(0, 121).map(i => 420 + i * 3)
  let pdf(x) = calc.exp(-calc.pow(x - 600, 2) / (2 * 60 * 60)) / (60 * calc.sqrt(2 * calc.pi))
  lq.diagram(
    width: 6.6cm,
    height: 3.3cm,
    xlabel: [Cups of masala chai in a day],
    ylabel: [Density],
    yaxis: (ticks: none),
    lq.plot(xs, xs.map(pdf), mark: none, color: c.accent, stroke: 2pt),
    lq.vlines(480, 720, stroke: (paint: c.soft, dash: "dashed")),
  )
}

= Probabilistic structures <sec:probability>

#warm-up-slide(
  title: [What do you remember from L8 to L10?],
  time: [4 min],
  ([A forecast fits last year perfectly but fails this year. Why?], [it learned the noise: overfitting]),
  ([An ontology gives a business...?], [a shared vocabulary: one meaning for each term]),
  ([A parallel join waits for...?], [every incoming branch]),
  ([The diamond with × in BPMN?], [an exclusive gateway: exactly one way]),
)

#slide(title: [How worried should we be?], repeat: 2, self => {
  let (uncover, ..) = utils.methods(self)
  _tab([Predict], time: [1 min])
  v(14pt, weak: true)
  [Of the members who left last year, *80% had gone quiet in the app for 30 days first*. Member M-58213 has just gone quiet for 30 days.]
  v(10pt)
  [*How likely is she to leave?* Show of hands: over 80% · 50–80% · 20–50% · under 20%.]
  v(10pt)
  uncover("2-", boxed(accent: true)[Keep your answer. We'll work it out properly in twenty minutes.])
})

#objectives-slide(
  outcome: [CO2],
  [Use probability, odds and conditional probability on business data],
  [Apply Bayes' theorem without falling for the base rate],
  [Describe random variables and distributions (binomial, normal), and correlation],
)

// ---- Segment 1: probability ------------------------------------------------------

#slide(title: [Why probability belongs in BI models])[
  Business processes behave randomly: who orders next, what, whether they come back. A fixed rule can't capture that; a probability can.
  #v(4pt)
  #boxed(accent: true)[Probabilistic structures model *variability*, the third topic of every modelling method (L8).]
  #v(4pt)
  #table(
    columns: (auto, 1fr),
    table.header[Idea][Example],
    [Probability $P(E)$, from 0 (impossible) to 1 (certain)], [A member leaves this year: $P = 0.15$],
    [Odds $= P(E) \/ (1 - P(E))$], [$0.15 \/ 0.85 = 3:17$: 3 leave for every 17 who stay],
  )
  #note[Grossmann & Rinderle-Ma (2015), §2.4.2. Their example: a customer quits with probability 0.2, odds 1:4.]
]

#slide(title: [Joint, marginal, conditional])[
  #grid(
    columns: (1.1fr, 1fr),
    column-gutter: 20pt,
    {
      set text(size: 18pt)
      table(
        columns: (auto, 1fr, 1fr, 1fr),
        table.header[App use][Under 30][30 and over][All],
        [High], [0.2], [0.1], [0.3],
        [Moderate], [0.3], [0.2], [0.5],
        [Inactive], [0.1], [0.1], [0.2],
        [*All*], [*0.6*], [*0.4*], [*1.0*],
      )
    },
    [
      *Joint:* the cells. 20% of members are under 30 _and_ high users.

      *Marginal:* the edges. 60% are under 30.

      *Conditional:* a row or column rescaled. Of members under 30, how many are high users?
      $ P(A | B) = P(A inter B) / P(B) = 0.2 / 0.6 = 0.33 $
    ],
  )
  #note[After Grossmann & Rinderle-Ma (2015), §2.4.2, Example 2.1 and Figure 2.5, with members instead of forum users.]
]

#slide(title: [Independent or not?])[
  Two events are *independent* if knowing one tells you nothing about the other: $P(A inter B) = P(A) times P(B)$.
  #v(10pt)
  #table(
    columns: (1fr, auto, auto, auto),
    table.header[Events][$P(A inter B)$][$P(A) times P(B)$][Verdict],
    [Moderate use, under 30], [0.30], [$0.5 times 0.6 = 0.30$], [Independent],
    [High use, under 30], [0.20], [$0.3 times 0.6 = 0.18$], [Dependent],
  )
  #v(8pt)
  Age tells you nothing about moderate use, but a little about high use.
  #note[Grossmann & Rinderle-Ma (2015), §2.4.2: the same two pairs from their example.]
]

#check-slide(
  title: [Read the table],
  [From the table: what is the probability that a member is a *high* app user, *given* that she is under 30?],
  options: ([0.2], [0.33], [0.67], [0.3]),
  answer: 1,
  why: [*B.* $P("high" | "under 30") = 0.2 / 0.6 = 0.33$.

    *A* is the joint probability. *C* is the other way round: $P("under 30" | "high") = 0.2 / 0.3$. *D* is the marginal share of high users.],
)

#slide(title: [Bayes' theorem])[
  #align(center, text(size: 26pt)[$ P(y | x) = (P(x | y) dot P(y)) / P(x) $])
  #v(8pt)
  #table(
    columns: (auto, 1fr, 1fr),
    table.header[Term][Meaning][In the churn question],
    [$P(y)$], [*Prior:* how common the state is], [15% of members leave in a year],
    [$P(x | y)$], [How likely the observation is, in that state], [80% of leavers went quiet first],
    [$P(y | x)$], [*Posterior:* the state, given what we saw], [Leaves, given she went quiet: ?],
  )
  #note[Grossmann & Rinderle-Ma (2015), §2.4.2. Module 5 uses the same idea to classify members.]
]

#worked-slide(
  title: [Will a quiet member leave?],
  aside: [
    #set text(size: 15pt)
    #boxed[
      $P("leaves" | "quiet")$ \
      $= 120 \/ 400 = 0.30$
      #v(4pt)
      #text(size: 13pt)[Not 0.8. That was $P("quiet" | "leaves")$, the other way round.]
    ]
  ],
  [Picture *1,000 members*.],
  [*15% leave* in a year: 150 members.],
  [Of those 150, *80% went quiet first*: 120 members.],
  [Of the 850 who stay, *280 also go quiet* for a month.],
  [Quiet members: 120 + 280 = 400. Only *120 of the 400 leave: 30%*.],
)

#slide(title: [The 1,000 members, drawn])[
  #v(4pt)
  #align(center, fig-icons-slide)
  #v(4pt)
  Most quiet members (grey) stay, because staying is so much more common than leaving. Ignoring that is called *base-rate neglect*.
]

// ---- Segment 2: distributions ------------------------------------------------------

#slide(title: [Random variables and distributions])[
  #table(
    columns: (auto, 1fr),
    table.header[Idea][At Kettle & Kulhad],
    [Random variable $X$, with values $x$], [$X$ = cups of chai sold at Andheri tomorrow],
    [Distribution $F(x) = P(X <= x)$], [The chance of selling 650 cups or fewer],
    [Quantiles: median, quartiles], [Half of days sell fewer than the median],
    [Discrete (counts) or continuous (measures)], [Members who return; minutes spent waiting],
    [Mean $mu$, standard deviation $sigma$], [About 600 cups a day, give or take 60],
  )
  #note[Grossmann & Rinderle-Ma (2015), §2.4.2. A *family* of distributions is fixed by its parameters, such as $mu$ and $sigma$.]
]

#slide(title: [Two families worth knowing])[
  #grid(
    columns: (1fr, 1fr),
    column-gutter: 20pt,
    [
      *Binomial: counts.* $N$ independent trials, each with the same chance $theta$.
      #v(2pt)
      #text(size: 16pt)[20 win-back vouchers; each member comes back with $theta = 0.3$. Expect about 6.]
      #v(4pt)
      #fig-binomial
    ],
    [
      *Normal: measurements.* One central value, symmetric spread, extremes rare.
      #v(2pt)
      #text(size: 16pt)[Daily chai at Andheri: $mu = 600$, $sigma = 60$. About 95% of days: 480 to 720.]
      #v(4pt)
      #fig-normal
    ],
  )
  #note[Grossmann & Rinderle-Ma (2015), §2.4.2. Dashed lines: $mu plus.minus 2 sigma$.]
]

#slide(title: [Covariance and correlation])[
  *Correlation* $rho$ measures how well a straight line describes the relation between two variables, from $-1$ to $+1$.
  #v(8pt)
  #table(
    columns: (auto, 1fr, 1fr),
    table.header[$rho$][Reading][At Kettle & Kulhad],
    [near +1], [Strong, positive], [Temperature and cold-coffee sales: $rho approx 0.85$],
    [near 0], [Almost no linear relation ($|rho| < 0.2$)], [Day of the month and bun maska sales],
    [near −1], [Strong, negative], [Rainfall and footfall at the outdoor kiosk],
  )
  #note[Grossmann & Rinderle-Ma (2015), §2.4.2: $|rho| > 0.8$ is usually called strong.]
]

#check-slide(
  title: [What does 0.85 mean?],
  [Temperature and cold-coffee sales have a correlation of 0.85. What does that tell you?],
  options: ([A strong, positive, roughly linear relation], [Heat causes cold-coffee sales], [85% of sales are due to heat], [Each degree adds 0.85 cups]),
  answer: 0,
  why: [*A.* Correlation measures how well a straight line fits, nothing more.

    *B:* correlation isn't causation; both could follow something else, such as summer holidays. *C* and *D* misread $rho$ as a share or a slope.],
)

#activity-slide(title: [Monsoon and pakoras], mode: [Pairs], time: [8 min])[
  A table of 120 days at the Dadar café is on the next slide. Work out the probabilities it asks for.
][
  Five answers, and whether rain and pakora sell-outs are independent.
]

#materials-slide(title: [Monsoon and pakoras])[
  #whatsapp-text(read("../whatsapp/l11-monsoon-and-pakoras.txt"))
]

#myth-slide(
  [Random means unpredictable, so there's nothing to model.],
  [Random behaviour has stable patterns. A chai count of 600 give or take 60 is very plannable, and that is exactly what a distribution describes.],
)

// ---- Close -------------------------------------------------------------------

#slide(title: [L11 in three lines])[
  + Probability and odds describe uncertain events; *joint*, *marginal* and *conditional* probabilities come straight from two-way tables, and $P(A | B) = P(A inter B) \/ P(B)$.
  + *Bayes' theorem* turns a prior and an observation into a posterior; ignore the prior and you fall for the *base rate*.
  + Random variables follow *distributions*: binomial for counts, normal for measurements; *correlation* measures linear relations, not causes.
  #pause
  #v(8pt)
  #boxed(accent: true)[*Before you go:* name one Kettle & Kulhad quantity that is clearly random, and a distribution that might fit it.]
]

#reading-slide(
  ([Grossmann & Rinderle-Ma (2015)], [§2.4.2, pp. 61–67], [Probability, conditional distributions, Bayes' theorem, correlation, binomial and normal]),
)
