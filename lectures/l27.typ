// L27 · Multivariate analysis, and the Module 4 recap.
// Syllabus 4.3 (multivariate analysis, graphical analysis, correlation measures).
// Sources: Vercellis (2009) §7.3.
// The scatter-plot matrix is drawn with lilaq; the spider-web chart with plain
// polygons (no Typst package draws one); the Module 4 map with fletcher.
// Primary colours only. Timing and talking points: manual, L27.

#import "../deck.typ": *

// Twenty members, three attributes: visits a month, days since last visit and
// average bill. Visits and days move opposite ways; the bill goes its own way.
#let _members = range(20).map(i => {
  let v = 2 + calc.rem(i * 7, 19)
  let d = calc.max(1, 40 - 1.8 * v + 6 * calc.sin(i * 1.3))
  let b = 180 + 60 * calc.sin(i * 2.1)
  (v, d, b)
})

#let fig-splom = context {
  let c = fig-colors()
  set text(size: 12pt, fill: c.ink)
  show: lq.set-diagram(fill: none, xaxis: (mirror: false), yaxis: (mirror: false))
  show lq.selector(lq.spine): set line(stroke: c.soft)
  let names = ([Visits a month], [Days since last visit], [Average bill])
  let cell(i, j) = if i == j {
    box(width: 3.2cm, height: 2.4cm, stroke: .8pt + c.line, align(center + horizon, text(weight: "medium", names.at(i))))
  } else {
    lq.diagram(
      width: 3.2cm, height: 2.4cm,
      xaxis: (ticks: none), yaxis: (ticks: none),
      grid: none,
      lq.scatter(_members.map(m => m.at(j)), _members.map(m => m.at(i)), color: if (i, j) in ((0, 1), (1, 0)) { c.accent } else { c.soft }, size: _members.map(_ => 22)),
    )
  }
  grid(
    columns: 3,
    gutter: 6pt,
    ..range(3).map(i => range(3).map(j => cell(i, j))).flatten(),
  )
}

// A spider-web chart: three cafés on five attributes, each scaled to 0–1.
// Thane carries the red: high waste, low sales.
#let fig-spider = context {
  let c = fig-colors()
  let r = 2.3cm
  let labels = ([Sales], [Footfall], [App share], [Waste], [Rating])
  let n = labels.len()
  let pt(k, v) = {
    let a = -90deg + k * 360deg / n
    (r + v * r * calc.cos(a), r + v * r * calc.sin(a))
  }
  let shape(vals, stroke, fill: none) = place(top + left, polygon(stroke: stroke, fill: fill, ..range(n).map(k => pt(k, vals.at(k)))))
  set text(size: 12pt, fill: c.ink)
  box(width: 2 * r, height: 2 * r, {
    for level in (0.25, 0.5, 0.75, 1) { shape((level,) * n, .5pt + c.line) }
    for k in range(n) { place(top + left, line(start: (r, r), end: pt(k, 1), stroke: .5pt + c.line)) }
    shape((0.9, 0.85, 0.6, 0.4, 0.8), 1.2pt + c.ink)
    shape((0.75, 0.8, 0.45, 0.35, 0.85), (paint: c.soft, thickness: 1.2pt, dash: "dashed"))
    shape((0.5, 0.55, 0.4, 0.9, 0.5), 2pt + c.accent)
    for k in range(n) {
      let (x, y) = pt(k, 1.22)
      place(top + left, dx: x - 1.2cm, dy: y - 0.3cm, box(width: 2.4cm, align(center, labels.at(k))))
    }
  })
}

