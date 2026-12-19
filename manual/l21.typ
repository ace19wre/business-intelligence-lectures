#import "style.typ": *

= Module 4 at a glance

*Data Preparation.* Seven hours, all mapped to *CO4*: preprocessing, transformation
and analysis of business data. The module follows Vercellis (2009) chapters 6 and 7,
whose headings match the syllabus's items almost one for one.

#table(
  columns: (12mm, 1fr, 18mm, 40mm),
  table.header[][Lecture][Syllabus][Vercellis],
  [L21], [Incomplete and noisy data], [4.1], [§6.1],
  [L22], [Standardization and feature extraction], [4.1], [§6.2],
  [L23], [Sampling and feature selection], [4.2], [§6.3.1–6.3.2],
  [L24], [Principal components and discretization], [4.2], [§6.3.3–6.3.4],
  [L25], [Univariate analysis and outliers], [4.3], [§7.1],
  [L26], [Bivariate analysis], [4.3], [§7.2],
  [L27], [Multivariate analysis; Module 4 recap], [4.3], [§7.3],
)

The running thread is Kettle & Kulhad's *member table*: one row per loyalty member,
with age, city, visits a month, average bill, app use, consent to offers, and whether
the member left. The analytics team cleans, transforms, reduces and explores it so
that Module 5 can predict who will leave. Activities use small extracts on paper and a
calculator.

= L21 · Incomplete and noisy data

