// L25 · Univariate analysis and outliers.
// Syllabus 4.3 (data exploration: univariate analysis, graphical analysis,
// identification of outliers).
// Sources: Vercellis (2009) §7.1.
// Charts are drawn with lilaq.
// Timing and talking points: manual, L25.

#import "../deck.typ": *

// Members' average bills in ₹50 classes: skewed to the right.
#let fig-hist = context {
  let c = fig-colors()
  set text(size: 13pt, fill: c.ink)
  show: lq.set-diagram(fill: none, xaxis: (mirror: false), yaxis: (mirror: false))
  show lq.selector(lq.spine): set line(stroke: c.soft)
  let mids = (75, 125, 175, 225, 275, 325, 375, 425, 475)
  let share = (10, 30, 33, 14, 6, 3, 2, 1, 1)
  lq.diagram(
    width: 9cm,
    height: 5cm,
    grid: none,
    xlabel: [Average bill (₹)],
    ylabel: [% of members],
    xlim: (0, 525),
    ylim: (0, 42),
    xaxis: (ticks: (100, 200, 300, 400, 500), subticks: none),
    yaxis: (ticks: (0, 10, 20, 30, 40), subticks: none),
    lq.bar(mids, share, width: 50, fill: c.fill, stroke: .8pt + c.ink),
    lq.plot((160, 160), (0, 37), mark: none, stroke: (paint: c.accent, thickness: 2pt)),
    lq.plot((180, 180), (0, 37), mark: none, stroke: (paint: c.accent, thickness: 1.6pt, dash: "dashed")),
    lq.place(152, 39.5, align: right, text(size: 11pt, fill: c.accent)[median ₹160]),
    lq.place(188, 39.5, align: left, text(size: 11pt, fill: c.accent)[mean ₹180]),
  )
}

// A box plot of average bill: quartiles ₹130 and ₹205, median ₹160, inner edge
// ₹317.5 and outer edge ₹430 (dashed); two suspicious values, two outliers.
#let fig-box = context {
  let c = fig-colors()
  set text(size: 13pt, fill: c.ink)
  show: lq.set-diagram(fill: none, xaxis: (mirror: false), yaxis: (mirror: false))
  show lq.selector(lq.spine): set line(stroke: c.soft)
  let ink = (paint: c.ink, thickness: 1.2pt)
  lq.diagram(
    width: 12cm,
    height: 3.2cm,
    grid: none,
    xlabel: [Average bill (₹)],
    xlim: (0, 1550),
    ylim: (0, 2),
    yaxis: (hidden: true),
    xaxis: (exponent: 0),
    lq.rect(130, 0.6, width: 75, height: 0.8, stroke: ink, fill: c.fill),
    lq.plot((160, 160), (0.6, 1.4), mark: none, stroke: (paint: c.accent, thickness: 2pt)),
    lq.plot((40, 130), (1, 1), mark: none, stroke: ink),
    lq.plot((205, 310), (1, 1), mark: none, stroke: ink),
    lq.plot((40, 40), (0.8, 1.2), mark: none, stroke: ink),
    lq.plot((310, 310), (0.8, 1.2), mark: none, stroke: ink),
    lq.vlines(317.5, 430, stroke: (paint: c.soft, dash: "dashed")),
    lq.scatter((350, 400), (1, 1), color: c.soft, size: (70, 70)),
    lq.scatter((980, 1450), (1, 1), color: c.accent, size: (110, 110)),
  )
}

// Summary statistics for average bill, as a reporting tool prints them.
#let fig-summary = context {
  let c = fig-colors()
  set text(size: 18pt)
  table(
    columns: (auto, auto),
    align: (left, right),
    inset: (x: 6pt, y: 4pt),
    table.header[Statistic][Average bill],
    [Members], [2,10,000],
    [Missing], [2%],
    [Minimum · maximum], [₹40 · ₹1,450],
    [Lower quartile · upper], [₹130 · ₹205],
    [Median · mean], [₹160 · ₹180],
    [Standard deviation], [₹60],
    [Skewness], text(fill: c.accent, weight: "bold")[2.1],
    [Kurtosis], text(fill: c.accent, weight: "bold")[6.0],
  )
}

= Univariate analysis and outliers <sec:univariate>

