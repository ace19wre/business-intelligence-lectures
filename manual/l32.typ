#import "style.typ": *

= L32 · Hierarchical clustering and evaluating clusters

#at-a-glance(
  ([Syllabus], [5.2: hierarchical methods, evaluation of clustering models]),
  ([Outcome], [CO5]),
  ([Sources], [Vercellis (2009) §12.3 "Hierarchical methods": §12.3.1 agglomerative hierarchical methods, §12.3.2 divisive hierarchical methods; §12.4 "Evaluation of clustering models" (pp. 307–315)]),
  ([Students will], [build a hierarchy of clusters by merging (agglomerative) or splitting (divisive), choosing a linkage; read a dendrogram and cut it into clusters; judge clusters by cohesion, separation and the silhouette]),
  ([Before class], [The activity's material is on the slide after its red slide. Optionally, keep the "Build the dendrogram" message ready to send to a class WhatsApp group (WhatsApp messages, end of this manual). Students will want calculators and space to draw. Nothing to print]),
  ([Not from the books], [All café and member figures: the five cafés' distances, the dendrogram, their silhouettes (0.57 for two clusters, 0.38 for three), the join heights in the first check, M-61402, and the activity's distances. Vercellis's own examples are dendrograms and silhouette diagrams of the 32-car `mtcars` dataset (his Figures 12.3–12.8). As in his Figure 12.7, a cluster of one member counts as a silhouette of 0, which gives the 0.38]),
)

== The plan

#table(
  columns: (17mm, 1fr, 30mm),
  table.header[Minutes][Slides][Device],
  [0–4], [What do you remember from L22 to L31?], [Warm-up],
  [4–8], [How many groups? · By the end of this lecture], [Case hook, predict, objectives],
  [8–16], [Merge or split · How close are two clusters?], [Teaching, chart],
  [16–27], [Five cafés, single linkage · The dendrogram · How many clusters?], [Worked example, chart, concept check],
  [27–38], [Judging clusters · Silhouettes for the five cafés · A negative silhouette], [Teaching, worked example, concept check],
  [38–49], [Build the dendrogram, then its material slide], [Activity (pairs)],
  [49–51], [Myth or reality?], [Myth],
  [51–60], [L32 in three lines · Read before the next lecture], [Recap, doubts, closing question, reading],
)

== Board work

At minute 16, copy the five cafés' distance table, and cross out rows and columns as
clusters merge. Draw the dendrogram beside it, one join at a time, at the height of each
merge. Return to the hook: the finished tree shows every number of groups.

At minute 27, write $s = (b - a) \/ max(a, b)$ and keep it up for the activity.

== Talking points

=== 0–8 · Warm-up and hook
The warm-up recalls L31's K-means and medoids. The hook names K-means's weak point: the
menu team doesn't know K. Leave the "one chart" question open until the dendrogram.

=== 8–16 · Merge or split, and linkage
§12.3: hierarchical methods need no K in advance; they take the matrix of distances
between all pairs. Agglomerative methods (§12.3.1) start with every observation alone
and merge the two closest clusters until one is left. Divisive methods (§12.3.2) start
with one cluster and split; because there are $2^m - 2$ ways to split $m$ observations
in two, they split around the two farthest observations instead of trying them all.

Vercellis gives five distances between clusters: minimum (single linkage), maximum
(complete linkage), mean, distance between centroids, and Ward. Ward tends to give many
small clusters. His comparison on `mtcars`: the linkage and the metric change the tree
more than agglomerative versus divisive.

=== 16–27 · Worked example, dendrogram and check
Merge on the board: A–B at 2, D–E at 3; then C is 4 from D–E (its nearer member, D)
and 5 from A–B, so it joins D–E at 4; last, everything at 5. §12.3.1: the dendrogram
plots each merge at its distance; the user decides where to cut. Cutting at 4.5 gives
{A, B} and {C, D, E}; at 3.5, three clusters. A long gap before the next join is a
natural cut. Vercellis's own example: cut the `mtcars` tree at 125 for four clusters, at
70 for nine.

Concept check: answer *B*.

=== 27–38 · Judging clusters
§12.4: with no target there is no accuracy. First check that other methods find
similar clusters. Then compute indicators. Cohesion adds up the distances within each
cluster (smaller is better); separation adds up the distances between clusters (larger
is better). The silhouette (Procedure 12.3) combines both for one observation: $a$ is
its mean distance to the rest of its cluster, $b$ the smallest mean distance to another
cluster. It runs from −1 to 1; the average over all observations rates a clustering.

Worked example: C is 0.18, A 0.76; the five average 0.57. Cutting at 3.5 leaves C on
its own (a silhouette of 0) and the average falls to 0.38. Point at the chart: C is the
red bar.

Concept check: answer *B*.

=== 38–49 · Activity
Pairs, eight minutes, then three minutes of debrief, drawing one pair's dendrogram on
the board. Leave the material slide up while pairs work (and send the message if you
use a class WhatsApp group).

=== 49–60 · Myth, recap and reading
The myth: the silhouette suggests, marketing decides. Then the three lines, the closing
question and the reading slide.

== Answers

=== Activity: Build the dendrogram

#table(
  columns: (8mm, 1fr),
  table.header[][Answer],
  [1], [C–D at 2; A–B at 3; E joins C–D at 4 (E–C 4 is its closest pair); A–B joins C–D–E at 5 (B–E 5).],
  [2], [Joins drawn at heights 2, 3, 4 and 5, with A and B side by side, and C, D, E together.],
  [3], [Cut between 4 and 5: {A, B} and {C, D, E}.],
  [4], [*D:* $a$ = (2 + 5) ÷ 2 = 3.5, $b$ = (8 + 9) ÷ 2 = 8.5, $s$ = 5 ÷ 8.5 ≈ *0.59*. *E:* $a$ = (4 + 5) ÷ 2 = 4.5, $b$ = (6 + 5) ÷ 2 = 5.5, $s$ = 1 ÷ 5.5 ≈ *0.18*. D is better placed; E is near the border.],
)

=== Concept checks
- *How many clusters?* B: between 2.5 and 9, two clusters.
- *A negative silhouette* B: it is closer on average to another cluster than to its own.

=== Closing question
"When would you choose hierarchical clustering over K-means?" Answered as a 2-mark
question:

#aside(title: [Good answers])[
  When the number of clusters isn't known: the dendrogram shows every choice, as for the
  40 cafés. When the data is small enough to compute every pair's distance, and when
  the nested groups themselves are useful. K-means suits large data, like 2.1 lakh
  members, with K known.
]

