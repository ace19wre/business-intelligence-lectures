#import "style.typ": *

= L22 · Standardization and feature extraction

#at-a-glance(
  ([Syllabus], [4.1: data transformation: standardization, feature extraction]),
  ([Outcome], [CO4]),
  ([Sources], [Vercellis (2009) §6.2 "Data transformation": §6.2.1 "Standardization" (decimal scaling, min-max, z-index) and §6.2.2 "Feature extraction" (pp. 99–100)]),
  ([Students will], [explain why distance-based methods need standardized attributes; apply decimal scaling, min-max and z-index; extract new attributes such as trends, ratios and recency]),
  ([Before class], [The activity's material is on the slide after its red slide. Optionally, keep the "Extract the features" message ready to send to a class WhatsApp group (WhatsApp messages, end of this manual). Students will want calculators. Nothing to print]),
  ([Not from the books], [The three members and their distances (built on L12's example), the average-bill figures, the visits chart, the churn features, M-62208's record. RFM (recency, frequency, monetary value) is a standard marketing summary, not in Vercellis. The means and standard deviations used for the z-scores are invented round figures]),
)

== The plan

#table(
  columns: (17mm, 1fr, 30mm),
  table.header[Minutes][Slides][Device],
  [0–4], [What do you remember from L12 and L21?], [Warm-up],
  [4–8], [Who is M-58213 most like? · By the end of this lecture], [Case hook, predict, objectives],
  [8–22], [Why scale? · Three standardizations · What was the bill?], [Teaching, concept check],
  [22–32], [Who is M-58213 most like, scaled? · What does z = 2.5 mean?], [Worked example, concept check],
  [32–43], [Feature extraction: new columns from old · Features for the churn model], [Teaching, chart],
  [43–54], [Extract the features, then its material slide], [Activity (pairs)],
  [54–55], [Myth or reality?], [Myth],
  [55–60], [L22 in three lines · Read before the next lecture], [Recap, doubts, closing question, reading],
)

== Board work

At minute 4, write the three members as points: *M-58213 (8, 180) · M-60117 (7, 215) ·
M-61402 (20, 185)* and tally which one the class thinks is closest. Return to it at
minute 22.

At minute 12, write the three formulas side by side and keep them up for the
activity.

== Talking points

=== 0–8 · Warm-up and hook
Three questions on L21, then L12's distance example, which today pays off: L12's slide
said the bill swamps the visits "unless both are put on the same scale first". Most
students pick M-61402 because the bills match; tally the votes.

=== 8–22 · Standardization
Vercellis §6.2.1: most learning models benefit from standardization (also called
normalization). The three methods: decimal scaling (move the decimal point), min-max (to
[0, 1] or [−1, 1]) and z-index (subtract the mean, divide by the standard deviation).
Stress that min-max depends on the minimum and maximum, so one extreme value squeezes the
rest: that is why L21 came first. Vercellis notes that z-index values of a roughly
normal attribute fall almost certainly between −3 and 3.

Concept check: answer *B*. Ask how to undo each method: it's the same formula, run
backwards.

=== 22–32 · The worked example
Build it step by step, then return to the board tally: the raw answer (M-61402) flips to
M-60117 once both attributes are on one scale. Students should see that M-61402 visits
two and a half times as often, which the raw distance hid.

Concept check: answer *C*.

=== 32–43 · Feature extraction
Vercellis §6.2.2: standardization replaces values; feature extraction adds new
columns. His example is spending over consecutive periods, turned into differences or
ratios that capture the trend; he also mentions summaries of several attributes, and
complex transformations such as kernels (Module 5's support vector machines). The chart
shows why: an average of 7 visits a month hides a member who is leaving.

The churn features table connects Module 4 to Module 5: these are the columns the churn
model will use. Mention RFM as a well-known summary from marketing.

=== 43–60 · Activity, myth, recap and reading
Pairs, eight minutes, then three minutes of debrief: take question 6 last. Leave the
material slide up while pairs work (and send the message if you use a class WhatsApp
group). Then the myth, the three lines, the closing question and the reading slide.

== Answers

=== Activity: Extract the features

#table(
  columns: (8mm, 1fr),
  table.header[][Answer],
  [1], [51 visits; ₹9,870 spent; average bill 9,870 ÷ 51 ≈ ₹194.],
  [2], [Visit trend: (8 + 5 + 3) ÷ (12 + 11 + 12) = 16 ÷ 35 ≈ 0.46.],
  [3], [App share: 27 ÷ 51 ≈ 53%. Month by month it rises from 25% in January to 100% in June.],
  [4], [21 days (9 June to 30 June).],
  [5], [z = (194 − 180) ÷ 60 ≈ 0.23. Min-max: (194 − 40) ÷ 390 ≈ 0.39.],
  [6], [Probably leaving: visits have more than halved and the last visit was three weeks ago, for a member who came twelve times a month. But every visit in June was an app order, so check delivery orders before concluding: the member may have switched channels rather than left.],
)

The rising app share is the discussion point: one feature can contradict another, and a
feature only means something in context.

=== Concept checks
- *What was the bill?* B: ₹235.
- *What does z = 2.5 mean?* C: 2.5 standard deviations above the mean, about ₹330.

=== Closing question
"Name a feature you would extract from Kettle & Kulhad's bills to spot a member about to
leave, and how you would compute it." Answered as a 2-mark question:

#aside(title: [Good answers])[
  Days since the last visit (today minus the latest bill date); visits in the last month
  divided by the member's monthly average over the year; the change in average bill
  between two quarters; the share of points earned but never redeemed.
]

- 1 mark: a feature plausibly linked to leaving.
- 1 mark: a computation from data the bills actually hold.

== Misconceptions to watch for

#table(
  columns: (1fr, 1fr),
  table.header[What students say][How to answer],
  ["Bigger numbers mean a more important attribute."], [Only the units are bigger; scale first (the myth).],
  ["Scaling changes who is highest."], [All three methods keep the order of values; they change the scale.],
  ["A z-score is a percentage."], [It counts standard deviations from the mean (the second check).],
  ["Min-max before cleaning is fine."], [One outlier sets the maximum and squeezes everyone else.],
  ["Feature extraction means adding any column."], [A useful feature captures something the raw columns hide, such as a trend.],
)

== If time runs short or long

*Short:* skip the second concept check (2 minutes) and mention its point during the
worked example. Keep the activity.

*Long:* ask pairs to scale M-58213 and M-60117 by min-max instead (visits min 0, max 30;
bills min ₹40, max ₹430), recompute the distance, and compare with the z-index answer.

== Reading for students

The same list is on the lecture's last slide.

- *Vercellis (2009)*, §6.2, pp. 99–100: standardization: decimal scaling, min-max,
  z-index; feature extraction
- *Vercellis (2009)*, §7.1.3–7.1.4, pp. 118–126 (optional): the mean and standard
  deviation that the z-index uses
