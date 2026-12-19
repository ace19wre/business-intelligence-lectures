#import "style.typ": *

= L24 · Principal components and discretization

#at-a-glance(
  ([Syllabus], [4.2: principal component analysis, data discretization]),
  ([Outcome], [CO4]),
  ([Sources], [Vercellis (2009) §6.3.3 "Principal component analysis" (pp. 104–109) and §6.3.4 "Data discretization" (pp. 109–111)]),
  ([Students will], [explain principal components and choose how many to keep; read a component's weights; discretize attributes by subjective, equal-size, equal-width and hierarchical methods]),
  ([Before class], [The activity's material is on the slide after its red slide. Optionally, keep the "Band the bills" message ready to send to a class WhatsApp group (WhatsApp messages, end of this manual). Students will want calculators. Nothing to print]),
  ([Not from the books], [The six-attribute correlation matrix is invented, but the components, shares and weights on the slides were computed from it by a real eigen-decomposition, so they are consistent. The scatter points and all bills are invented. Vercellis's own worked example uses the mtcars data set (two components explain 84% of its variance)]),
)

== The plan

#table(
  columns: (17mm, 1fr, 30mm),
  table.header[Minutes][Slides][Device],
  [0–4], [What do you remember from L22 and L23?], [Warm-up],
  [4–8], [Columns that say the same thing · By the end of this lecture], [Case hook, predict, objectives],
  [8–23], [Principal component analysis · How many components? · How many for 80%?], [Teaching, charts, concept check],
  [23–30], [What do the components mean?], [Worked example],
  [30–43], [Discretization · Banding nine average bills · Which discretization?], [Teaching, worked example, concept check],
  [43–53], [Band the bills, then its material slide], [Activity (pairs)],
  [53–54], [Myth or reality?], [Myth],
  [54–60], [L24 in three lines · Read before the next lecture], [Recap, doubts, closing question, reading],
)

== Board work

At minute 4, add to L23's rectangle (if it is still drawn): a third cut for *fewer
columns by projection* and a fourth for *fewer values*. Today fills both.

At minute 23, write *PC1 = activity* and *PC2 = counter spend against app* with the two
or three biggest weights under each.

== Talking points

=== 0–8 · Warm-up and hook
Three questions on L23 and one on L22. The hook has two problems: columns that repeat
each other (correlation 0.85) and rules nobody can use. The first is today's first half,
the second today's second half.

=== 8–30 · Principal components
Vercellis §6.3.3: PCA replaces correlated numerical attributes with fewer new ones,
each a weighted combination of all of them. The first component points where the data
varies most; each next one explains as much of the rest as it can while staying
uncorrelated with those before. Together they keep all the variance; the first few keep
most of it. Standardize first, so no attribute dominates by its units (L22). The
mathematics (eigenvectors of the covariance or correlation matrix) is in the book;
students need the idea and the reading.

How many: keep the smallest number whose cumulative share passes a threshold you choose
(Vercellis's rule), helped by the bar chart, which he calls a scree plot.

Concept check: answer *B*.

Worked example: interpret components by their largest weights. PC1 is a member's
activity; PC2 contrasts big counter bills with app ordering. Stress the cost: a model on
PC1 and PC2 is compact, but "PC1 went down" is harder to act on than "visits went down".

=== 30–43 · Discretization
Vercellis §6.3.4: fewer distinct values, either numbers into classes or many categories
into fewer. His argument is readability: a rule about "medium spenders in a region" is
more usable than one about an exact range in a single province, and often generalizes
better. Methods: subjective, equal size, equal width (weak when values are far from
uniform), hierarchical. Values can then be replaced by the class mean or the nearest
boundary, which smooths noise (back to L21).

Worked example: one office bill stretches the range, so equal width crowds seven bills
into one class; equal size and subjective bands both work.

Concept check: answer *C*.

=== 43–60 · Activity, myth, recap and reading
Pairs, eight minutes, then two minutes of debrief. Leave the material slide up while
pairs work (and send the message if you use a class WhatsApp group). Then the myth, the
three lines, the closing question and the reading slide.

== Answers

=== Activity: Band the bills

#table(
  columns: (8mm, 1fr),
  table.header[][Answer],
  [1], [Equal size: 45, 70, 85, 95 · 120, 140, 165, 180 · 210, 250, 390, 1,150.],
  [2], [Width (1,150 − 45) ÷ 3 ≈ 368: from 45 to 413, eleven bills; from 413 to 782, none; from 782 to 1,150, one. One large bill stretches the range, so equal width fails on skewed values.],
  [3], [(120 + 140 + 165 + 180) ÷ 4 = ₹151.25: all four become about ₹151.],
  [4], [For example "chai only" (under ₹100: 45, 70, 85, 95), "chai and a snack" (₹100–₹300: 120 to 250), "group or office" (over ₹300: 390, 1,150). Accept any sensible, named bands.],
  [5], [Four components (87%). The table had six attributes: one component per attribute, six shares.],
)

=== Concept checks
- *How many for 80%?* B: three.
- *Which discretization?* C: hierarchical.

=== Closing question
"Would you give marketing a model built on principal components or on discretized
attributes? Why?" Answered as a 2-mark question:

#aside(title: [Good answers])[
  Discretized attributes: marketing needs rules it can read and act on, such as
  "medium spenders in Pune who visit less leave more often". Principal components suit
  a model whose accuracy matters more than its explanation, such as a score used
  inside another system.
]

- 1 mark: a choice.
- 1 mark: a reason tied to who uses the model and whether it must be explained.

== Misconceptions to watch for

#table(
  columns: (1fr, 1fr),
  table.header[What students say][How to answer],
  ["PCA picks the best attributes."], [It builds new ones from all of them; picking is feature selection (the myth).],
  ["Components can be correlated."], [Each is uncorrelated with the ones before it.],
  ["No need to scale before PCA."], [Unscaled, the attribute with the biggest units dominates (L22).],
  ["Equal width is the obvious choice."], [Not for skewed values (the worked example).],
  ["Keep every component, to be safe."], [Then nothing is reduced; choose a threshold.],
)

== If time runs short or long

*Short:* skip the scree chart and give the cumulative shares in words (3 minutes); keep
the worked examples and the activity.

*Long:* ask pairs to regularize the equal-size middle class by nearest boundary instead
of mean (120, 120, 180, 180) and compare the two.

== Reading for students

The same list is on the lecture's last slide.

- *Vercellis (2009)*, §6.3.3–6.3.4, pp. 104–111: principal component analysis; data
  discretization
