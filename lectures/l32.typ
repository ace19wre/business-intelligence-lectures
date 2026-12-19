// L32 · Hierarchical clustering and evaluating clusters.
// Syllabus 5.2 (hierarchical methods, evaluation of clustering models).
// Sources: Vercellis (2009) §12.3–12.4.
// The linkages, the dendrogram and the silhouettes are drawn with lilaq.
// Timing and talking points: manual, L32.

#import "../deck.typ": *

// Two clusters and the pair of members each linkage measures: single uses
// the closest pair (red), complete the farthest (dashed).
#let fig-linkage = context {
  let c = fig-colors()
  set text(size: 13pt, fill: c.ink)
  show: lq.set-diagram(fill: none, xaxis: (mirror: false), yaxis: (mirror: false))
  show lq.selector(lq.spine): set line(stroke: c.soft)
  lq.diagram(
    width: 7.6cm,
    height: 5cm,
    xlim: (0, 8),
    ylim: (0, 4.4),
    xaxis: (ticks: none),
    yaxis: (ticks: none),
    lq.plot((2.5, 5.5), (2, 2.2), mark: none, stroke: 2pt + c.accent),
    lq.plot((1, 7), (1, 3.5), mark: none, stroke: (paint: c.soft, thickness: 1.4pt, dash: "dashed")),
    lq.scatter((1, 1.5, 2.5), (1, 3, 2), color: c.ink, size: (110, 110, 110)),
    lq.scatter((5.5, 6.5, 7), (2.2, 1, 3.5), color: c.ink, size: (110, 110, 110)),
    lq.place(4.2, 1.65, text(size: 12pt, fill: c.accent)[single]),
    lq.place(4.4, 3.6, text(size: 12pt, fill: c.soft)[complete]),
  )
}

// Silhouettes of the five cafés after the cut at 4.5: C sits near the border.
#let fig-silhouette = context {
  let c = fig-colors()
  set text(size: 13pt, fill: c.ink)
  show: lq.set-diagram(fill: none, xaxis: (mirror: false), yaxis: (mirror: false))
  show lq.selector(lq.spine): set line(stroke: c.soft)
  lq.diagram(
    width: 6.2cm,
    height: 4.4cm,
    xlim: (0, 1),
    ylim: (-0.6, 4.6),
    xlabel: [Silhouette],
    xaxis: (ticks: (0, 0.5, 1), subticks: none),
    yaxis: (ticks: ((4, [A]), (3, [B]), (2, [C]), (1, [D]), (0, [E])), subticks: none),
    lq.hbar((0.76, 0.73, 0.63, 0.53), (4, 3, 1, 0), fill: c.soft),
    lq.hbar((0.18,), (2,), fill: c.accent),
  )
}

// Single-linkage dendrogram of five cafés: A–B at 2, D–E at 3, C joins D–E at 4,
// everything at 5. The dashed cut at 4.5 leaves two clusters.
#let fig-dendrogram = context {
  let c = fig-colors()
  set text(size: 13pt, fill: c.ink)
  show: lq.set-diagram(fill: none, xaxis: (mirror: false), yaxis: (mirror: false))
  show lq.selector(lq.spine): set line(stroke: c.soft)
  let s = (paint: c.ink, thickness: 1.4pt)
  let seg(x1, y1, x2, y2) = lq.plot((x1, x2), (y1, y2), mark: none, stroke: s)
  lq.diagram(
    width: 7.5cm,
    height: 5cm,
    xlim: (0.4, 5.6),
    ylim: (0, 5.8),
    ylabel: [Merge distance],
    xaxis: (ticks: ((1, [A]), (2, [B]), (3, [C]), (4, [D]), (5, [E])), subticks: none),
    yaxis: (ticks: (0, 1, 2, 3, 4, 5), subticks: none),
    // A–B at 2
    seg(1, 0, 1, 2), seg(2, 0, 2, 2), seg(1, 2, 2, 2),
    // D–E at 3
    seg(4, 0, 4, 3), seg(5, 0, 5, 3), seg(4, 3, 5, 3),
    // C with D–E at 4
    seg(3, 0, 3, 4), seg(4.5, 3, 4.5, 4), seg(3, 4, 4.5, 4),
    // A–B with C–D–E at 5
    seg(1.5, 2, 1.5, 5), seg(3.75, 4, 3.75, 5), seg(1.5, 5, 3.75, 5),
    lq.plot((0.4, 5.6), (4.5, 4.5), mark: none, stroke: (paint: c.accent, thickness: 1.4pt, dash: "dashed")),
  )
}