// The member table's correlation matrix (the one behind L24's components).
#let fig-matrix = context {
  let c = fig-colors()
  set text(size: 15pt)
  let R = (
    (1.00, 0.85, 0.60, -0.70, 0.05, 0.25),
    (0.85, 1.00, 0.30, -0.55, 0.05, 0.20),
    (0.60, 0.30, 1.00, -0.55, 0.00, 0.15),
    (-0.70, -0.55, -0.55, 1.00, -0.05, -0.20),
    (0.05, 0.05, 0.00, -0.05, 1.00, -0.45),
    (0.25, 0.20, 0.15, -0.20, -0.45, 1.00),
  )
  let names = ([1 Visits, last month], [2 Visits, month before], [3 Visit trend], [4 Days since last visit], [5 Average bill], [6 App share])
  let fmt(v) = {
    if v == 1 { return text(fill: c.soft, "1") }
    let h = int(calc.round(calc.abs(v) * 100))
    let s = (if v < 0 { "−" } else { "" }) + "0." + (if h < 10 { "0" } else { "" }) + str(h)
    if calc.abs(v) >= 0.6 { text(fill: c.accent, weight: "bold", s) } else { s }
  }
  table(
    columns: (auto,) + (1fr,) * 6,
    align: (left,) + (right,) * 6,
    inset: (x: 6pt, y: 6pt),
    table.header([], ..range(1, 7).map(k => [#k])),
    ..range(6).map(i => (names.at(i), ..R.at(i).map(fmt))).flatten(),
  )
}

// Module 4 on one page: what each lecture does to the member table.
#let fig-module-map = context {
  let c = fig-colors()
  set text(size: 13pt, fill: c.ink)
  let lec(n, body) = box(width: 140pt, align(center)[#text(font: body-font, weight: "medium", size: 16pt, fill: c.accent, bottom-edge: "descender", n) \ #body])
  let link(body) = text(size: 11pt, fill: c.soft, body)
  diagram(
    spacing: (44pt, 50pt),
    node-shape: rect,
    node-stroke: .8pt + c.line,
    node-inset: 7pt,
    edge-stroke: .9pt + c.soft,
    node((0, 0), lec[L21][incomplete, noisy, inconsistent data], name: <l21>),
    node((1, 0), lec[L22][standardize; extract features], name: <l22>),
    node((2, 0), lec[L23][sample rows; select columns], name: <l23>),
    node((3, 0), lec[L24][principal components; discretize], name: <l24>),
    node((0, 1), lec[L25][one attribute: centre, spread, outliers], name: <l25>),
    node((1, 1), lec[L26][two: scatter, r, contingency tables], name: <l26>),
    node((2, 1), lec[L27][many: matrices and multi-attribute charts], name: <l27>),
    edge(<l21>, <l22>, "-|>", link[then]),
    edge(<l22>, <l23>, "-|>", link[then]),
    edge(<l23>, <l24>, "-|>", link[or]),
    edge(<l21>, <l25>, "-|>", link[outliers], label-side: right),
    edge(<l25>, <l26>, "-|>", link[two]),
    edge(<l26>, <l27>, "-|>", link[many]),
    edge(<l24>, <l27>, "-|>", link[matrix reused], label-side: left),
  )
}

= Multivariate analysis, and the Module 4 recap <sec:multivariate>

#warm-up-slide(
  title: [What do you remember from L24 to L26?],
  time: [4 min],
  ([r = 0.95 means...?], [a strong, positive, nearly straight-line relation (L26)]),
  ([Two categories are independent when...?], [every row splits like the totals (L26)]),
  ([Box plots side by side compare...?], [a number across a category's groups (L26)]),
  ([PCA finds its components in which matrix?], [the covariance or correlation matrix (L24)]),
)

#case-slide(
  title: [Fifteen pairs],
  facts: (([6], [activity columns in the member table]), ([15], [pairs among them]), ([1], [slide the analyst wants them on])),
)[
  L26 looked at two attributes at a time. The member table's six activity columns make fifteen pairs: fifteen scatter plots, fifteen r values. *Predict: how could one slide show all fifteen at once?*
]

#objectives-slide(
  outcome: [CO4],
  [Chart several attributes at once: scatter-plot matrices, star and spider-web charts],
  [Read a correlation matrix, and use it to spot redundant attributes],
  [Connect Module 4's lectures, and answer a 10-mark question on them],
)

// ---- Segment 1: charts for many attributes -------------------------------------------

#slide(title: [Charts for many attributes])[
  #grid(
    columns: (1fr, 1fr),
    column-gutter: 16pt,
    align: horizon,
    [
      #align(center, fig-splom)
      #v(2pt)
      #align(center, text(size: 13pt)[*Scatter-plot matrix:* every pair at once. Visits and days since the last visit (red) move opposite ways.])
    ],
    [
      #align(center, fig-spider)
      #v(2pt)
      #align(center, text(size: 13pt)[*Spider web:* Andheri (solid), Dadar (dashed), Thane (red): high waste, low sales.])
    ],
  )
  #note[Vercellis (2009), §7.3.1. Star and spider-web charts suit a few dozen records and a few attributes at most, each scaled to 0–1.]
]

// ---- Segment 2: correlation matrices -------------------------------------------------

#slide(title: [The correlation matrix])[
  #align(center, fig-matrix)
  #v(4pt)
  #set text(size: 17pt)
  Every pair's r in one table: symmetric, with 1 down the diagonal. Strong pairs (red) are *redundant*: visits last month and the month before (0.85) say almost the same thing.
  #note[Vercellis (2009), §7.3.2. This is the matrix behind L24's components.]
]