#warm-up-slide(
  title: [What do you remember from L22 to L24?],
  time: [4 min],
  ([Principal components are...?], [uncorrelated combinations, ordered by the variance they explain (L24)]),
  ([Equal-width bands fail when...?], [the values are skewed (L24)]),
  ([A z-score is...?], [(value − mean) ÷ standard deviation (L22)]),
  ([A filter ranks attributes by...?], [a score such as correlation with the target (L23)]),
)

#case-slide(
  title: [What is a typical bill?],
  facts: (([₹180], [mean average bill]), ([₹160], [median average bill]), ([₹1,450], [the largest])),
)[
  Marketing wants one number for "what a typical member spends a visit", to price a new combo. The analyst has the cleaned member table from L21–L24. *Predict: which number should marketing get, and why do they differ?*
]

#objectives-slide(
  outcome: [CO4],
  [Chart one attribute: bar charts for categories, histograms for numbers],
  [Summarize it: centre, spread, relative location, and the shape of its distribution],
  [Identify outliers with z-scores and box plots; measure how varied a category is],
)

// ---- Segment 1: charts and centre ----------------------------------------------------

#slide(title: [Charts for one attribute])[
  #grid(
    columns: (1fr, 1.1fr),
    column-gutter: 18pt,
    align: horizon,
    [
      #set text(size: 17pt)
      *Categories:* a bar chart of frequencies (a pie only for a few; L16).
      #v(6pt)
      *Numbers:* a *histogram*: 5 to 20 classes of equal width, more than 5 values in each, bars touching in order.
      #v(6pt)
      Average bill: most members in ₹100–₹250, a long tail to the right. The mean sits right of the median.
    ],
    align(center, fig-hist),
  )
  #note[Vercellis (2009), §7.1.1–7.1.2. With a small sample the bars wobble: frequencies need enough data.]
]

#slide(title: [The centre: mean, median, mode])[
  #set text(size: 17pt)
  #table(
    columns: (auto, 1fr, auto, auto),
    table.header[Measure][What it is][Average bill][Outliers?],
    [Mean], [Sum ÷ count], [₹180], [Pulled by them],
    [Median], [The middle value, in order], [₹160], [Robust],
    [Mode], [The peak of the histogram], [About ₹155], [Robust],
    [Midrange], [(Min + max) ÷ 2], [₹745], [Useless],
    [Trimmed mean], [Mean after dropping the top and bottom 5%], [About ₹170], [Robust],
  )
  #v(4pt)
  A *weighted* mean counts some values more: the average price per cup, weighted by cups sold.
  #note[Vercellis (2009), §7.1.3 and §7.1.5. With skewed values, report the median.]
]

#slide(title: [Spread])[
  #set text(size: 17pt)
  #table(
    columns: (auto, 1fr, auto),
    table.header[Measure][What it is][Average bill],
    [Range], [Max − min: says nothing about where values lie], [₹1,410],
    [Variance, standard deviation], [Mean squared distance from the mean, and its square root], [sd ₹60],
    [Coefficient of variation], [sd ÷ mean: compares spreads in different units], [33% (visits: 63%)],
  )
  #v(6pt)
  #boxed(accent: true)[Roughly normal: 68%, 95% and nearly all values within 1, 2 and 3 sd. *Any* distribution (Chebyshev): at least 75% within 2 sd, at least 89% within 3.]
  #note[Vercellis (2009), §7.1.4. Chebyshev: at least $1 - 1 \/ gamma^2$ of the values lie within $gamma$ standard deviations of the mean.]
]

#check-slide(
  title: [How many within 2 sd?],
  [Average bill is skewed, not normal: mean ₹180, sd ₹60. What can you say for sure about ₹60 to ₹300 (the mean ± 2 sd)?],
  options: ([It holds about 68% of members], [It holds about 95% of members], [It holds at least 75% of members], [It holds all members]),
  answer: 2,
  why: [*C.* Chebyshev's guarantee holds for any distribution: at least $1 - 1 \/ 4 = 75%$.

    *B* assumes a normal shape, which this isn't. *A* is the 1 sd figure. *D* ignores the long tail.],
)

// ---- Segment 2: relative location and outliers ---------------------------------------

