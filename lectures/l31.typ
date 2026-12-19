// L31 · Clustering and partition methods.
// Syllabus 5.2 (clustering methods: partition methods).
// Sources: Vercellis (2009) §12.1–12.2.
// The distances, clusters and the medoid are drawn with lilaq.
// Timing and talking points: manual, L31.

#import "../deck.typ": *

// Two members on two attributes: the straight line is the Euclidean distance
// (about 8.2), the dashed path along the axes the Manhattan distance (10).
#let fig-distance = context {
  let c = fig-colors()
  set text(size: 13pt, fill: c.ink)
  show: lq.set-diagram(fill: none, xaxis: (mirror: false), yaxis: (mirror: false))
  show lq.selector(lq.spine): set line(stroke: c.soft)
  lq.diagram(
    width: 7cm,
    height: 4.2cm,
    xlim: (0, 12),
    ylim: (0, 4.5),
    xlabel: [Visits a month],
    ylabel: [Bill (₹100s)],
    xaxis: (ticks: (0, 2, 4, 6, 8, 10, 12), subticks: none),
    yaxis: (ticks: (0, 1, 2, 3, 4), subticks: none),
    lq.plot((2, 10, 10), (3, 3, 1), mark: none, stroke: (paint: c.soft, thickness: 1.4pt, dash: "dashed")),
    lq.plot((2, 10), (3, 1), mark: none, stroke: 2pt + c.accent),
    lq.scatter((2, 10), (3, 1), color: c.ink, size: (110, 110)),
    lq.place(2, 3.55, text(size: 12pt)[P1]),
    lq.place(10.7, 1, text(size: 12pt)[P4]),
    lq.place(5.6, 1.55, text(size: 12pt, fill: c.accent)[8.2]),
    lq.place(6, 3.4, text(size: 12pt, fill: c.soft)[8 + 2 = 10]),
  )
}

// Visits a month for five members of one cluster, one of them an outlier:
// the mean (5.2) is pulled towards it; the medoid (a real member, 3) is not.
#let fig-medoid = context {
  let c = fig-colors()
  set text(size: 13pt, fill: c.ink)
  show: lq.set-diagram(fill: none, xaxis: (mirror: false), yaxis: (mirror: false))
  show lq.selector(lq.spine): set line(stroke: c.soft)
  lq.diagram(
    width: 8.5cm,
    height: 2.8cm,
    xlim: (-2, 16),
    ylim: (0, 2.5),
    xlabel: [Visits a month],
    xaxis: (ticks: (0, 4, 8, 12, 16), subticks: none),
    yaxis: (ticks: none),
    lq.plot((5.2, 5.2), (0, 1.9), mark: none, stroke: (paint: c.soft, thickness: 1.4pt, dash: "dashed")),
    lq.plot((3, 3), (0, 1.9), mark: none, stroke: 2pt + c.accent),
    lq.scatter((2, 3, 3, 4, 14), (0.8, 0.8, 1.3, 0.8, 0.8), color: c.ink, size: (110, 110, 110, 110, 110)),
    lq.place(2.7, 2.2, align: right, text(size: 12pt, fill: c.accent)[medoid 3]),
    lq.place(5.5, 2.2, align: left, text(size: 12pt, fill: c.soft)[mean 5.2]),
  )
}

// Six members on two attributes, and the two clusters K-means settles on;
// crosses mark the final centroids.
#let fig-clusters = context {
  let c = fig-colors()
  set text(size: 13pt, fill: c.ink)
  show: lq.set-diagram(fill: none, xaxis: (mirror: false), yaxis: (mirror: false))
  show lq.selector(lq.spine): set line(stroke: c.soft)
  lq.diagram(
    width: 7.5cm,
    height: 4.8cm,
    xlim: (0, 14),
    ylim: (0, 5),
    xlabel: [Visits a month],
    ylabel: [Average bill (₹100s)],
    xaxis: (ticks: (0, 4, 8, 12), subticks: none),
    yaxis: (ticks: (0, 1, 2, 3, 4, 5), subticks: none),
    lq.scatter((2, 3, 4), (3, 4, 3), color: c.ink, size: (110, 110, 110)),
    lq.scatter((10, 11, 12), (1, 2, 1), color: c.accent, size: (110, 110, 110)),
    lq.scatter((3, 11), (3.33, 1.33), mark: "x", color: c.soft, size: (160, 160)),
  )
}