#slide(title: [Covariance matrix and total variance])[
  #set text(size: 17pt)
  #table(
    columns: (auto, 1fr),
    table.header[Matrix][What it holds],
    [Covariance matrix], [Every pair's covariance; each attribute's *variance* on the diagonal],
    [Correlation matrix], [Every pair's r; 1 on the diagonal],
    [Its *trace*], [The diagonal added up: the data's *total variance*],
  )
  #v(6pt)
  #boxed(accent: true)[Standardized, each attribute has variance 1, so six attributes total 6. L24's components split that same 6: 2.89 + 1.42 + 0.74 + 0.50 + 0.38 + 0.08.]
  #note[Vercellis (2009), §7.3.2: the trace equals the sum of the matrix's eigenvalues, which are the components' variances.]
]

#check-slide(
  title: [Which pair is redundant?],
  [From the correlation matrix, which pair of attributes is the most redundant?],
  options: (
    [Average bill and app share (−0.45)],
    [Visits last month and the month before (0.85)],
    [Visit trend and average bill (0.00)],
    [Days since last visit and app share (−0.20)],
  ),
  answer: 1,
  why: [*B.* The strongest correlation: one attribute nearly predicts the other, so a model gains little from both (L23).

    *A* is moderate. *C* and *D* are weak or none, so both attributes carry their own information.],
)

#activity-slide(title: [Read the café matrix], mode: [Pairs], time: [8 min])[
  Correlations among five café attributes, across all 40 cafés, are on the next slide. Read them.
][
  The strongest, a negative and a near-zero pair; a redundant pair to cut; the total variance.
]

#materials-slide(title: [Read the café matrix])[
  #whatsapp-text(read("../whatsapp/l27-read-the-cafe-matrix.txt"))
]

#myth-slide(
  [Putting more attributes on one chart always shows more.],
  [Multi-attribute charts only work for a few attributes and a few dozen records. Past that, they turn into clutter: use the correlation matrix, or reduce first (L23, L24).],
)

// ---- Module 4 recap ------------------------------------------------------------

#slide(title: [Module 4 on one page])[
  #v(6pt)
  #align(center, fig-module-map)
  #note[Before showing it: ask the class what each lecture did to the member table.]
]

#slide(title: [Exam practice], repeat: 2, self => {
  let (uncover, ..) = utils.methods(self)
  _tab([Exam-style · 10 marks], time: [5 min to outline])
  v(14pt, weak: true)
  [*The analytics team is preparing the member table (2.1 lakh rows, 40 attributes) for a churn model. (a) How would you handle missing ages and outlying average bills? (b) Which transformations and reductions would you apply, and why? (c) Which exploratory analyses would you run first, and what would each show?*]
  v(8pt)
  uncover("2-", {
    set text(size: 16pt)
    table(
      columns: (1fr, auto),
      table.header[What earns the marks][Marks],
      [(a) A treatment for missing values, justified; outliers found by box plot or z-score, then investigated], [3],
      [(b) Standardization; feature extraction; a stratified sample; feature selection; PCA or discretization, each with a reason], [4],
      [(c) Univariate summaries; bivariate checks against leaving; a correlation matrix for redundancy], [3],
    )
  })
})

// ---- Close -------------------------------------------------------------------

#slide(title: [L27 in three lines])[
  + See many attributes at once with a *scatter-plot matrix*, or compare a few records with *star* or *spider-web* charts.
  + A *correlation matrix* holds every pair's r; strong pairs are redundant. Its trace is the total variance that PCA splits.
  + Module 4 prepares data in order: clean, transform, reduce, then explore one, two and many attributes.
  #pause
  #v(8pt)
  #boxed(accent: true)[*Before you go:* which Module 4 step would you never skip before building the churn model, and why?]
]

#reading-slide(
  ([Vercellis (2009)], [§7.3, pp. 147–152], [Multivariate analysis: scatter-plot matrices, star and spider-web charts, covariance and correlation matrices]),
  ([Vercellis (2009)], [ch. 6–7], [To revise all of Module 4]),
)
