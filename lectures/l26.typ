// L26 · Bivariate analysis.
// Syllabus 4.3 (bivariate analysis, graphical analysis, correlation measures,
// contingency tables).
// Sources: Vercellis (2009) §7.2.
// Charts are drawn with lilaq, in the primary colours only.
// Timing and talking points: manual, L26.

#import "../deck.typ": *

// App share for members who stayed and who left, as box plots side by side.
#let fig-groupbox = context {
  let c = fig-colors()
  set text(size: 13pt, fill: c.ink)
  show: lq.set-diagram(fill: none, xaxis: (mirror: false), yaxis: (mirror: false))
  show lq.selector(lq.spine): set line(stroke: c.soft)
  let box-at(y, lo, q1, med, q3, hi, col) = {
    let s = (paint: col, thickness: 1.2pt)
    (
      lq.rect(q1, y - 0.3, width: q3 - q1, height: 0.6, stroke: s, fill: c.fill),
      lq.plot((med, med), (y - 0.3, y + 0.3), mark: none, stroke: (paint: c.accent, thickness: 2pt)),
      lq.plot((lo, q1), (y, y), mark: none, stroke: s),
      lq.plot((q3, hi), (y, y), mark: none, stroke: s),
    )
  }
  lq.diagram(
    width: 9cm,
    height: 3.6cm,
    xlabel: [App share (%)],
    xlim: (0, 100),
    ylim: (0.4, 2.6),
    grid: none,
    yaxis: (ticks: ((1, [Left]), (2, [Stayed])), subticks: none),
    ..box-at(2, 0, 30, 48, 65, 95, c.ink),
    ..box-at(1, 0, 8, 21, 38, 80, c.accent),
  )
}

// Four small scatter plots: what r does and doesn't see.
#let fig-rs = context {
  let c = fig-colors()
  set text(size: 11pt, fill: c.ink)
  show: lq.set-diagram(fill: none, xaxis: (mirror: false), yaxis: (mirror: false))
  show lq.selector(lq.spine): set line(stroke: c.soft)
  let xs = range(20).map(i => i / 2)
  let noise(i) = calc.sin(i * 2.3) * 0.9
  let one(ys, col) = lq.diagram(
    width: 3.6cm, height: 2.8cm,
    xaxis: (ticks: none), yaxis: (ticks: none),
    grid: none,
    lq.scatter(xs, ys, color: col, size: xs.map(_ => 30)),
  )
  // Titles sit in their own row so each stays on one line and the plots line up.
  grid(
    columns: 4,
    column-gutter: 36pt,
    row-gutter: 6pt,
    align: center,
    ..([r near +1], [r near −1], [r near 0: no pattern], [r near 0: a curve]).map(t => text(size: 12pt, t)),
    one(xs.enumerate().map(((i, x)) => x + noise(i)), c.ink),
    one(xs.enumerate().map(((i, x)) => 10 - x + noise(i)), c.ink),
    one(xs.enumerate().map(((i, x)) => 5 + 3 * calc.sin(i * 7.9)), c.soft),
    one(xs.map(x => -calc.pow(x - 5, 2) / 2.5 + 10), c.accent),
  )
}

// Membership tier against leaving: the shares differ, so the two are related.
#let fig-tier = context {
  let c = fig-colors()
  set text(size: 18pt)
  let hot(body) = text(fill: c.accent, weight: "bold", body)
  table(
    columns: (auto, 1fr, 1fr, 1fr),
    align: (left, right, right, right),
    table.header[Tier][Left][Stayed][Share left],
    [Silver], [25,200], [1,14,800], hot[18%],
    [Gold], [6,300], [63,700], hot[9%],
    [*Total*], [*31,500*], [*1,78,500*], [*15%*],
  )
}

= Bivariate analysis <sec:bivariate>

#warm-up-slide(
  title: [What do you remember from L24 and L25?],
  time: [4 min],
  ([Outliers on a box plot lie beyond...?], [the outer edges, 3 IQR past the quartiles (L25)]),
  ([Mean above median means...?], [the values are skewed right (L25)]),
  ([A Gini index of 0 means...?], [one value takes everything (L25)]),
  ([The first principal component explains...?], [the most variance (L24)]),
)

#case-slide(
  title: [Does the app keep members?],
  facts: (([48%], [median app share, members who stayed]), ([21%], [median app share, members who left]), ([2], [attributes at a time, today])),
)[
  The founder has seen one number: stayers order through the app more than leavers. Before believing it, the analyst wants to see the two attributes together, and others like them. *Predict: how would you show app share against leaving on one slide?*
]

#objectives-slide(
  outcome: [CO4],
  [Choose a chart for a pair of attributes: scatter, box plots by group, time series],
  [Measure a linear relation with covariance and correlation, and read r],
  [Build a contingency table and check two categories for independence],
)

// ---- Segment 1: charts for pairs -----------------------------------------------------

#slide(title: [Four kinds of pair])[
  #set text(size: 17pt)
  #table(
    columns: (auto, 1fr, 1fr),
    table.header[Pair][Chart][At Kettle & Kulhad],
    [Number and number], [Scatter plot, perhaps with a trend line], [Temperature and cold coffee (L12)],
    [Number and category], [Box plots side by side (or a quantile–quantile plot)], [App share for leavers and stayers],
    [Category and category], [Contingency table], [Tier and leaving],
    [Number and time], [Time series: a line in time order], [Daily chai sales through a year],
  )
  #note[Vercellis (2009), §7.2.1. Often one of the pair is the target a model will predict: here, leaving.]
]

