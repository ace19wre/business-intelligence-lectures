// L21 · Incomplete and noisy data.
// Syllabus 4.1 (data validation: incomplete data, noisy data).
// Sources: Vercellis (2009) §6.1.
// The outlier scatter is drawn with lilaq.
// Timing and talking points: manual, L21.

#import "../deck.typ": *

// Members by age group, and how many left: the members with no age leave more
// often, so "missing" is information, not just a gap.
#let fig-age = context {
  let c = fig-colors()
  set text(size: 18pt)
  let hot(body) = text(fill: c.accent, weight: "bold", body)
  table(
    columns: (auto, 1fr, 1fr),
    align: (left, right, right),
    table.header[Age][Members][Left],
    [18–25], [72,000], [15%],
    [26–40], [68,000], [12%],
    [41 and over], [32,000], [13%],
    hot[No age given], hot[38,000], hot[22%],
    [*All*], [*2,10,000*], [*15%*],
  )
}

// Members by visits a month and average bill. Two clusters (regulars on cheap
// bills, occasional visitors on bigger ones) and three points that belong to
// neither: the outliers a distance-based check would flag.
#let fig-clusters = context {
  let c = fig-colors()
  set text(size: 13pt, fill: c.ink)
  show: lq.set-diagram(fill: none, xaxis: (mirror: false), yaxis: (mirror: false))
  show lq.selector(lq.spine): set line(stroke: c.soft)
  let regular = ((12, 110), (14, 95), (15, 130), (16, 120), (13, 140), (18, 100), (17, 115), (19, 135), (14, 85), (16, 150), (20, 105), (15, 90))
  let occasional = ((2, 320), (3, 280), (4, 350), (3, 410), (5, 300), (2, 380), (4, 260), (6, 330), (3, 440), (5, 370), (4, 300), (2, 260))
  let odd = ((2, 1450), (3, 1300), (29, 120))
  let pts = regular + occasional
  lq.diagram(
    width: 9cm,
    height: 5.2cm,
    xlabel: [Visits a month],
    ylabel: [Average bill (₹)],
    xlim: (0, 32),
    ylim: (0, 1600),
    yaxis: (exponent: 0),
    lq.scatter(pts.map(p => p.at(0)), pts.map(p => p.at(1)), color: c.soft, size: pts.map(_ => 60)),
    lq.scatter(odd.map(p => p.at(0)), odd.map(p => p.at(1)), color: c.accent, size: odd.map(_ => 110)),
  )
}

= Incomplete and noisy data <sec:validation>

#warm-up-slide(
  title: [What do you remember from L11 to L20?],
  time: [4 min],
  ([A bill with no amount breaks which quality dimension?], [completeness: a missing value (L13)]),
  ([Mean ± 2 standard deviations covers about...?], [95% of a normal distribution (L11)]),
  ([A detail filter tests...?], [each row (L17)]),
  ([CSV keeps...?], [plain values only (L20)]),
)

#case-slide(
  title: [The member table],
  facts: (([2.1 lakh], [members, one row each]), ([18%], [with no age]), ([14], [spellings of "Mumbai"])),
)[
  The analytics team wants to predict which members will leave (Module 5). First they pull the member table: age, city, visits a month, average bill, and whether each member left. It is full of gaps and oddities. *Predict: what should they do with the 38,000 members who have no age?*
]

#objectives-slide(
  outcome: [CO4],
  [Name the three ways input data goes wrong: incompleteness, noise, inconsistency],
  [Choose a treatment for missing values: eliminate, inspect, identify or substitute],
  [Find outliers by dispersion or by distance, and decide what to do with them],
)

// ---- Segment 1: what goes wrong ------------------------------------------------------

#slide(title: [Three ways data goes wrong])[
  #set text(size: 17pt)
  #table(
    columns: (auto, 1fr, 1fr),
    table.header[Problem][Why it happens][In the member table],
    [Incomplete], [Not recorded, not available at the time, a faulty device, deleted earlier, lost on the way to the mart], [Age was optional at sign-up: 18% blank],
    [Noisy], [Wrong or extreme values (*outliers*); faulty devices; mixed units], [An average bill of ₹4,800: a typing slip, or an office's bulk order?],
    [Inconsistent], [The coding changed, and old records weren't converted], [City as "Bombay" before 2022, "Mumbai" after],
  )
  #note[Vercellis (2009), §6.1. These are L13's accuracy, completeness and consistency, seen from the analyst's desk.]
]