// Distances between five cafés' weekly sales patterns.
#let fig-distances = context {
  let c = fig-colors()
  set text(size: 15pt)
  let hot(body) = text(fill: c.accent, weight: "bold", body)
  table(
    columns: (auto,) + (1fr,) * 5,
    align: (left,) + (right,) * 5,
    table.header[][A][B][C][D][E],
    [A], [–], hot[2], [6], [10], [9],
    [B], [2], [–], [5], [9], [8],
    [C], [6], [5], [–], [4], [5],
    [D], [10], [9], [4], [–], [3],
    [E], [9], [8], [5], [3], [–],
  )
}

= Hierarchical clustering and evaluating clusters <sec:hierarchical>

#warm-up-slide(
  title: [What do you remember from L22 to L31?],
  time: [4 min],
  ([K-means repeats two steps...?], [assign to the nearest centroid, move centroids to the means (L31)]),
  ([A medoid is...?], [a real member at the centre of its cluster (L31)]),
  ([Clustering differs from classification by...?], [having no target (L31)]),
  ([Recall divides by...?], [everyone who actually left (L29)]),
)

#case-slide(
  title: [How many groups?],
  facts: (([40], [cafés]), ([?], [menu groups]), ([1], [chart that could show every choice])),
)[
  The menu team wants to group the 40 cafés by their weekly sales pattern and give each group its own specials. K-means needs the number of groups up front, and nobody knows it. *Predict: how could one chart show the groups for every possible number?*
]

#objectives-slide(
  outcome: [CO5],
  [Build a hierarchy of clusters by merging (agglomerative) or splitting (divisive)],
  [Read a dendrogram, and cut it into clusters],
  [Judge clusters by cohesion, separation and the silhouette],
)

// ---- Segment 1: hierarchical methods ---------------------------------------------------

#slide(title: [Merge or split])[
  #set text(size: 17pt)
  #table(
    columns: (auto, 1fr),
    table.header[Method][How it works],
    [*Agglomerative*], [Start with every example in its own cluster; repeatedly merge the two closest clusters until one is left],
    [*Divisive*], [Start with one cluster; repeatedly split it until every example stands alone],
  )
  #v(6pt)
  #boxed(accent: true)[No K in advance: the whole hierarchy is built once, and the number of clusters is chosen afterwards.]
  #note[Vercellis (2009), §12.3, §12.3.1–12.3.2. Agglomerative methods are far more common: splitting $m$ members in two already has $2^m - 2$ possible ways in his count, so divisive methods split around the two farthest members.]
]

#slide(title: [How close are two clusters?])[
  #grid(
    columns: (1fr, auto),
    column-gutter: 22pt,
    align: horizon,
    [
      #set text(size: 16pt)
      The *linkage* decides:
      #table(
        columns: (auto, 1fr),
        table.header[Linkage][Distance between two clusters],
        [*Single*], [Their closest pair of members],
        [*Complete*], [Their farthest pair],
        [Average], [The average over all pairs],
        [Centroid], [The distance between their centroids (L31)],
        [Ward], [How much merging them adds to the spread within clusters],
      )
    ],
    fig-linkage,
  )
  #note[Vercellis (2009), §12.3: minimum, maximum, mean, centroid and Ward distances. Ward tends to give many small clusters; the choice of linkage changes the tree more than the method does.]
]

#worked-slide(
  title: [Five cafés, single linkage],
  aside: fig-distances,
  [Closest pair: *A and B*, at 2. Merge them.],
  [Next: *D and E*, at 3.],
  [C to D–E: the closer of 4 and 5 is 4; C to A–B: 5. *C joins D–E* at 4.],
  [Last, A–B joins C–D–E at 5: one cluster.],
)

#slide(title: [The dendrogram])[
  #grid(
    columns: (auto, 1fr),
    column-gutter: 24pt,
    align: horizon,
    fig-dendrogram,
    [
      #set text(size: 17pt)
      Each join is drawn at the distance where it happened.
      #v(6pt)
      *Cut* across it: the branches below the cut are the clusters. At 4.5 (red): {A, B} and {C, D, E}. Lower, at 3.5: three clusters.
      #v(6pt)
      #boxed(accent: true)[A long vertical stretch before the next join is a natural place to cut.]
    ],
  )
  #note[Vercellis (2009), §12.3.1. The dendrogram answers the hook: one chart, every number of groups.]
]