- 1 mark: K unknown, the dendrogram shows every number of clusters.
- 1 mark: size: hierarchical needs every pair's distance, so it suits smaller data.

== Misconceptions to watch for

#table(
  columns: (1fr, 1fr),
  table.header[What students say][How to answer],
  ["The dendrogram tells you the number of clusters."], [It shows every number; you choose where to cut (the dendrogram slide).],
  ["Any linkage gives the same tree."], [Linkage changes the tree a lot (Vercellis's `mtcars` figures; the long extension).],
  ["A high silhouette means the clusters are useful."], [It measures geometry; the business decides use (the myth).],
  ["Cohesion should be large."], [Cohesion adds distances within clusters: smaller is better.],
  ["A negative silhouette is a data error."], [The member is just closer to another cluster (the second check).],
)

== If time runs short or long

*Short:* take "How close are two clusters?" in one minute, naming only single and
complete linkage (4 minutes saved). Keep the worked examples and the activity.

*Long:* complete linkage on the same five cafés. A–B at 2 and D–E at 3 as before; then
C is 5 from D–E (its farther member, E) and 6 from A–B, so it joins D–E at 5; last,
everything joins at 10 (A–D). Same groups, different heights: the gap before the last
join is now much longer.

== Reading for students

The same list is on the lecture's last slide.

- *Vercellis (2009)*, §12.3–12.4, pp. 307–315: hierarchical methods, dendrograms,
  evaluating clustering models