#at-a-glance(
  ([Syllabus], [4.1: data validation: incomplete data, noisy data]),
  ([Outcome], [CO4]),
  ([Sources], [Vercellis (2009) §6.1 "Data validation", §6.1.1 "Incomplete data" and §6.1.2 "Data affected by noise" (pp. 95–99)]),
  ([Students will], [name the three ways input data goes wrong; choose a treatment for missing values; find outliers by dispersion or by distance, and decide whether to correct, remove or keep them]),
  ([Before class], [The activity's material is on the slide after its red slide. Optionally, keep the "Clean the member sample" message ready to send to a class WhatsApp group (WhatsApp messages, end of this manual). Students may want calculators. Nothing to print]),
  ([Not from the books], [All member-table figures: the 18% with no age, the churn rates by age group, the ₹180 ± ₹60 average bill, the clusters and the ten-row sample. Vercellis writes the dispersion interval with the normal quantile for a chosen confidence; the slide uses 1.96 for 95%. Choosing the median for a skewed attribute follows Vercellis's warning about the mean and his measures of central tendency in §7.1.3]),
)

== The plan

#table(
  columns: (17mm, 1fr, 30mm),
  table.header[Minutes][Slides][Device],
  [0–4], [What do you remember from L11 to L20?], [Warm-up],
  [4–8], [The member table · By the end of this lecture], [Case hook, predict, objectives],
  [8–17], [Three ways data goes wrong · Which problem?], [Teaching, concept check],
  [17–31], [Four treatments for missing values · The members with no age · What fills the gap?], [Teaching, worked example, concept check],
  [31–42], [Finding outliers], [Teaching, chart],
  [42–53], [Clean the member sample, then its material slide], [Activity (pairs)],
  [53–54], [Myth or reality?], [Myth],
  [54–60], [L21 in three lines · Read before the next lecture], [Recap, doubts, closing question, reading],
)

== Board work

At minute 4, write the hook's options for the members with no age: *drop · fill in ·
leave blank · something else* and tally the class. Return to it at minute 31.

At minute 8, write the three problems (*incomplete · noisy · inconsistent*) as
column headings; the activity debrief fills them in.

== Talking points

=== 0–8 · Warm-up and hook
The warm-up reaches across Modules 2 and 3: L13's data quality, L11's normal
distribution, L17's filters, L20's CSV. Then the member table. Most students vote
"drop them"; leave the tally up.

=== 8–17 · What goes wrong
Vercellis §6.1: incompleteness (not recorded, not available at the time, faulty
devices, deleted earlier, lost on the way to the mart), noise (errors and outliers,
devices, mixed units) and inconsistency (codes changed and old records not converted).
Link to L13: the same problems, now from the analyst's side.

Concept check: answer *C*.

=== 17–31 · Missing values
Vercellis §6.1.1: four treatments. Two points to stress: always drop a record whose
*target* is missing, because a supervised model can't learn from it; and substituting the
mean misleads when the values are skewed.

Worked example: the board tally. Dropping loses the group that leaves most; the mean
age erases it; identifying "unknown" keeps it. The point is to look at who is missing
before choosing.

Concept check: answer *B*.

=== 31–42 · Outliers
Vercellis §6.1.2: by dispersion (outside mean ± z standard deviations, if roughly
normal) and by distance (points in no cluster, which considers several attributes at
once). Then correct, remove, or keep. His advice, especially in marketing, is to ask
the experts first: an outlier is not necessarily an error. On the chart, the two red
points high up may be offices buying in bulk; the one at 29 visits a month may be a
staff member's account.

=== 42–60 · Activity, myth, recap and reading
Pairs, eight minutes, then three minutes of debrief, filling in the board's three
columns. Leave the material slide up while pairs work (and send the message if you use a
class WhatsApp group). Then the myth, the three lines, the closing question and the
reading slide.

== Answers

=== Activity: Clean the member sample

#table(
  columns: (20mm, 1fr, 22mm, 1fr),
  table.header[Row][Problem][Kind][Treatment],
  [M-10022], [No age], [Incomplete], [Identify: age "unknown"],
  [M-10023], [Bombay], [Inconsistent], [Correct to Mumbai],
  [M-10024], [Average bill ₹4,800], [Noisy (outlier)], [Inspect: an office account? Keep and flag if real],
  [M-10025], [Left? is blank], [Incomplete (target)], [*Eliminate*],
  [M-10027], [Age 230], [Noisy], [Inspect or correct (23?); otherwise set to missing],
  [M-10028], [MUM; no average bill], [Inconsistent; incomplete], [Correct the city; substitute the median bill],
  [M-10029], [No age], [Incomplete], [Identify: age "unknown"],
  [M-10030], [−3 visits a month], [Noisy (impossible)], [Correct from the source, or set to missing],
)

*Question 3:* M-10025. A churn model learns from members whose outcome is known; a
missing target can't be filled in by guesswork. M-10021 and M-10026 are clean.

=== Concept checks
- *Which problem?* C: inconsistent data.
- *What fills the gap?* B: the median.

=== Closing question
"Name one Kettle & Kulhad attribute where 'missing' itself tells you something."
Answered as a 2-mark question:

#aside(title: [Good answers])[
  No delivery address: the member has never ordered delivery. No birthday: the
  profile was never completed, a sign of a less engaged member. No app activity date:
  the app was never installed. No consent recorded: the member joined before consent
  was asked for.
]

- 1 mark: an attribute that is plausibly missing.
- 1 mark: what the gap says about the member.

== Misconceptions to watch for

#table(
  columns: (1fr, 1fr),
  table.header[What students say][How to answer],
  ["Delete every row with a gap."], [It can delete the most interesting group (the myth and the worked example).],
  ["An outlier is an error."], [It may be real, such as an office account; ask before removing.],
  ["The mean is a safe fill."], [Not for skewed values; use the median, or identify the gap.],
  ["Fill in a missing target too."], [Drop the record; a model must not learn from a guessed outcome.],
  ["'Bombay' is noise."], [It is inconsistency: a valid value in an old coding.],
)

== If time runs short or long

*Short:* skip the second concept check and mention the median in one sentence (2
minutes). Keep the worked example and the activity.

*Long:* ask pairs to work out the dispersion bounds for visits a month if the mean is
8 and the standard deviation 5, and to explain why the lower bound is meaningless
(8 − 9.8 is below zero), which is Vercellis's point about assuming a normal shape.

== Reading for students

The same list is on the lecture's last slide.

- *Vercellis (2009)*, §6.1, pp. 95–99: data validation: incomplete data, noise,
  inconsistency
- *Vercellis (2009)*, §7.1.6, pp. 127–129 (optional): identifying outliers, ahead of L25
