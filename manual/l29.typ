#import "style.typ": *

= L29 · Evaluating classification models

#at-a-glance(
  ([Syllabus], [5.1: evaluation of classification models]),
  ([Outcome], [CO5]),
  ([Sources], [Vercellis (2009) §10.2 "Evaluation of classification models": criteria, §10.2.1 holdout, §10.2.2 repeated random sampling, §10.2.3 cross-validation, §10.2.4 confusion matrices, §10.2.5 ROC curve charts, §10.2.6 cumulative gain and lift charts (pp. 226–236)]),
  ([Students will], [estimate a classifier's accuracy by holdout, repeated random sampling or cross-validation; build a confusion matrix and read accuracy, true and false positive rates and precision from it; compare classifiers with ROC curves, cumulative gain and lift]),
  ([Before class], [The activity's material is on the slide after its red slide. Optionally, keep the "Score the model" message ready to send to a class WhatsApp group (WhatsApp messages, end of this manual). Students will want calculators. Nothing to print]),
  ([Not from the books], [All figures: the vendor, the 1,000 test members, the twenty scores, the ROC and gain curves, and the cost of a lost member (about ₹1,440 a month: L22's 8 visits at ₹180). The fivefold picture stands in for Vercellis's tenfold Figure 10.3. Two apparent misprints in §10.2.4: his F-measure has β² − 1 where the usual form has β² + 1; and his sentence on churn says false positives should cost more, though his aim (catch as many churners as possible) needs false negatives to cost more. The slides avoid both]),
)

== The plan

#table(
  columns: (17mm, 1fr, 30mm),
  table.header[Minutes][Slides][Device],
  [0–4], [What do you remember from L13 to L28?], [Warm-up],
  [4–8], [85% accurate · By the end of this lecture], [Case hook, predict, objectives],
  [8–19], [Judging a classifier · Three ways to test · Which method?], [Teaching, diagram, concept check],
  [19–31], [The confusion matrix · Two models, 1,000 test members · Precision or recall?], [Teaching, worked example, concept check],
  [31–42], [Score the model, then its material slide], [Activity (pairs)],
  [42–51], [ROC curves · Cumulative gain and lift], [Teaching, charts],
  [51–52], [Myth or reality?], [Myth],
  [52–60], [L29 in three lines · Read before the next lecture], [Recap, doubts, closing question, reading],
)

== Board work

At minute 4, write *vendor: 85% · "nobody leaves": 85%* and ask what else the vendor
should show. Keep the class's answers; most of them are today's lecture.

At minute 19, draw an empty 2 × 2 grid: rows *left · stayed* (actual), columns
*leaves · stays* (predicted). Fill it for the worked example; the activity uses it
twice.

At minute 42, draw ROC axes and plot the activity's two thresholds: (0.14, 0.67) and
(0.29, 1.0).

== Talking points

=== 0–8 · Warm-up and hook
The warm-up recalls L28's phases and thresholds, L23's stratified sampling (it returns
in cross-validation) and L13's fair test. The hook is Vercellis's own warning in
Examples 10.3 and 10.4: when one class is rare, a trivial rule looks accurate. His
rare class is 2%; Kettle & Kulhad's leavers are 15%.

=== 8–19 · Criteria and test methods
§10.2 names five criteria: accuracy, speed, robustness, scalability and
interpretability. Accuracy is the share of the test set classified correctly; Vercellis
adds that a slow method can still be used on a sample (L23).

§10.2.1–10.2.3: holdout trains on between a half and two thirds and tests on the rest,
so the estimate depends on the split. Repeated random sampling averages several
holdouts, but some members may be tested often and others never. Cross-validation
splits the data into r equal parts and tests on each in turn, so every member is tested
exactly once; tenfold is common, and leave-one-out (r equal to the number of examples)
is the extreme. Each part should keep the classes' shares, which needs stratified
sampling: his example is exactly churn.

Concept check: answer *C*.

=== 19–31 · The confusion matrix
§10.2.4. Vercellis puts actual classes in rows and predictions in columns, with the
negative class first; the slide puts "left" first because it is what the campaign is
about. He defines accuracy, the true and false negative rates, the false positive rate,
the true positive rate (recall), precision, a geometric mean and an F-measure. Teach
the four on the slide; name the rest. He also introduces misclassification costs: a
missed leaver and a wasted voucher don't cost the same, which the activity puts in
rupees.

Worked example: fill the board's grid first, then the rates. Stress that the churn
model's 90% beats the 85% baseline by only 5 points, yet it catches 105 leavers where
the baseline catches none.

Concept check: answer *B*.

=== 31–42 · Activity
Pairs, eight minutes, then three minutes of debrief. Take question 4 last: both
thresholds are 80% accurate, which is the myth's point. Leave the material slide up
while pairs work (and send the message if you use a class WhatsApp group).

=== 42–51 · ROC, gain and lift
§10.2.5: an ROC chart plots the false positive rate across and the true positive rate
up; each threshold gives one point, so one model traces a curve. (0, 1) is perfect,
(0, 0) predicts nobody leaves, (1, 1) predicts everyone leaves. The model with the
larger area under its curve is better overall. Plot the activity's two points on the
board's axes.

§10.2.6: rank members by score and contact from the top. The cumulative gain chart
shows the share of leavers reached against the share of members contacted; lift is the
ratio of the two at a given point. Vercellis's example is a campaign to 10 lakh
customers with a 2% response, where the top tenth holds 29% of responders. His
practical advice: compare models at the number the budget allows, not only by area.
The slide's gain curve is the same churn model as the red ROC curve: each threshold
contacts 15% × TPR + 85% × FPR of members, so the worked example (160 of 1,000 flagged,
105 of 150 leavers caught) is the point (16%, 70%). The top 10% hold about 47% (lift
4.7); the top 20% about 76% (lift 3.8).

=== 51–60 · Myth, recap and reading
The myth, the three lines, the closing question and the reading slide.

== Answers

=== Activity: Score the model

#table(
  columns: (22mm, 1fr, 1fr),
  table.header[][Threshold 0.5][Threshold 0.3],
  [TP · FN], [4 · 2 (0.48 and 0.35 missed)], [6 · 0],
  [FP · TN], [2 (0.71, 0.55) · 12], [4 (0.71, 0.55, 0.44, 0.38) · 10],
  [Accuracy], [16 ÷ 20 = 80%], [16 ÷ 20 = 80%],
  [Recall], [4 ÷ 6 = 67%], [6 ÷ 6 = 100%],
  [False positive rate], [2 ÷ 14 = 14%], [4 ÷ 14 = 29%],
  [Precision], [4 ÷ 6 = 67%], [6 ÷ 10 = 60%],
  [Cost], [6 vouchers ₹900 + 2 missed ₹2,880 = *₹3,780*], [10 vouchers ₹1,500 + 0 missed = *₹1,500*],
)

*Question 4:* threshold 0.3. Accuracy is the same, but a missed leaver costs nearly ten
times a voucher, so catching both extra leavers is worth four wasted vouchers.

=== Concept checks
- *Which method?* C: cross-validation.
- *Precision or recall?* B: precision.

=== Closing question
"For the voucher campaign, would you rather raise recall or precision, and why?"
Answered as a 2-mark question:

#aside(title: [Good answers])[
  Recall: a missed leaver costs about ₹1,440 a month, a wasted voucher ₹150, so
  catching more leavers is worth some waste. Precision, if the budget caps the number
  of vouchers (the second check), or if too many free vouchers teach members to wait
  for one.
]

- 1 mark: a choice of recall or precision.
- 1 mark: a reason from the costs or the budget.

== Misconceptions to watch for

#table(
  columns: (1fr, 1fr),
  table.header[What students say][How to answer],
  ["Accuracy is enough."], [Not when one class is rare: "nobody leaves" is 85% accurate (the hook).],
  ["Recall and precision are the same."], [Recall divides by all who left; precision by all predicted to leave.],
  ["Cross-validation wastes data."], [Each round trains on most of it, and every member is tested once.],
  ["Each ROC point is a different model."], [Each point is one threshold; each model is a whole curve.],
  ["A lift of 4.7 means 4.7 times more leavers."], [Only within the contacted group, compared with a random group of the same size.],
)

== If time runs short or long

*Short:* skip the cumulative gain slide and give lift in one sentence (6 minutes). Keep
the confusion matrix, the worked example and the activity.

*Long:* work out the lift at the top 20% of the gain chart: about 76% ÷ 20% = 3.8. Ask why
lift falls as more members are contacted: the best-ranked leavers are found first.

== Reading for students

The same list is on the lecture's last slide.

- *Vercellis (2009)*, §10.2, pp. 226–236: evaluating classification models: holdout,
  cross-validation, confusion matrices, ROC curves, gain and lift
