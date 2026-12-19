// L24 · Principal components and discretization.
// Syllabus 4.2 (principal component analysis, data discretization).
// Sources: Vercellis (2009) §6.3.3–6.3.4.
// Charts are drawn with lilaq. The components were computed (eigen-decomposition)
// from a correlation matrix made up for the member table; see the manual.
// Timing and talking points: manual, L24.

#import "../deck.typ": *

// Two strongly correlated attributes (standardized): the first principal
// component runs along the cloud, the second across it.
#let fig-cloud = context {
  let c = fig-colors()
  set text(size: 13pt, fill: c.ink)
  show: lq.set-diagram(fill: none, xaxis: (mirror: false), yaxis: (mirror: false))
  show lq.selector(lq.spine): set line(stroke: c.soft)
  let pts = ((-1.9, -1.6), (-1.6, -1.8), (-1.4, -1.0), (-1.1, -1.3), (-0.9, -0.5), (-0.7, -0.9), (-0.5, -0.2), (-0.3, -0.6), (-0.1, 0.1), (0.1, -0.2), (0.3, 0.5), (0.4, 0.1), (0.6, 0.9), (0.8, 0.5), (1.0, 1.2), (1.2, 0.8), (1.5, 1.6), (1.8, 1.4))
  lq.diagram(
    width: 6.4cm,
    height: 5.2cm,
    xlabel: [Visits, last month (z)],
    ylabel: [Visits, month before (z)],
    xlim: (-2.5, 2.5),
    ylim: (-2.5, 2.5),
    lq.scatter(pts.map(p => p.at(0)), pts.map(p => p.at(1)), color: c.soft, size: pts.map(_ => 50)),
    lq.plot((-2.2, 2.2), (-2.2, 2.2), mark: none, color: c.accent, stroke: 2pt),
    lq.plot((-0.7, 0.7), (0.7, -0.7), mark: none, color: c.accent, stroke: (thickness: 1.2pt, dash: "dashed")),
  )
}

// Share of variance explained by each of the six components (computed).
#let fig-scree = context {
  let c = fig-colors()
  set text(size: 13pt, fill: c.ink)
  show: lq.set-diagram(fill: none, xaxis: (mirror: false), yaxis: (mirror: false))
  show lq.selector(lq.spine): set line(stroke: c.soft)
  let share = (48.1, 23.6, 12.3, 8.3, 6.4, 1.3)
  lq.diagram(
    width: 7cm,
    height: 4.6cm,
    ylabel: [% of variance],
    ylim: (0, 55),
    xaxis: (ticks: range(6).zip(([PC1], [PC2], [PC3], [PC4], [PC5], [PC6])), subticks: none),
    lq.bar(range(4), share.slice(0, 4), fill: c.accent),
    lq.bar(range(4, 6), share.slice(4), fill: c.soft),
  )
}

// The first two components' weights (computed), and what they seem to mean.
#let fig-weights = context {
  let c = fig-colors()
  set text(size: 18pt)
  let big(body) = text(fill: c.accent, weight: "bold", body)
  table(
    columns: (auto, auto, auto),
    align: (left, right, right),
    table.header[Attribute][PC1][PC2],
    [Visits, last month], big[0.56], [0.08],
    [Visits, month before], big[0.48], [0.08],
    [Visit trend], big[0.41], [0.05],
    [Days since last visit], big[−0.49], [−0.08],
    [Average bill], [−0.01], big[0.74],
    [App share], [0.21], big[−0.66],
    [*Explains*], [*48%*], [*24%*],
  )
}

= Principal components and discretization <sec:pca>

#warm-up-slide(
  title: [What do you remember from L22 and L23?],
  time: [4 min],
  ([Which selection method tries subsets with the model itself?], [a wrapper (L23)]),
  ([Stratified sampling keeps...?], [each group's share (L23)]),
  ([Min-max scaling maps values to...?], [a fixed range, such as 0 to 1 (L22)]),
  ([An attribute known only after the outcome is...?], [leakage: never use it (L23)]),
)

#case-slide(
  title: [Columns that say the same thing],
  facts: (([6], [activity columns left after L23]), ([0.85], [correlation between two of them]), ([₹187.40–₹213.90], [a rule's bill range that nobody can use])),
)[
  The member table's activity columns move together, so the model sees the same signal several times. And the first draft rules read like "average bill between ₹187.40 and ₹213.90", which marketing can't act on. *Predict: how could six columns become two, and a bill become a band?*
]

#objectives-slide(
  outcome: [CO4],
  [Explain principal components, and how many to keep],
  [Read a principal component result: variance explained and weights],
  [Discretize attributes: subjective, equal-size, equal-width and hierarchical],
)

// ---- Segment 1: principal components -------------------------------------------------

#slide(title: [Principal component analysis])[
  #grid(
    columns: (1fr, 1fr),
    column-gutter: 18pt,
    align: horizon,
    [
      #set text(size: 17pt)
      New attributes, each a *weighted combination* of the old ones:
      - the 1st runs where the data varies most (solid line)
      - each next one explains most of what is left, and is uncorrelated with the earlier ones (dashed)
      - together they keep *all* the variance; the first few keep most of it
      #v(4pt)
      Standardize first (L22).
    ],
    align(center, fig-cloud),
  )
  #note[Vercellis (2009), §6.3.3: the components come from the eigenvectors of the covariance (or correlation) matrix, ordered by eigenvalue.]
]

