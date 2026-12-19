// L22 · Standardization and feature extraction.
// Syllabus 4.1 (data transformation: standardization, feature extraction).
// Sources: Vercellis (2009) §6.2.
// The visits chart is drawn with lilaq.
// Timing and talking points: manual, L22.

#import "../deck.typ": *

// The hook's three members, raw and as z-scores (visits: mean 8, sd 5; average
// bill: mean ₹180, sd ₹60), with each one's distance from M-58213.
#let fig-distances = context {
  let c = fig-colors()
  set text(size: 15pt)
  let hot(body) = text(fill: c.accent, weight: "bold", body)
  // Pairs stay on one line; headers break where we say, not mid-word.
  let pair(body) = box(body)
  table(
    columns: (auto, auto, auto, auto, auto),
    align: (left, right, right, right, right),
    inset: (x: 5pt, y: 5pt),
    table.header[Member][Visits, \ ₹][Raw \ distance][z-scores][Scaled \ distance],
    [M-58213], pair[8, 180], [–], pair[0, 0], [–],
    [M-60117], pair[7, 215], [35.0], pair[−0.2, 0.58], hot[0.62],
    [M-61402], pair[20, 185], [13.0], pair[2.4, 0.08], [2.40],
  )
}

// One member's visits by month: the trend a single "visits a month" column hides.
#let fig-trend = context {
  let c = fig-colors()
  set text(size: 13pt, fill: c.ink)
  show: lq.set-diagram(fill: none, xaxis: (mirror: false), yaxis: (mirror: false))
  show lq.selector(lq.spine): set line(stroke: c.soft)
  let months = ([Jan], [Feb], [Mar], [Apr], [May], [Jun])
  let visits = (10, 11, 9, 6, 4, 2)
  lq.diagram(
    width: 7.5cm,
    height: 4.4cm,
    ylabel: [Visits],
    ylim: (0, 12),
    xaxis: (ticks: range(6).zip(months), subticks: none),
    lq.plot(range(6), visits, color: c.accent, stroke: 1.6pt, mark-size: 6pt),
  )
}

= Standardization and feature extraction <sec:transformation>

#warm-up-slide(
  title: [What do you remember from L12 and L21?],
  time: [4 min],
  ([A record whose target is missing should be...?], [eliminated (L21)]),
  ([Fill a skewed attribute's gaps with...?], [the median (L21)]),
  (["Bombay" in a column of "Mumbai" is...?], [inconsistent data (L21)]),
  ([The distance between (8, 180) and (7, 215)?], [about 35, almost all of it from the bill (L12)]),
)

#case-slide(
  title: [Who is M-58213 most like?],
  facts: (([8, ₹180], [M-58213: visits a month, average bill]), ([7, ₹215], [M-60117]), ([20, ₹185], [M-61402])),
)[
  Marketing wants to send M-58213's favourite offer to the most similar member. The analyst measures the distance between members, as in L12. *Predict: which of the two is most like M-58213?*
]

#objectives-slide(
  outcome: [CO4],
  [Explain why standardization matters when methods measure distance],
  [Apply decimal scaling, min-max and z-index standardization],
  [Create new attributes by feature extraction: differences, ratios and summaries],
)

// ---- Segment 1: standardization ------------------------------------------------------

#slide(title: [Why scale?])[
  Distance adds up differences in each attribute's own units. A ₹35 gap in average bill counts as much as 35 extra visits a month.
  #v(8pt)
  #boxed(accent: true)[The attribute with the biggest numbers decides who is "close", whether or not it matters most. L12 promised the fix: put the attributes on the same scale first.]
  #v(8pt)
  Standardization (also called *normalization*) helps most learning models, and distance-based ones above all: clustering and nearest neighbours in Module 5.
  #note[Vercellis (2009), §6.2.1.]
]