#slide(title: [App share, left against stayed])[
  #grid(
    columns: (1.2fr, 1fr),
    column-gutter: 18pt,
    align: horizon,
    align(center, fig-groupbox),
    [
      #set text(size: 17pt)
      The boxes barely overlap: half the leavers used the app for under 21% of orders; half the stayers for over 48%.
      #v(6pt)
      #boxed(accent: true)[So app share is *potentially explanatory* for leaving. Not proof that the app keeps members: that would need L13's fair test.]
    ],
  )
  #note[Vercellis (2009), §7.2.1: box plots by group compare a number's distribution across the values of a category.]
]

// ---- Segment 2: correlation --------------------------------------------------------

#slide(title: [Covariance and correlation])[
  #set text(size: 17pt)
  *Covariance* adds up (x − mean of x) × (y − mean of y): positive when the two rise together (*concordant*), negative when one falls as the other rises (*discordant*). But its size depends on the units.
  #v(4pt)
  *Correlation* divides by both standard deviations: $r = "cov" \/ (s_x s_y)$, always between −1 and +1.
  #v(6pt)
  #align(center, fig-rs)
  #note[Vercellis (2009), §7.2.2. r measures only a *straight-line* relation; a strong curve can give r near 0.]
]

#worked-slide(
  title: [r for five hot days],
  aside: [
    #set text(size: 14pt)
    #table(
      columns: (auto, auto, auto, auto, auto),
      align: right,
      table.header[°C][Cups][$x - 32$][$y - 166$][Product],
      [28], [130], [−4], [−36], [144],
      [30], [140], [−2], [−26], [52],
      [32], [175], [0], [9], [0],
      [34], [170], [2], [4], [8],
      [36], [215], [4], [49], [196],
    )
  ],
  [Means: 32 °C and 166 cups. Multiply each day's deviations.],
  [Covariance: (144 + 52 + 0 + 8 + 196) ÷ 4 = *100*.],
  [Standard deviations: 3.16 °C and 33.4 cups.],
  [$r = 100 \/ (3.16 times 33.4) approx$ *0.95*: strong, positive, nearly a straight line.],
)

#check-slide(
  title: [What does r = 0.02 say?],
  [Between age and visits a month, r = 0.02. What can you conclude?],
  options: (
    [Age and visits are unrelated in every way],
    [There's no straight-line relation; plot them before deciding there's none at all],
    [A strong negative relation],
    [Age causes no change in visits],
  ),
  answer: 1,
  why: [*B.* r sees only straight lines. Students and retirees might both visit often and the middle-aged less: a curve with r near 0.

    *A* overreads r. *C* misreads its size. *D* is a causal claim no correlation can make.],
)

// ---- Segment 3: contingency tables --------------------------------------------------

#slide(title: [Contingency tables])[
  #set text(size: 17pt)
  For two categories: count every combination of values, and add the *marginal* totals for each row and column.
  #v(6pt)
  #boxed(accent: true)[Two categories are *independent* when every row splits in the same proportions as the column totals. Knowing one tells you nothing about the other (L11).]
  #v(6pt)
  City and leaving: 15% of Mumbai members left, and 15% of Pune members. Same split as the whole table: *independent*.
  #note[Vercellis (2009), §7.2.3. A chi-square test (L15's nonparametric family) asks whether a gap between rows could be chance.]
]

#worked-slide(
  title: [Does tier go with leaving?],
  aside: fig-tier,
  [Count members by tier and by left or stayed.],
  [Overall, 15% left.],
  [Silver: 18% left. Gold: 9% left.],
  [The rows differ from the total's split: tier and leaving are *not independent*. Gold members leave half as often as Silver.],
)

#check-slide(
  title: [Independent or not?],
  [In a table of app users against leaving, 15% of app users left and 15% of non-users left. What does that say?],
  options: (
    [App use and leaving are independent in this data],
    [The app causes members to stay],
    [App users leave more],
    [The table must be wrong],
  ),
  answer: 0,
  why: [*A.* Both rows split like the whole table: knowing app use tells you nothing about leaving.

    *B* is a causal claim, and here there isn't even an association. *C* contradicts the shares.],
)

#activity-slide(title: [Pairs at Kettle & Kulhad], mode: [Pairs], time: [8 min])[
  Six pairs of attributes, a consent table and three correlations are on the next slide. Choose the charts and read the numbers.
][
  A chart for each pair, a verdict on consent and leaving, and one sentence for each r.
]

#materials-slide(title: [Pairs at Kettle & Kulhad])[
  #whatsapp-text(read("../whatsapp/l26-pairs-at-kettle-and-kulhad.txt"))
]

#myth-slide(
  [r = 0 means the two attributes are unrelated.],
  [r measures only straight lines. L12's revenue curve rises then falls with price: a strong relation, yet r would be near 0. Always plot the pair.],
)

// ---- Close -------------------------------------------------------------------

#slide(title: [L26 in three lines])[
  + Chart the *pair*: scatter for two numbers, box plots by group for a number and a category, a table for two categories, a line for time.
  + *Covariance* gives the direction; *correlation* r, from −1 to +1, gives the strength of a *straight-line* relation.
  + A *contingency table* shows whether two categories are *independent*: same row splits, no relation.
  #pause
  #v(8pt)
  #boxed(accent: true)[*Before you go:* name a pair of Kettle & Kulhad attributes you'd check with a contingency table, and what independence would mean.]
]

#reading-slide(
  ([Vercellis (2009)], [§7.2, pp. 136–147], [Bivariate analysis: charts for pairs, covariance and correlation, contingency tables]),
)
