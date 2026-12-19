#import "style.typ": *

= L30 · Bayesian methods and logistic regression

#at-a-glance(
  ([Syllabus], [5.1: Bayesian methods, logistic regression]),
  ([Outcome], [CO5]),
  ([Sources], [Vercellis (2009) §10.4 "Bayesian methods": §10.4.1 naive Bayesian classifiers, §10.4.2 example of naive Bayes classifier, §10.4.3 Bayesian networks; §10.5 "Logistic regression" (pp. 251–258)]),
  ([Students will], [classify with naive Bayes from priors and class-conditional probabilities; explain the naive independence assumption and what Bayesian networks relax; read a logistic regression's curve, score and coefficient signs]),
  ([Before class], [The activity's material is on the slide after its red slide. Optionally, keep the "Naive Bayes by hand" message ready to send to a class WhatsApp group (WhatsApp messages, end of this manual). Students will want calculators. Nothing to print]),
  ([Not from the books], [All figures: M-90311's three warning signs and their probabilities (the Silver shares, 0.80 and 0.64, follow L26's tier table), the twenty training members, the network's arrows, and the fitted logistic model with its three members. Vercellis's own naive Bayes example is a 23-customer mobile-phone churn set with eleven discretized attributes. In that example he calls $P(x | 0)$ and $P(x | 1)$ "posterior probabilities"; they are the class-conditional probabilities, as the slides call them]),
)

== The plan

#table(
  columns: (17mm, 1fr, 30mm),
  table.header[Minutes][Slides][Device],
  [0–4], [What do you remember from L11 to L29?], [Warm-up],
  [4–8], [Three warning signs · By the end of this lecture], [Case hook, predict, objectives],
  [8–16], [Bayes, for classification · The naive assumption], [Teaching],
  [16–27], [Naive Bayes for M-90311 · Counting twice? · Bayesian networks], [Worked example, concept check, diagram],
  [27–38], [Naive Bayes by hand, then its material slide], [Activity (pairs)],
  [38–50], [Logistic regression · Reading a churn model · What does −1.2 say?], [Chart, worked example, concept check],
  [50–51], [Myth or reality?], [Myth],
  [51–60], [L30 in three lines · Read before the next lecture], [Recap, doubts, closing question, reading],
)

== Board work

At minute 4, write the hook's three options: *add · multiply · something else*, and
tally the class. Return to it at minute 16: naive Bayes multiplies.

At minute 16, draw the worked example's table with two columns, *left* and *stayed*,
and multiply down each column with the class.

== Talking points

=== 0–8 · Warm-up and hook
The warm-up pairs L29's two rates with L11's prior and L12's regression line: today
needs both of the last two. The hook extends L11, where one signal (going quiet)
changed the chance of leaving, to three signals at once.

=== 8–16 · Bayes for classification
§10.4: Bayesian classifiers compute the posterior $P(y | x)$ from the prior $P(y)$ and the
class-conditional $P(x | y)$, and pick the class with the largest posterior (the maximum
a posteriori rule). $P(x)$ is the same for every class, so only the numerators are
compared. Priors are easy: class shares in the training set. The class-conditional
probability of a whole pattern is not: Vercellis's example is 50 binary attributes,
$2^50 approx 10^15$ patterns, needing at least $10^16$ examples.

§10.4.1: the naive assumption, independence of the attributes within each class, turns
$P(x | y)$ into a product of one-attribute probabilities, each a count ratio for a
categorical attribute or read from a normal curve for a numerical one. His empirical
point: despite the assumption, accuracy is often no lower than classification trees'.

=== 16–27 · Worked example, check and networks
Multiply down each column on the board. Point out that the stay column starts much
larger (0.85 against 0.15) but loses because each warning sign is rarer among stayers.
Step 4 turns the products into L28's score.

Concept check: answer *B*. This is why L27's redundancy matters for naive Bayes.

§10.4.3: a Bayesian network is an acyclic graph of dependencies chosen by experts, plus
a table of conditional probabilities for each node given its parents. It relaxes the
independence assumption; Vercellis warns to keep the arrows few, because each adds
combinations to count.

=== 27–38 · Activity
Pairs, eight minutes, then three minutes of debrief, taking A's score last. Leave the
material slide up while pairs work (and send the message if you use a class WhatsApp
group).

=== 38–50 · Logistic regression
§10.5: logistic regression turns a binary classification into a regression. The chance
of class 1 follows the logistic (sigmoid) curve of a weighted sum $z$; equivalently, the
log of the odds is linear in the attributes. Coefficients are fitted by maximizing the
likelihood, with an iterative method. Vercellis's caveats: correlated attributes make
coefficients unreliable, so select attributes first (L23, L27); accuracy is often lower
than other classifiers'; and large datasets are heavy work.

Worked example: compute B together; A and C are on the table. Odds: $e^0.06 approx 1.06$,
so each extra day raises the odds of leaving by about 6%.

Concept check: answer *A*.

=== 50–60 · Myth, recap and reading
The myth, the three lines, the closing question and the reading slide.

== Answers

=== Activity: Naive Bayes by hand

#table(
  columns: (8mm, 1fr),
  table.header[][Answer],
  [1], [P(left) = 5 ÷ 20 = 0.25; P(stayed) = 15 ÷ 20 = 0.75.],
  [2], [No visit in 30 days: 4/5 given left, 3/15 given stayed. No offers: 3/5 given left, 5/15 given stayed. B also needs "visited recently": 1/5 given left, 12/15 given stayed.],
  [3], [*A:* left 0.25 × 0.8 × 0.6 = 0.12; stayed 0.75 × 0.2 × 0.33 = 0.05: *leaves*. *B:* left 0.25 × 0.2 × 0.6 = 0.03; stayed 0.75 × 0.8 × 0.33 = 0.20: *stays*.],
  [4], [0.12 ÷ (0.12 + 0.05) ≈ 0.71.],
  [5], [That the two attributes are independent within each class: the naive assumption.],
)

