#import "style.typ": *

= Module 5 at a glance

*Machine Learning in the BI Process.* Seven hours, all mapped to *CO5*: machine
learning algorithms and predictive models for decisions. The module follows Vercellis
(2009) chapters 10, 12 and 11, taken in the syllabus's order, so clustering comes
before association rules.

#table(
  columns: (12mm, 1fr, 18mm, 40mm),
  table.header[][Lecture][Syllabus][Vercellis],
  [L28], [Classification problems], [5.1], [§10.1],
  [L29], [Evaluating classification models], [5.1], [§10.2],
  [L30], [Bayesian methods and logistic regression], [5.1], [§10.4–10.5],
  [L31], [Clustering and partition methods], [5.2], [§12.1–12.2],
  [L32], [Hierarchical clustering and evaluating clusters], [5.2], [§12.3–12.4],
  [L33], [Association rules], [5.3], [§11.1–11.2],
  [L34], [The Apriori algorithm; Module 5 recap], [5.3], [§11.3–11.4],
)

The member table prepared in Module 4 becomes the churn model's data in L28–L30: who
should get a ₹150 win-back voucher before they leave. L31–L32 group the same members
into segments for marketing, with no outcome to learn from. L33–L34 turn to bills:
which items go in the same bill, for combos. Activities use small extracts and a
calculator; the software tools are Module 6's.

= L28 · Classification problems

#at-a-glance(
  ([Syllabus], [5.1: classification problems]),
  ([Outcome], [CO5]),
  ([Sources], [Vercellis (2009) §10.1 "Classification problems" and §10.1.1 "Taxonomy of classification models" (pp. 221–226)]),
  ([Students will], [describe a classification problem: examples, explanatory attributes, a target class, binary or multiclass; explain the training, test and prediction phases and why the test set is kept apart; place a classifier in one of four families and turn its score into a class with a threshold]),
  ([Before class], [The activity's material is on the slide after its red slide. Optionally, keep the "Test the rule" message ready to send to a class WhatsApp group (WhatsApp messages, end of this manual). Nothing to print]),
  ([Not from the books], [All member figures: the voucher and its cost, the rules, the ten and eight held-out members, and the churn scores. Vercellis's own example is customer retention in the mobile phone industry (his Example 10.1); the slides move it to Kettle & Kulhad. The 70/30 split is a common choice, not his figure. The links to L22's kernels and L23's classification trees point to methods outside the syllabus]),
)

== The plan

#table(
  columns: (17mm, 1fr, 30mm),
  table.header[Minutes][Slides][Device],
  [0–4], [What do you remember from L8 to L27?], [Warm-up],
  [4–8], [Who gets the voucher? · By the end of this lecture], [Case hook, predict, objectives],
  [8–17], [A classification problem · Which is a classification problem?], [Teaching, concept check],
  [17–30], [Three phases · A rule on ten held-out members · Which accuracy to report?], [Diagram, worked example, concept check],
  [30–41], [Test the rule, then its material slide], [Activity (pairs)],
  [41–50], [Four families of classifier · Scores and thresholds], [Teaching, chart],
  [50–51], [Myth or reality?], [Myth],
  [51–60], [L28 in three lines · Read before the next lecture], [Recap, doubts, closing question, reading],
)

== Board work

At minute 4, write the voucher sum: *2.1 lakh × ₹150 = ₹3.15 crore*, and below it, *a
model picks 30,000: ₹45 lakh*. Tally the class's answers to the hook. Return to it at
minute 17.

At minute 17, draw the three phases as three boxes: *training · test · prediction*.
During the activity debrief, draw a 2 × 2 grid of *predicted* against *actual*, leaver or
stayer, and fill it from Part B: it is next lecture's confusion matrix.

== Talking points

=== 0–8 · Warm-up and hook
The warm-up reaches back to L8's held-out week, L22's scaling, L27's redundant pairs
and L11's Bayes: each returns in Module 5. For the hook, students usually propose a
rule such as "send it to members who haven't come for a month". That is a
classification rule; today is about how one is learned from last year's outcomes, and
how to tell whether it works.

=== 8–17 · What a classification problem is
Vercellis §10.1: a dataset of examples described by explanatory attributes and a
*categorical* target. The target has a finite number of values, which is what separates
classification from regression (L12). Two classes make it binary; more make it
multiclass. His Example 10.2 makes a multiclass target by discretizing the number of
calls to a call centre, as L24 discretized bills; the slide does the same with visits.

Concept check: answer *B*.

=== 17–30 · Training, test and prediction
§10.1 and Figure 10.2: the training phase learns rules from a training set; the test
phase applies them to the rest of the data, whose classes are known, and compares; the
prediction phase applies them to new examples. Vercellis insists that the two sets
don't overlap, or the accuracy is overestimated. Some algorithms also keep a tuning set
for their parameters. He also frames the problem as a generator of examples, a
supervisor who assigns the class, and an algorithm (Figure 10.1); mention it only if
students ask where the data "comes from".

Worked example: walk the four steps, then ask who C and F are in business terms: C gets
a voucher she didn't need; F leaves without one.

Concept check: answer *B*.

=== 30–41 · Activity
Pairs, eight minutes, then three minutes of debrief: Part A briefly, then fill the
board's 2 × 2 grid from Part B. Leave the material slide up while pairs work (and send
the message if you use a class WhatsApp group).

=== 41–50 · Families and scores
§10.1.1: four families. Heuristic (nearest neighbour, classification trees), separation
(discriminant analysis, perceptrons, neural networks, support vector machines), regression
(logistic regression) and probabilistic (naive Bayes, Bayesian networks). Only the last
two are in the syllabus (L30); the others are named so students can place them, and
because L22 and L23 pointed ahead to kernels and trees.

Vercellis then notes that most classifiers produce a *score*: a probability in
probabilistic models, a distance from the boundary in separation models. A threshold
turns the score into a class. On the chart, lowering the threshold from 0.5 to 0.4
catches the fifth leaver at the cost of a second wasted voucher. Leave the choice open:
it is L29's.

=== 50–60 · Myth, recap and reading
The myth sets up L29: with 85% of members staying, "nobody leaves" is 85% accurate.
Then the three lines, the closing question and the reading slide.

== Answers

=== Activity: Test the rule

*Part A*

#table(
  columns: (8mm, 1fr, 30mm, 1fr),
  table.header[][Target and classes][Kind][Two attributes, for example],
  [(a)], [Redeemed the offer: yes or no], [Binary], [Offers redeemed before, app share, visits a month, consent to offers],
  [(b)], [Arrival: early, on time or late], [Multiclass (3)], [Distance, time of day, rain, orders in the queue],
  [(c)], [Still visiting at 90 days: yes or no], [Binary], [Visits in the first two weeks, app installed, café joined at],
)

