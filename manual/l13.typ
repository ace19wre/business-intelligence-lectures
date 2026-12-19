#import "style.typ": *

= L13 · Models and data, and the Module 2 recap

#at-a-glance(
  ([Syllabus], [2.2: model and data: data generation, the role of time, data quality]),
  ([Outcome], [CO2]),
  ([Sources], [Grossmann & Rinderle-Ma (2015) §2.5 "Models and Data" (pp. 74–82): data generation, the role of time, data quality; §2.6 "Conclusion and Lessons Learned" (pp. 82–83)]),
  ([Students will], [explain how BI data is generated and measured; tell association from cause; describe why time is hard to model and read temporal operators; judge data by its quality dimensions; connect Module 2's lectures and answer a 10-mark question]),
  ([Before class], [The activity's material is on the slide after its red slide. Optionally, keep the "Audit the extract" message ready to send to a class WhatsApp group (WhatsApp messages, end of this manual). Nothing to print]),
  ([Not from the books], [The monsoon combo and its fair test; the measurement and time examples; the KBTA timeline; each dimension's threat at Kettle & Kulhad; the twelve-bill extract; the myth; the exam question. "A/B test" is the online name for Grossmann's randomised experiment. The outline's time-series, trend and seasonality ideas and the "uniqueness" and "validity" dimensions were dropped: Grossmann doesn't cover them here. KBTA is reduced to its four main ideas; the full list of its elements is in §2.5.2]),
)

== The plan

#table(
  columns: (17mm, 1fr, 30mm),
  table.header[Minutes][Slides][Device],
  [0–4], [What do you remember from L10 to L12?], [Warm-up],
  [4–7], [Did the monsoon combo work? · By the end of this lecture], [Case hook, predict, objectives],
  [7–20], [Where BI data comes from · Association or cause? · Which plan shows a cause? · Measuring the variables], [Teaching, concept check],
  [20–30], [Time in the order process · Why time is hard to measure · Context changes what a number means], [Teaching, diagram],
  [30–38], [Data quality: fit for use · Which dimension? · Improving and managing quality], [Teaching, concept check],
  [38–48], [Audit the extract, then its material slide], [Activity (groups of four)],
  [48–49], [Myth or reality?], [Myth],
  [49–57], [Module 2 on one page · Exam practice], [Recap, concept map, exam-style question],
  [57–60], [L13 in three lines · Read before the next lecture], [Recap, doubts, closing question, reading],
)

== Board work

At minute 4, write the three answers to the predict question (*Yes · No · Can't tell
yet*) and tally the show of hands. Return to it at minute 15.

At minute 30, write the seven quality dimensions down one side of the board. The
activity debrief writes each group's problems next to the dimension they named.

At minute 49, clear the board for the Module 2 map: write L7 to L13 as seven boxes and
ask the class for the links before showing the slide.

== Talking points

=== 0–7 · Warm-up and hook
Four questions across L10 to L12. Then the combo: most students vote *Yes*, because
₹25 is a big gap. Tally the votes and say the answer comes in ten minutes. The right
answer is *Can't tell yet*.

=== 7–20 · Data generation
§2.5.1. Most BI data is *secondary*: Grossmann's examples are routine records such as
sales kept for accounting, and customer data collected when a loyalty card is issued.
External data comes from statistics offices, data suppliers and the internet. When
secondary data isn't enough, collect it: surveys (opinions, attitudes) or
observational studies (recorded by a rule for a specific question). The line between
the two isn't strict.

All of these show associations. Grossmann's point about causes: random selection
isn't enough; the units must also be split at random into two groups, one treated
and one not. Return to the board tally: the cafés _chose_ the combo, so the busy ones
are over-represented.

Concept check: answer *B*. Then measurement: representational scales decide which
methods are allowed (an average of café names means nothing; an average of spice
levels is doubtful). Operational measurement, such as a Likert item, depends on the
wording of the question.

=== 20–30 · The role of time
§2.5.2. Ideally, data sits in temporal databases, and models use temporal logic. Read
the five operators with the app examples; students only need to recognise them. Then
Grossmann's five problems of measuring time, and valid time against transaction time
(from §2.5.3).

KBTA (knowledge-based temporal abstraction): keep it to the timeline. The same 120
cups is "low" in May and "normal" in the monsoon, because the context changes the
reading. Grossmann compares the abstraction goal to a KPI.

=== 30–38 · Data quality
§2.5.3. Quality is defined by the user's needs (the ISO definition), which is hard when
nobody foresaw the data's later uses. Read the seven dimensions; The book leaves
reliability to chapter 3, on data provisioning.

Concept check: answer *B*. Grossmann's own example: one customer, two addresses, either
because the entries were made at different times or because the customer has two
homes.

Improving: data cleaning, by database methods (record linkage) and statistical methods
(missing values, outliers). Managing: a process for the data's whole life, master
data management, KPIs for quality, and metadata.

=== 38–49 · Activity and myth
Groups of four, eight minutes, then two minutes of debrief: each group gives one
problem and its dimension, and the board fills up. Leave the material slide up while
groups work (and send the message if you use a class WhatsApp group). Then the myth.

=== 49–60 · Module 2 recap, exam practice, three lines and reading
Ask the class for one link between any two lectures before showing the map; write the
links on the board. Point out Grossmann's frame from §2.6: L9 to L12 supply the
*configuration*, L13 the *link to data*, L11 and L12 the *variability*.

Exam practice: read the question, give five minutes to outline an answer in
notebooks, then click for the marking points. Ask two or three students how many marks
their outline would earn. Then the three lines, the closing question and the reading
slide.

== Answers

=== Activity: Audit the extract

#table(
  columns: (18mm, 1fr, 36mm, 1fr),
  table.header[Bill][Problem][Dimension][What to do],
  [B-2043], [₹400 for two masala chais; should be ₹40], [Accuracy], [Fix from the price list, and flag],
  [B-2045], [ANDHERI W, where other rows say Andheri], [Consistency], [Fix to the café's master name],
  [B-2046], [The same bill twice], [Consistency], [Drop the duplicate],
  [B-2047], [No amount], [Accuracy (a missing value); completeness also accepted], [Fill in ₹80 from the price list, and flag],
  [B-2048], [Date written 2026-07-14, unlike the rest], [Coherence], [Fix the format],
  [B-2050], [Dated 2025, outside the extract's dates], [Relevance or timeliness; accuracy if it's a typo], [Flag, and check the till],
)

Accept a reasonable dimension with a reason: several problems touch more than one.
Weak answers to correct: B-2050's ₹180 (two cold coffees at ₹90 is right), and
"delete every bad row", which loses real sales.

=== Concept checks
- *Which plan shows a cause?* B: the coin toss.
- *Which dimension?* B: consistency.

=== Exam practice
A full answer, for the 10 marks on the slide:

#aside(title: [Model answer])[
  (a) *Configuration:* which variables explain leaving (visits, app use, bills) and
  how they are related. *Link to data:* bills and app logs, treated as a sample of
  members. *Variability:* not every quiet member leaves, so the model gives a
  probability. (b) *Domain knowledge:* an ontology or frames for member, café and
  membership. *Order process:* BPMN. *Member behaviour:* probability (Bayes), logistic
  regression or a Markov chain over visit states. (c) Any four dimensions with real
  threats, such as completeness (members who never use the app), accuracy (typos in
  bills), consistency (two addresses), timeliness (a monthly extract that's weeks old).
]

=== Closing question
"Name one quality problem you'd expect in the order-ahead app's data, and the
dimension it breaks." Answered as a 2-mark question:

#aside(title: [Good answers])[
  Orders placed but never collected, counted as sales (accuracy); time stamps from
  phones with the wrong clock (accuracy, or valid against transaction time); members
  with two accounts (consistency); app users who aren't typical customers
  (completeness, for questions about all customers).
]

- 1 mark: a plausible problem in app data.
- 1 mark: a dimension that matches it.

== Misconceptions to watch for

#table(
  columns: (1fr, 1fr),
  table.header[What students say][How to answer],
  ["Cafés with the combo had higher bills, so the combo works."], [The cafés chose themselves; only random assignment shows a cause (the first check).],
  ["More data means better data."], [A larger sample improves accuracy of estimates, not relevance, coverage or consistency.],
  ["A time stamp is a time stamp."], [It may be valid time or transaction time, at different granularities.],
  ["The average satisfaction score is 3.6, so customers are 3.6 satisfied."], [A Likert item is ordinal; report the share who agree.],
  ["Clean the data once and you're done."], [Quality is managed for the data's whole life (the myth).],
)

== If time runs short or long

*Short:* cut "Context changes what a number means" (3 minutes) and shorten the exam
practice to reading the question and showing the marking points.

*Long:* ask groups to redesign the combo test as an A/B test in the app: who is in each
group, what is measured, and for how long.

== Reading for students

The same list is on the lecture's last slide.

- *Grossmann & Rinderle-Ma (2015)*, §2.5, pp. 74–82: data generation, the role of
  time, data quality
- *Grossmann & Rinderle-Ma (2015)*, §2.6, pp. 82–83, and the rest of chapter 2: the
  chapter's lessons; to revise all of Module 2