=== Concept checks
- *Counting twice?* B: the same evidence counts twice.
- *What does −1.2 say?* A: rising visits, less likely to leave.

=== Closing question
"Why is naive Bayes 'naive', and when could that hurt the churn model?" Answered as a
2-mark question:

#aside(title: [Good answers])[
  It assumes the attributes are independent within each class. It hurts when
  attributes overlap: visits last month and the month before (0.85, L27), or days since
  the last visit and visit trend. Each signal is then counted twice and the scores are
  overconfident.
]

- 1 mark: independence within each class.
- 1 mark: a pair of related attributes and the double-counting.

== Misconceptions to watch for

#table(
  columns: (1fr, 1fr),
  table.header[What students say][How to answer],
  ["Add the warning signs up."], [Naive Bayes multiplies them, each against its class (the hook).],
  ["The larger prior always wins."], [Not if the evidence is much rarer in that class (the worked example).],
  ["Naive means inaccurate."], [It is often as accurate as complex methods (the myth).],
  ["Logistic regression predicts a number."], [It predicts a chance between 0 and 1, then a class by threshold (L28).],
  ["A negative coefficient is an error."], [It means the attribute lowers the chance of leaving (the second check).],
)

== If time runs short or long

*Short:* skip the Bayesian networks slide and name them in one sentence (4 minutes).
Keep the worked example, the activity and the logistic regression slides.

*Long:* a zero count. Suppose no leaver in the training set redeemed five or more
offers. A new member who has gets a "left" product of 0, whatever else is true. Ask
the class why that is a problem. The usual fix, adding 1 to every count, is not in
Vercellis; his own example has such zeros.

== Reading for students

The same list is on the lecture's last slide.

- *Vercellis (2009)*, §10.4–10.5, pp. 251–258: Bayesian methods: naive Bayes, his
  churn example, Bayesian networks; logistic regression
- *Grossmann & Rinderle-Ma (2015)*, §2.4.2, pp. 61–67 (optional): L11's Bayes' theorem,
  to revise
