#import "style.typ": *

= L26 · Bivariate analysis

#at-a-glance(
  ([Syllabus], [4.3: bivariate analysis, graphical analysis, correlation measures, contingency tables]),
  ([Outcome], [CO4]),
  ([Sources], [Vercellis (2009) §7.2 "Bivariate analysis": §7.2.1 graphical analysis (scatter and loess plots, level curves, quantile–quantile plots, box plots by group, time series), §7.2.2 measures of correlation, §7.2.3 contingency tables (pp. 136–147)]),
  ([Students will], [choose a chart for a pair of attributes; compute and read covariance and correlation; build a contingency table and check two categories for independence]),
  ([Before class], [The activity's material is on the slide after its red slide. Optionally, keep the "Pairs at Kettle & Kulhad" message ready to send to a class WhatsApp group (WhatsApp messages, end of this manual). Students will want calculators. Nothing to print]),
  ([Not from the books], [All figures: the app-share box plots, the five hot days, the tier and city tables, the consent table and the three correlations. The slide's covariance divides by m − 1, the usual sample formula; Vercellis's equation 7.38 prints m − 2, which looks like a misprint. The four small scatter plots are drawn from formulas, not data. The chi-square remark links back to L15]),
)

== The plan

#table(
  columns: (17mm, 1fr, 30mm),
  table.header[Minutes][Slides][Device],
  [0–4], [What do you remember from L24 and L25?], [Warm-up],
  [4–8], [Does the app keep members? · By the end of this lecture], [Case hook, predict, objectives],
  [8–17], [Four kinds of pair · App share, left against stayed], [Teaching, chart],
  [17–32], [Covariance and correlation · r for five hot days · What does r = 0.02 say?], [Teaching, worked example, concept check],
  [32–43], [Contingency tables · Does tier go with leaving? · Independent or not?], [Teaching, worked example, concept check],
  [43–53], [Pairs at Kettle & Kulhad, then its material slide], [Activity (pairs)],
  [53–54], [Myth or reality?], [Myth],
  [54–60], [L26 in three lines · Read before the next lecture], [Recap, doubts, closing question, reading],
)

== Board work

At minute 8, draw a 2 × 2 grid labelled *number* and *category* on both sides, and write
the chart for each kind of pair in its cell: scatter, box plots by group (twice), and
contingency table. Keep it up for the activity.

At minute 23, set up the worked example's table on the board and fill in the products
with the class before revealing them.

== Talking points

=== 0–8 · Warm-up and hook
Three questions on L25 and one on L24. The hook: a single comparison of medians. Students
usually propose two bars; push them to show the whole distribution of each group, which
is what the box plots do.

=== 8–17 · Charts for pairs
Vercellis §7.2.1: the chart depends on the kinds of attribute. He also describes loess
trend lines (local regression through a scatter plot), level curves (contour lines) and
quantile–quantile plots for comparing two distributions; name them, don't teach them.
Box plots by group are his tool when one attribute is a category, often the target: if
the boxes differ, the number is potentially explanatory. Stress the limit: the app may
not *cause* members to stay (L13's fair test).

=== 17–32 · Covariance, correlation and the worked example
§7.2.2: covariance is positive for concordant attributes and negative for discordant
ones, but its size depends on units; the correlation coefficient divides it away and
lies between −1 and +1. Vercellis's warning: r near 0 means no *linear* relation, and a
strong curve can still be there. He makes the same point with the Anscombe data sets:
four sets with the same r (0.82) that look nothing alike. Moral: plot first.

Worked example: build the table of deviations with the class; the arithmetic is light.
Then the check: answer *B*.

=== 32–43 · Contingency tables
§7.2.3: counts of each pair of values, marginal totals, and independence when every row
splits like the column totals. Link to L11's $P(A inter B) = P(A) P(B)$, which is the same
idea in probabilities. City and leaving are independent here; tier and leaving are not.

Concept check: answer *A*.

=== 43–60 · Activity, myth, recap and reading
Pairs, eight minutes, then two minutes of debrief, taking question 3 last. Leave the
material slide up while pairs work (and send the message if you use a class WhatsApp
group). Then the myth, the three lines, the closing question and the reading slide.

== Answers

=== Activity: Pairs at Kettle & Kulhad

#table(
  columns: (8mm, 1fr),
  table.header[][Answer],
  [1], [(a) scatter; (b) box plots by city; (c) contingency table; (d) time series; (e) box plots side by side (or a quantile–quantile plot); (f) scatter.],
  [2], [Consent yes: 12,000 ÷ 1,20,000 = 10% left. Consent no: 19,500 ÷ 90,000 ≈ 22% left. Overall 15%. The rows split differently, so consent and leaving are *not independent*.],
  [3], [It doesn't show that. Members who give consent may already be more engaged; the table shows association, not cause. Finding out would need L13's fair test: ask a random half and compare.],
  [4], [−0.70: a strong negative straight-line relation; members who visit more have had fewer days since their last visit. −0.45: moderate negative; heavier app users tend to have smaller average bills. 0.05: no straight-line relation between age and bill; plot it before ruling out a curve.],
)

=== Concept checks
- *What does r = 0.02 say?* B: no straight-line relation; plot it.
- *Independent or not?* A: independent in this data.

=== Closing question
"Name a pair of Kettle & Kulhad attributes you'd check with a contingency table, and
what independence would mean." Answered as a 2-mark question:

#aside(title: [Good answers])[
  Payment method and city: independence would mean each city pays by UPI, card and cash
  in the same proportions. Favourite drink and café: every café's mix would match the
  chain's. Tier and consent to offers: Gold and Silver members would consent at the same
  rate.
]

- 1 mark: two categorical attributes.
- 1 mark: independence stated as "same proportions in every row".

== Misconceptions to watch for

#table(
  columns: (1fr, 1fr),
  table.header[What students say][How to answer],
  ["r = 0 means unrelated."], [Only no straight-line relation (the myth and the first check).],
  ["A big covariance means a strong relation."], [Its size depends on units; use r.],
  ["Correlated, so one causes the other."], [Association only; causes need a fair test (L13).],
  ["Independent means equal counts in each cell."], [Equal *proportions* in each row, not equal counts.],
  ["Overlapping boxes mean no difference."], [Look at how much they overlap; the medians and quartiles tell the story.],
)

== If time runs short or long

*Short:* skip the worked r example and give r = 0.95 directly (6 minutes); keep the
contingency worked example and the activity.

*Long:* sketch Anscombe's idea on the board: four small scatter plots, all with r near
0.8, one a straight line, one a curve, one a line with an outlier, one a vertical stack
with one far point. Ask which one r describes well.

== Reading for students

The same list is on the lecture's last slide.

- *Vercellis (2009)*, §7.2, pp. 136–147: bivariate analysis: charts for pairs,
  covariance and correlation, contingency tables