// The worked example's three rounds: which centroid each member joins.
#let fig-rounds = context {
  let c = fig-colors()
  set text(size: 15pt)
  let hot(body) = text(fill: c.accent, weight: "bold", body)
  table(
    columns: (auto, auto, auto, auto),
    align: (left, center, center, center),
    table.header[Member][Round 1][Round 2][Round 3],
    [P1 (2, 3)], [1], [1], [1],
    [P2 (3, 4)], [2], hot[1], [1],
    [P3 (4, 3)], [2], hot[1], [1],
    [P4 (10, 1)], [2], [2], [2],
    [P5 (11, 2)], [2], [2], [2],
    [P6 (12, 1)], [2], [2], [2],
  )
}

= Clustering and partition methods <sec:clustering>

#warm-up-slide(
  title: [What do you remember from L12 to L30?],
  time: [4 min],
  ([A classifier learns from...?], [past examples whose class is known (L28)]),
  ([Naive Bayes assumes...?], [the attributes are independent within each class (L30)]),
  ([Why scale visits and rupees first?], [so the bigger units don't decide the distance (L22)]),
  ([The distance between two members is...?], [the straight-line length between their points (L12)]),
)

#case-slide(
  title: [Segments, not labels],
  facts: (([2.1 lakh], [members]), ([0], [labels to learn from]), ([4], [campaigns marketing can run])),
)[
  Marketing wants to treat members differently: a weekday offer for regulars, a festival offer for occasional big spenders. Nobody has labelled the members. *Predict: how could the data itself suggest the groups?*
]

#objectives-slide(
  outcome: [CO5],
  [Explain clustering as learning without a target, and name the families of methods],
  [Choose a distance, on standardized attributes, to measure how alike two members are],
  [Run K-means by hand, and say when K-medoids is the better choice],
)

// ---- Segment 1: what clustering is ------------------------------------------------------

#slide(title: [Clustering])[
  #set text(size: 17pt)
  Group the examples so that members of a cluster are *alike* and members of different clusters are *different*. There is *no target*: this is unsupervised learning, unlike L28.
  #v(4pt)
  #table(
    columns: (auto, 1fr),
    table.header[Family][How it works],
    [*Partition*], [Fix the number of clusters K, then move examples between them until nothing improves: K-means, K-medoids (today)],
    [*Hierarchical*], [Merge or split clusters step by step into a tree (L32)],
    [Density-based], [Clusters are crowded regions; sparse points are left out],
    [Grid-based], [Divide the attributes' space into cells and group crowded cells],
  )
  #note[Vercellis (2009), §12.1–12.1.1. Uses: segments for marketing, and outliers as points in no cluster (L21).]
]

#slide(title: [How alike are two members?])[
  #grid(
    columns: (1fr, auto),
    column-gutter: 20pt,
    align: horizon,
    [
      #set text(size: 16pt)
      #table(
        columns: (auto, 1fr),
        table.header[Measure][For two members],
        [Euclidean], [Square the differences, add, take the root (L12)],
        [Manhattan], [Add the absolute differences: along the streets],
        [Minkowski], [The general form of both],
        [Categorical], [The share of attributes that match],
      )
    ],
    fig-distance,
  )
  #v(4pt)
  #boxed(accent: true)[*Standardize first* (L22), or rupees swamp visits and decide every cluster.]
  #note[Vercellis (2009), §12.1.2: distances measure dissimilarity; the smaller, the more alike. P1 and P4 are two of today's six members.]
]

#check-slide(
  title: [Who decides the clusters?],
  [Visits a month (1 to 20) and yearly spend in rupees (₹500 to ₹60,000) go into K-means *unscaled*. What decides which members end up together?],
  options: (
    [Visits a month],
    [Yearly spend],
    [Both equally],
    [Neither: K-means scales them itself],
  ),
  answer: 1,
  why: [*B.* Differences in spend run to thousands of rupees; in visits, to a few. The squared differences in spend swamp the rest.

    *A* and *C* would need scaling first (L22). *D*: K-means uses the numbers it is given.],
)