*Part B.* The rule says "leaves" for M-80101, M-80105, M-80106 and M-80108.

#table(
  columns: (22mm, 1fr, 1fr, 1fr),
  table.header[Member][Rule says][Actually][Right?],
  [M-80101], [leaves], [left], [yes],
  [M-80102], [stays], [stayed], [yes],
  [M-80103], [stays (trend 0.7)], [left], [*no: missed leaver*],
  [M-80104], [stays], [stayed], [yes],
  [M-80105], [leaves], [stayed], [*no: false alarm*],
  [M-80106], [leaves], [left], [yes],
  [M-80107], [stays (20 days)], [stayed], [yes],
  [M-80108], [leaves], [left], [yes],
)

Six of eight right: 75%. *Question 3:* the missed leaver usually costs more. A typical
member visits about 8 times a month at ₹180 (L22): about ₹1,440 a month lost, against a
₹150 voucher wasted on M-80105. Accept the other answer if it is argued from scale:
false alarms across thousands of members add up. L29 weighs the two.

=== Concept checks
- *Which is a classification problem?* B: redeeming the Diwali offer.
- *Which accuracy to report?* B: 80%, on the held-back members.

=== Closing question
"Name a Kettle & Kulhad decision that is a classification problem: its target, its
classes, and two attributes you'd use." Answered as a 2-mark question:

#aside(title: [Good answers])[
  Will a Silver member reach Gold this quarter (binary; visits a month, average bill)?
  Which of three monsoon combos will a member order (multiclass; time of day, past
  orders)? Will a milk delivery be rejected (binary; supplier, temperature on arrival,
  L10)? Will a bill be paid by UPI, card or cash (multiclass; bill amount, café)?
]

- 1 mark: a categorical target with its classes.
- 1 mark: two attributes that are known before the outcome.

== Misconceptions to watch for

#table(
  columns: (1fr, 1fr),
  table.header[What students say][How to answer],
  ["Classification predicts a number."], [It predicts a category; a number is regression (L12).],
  ["Test it on the members it learned from."], [That overstates its accuracy (the second check, and L8).],
  ["Clustering is classification."], [Clustering has no target to learn from (L31).],
  ["85% accurate means a good churn model."], [Not when 85% stay anyway (the myth; L29).],
  ["The score is the answer."], [A threshold turns it into a class; moving it trades caught leavers against wasted vouchers.],
)

== If time runs short or long

*Short:* name the four families in one sentence instead of the table (4 minutes). Keep
the worked example, the second check and the activity.

*Long:* in Part B, change the rule's trend cut-off from 0.6 to 0.8 and recount. M-80103
is now caught and nothing else changes: 7 of 8. Ask what the change would cost across
all members: more vouchers to members whose visits are only slightly down.

== Reading for students

The same list is on the lecture's last slide.

- *Vercellis (2009)*, §10.1, pp. 221–226: classification problems: the three phases,
  the taxonomy of classifiers, score functions
- *Vercellis (2009)*, §5.4, pp. 90–94 (optional): supervised and unsupervised learning,
  and the tasks Module 5 covers