#check-slide(
  title: [Which problem?],
  [In 2024 the menu team renumbered every item code. Bills before 2024 still use the old codes. Which problem is this?],
  options: ([Incomplete data], [Noisy data], [Inconsistent data], [A sampling error]),
  answer: 2,
  why: [*C.* The same item has two codes because the coding changed and old records weren't converted.

    Nothing is missing (*A*), and no value is wrong for its own time (*B*). *D* is about which rows were chosen (L23).],
)

// ---- Segment 2: missing values -------------------------------------------------------

#slide(title: [Four treatments for missing values])[
  #set text(size: 17pt)
  #table(
    columns: (auto, 1fr, 1fr),
    table.header[Treatment][What it does][Watch out for],
    [Eliminate], [Drop the records with gaps. Always drop one whose *target* is missing], [Loses a lot when gaps are spread across many attributes],
    [Inspect], [Experts suggest a value for each gap], [Accurate if done well; slow and subjective at scale],
    [Identify], [A code for "missing": −1 for a positive number, "Unknown" for a category], [The row stays, and a model can learn from the gap],
    [Substitute], [The mean; the mean within the same class; or an estimate from regression], [The mean misleads when values are skewed],
  )
  #note[Vercellis (2009), §6.1.1. The *target* is what a model will predict: here, whether the member left.]
]

#worked-slide(
  title: [The members with no age],
  aside: fig-age,
  [Drop them? That throws away 38,000 members, 18%.],
  [Fill in the mean age? 38,000 people would all be 31, an age that tells the model nothing.],
  [Look first: members with no age left *more* often, 22% against 15%.],
  [So *identify* the gap: age "unknown" becomes a value the model can use.],
)

#check-slide(
  title: [What fills the gap?],
  [Average bill is missing for 2% of members. Most bills are ₹150 to ₹250, but a few offices average over ₹1,000. What should replace the gaps?],
  options: ([The mean average bill], [The median average bill], [Zero], [Drop those members]),
  answer: 1,
  why: [*B.* The few office bills pull the mean up; the median stays with typical members.

    *A* invents big spenders. *C* invents members who spend nothing. *D* is possible at 2%, but loses rows for no reason.],
)

// ---- Segment 3: noise and outliers ------------------------------------------------------

#slide(title: [Finding outliers])[
  #grid(
    columns: (1fr, 1.1fr),
    column-gutter: 18pt,
    align: horizon,
    [
      #set text(size: 17pt)
      *By dispersion:* outside mean ± 1.96 standard deviations for 95%, if the values are roughly normal. Average bill: ₹180 ± 1.96 × ₹60 = ₹62 to ₹298.
      #v(6pt)
      *By distance:* points that belong to no cluster. This uses several attributes at once.
      #v(6pt)
      Then *correct* it, *remove* the record, or *keep* it if it's real: ask the people who know the business first.
    ],
    align(center, fig-clusters),
  )
  #note[Vercellis (2009), §6.1.2. Chebyshev's theorem (L25) gives bounds that don't assume a normal distribution.]
]

#activity-slide(title: [Clean the member sample], mode: [Pairs], time: [8 min])[
  Ten rows from the member table are on the next slide. Find each problem and choose a treatment.
][
  Each problem named (incomplete, noisy or inconsistent), its treatment, and the one row to drop.
]

#materials-slide(title: [Clean the member sample])[
  #whatsapp-text(read("../whatsapp/l21-clean-the-member-sample.txt"))
]

#myth-slide(
  [Rows with missing values should simply be deleted.],
  [Deleting 18% of members throws away the very group that leaves most. A gap can be information. Delete only when the target itself is missing.],
)

// ---- Close -------------------------------------------------------------------

#slide(title: [L21 in three lines])[
  + Input data goes wrong in three ways: *incomplete*, *noisy* and *inconsistent*.
  + Missing values can be *eliminated*, *inspected*, *identified* or *substituted*; look at who is missing before choosing.
  + *Outliers* show up by dispersion or by distance; correct, remove or keep them, with the business's advice.
  #pause
  #v(8pt)
  #boxed(accent: true)[*Before you go:* name one Kettle & Kulhad attribute where "missing" itself tells you something.]
]

#reading-slide(
  ([Vercellis (2009)], [§6.1, pp. 95–99], [Data validation: incomplete data, noise, inconsistency]),
  ([Vercellis (2009)], [§7.1.6, pp. 127–129], [Optional: identifying outliers, ahead of L25]),
)
