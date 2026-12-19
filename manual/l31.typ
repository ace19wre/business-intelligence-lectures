#import "style.typ": *

= L31 · Clustering and partition methods

#at-a-glance(
  ([Syllabus], [5.2: clustering methods, partition methods]),
  ([Outcome], [CO5]),
  ([Sources], [Vercellis (2009) §12.1 "Clustering methods": §12.1.1 taxonomy of clustering methods, §12.1.2 affinity measures; §12.2 "Partition methods": §12.2.1 K-means algorithm, §12.2.2 K-medoids algorithm (pp. 293–307)]),
  ([Students will], [explain clustering as learning without a target and name the four families of methods; choose a distance, on standardized attributes, to measure how alike two members are; run K-means by hand and say when K-medoids is the better choice]),
  ([Before class], [The activity's material is on the slide after its red slide. Optionally, keep the "K-means by hand" message ready to send to a class WhatsApp group (WhatsApp messages, end of this manual). Students will want calculators. Nothing to print]),
  ([Not from the books], [All member figures: the six members of the worked example, the eight of the activity, P1 and P4's distances, the five members' visits on the K-medoids slide, and the ranges in the scaling check. Vercellis's own K-means illustration (his Figure 12.2) is a set of points in the plane with K = 3, settling in three iterations; he gives no numbers. The "squared error" in step 5 of the worked example is his equation 12.19; the value 5.33 is ours]),
)

== The plan

#table(
  columns: (17mm, 1fr, 30mm),
  table.header[Minutes][Slides][Device],
  [0–4], [What do you remember from L12 to L30?], [Warm-up],
  [4–8], [Segments, not labels · By the end of this lecture], [Case hook, predict, objectives],
  [8–17], [Clustering · How alike are two members?], [Teaching, chart],
  [17–20], [Who decides the clusters?], [Concept check],
  [20–32], [K-means · Two clusters from six members · When does K-means stop?], [Chart, worked example, concept check],
  [32–37], [K-medoids], [Chart, comparison table],
  [37–48], [K-means by hand, then its material slide], [Activity (pairs)],
  [48–50], [Myth or reality?], [Myth],
  [50–60], [L31 in three lines · Read before the next lecture], [Recap, doubts, closing question, reading],
)

== Board work

At minute 4, write the hook's question, *how could the data suggest the groups?*, and
collect two or three answers. Return to it at minute 32: K-means is one answer.

At minute 20, draw two axes (visits a month, bill in ₹100s), plot the six members, and
move the two centroids round by round with the class as the worked example goes.

== Talking points

=== 0–8 · Warm-up and hook
The warm-up recalls L28 and L30, where every example came with a class, and L22 and
L12, where distance and scaling were introduced. Today the class is gone. The hook asks
how marketing's segments could come from the data alone; leave the question open.

=== 8–17 · Clustering and distance
§12.1: clustering finds groups of observations that are alike within and different
between. Vercellis lists its uses: market niches for promotions, a first step before
separate classification models in retention analysis, and spotting outliers. He asks
that a method be flexible (also categorical attributes), robust (stable under small
changes and the order of the rows) and efficient. §12.1.1 gives the four families on
the slide, and notes that most methods are heuristics: trying every split of $m$
observations into K clusters grows exponentially.

§12.1.2: distances measure dissimilarity. On the chart, P1 to P4 is about 8.2 in a
straight line and 10 along the streets. Minkowski's general form has Euclidean and
Manhattan as two cases. For categorical attributes, the share of attributes that match.

=== 17–20 · Who decides the clusters?
Concept check: answer *B*. This is L22's lesson, now with clustering as the reason.

=== 20–32 · K-means
§12.2.1, Procedure 12.1: choose K observations as starting centroids, assign each
observation to the nearest centroid, stop if no one changed cluster, otherwise move each
centroid to the mean of its members and repeat. Work the example on the board. In round
1, P3 is 2 from P1 but only 1.4 from P2, so it goes with P2. Step 5 is his equation
12.19: for a given grouping, the means are the centres with the smallest sum of squared
distances. That is why K-means uses means.

His cautions: the start strongly affects the result, so run several random starts and
keep the best; outliers inflate the squared error, so remove them first (L21).

Concept check: answer *A*.

=== 32–37 · K-medoids
§12.2.2: "partitioning around medoids" uses the most central member as each cluster's
centre, to lessen the pull of extreme values. On the chart, one member visits 14 times
a month: the mean moves to 5.2, the medoid stays at 3. Vercellis's exchange procedure
(swap a medoid with a non-medoid when it lowers the total distance) needs many
iterations, so K-medoids does not suit large datasets. Don't teach the four exchange
cases; the idea is enough.

=== 37–48 · Activity
Pairs, eight minutes, then three minutes of debrief: ask one pair for round 1 and
another for the centroids. Leave the material slide up while pairs work (and send the
message if you use a class WhatsApp group).

=== 48–60 · Myth, recap and reading
The myth leads into L32: how to judge clusters. Then the three lines, the closing
question and the reading slide.

== Answers

=== Activity: K-means by hand

#table(
  columns: (8mm, 1fr),
  table.header[][Answer],
  [1], [Round 1: M1, M2, M3 and M7 are nearer centroid 1 (1, 5); M4, M5, M6 and M8 are nearer centroid 2 (9, 1). For example, M7 (4, 5) is 3 from centroid 1 and about 6.4 from centroid 2.],
  [2], [Centroid 1 moves to (2.5, 5); centroid 2 to (8.5, 1.5).],
  [3], [Round 2: nobody changes cluster, so stop.],
  [4], [Cluster 1: few visits, big bills, *occasional big spenders*: a festival or weekend offer. Cluster 2: many visits, small bills, *regulars*: a weekday or loyalty offer. Accept any sensible names and offers.],
)

=== Concept checks
- *Who decides the clusters?* B: yearly spend.
- *When does K-means stop?* A: it stops; the centroids won't move again.

=== Closing question
"Which attributes would you cluster members on, and what would marketing do with each
segment?" Answered as a 2-mark question:

#aside(title: [Good answers])[
  Visits a month, average bill, share of visits on weekdays, favourite café, months as a
  member, all standardized first. Segments such as regulars (a weekday loyalty offer),
  occasional big spenders (a festival offer) and members going quiet (L30's win-back
  voucher).
]