// ---- Segment 2: K-means --------------------------------------------------------------

#slide(title: [K-means])[
  #grid(
    columns: (1fr, auto),
    column-gutter: 22pt,
    align: horizon,
    [
      #set text(size: 17pt)
      + Choose *K*, the number of clusters.
      + Pick K starting *centroids*.
      + *Assign* each member to the nearest centroid.
      + *Move* each centroid to the mean of its members.
      + Repeat 3 and 4 until no member changes cluster.
    ],
    fig-clusters,
  )
  #note[Vercellis (2009), §12.2.1, Procedure 12.1. The centroids minimize the squared distances of members to their centre; the result depends on K and on the starting centroids: try several starts.]
]

#worked-slide(
  title: [Two clusters from six members],
  intro: [Visits a month and average bill in ₹100s. K = 2; start at P1 and P2.],
  aside: fig-rounds,
  [*Round 1:* only P1 is nearer to P1's centroid; the rest join P2's. Centroids move to (2, 3) and (8, 2.2).],
  [*Round 2:* P2 and P3 are now nearer centroid 1 and switch. Centroids move to (3, 3.3) and (11, 1.3).],
  [*Round 3:* nobody moves: *stop*.],
  [Occasional big spenders and frequent small spenders: two segments, two offers.],
  [*Why the means:* the squared distances to the centroids now add up to 5.33, the smallest any centres can give for these two groups.],
)

#check-slide(
  title: [When does K-means stop?],
  [After a round of assigning, no member has changed cluster. What does K-means do next?],
  options: (
    [Stops: the centroids won't move again],
    [Adds one more cluster],
    [Starts again from new random centroids],
    [Moves the centroids anyway],
  ),
  answer: 0,
  why: [*A.* The same members give the same means, so nothing will change.

    *B*: K is fixed in advance. *C* is worth doing, but as a separate run to compare. *D*: the means are already where the members are.],
)

#slide(title: [K-medoids])[
  #set text(size: 16pt)
  Like K-means, but each cluster's centre must be *one of its members*, the *medoid*: the member with the smallest total distance to the rest.
  #v(2pt)
  #align(center, fig-medoid)
  #table(
    columns: (auto, 1fr, 1fr),
    table.header[][K-means][K-medoids],
    [Centre], [A mean, perhaps no real member], [A real member],
    [Outliers], [Pull the mean towards them (L25)], [Barely move it],
    [Speed], [Fast], [Slower: not for large data],
  )
  #note[Vercellis (2009), §12.2.2, "partitioning around medoids". A medoid is easy to show marketing: "members like M-58213".]
]

#activity-slide(title: [K-means by hand], mode: [Pairs], time: [8 min])[
  Eight members and two starting centroids are on the next slide. Run K-means until it stops.
][
  Each member's cluster in each round, the final centroids, and a name for each segment.
]

#materials-slide(title: [K-means by hand])[
  #whatsapp-text(read("../whatsapp/l31-k-means-by-hand.txt"))
]

#myth-slide(
  [Clustering finds the true segments in the data.],
  [K-means returns K groups whatever the data holds. Another K, other starting points, other attributes or no scaling give other clusters. Judging them is L32's job.],
)

// ---- Close -------------------------------------------------------------------

#slide(title: [L31 in three lines])[
  + *Clustering* groups alike examples with *no target*: partition, hierarchical, density and grid methods.
  + Alike means close: Euclidean, Manhattan or a matching share, on *standardized* attributes.
  + *K-means* assigns to the nearest centroid and moves centroids to the means until nothing changes; *K-medoids* uses real members as centres.
  #pause
  #v(8pt)
  #boxed(accent: true)[*Before you go:* which attributes would you cluster members on, and what would marketing do with each segment?]
]

#reading-slide(
  ([Vercellis (2009)], [§12.1–12.2, pp. 293–307], [Clustering methods, affinity measures, K-means and K-medoids]),
)
