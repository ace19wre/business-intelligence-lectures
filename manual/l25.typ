#import "style.typ": *

= L25 · Univariate analysis and outliers

#at-a-glance(
  ([Syllabus], [4.3: data exploration: univariate analysis, graphical analysis, identification of outliers]),
  ([Outcome], [CO4]),
  ([Sources], [Vercellis (2009) §7.1 "Univariate analysis": charts for categorical and numerical attributes, central tendency, dispersion (with Chebyshev's theorem), relative location, identifying outliers, heterogeneity (Gini, entropy), the empirical density (skewness, kurtosis) and summary statistics (pp. 113–136)]),
  ([Students will], [chart one attribute; summarize it by centre, spread and shape; identify outliers with z-scores and box plots; measure the heterogeneity of a categorical attribute]),
  ([Before class], [The activity's material is on the slide after its red slide. Optionally, keep the "Summarize the waits" message ready to send to a class WhatsApp group (WhatsApp messages, end of this manual). Students will want calculators. Nothing to print]),
  ([Not from the books], [All figures: the average-bill histogram, measures, box plot and summary table; the city and payment shares; the delivery and waiting times. The Gini index and entropy values were computed from the shares shown. Vercellis's worked examples use a telephone data set ("numout")]),
)

== The plan

#table(
  columns: (17mm, 1fr, 30mm),
  table.header[Minutes][Slides][Device],
  [0–4], [What do you remember from L22 to L24?], [Warm-up],
  [4–7], [What is a typical bill? · By the end of this lecture], [Case hook, predict, objectives],
  [7–24], [Charts for one attribute · The centre: mean, median, mode · Spread · How many within 2 sd?], [Teaching, chart, concept check],
  [24–37], [Quartiles, box plots and outliers · The shape of a distribution · Reading the summary], [Teaching, chart, worked example],
  [37–43], [How varied is a category? · Mean or median?], [Teaching, concept check],
  [43–53], [Summarize the waits, then its material slide], [Activity (pairs)],
  [53–54], [Myth or reality?], [Myth],
  [54–60], [L25 in three lines · Read before the next lecture], [Recap, doubts, closing question, reading],
)

== Board work

At minute 4, write the hook's three numbers: *mean ₹180 · median ₹160 · max ₹1,450*, and
tally which one the class would give marketing. Return to it at minute 37. If a student
remembers L21's ₹4,800 bill (M-10024): that was a keying error for ₹480, corrected in
L21's cleaning, so the cleaned table's maximum is ₹1,450.

At minute 24, draw a box plot by hand on a number line from ₹0 to ₹600, marking the
quartiles, the median and both edges. Keep it up for the activity.

== Talking points

=== 0–7 · Warm-up and hook
Three questions on L22–L24's methods and one on the z-score, which returns today as an
outlier rule. Most students pick the mean, "because it's the average"; tally and move on.

=== 7–24 · Charts, centre and spread
Vercellis §7.1.1–7.1.4. Bar charts for categories, histograms for numbers (his rule of
thumb: 5 to 20 classes, more than 5 values each). The centre: the mean is pulled by
extreme values, the median and mode aren't, and the midrange is hopeless with outliers.
Spread: the range hides where values lie; the variance and standard deviation measure
distance from the mean; the coefficient of variation compares spreads across units.

The boxed rule is worth slowing down for: the 68–95–100% rule needs a roughly normal
shape; Chebyshev's guarantee (at least $1 - 1 \/ gamma^2$ within $gamma$ standard
deviations) holds for any shape.

Concept check: answer *C*.

=== 24–37 · Quartiles, box plots, shape and the worked example
§7.1.5–7.1.6: quartiles and the interquartile range; Vercellis's box-plot edges at 1.5
and 3 interquartile ranges beyond the quartiles; and the z-index rule (|z| > 3 is
suspicious). His point: the box plot doesn't depend on the extreme values, the z-index
does. §7.1.8: symmetry, skew (mean against median, the skewness index) and kurtosis
(peaked or flat against the normal curve).

Worked example: return to the board tally. The summary says skewed right, peaked, with
outliers above ₹430, so marketing gets the median, ₹160, and the quartiles.

=== 37–43 · Heterogeneity and the check
§7.1.7: for categorical attributes, the Gini index and entropy measure how evenly values
are shared. Vercellis notes that an attribute taking the same value almost everywhere
carries little information; payment method is that attribute here. (This "Gini index"
is not the Gini coefficient of income inequality, though the names match.)

Concept check: answer *A*.

=== 43–60 · Activity, myth, recap and reading
Pairs, eight minutes, then two minutes of debrief, with the box plot on the board. Leave
the material slide up while pairs work (and send the message if you use a class WhatsApp
group). Then the myth, the three lines, the closing question and the reading slide.

== Answers

=== Activity: Summarize the waits

#table(
  columns: (8mm, 1fr),
  table.header[][Answer],
  [1], [Mean 112 ÷ 15 ≈ 7.5 minutes; median 6; modes 5 and 6 (three each: two modes); range 25 − 3 = 22.],
  [2], [Lower quartile 5, upper quartile 8, IQR 3.],
  [3], [Inner edges 0.5 and 12.5; outer edges −4 and 17. 12 is regular (just inside the inner edge); 25 is an outlier (beyond the outer edge).],
  [4], [(25 − 7.5) ÷ 5.3 ≈ 3.3: above 3, so suspicious by the z rule too.],
  [5], [Mean above median: skewed right. Report the median, 6 minutes, with the quartiles (5 to 8). Without the 25, the mean falls to about 6.2: one wait moved it by more than a minute.],
)

The 25-minute wait is worth one question: what happened? An outlier is a prompt to
investigate (L21), as in L15's control chart.

=== Concept checks
- *How many within 2 sd?* C: at least 75%.
- *Mean or median?* A: skewed right.

=== Closing question
"Name a Kettle & Kulhad attribute where you would report the median rather than the
mean, and why." Answered as a 2-mark question:

#aside(title: [Good answers])[
  Average bill or a member's yearly spend (a few office accounts and big spenders);
  delivery or waiting times (a few very long ones); days since the last visit (a long
  tail of lapsed members).
]

- 1 mark: an attribute with a plausibly long tail.
- 1 mark: the reason: a few extreme values pull the mean, not the median.

== Misconceptions to watch for

#table(
  columns: (1fr, 1fr),
  table.header[What students say][How to answer],
  ["The mean is the typical value."], [Not when values are skewed (the myth).],
  ["The range measures spread."], [It shows only the extremes; use the standard deviation or IQR.],
  ["95% within 2 sd, always."], [Only for roughly normal values; Chebyshev guarantees 75% (the first check).],
  ["Box-plot outliers must be deleted."], [They must be explained; then correct, remove or keep (L21).],
  ["The Gini index measures inequality of income."], [Here it measures how evenly a category's values are shared.],
)

== If time runs short or long

*Short:* name kurtosis in one sentence and skip "How varied is a category?" (4 minutes);
keep the box plot, the worked example and the activity.

*Long:* ask pairs to work out the relative entropy for the payment method (UPI 90%, card
6%, cash 4%): about 0.57 bits out of a possible 1.58, or 0.36.

== Reading for students

The same list is on the lecture's last slide.

- *Vercellis (2009)*, §7.1, pp. 113–136: univariate analysis: charts, centre, spread,
  quartiles, outliers, heterogeneity, shape, summary statistics