- 1 mark: two or more sensible attributes, with standardizing mentioned.
- 1 mark: one segment and an action for it.

== Misconceptions to watch for

#table(
  columns: (1fr, 1fr),
  table.header[What students say][How to answer],
  ["Clustering is classification."], [There is no target to learn from; the groups are not known in advance (the first slide).],
  ["K-means finds the number of clusters."], [K is chosen before it starts ("When does K-means stop?", option B).],
  ["The result is always the same."], [It depends on the starting centroids: run several starts (the K-means slide).],
  ["A centroid is one of the members."], [It is a mean, perhaps no real member; a medoid is a member (K-medoids).],
  ["Units don't matter."], [Unscaled rupees decide every cluster (the scaling check).],
)

== If time runs short or long

*Short:* take the K-medoids slide in one minute: the chart and the "Outliers" row
(4 minutes saved). Keep the worked example and the activity.

*Long:* categorical attributes. Ask what the "mean" of favourite café could be. It has
none; Vercellis's K-modes method uses each attribute's most common value instead
(§12.2.1). Then ask the class to rerun the worked example starting at P4 and P5. Round 1 puts
P1–P4 together, with centroids (4.75, 2.75) and (11.5, 1.5); in round 2 P4 switches;
round 3 settles on the same two clusters as before. Here the start changed the path,
not the answer; on messier data it changes the answer too.

== Reading for students

The same list is on the lecture's last slide.

- *Vercellis (2009)*, §12.1–12.2, pp. 293–307: clustering methods, affinity measures,
  K-means and K-medoids