#slide(title: [Three standardizations])[
  #set text(size: 17pt)
  #table(
    columns: (auto, auto, 1fr),
    table.header[Method][Transformation][Average bill ₹180 becomes],
    [Decimal scaling], [$x' = x \/ 10^h$, with $h$ chosen to land in [−1, 1]], [$h = 3$: 0.18],
    [Min-max], [$x' = (x - min) \/ (max - min)$, to [0, 1] (or [−1, 1])], [Min ₹40, max ₹430: $(180 - 40) \/ 390 = 0.36$],
    [z-index], [$x' = (x - mu) \/ sigma$], [Mean ₹180, sd ₹60: 0],
  )
  #v(6pt)
  #boxed[Min-max depends on the extremes: one ₹1,450 office bill squeezes everyone else near 0, which is why outliers come first (L21). The z-index puts roughly normal values between −3 and 3.]
  #note[Vercellis (2009), §6.2.1. The min and max here are taken with outliers set aside. Min-max can also stretch to any range [a, b].]
]

#check-slide(
  title: [What was the bill?],
  [Average bill was scaled by min-max to [0, 1], with min ₹40 and max ₹430. A member's scaled value is 0.5. What was the bill?],
  options: ([₹215], [₹235], [₹180], [₹195]),
  answer: 1,
  why: [*B.* Undo the scaling: $40 + 0.5 times (430 - 40) = 235$.

    *A* is half the maximum, ignoring the minimum. *C* is the mean. *D* forgets to add the minimum back.],
)

#worked-slide(
  title: [Who is M-58213 most like, scaled?],
  aside: fig-distances,
  [*Raw:* M-61402 looks closest (13.0), because their bills are almost equal.],
  [But M-61402 visits 20 times a month, against 8.],
  [*z-scores:* visits (mean 8, sd 5) and bills (mean ₹180, sd ₹60) on one scale.],
  [*Scaled:* M-60117 is closest (0.62). The answer flipped.],
)

#check-slide(
  title: [What does z = 2.5 mean?],
  [After z-index scaling, a member's average bill is 2.5. What does that say?],
  options: (
    [They spend ₹2.50 more than average],
    [They spend 2.5 times the average],
    [They spend 2.5 standard deviations above the mean: about ₹330],
    [They are an outlier, to be deleted],
  ),
  answer: 2,
  why: [*C.* $180 + 2.5 times 60 = 330$. A z-score counts standard deviations from the mean.

    *A* and *B* read it as rupees or as a ratio. *D*: 2.5 is unusual but inside (−3, 3), and even outliers aren't deleted by reflex (L21).],
)

// ---- Segment 2: feature extraction -----------------------------------------------------

#slide(title: [Feature extraction: new columns from old])[
  #grid(
    columns: (1fr, 1fr),
    column-gutter: 18pt,
    align: horizon,
    [
      #set text(size: 17pt)
      Standardization changes values; *feature extraction* adds new attributes that capture what the old ones hide.
      #v(6pt)
      - *Differences or ratios* between periods: the trend
      - *Summaries* of several attributes in one number
      - More complex transformations (kernels, Module 5)
    ],
    [
      #align(center, fig-trend)
      #text(size: 15pt)["Visits a month" says 7. The trend says leaving: last three months ÷ first three = 12 ÷ 30 = 0.4.]
    ],
  )
  #note[Vercellis (2009), §6.2.2: his example is a customer's spending over consecutive periods.]
]

#slide(title: [Features for the churn model])[
  #set text(size: 17pt)
  #table(
    columns: (auto, 1fr, 1fr),
    table.header[Feature][Extracted from][Why it helps predict leaving],
    [Days since last visit], [Bill dates], [Long gaps come before leaving],
    [Visit trend], [Visits, last three months ÷ first three], [Falling use, before it reaches zero],
    [Average bill], [Spend ÷ visits], [Value of the member],
    [App share], [App orders ÷ visits], [How the member buys],
    [Cafés visited], [Distinct cafés on bills], [Ties to one café, or many],
  )
  #note[Recency, frequency and monetary value (RFM) are a long-standing marketing summary; they aren't in Vercellis but fit his idea of feature extraction.]
]

#activity-slide(title: [Extract the features], mode: [Pairs], time: [8 min])[
  Six months of one member's record are on the next slide. Extract the features and scale one of them.
][
  Five features, two scaled values, and a verdict: is this member about to leave?
]

#materials-slide(title: [Extract the features])[
  #whatsapp-text(read("../whatsapp/l22-extract-the-features.txt"))
]

#myth-slide(
  [An attribute with bigger numbers matters more.],
  [Its numbers are big only because of its units. Rupees outweigh visits until both are scaled; after that, the data decides what matters.],
)

// ---- Close -------------------------------------------------------------------

#slide(title: [L22 in three lines])[
  + Distance-based methods need attributes on one scale, or the biggest units win.
  + *Decimal scaling*, *min-max* and *z-index* rescale values; deal with outliers before min-max.
  + *Feature extraction* builds new attributes, such as trends, ratios and recency, that say more than the raw columns.
  #pause
  #v(8pt)
  #boxed(accent: true)[*Before you go:* name a feature you would extract from Kettle & Kulhad's bills to spot a member about to leave, and how you would compute it.]
]

#reading-slide(
  ([Vercellis (2009)], [§6.2, pp. 99–100], [Standardization: decimal scaling, min-max, z-index; feature extraction]),
  ([Vercellis (2009)], [§7.1.3–7.1.4, pp. 118–126], [Optional: the mean and standard deviation that the z-index uses]),
)