#check-slide(
  title: [How many clusters?],
  [A dendrogram's joins happen at 1, 1.5, 2, 2.5 and then 9. Where is a natural cut, and how many clusters does it give?],
  options: (
    [At 1.2: five clusters],
    [Between 2.5 and 9: two clusters],
    [Above 9: one cluster],
    [It can't be cut],
  ),
  answer: 1,
  why: [*B.* Everything joins quickly up to 2.5, then nothing until 9: two groups that are far apart.

    *A* splits groups that are close. *C* keeps everything together. *D*: any horizontal cut gives clusters.],
)

// ---- Segment 2: evaluating clusters ---------------------------------------------------

#slide(title: [Judging clusters])[
  #set text(size: 17pt)
  #table(
    columns: (auto, 1fr),
    table.header[Measure][Asks],
    [*Cohesion*], [How close are members to the rest of their own cluster? Smaller is better],
    [*Separation*], [How far is each cluster from the others? Larger is better],
    [*Silhouette*], [For one member: $s = (b - a) \/ max(a, b)$, where $a$ is its average distance within its cluster and $b$ to the nearest other cluster],
  )
  #v(6pt)
  $s$ near 1: well placed. Near 0: on the border. Negative: probably in the wrong cluster.
  #note[Vercellis (2009), §12.4, Procedure 12.3. He adds up the distances for cohesion and separation; the silhouette runs from −1 to 1. Average it over all members to compare different numbers of clusters. First, though, check that another method finds similar clusters.]
]

#worked-slide(
  title: [Silhouettes for the five cafés],
  intro: [Cut at 4.5: {A, B} and {C, D, E}. Distances from the table in the first worked example.],
  aside: fig-silhouette,
  [*C:* $a$ = average of C–D 4 and C–E 5 = 4.5; $b$ = average of C–A 6 and C–B 5 = 5.5.],
  [$s = (5.5 - 4.5) \/ 5.5 approx$ *0.18*: C is near the border.],
  [*A:* $a = 2$, $b = (6 + 10 + 9) \/ 3 approx 8.3$, so $s approx$ *0.76*: well placed.],
  [Average over all five: *0.57*. Cutting at 3.5 instead gives 0.38: two clusters fit better than three.],
)

#check-slide(
  title: [A negative silhouette],
  [Member M-61402 has a silhouette of −0.4. What does that say?],
  options: (
    [It is well placed in its cluster],
    [It is closer on average to another cluster than to its own],
    [It is an error in the data],
    [Its cluster is too small],
  ),
  answer: 1,
  why: [*B.* Negative means $b < a$: the nearest other cluster is closer than its own.

    *A* would need $s$ near 1. *C*: it may be an ordinary member, just misassigned. *D*: size doesn't enter the formula.],
)

#activity-slide(title: [Build the dendrogram], mode: [Pairs], time: [8 min])[
  Distances between five members are on the next slide. Merge them, draw the tree, cut it, and check two members' silhouettes.
][
  The merge order and heights, a dendrogram, two clusters, and two silhouettes.
]

#materials-slide(title: [Build the dendrogram])[
  #whatsapp-text(read("../whatsapp/l32-build-the-dendrogram.txt"))
]

#myth-slide(
  [There is one right number of clusters.],
  [The data suggests a few good cuts; the business picks among them. Marketing can run four campaigns, not twelve, whatever the silhouette says.],
)

// ---- Close -------------------------------------------------------------------

#slide(title: [L32 in three lines])[
  + *Hierarchical* methods merge (agglomerative) or split (divisive) clusters step by step; the *linkage* defines the distance between clusters.
  + The *dendrogram* shows every merge; *cut* it to get the clusters.
  + Judge clusters by *cohesion*, *separation* and the *silhouette*, then by what the business can use.
  #pause
  #v(8pt)
  #boxed(accent: true)[*Before you go:* when would you choose hierarchical clustering over K-means?]
]

#reading-slide(
  ([Vercellis (2009)], [§12.3–12.4, pp. 307–315], [Hierarchical methods, dendrograms, evaluating clustering models]),
)