#slide(title: [Quartiles, box plots and outliers])[
  #align(center, fig-box)
  #v(4pt)
  #set text(size: 17pt)
  Quartiles ₹130 and ₹205, so the *interquartile range* (IQR) is ₹75. Beyond the inner edge (upper quartile + 1.5 IQR, ₹317.5): suspicious. Beyond the outer edge (+ 3 IQR, ₹430): *outliers*.
  #v(4pt)
  #boxed[The z-score rule (|z| > 3: above ₹360) leans on the mean and sd, which outliers distort. The box plot uses quartiles, which they don't.]
  #note[Vercellis (2009), §7.1.5–7.1.6.]
]

#slide(title: [The shape of a distribution])[
  #set text(size: 17pt)
  #table(
    columns: (auto, 1fr, 1fr),
    table.header[Shape][Sign][Average bill],
    [Symmetric], [Mean = median; skewness 0], [–],
    [Skewed right], [Mean > median; skewness > 0; a long tail of big values], [Yes: ₹180 > ₹160],
    [Skewed left], [Mean < median; skewness < 0], [–],
    [Peaked, long tails], [Kurtosis > 0 ("hypernormal")], [Yes],
    [Flat], [Kurtosis < 0 ("hyponormal")], [–],
  )
  #note[Vercellis (2009), §7.1.8. A normal probability plot shows the same: points on a straight line if the values are normal.]
]

#worked-slide(
  title: [Reading the summary],
  aside: fig-summary,
  [Mean ₹180 above median ₹160, skewness 2.1: *skewed right*.],
  [Kurtosis 6.0: a sharp peak and long tails.],
  [Box plot: bills above ₹430 are *outliers*: L21's office accounts.],
  [So "typical" is the *median*, ₹160; give the quartiles for the range.],
)

#slide(title: [How varied is a category?])[
  #set text(size: 17pt)
  For categories, centre and spread don't apply. Ask instead how evenly the values are shared.
  #v(4pt)
  #table(
    columns: (auto, 1fr, auto, auto),
    table.header[Attribute][Shares][Gini][Relative Gini],
    [City], [Mumbai 70%, Pune 30%], [0.42], [0.84],
    [Payment], [UPI 90%, card 6%, cash 4%], [0.18], [0.28],
  )
  #v(6pt)
  Gini $= 1 - sum f^2$: 0 when one value takes everything, highest when all are equal. Entropy, $-sum f log_2 f$, behaves the same way.
  #v(4pt)
  #boxed(accent: true)[An attribute that is nearly constant, like payment method, tells a model very little.]
  #note[Vercellis (2009), §7.1.7. Relative Gini divides by its maximum, $(H - 1) \/ H$ for $H$ values.]
]

#check-slide(
  title: [Mean or median?],
  [Delivery times from the Andheri café: mean 34 minutes, median 28. What does that say?],
  options: ([The times are skewed right: a few long deliveries pull the mean up], [The times are symmetric], [The median must be wrong], [Most deliveries take 34 minutes]),
  answer: 0,
  why: [*A.* Mean above median means a long tail of big values.

    *B* would need mean = median. *C*: both can be right; they answer different questions. *D* reads the mean as typical, which skew makes it not.],
)

#activity-slide(title: [Summarize the waits], mode: [Pairs], time: [8 min])[
  Fifteen order-ahead waiting times from the Dadar café are on the next slide. Summarize them, and find any outlier.
][
  Centre, spread, quartiles, a verdict on each long wait, and the number to report as "typical".
]

#materials-slide(title: [Summarize the waits])[
  #whatsapp-text(read("../whatsapp/l25-summarize-the-waits.txt"))
]

#myth-slide(
  [The average describes the typical customer.],
  [Only when values are roughly symmetric. A few big bills or long waits pull the mean away from most people; the median stays with them.],
)

// ---- Close -------------------------------------------------------------------

#slide(title: [L25 in three lines])[
  + Chart one attribute first: *bar charts* for categories, *histograms* for numbers.
  + Summarize with *centre* (mean, median, mode), *spread* (sd, coefficient of variation) and *shape* (skewness, kurtosis); Chebyshev holds for any shape.
  + Find *outliers* with quartiles and *box plots*, which outliers can't distort; measure categories with *Gini* or *entropy*.
  #pause
  #v(8pt)
  #boxed(accent: true)[*Before you go:* name a Kettle & Kulhad attribute where you would report the median rather than the mean, and why.]
]

#reading-slide(
  ([Vercellis (2009)], [§7.1, pp. 113–136], [Univariate analysis: charts, centre, spread, quartiles, outliers, heterogeneity, shape, summary statistics]),
)