#slide(title: [How many components?])[
  #grid(
    columns: (1fr, 1fr),
    column-gutter: 18pt,
    align: horizon,
    align(center, fig-scree),
    [
      #set text(size: 17pt)
      Add up the shares until they pass a threshold you choose.
      #v(6pt)
      #table(
        columns: (auto, auto, auto, auto),
        table.header[PC1][+PC2][+PC3][+PC4],
        [48%], [72%], [84%], text(weight: "bold")[92%],
      )
      #v(6pt)
      For 90%, keep four components instead of six attributes.
    ],
  )
  #note[Vercellis (2009), §6.3.3: keep the smallest number whose cumulative share passes the threshold; a "scree plot" like this one helps.]
]

#check-slide(
  title: [How many for 80%?],
  [The cumulative shares are 48%, 72%, 84%, 92%, 99% and 100%. How many components keep at least 80% of the variance?],
  options: ([2], [3], [4], [6]),
  answer: 1,
  why: [*B.* Three reach 84%, the first to pass 80%.

    *A* stops at 72%. *C* is the answer for 90%. *D* keeps everything and reduces nothing.],
)

#worked-slide(
  title: [What do the components mean?],
  aside: fig-weights,
  [Read each component's *biggest weights*, ignoring the small ones.],
  [*PC1:* visits up, days since last visit down: *how active* a member is.],
  [*PC2:* average bill up, app share down: *big bills at the counter, rather than app orders*.],
  [Two components carry 72% of the six columns. The cost: "PC1" is harder to explain than "visits".],
)

// ---- Segment 2: discretization ---------------------------------------------------------

#slide(title: [Discretization])[
  Fewer distinct values: numbers into *classes*, or many categories into *fewer*. Rules get easier to read and often generalize better.
  #v(6pt)
  #set text(size: 17pt)
  #table(
    columns: (auto, 1fr, 1fr),
    table.header[Method][How][Average bill example],
    [Subjective], [Experts set the classes], [Under ₹100, ₹100–₹300, over ₹300 (L17's bands)],
    [Equal size], [The same number of values in each class], [Three classes of a third of the members each],
    [Equal width], [The range cut into equal intervals], [Weak when values are skewed],
    [Hierarchical], [A category replaced by its level above], [Café → area: 40 values become 4 (L14)],
  )
  #note[Vercellis (2009), §6.3.4. Each value can then be replaced by its class mean or nearest class boundary: a way to smooth noise (L21).]
]

#worked-slide(
  title: [Banding nine average bills],
  aside: [
    #set text(size: 14pt)
    #table(
      columns: (auto, 1fr),
      table.header[Method][Classes],
      [Equal size], [60, 80, 90 · 150, 170, 190 · 260, 420, 980],
      [Equal width], [60 to 260 (7 bills) · 420 · 980],
      [Subjective], [60, 80, 90 · 150, 170, 190, 260 · 420, 980],
    )
  ],
  [Bills (₹): 60, 80, 90, 150, 170, 190, 260, 420, 980.],
  [*Equal size*, three classes: three bills each.],
  [*Equal width*: 920 ÷ 3 ≈ 307 per interval. One office bill stretches the range, so seven bills crowd into one class.],
  [*Subjective* (under ₹100, ₹100–₹300, over ₹300): bands marketing already uses.],
)

#check-slide(
  title: [Which discretization?],
  [The churn model replaces each member's café (40 values) with the café's area (4 values). Which method is this?],
  options: ([Equal size], [Equal width], [Hierarchical], [Principal components]),
  answer: 2,
  why: [*C.* Each café is replaced by its level above in the place hierarchy.

    *A* and *B* cut numbers into classes. *D* combines numerical attributes; it doesn't group categories.],
)

#activity-slide(title: [Band the bills], mode: [Pairs], time: [8 min])[
  Twelve members' average bills and a principal component result are on the next slide. Band the bills three ways, and choose the components.
][
  Three sets of classes, class means, your own named bands, and the number of components to keep.
]

#materials-slide(title: [Band the bills])[
  #whatsapp-text(read("../whatsapp/l24-band-the-bills.txt"))
]

#myth-slide(
  [PCA keeps the most important original attributes.],
  [That's feature selection (L23). PCA makes *new* attributes, each a mix of all the old ones. You gain compactness and lose plain meaning.],
)

// ---- Close -------------------------------------------------------------------

#slide(title: [L24 in three lines])[
  + *Principal components* are uncorrelated combinations of the attributes, ordered by the variance they explain; keep the first few that pass a threshold.
  + Read a component by its biggest *weights*; the price of compactness is plain meaning.
  + *Discretization* cuts values into classes (subjective, equal size, equal width) or merges categories (hierarchical), making rules readable.
  #pause
  #v(8pt)
  #boxed(accent: true)[*Before you go:* would you give marketing a model built on principal components or on discretized attributes? Why?]
]

#reading-slide(
  ([Vercellis (2009)], [§6.3.3–6.3.4, pp. 104–111], [Principal component analysis; data discretization]),
)
