#import "style.typ": *

= L33 · Association rules

#at-a-glance(
  ([Syllabus], [5.3: association rules, structure of association rules]),
  ([Outcome], [CO5]),
  ([Sources], [Vercellis (2009) §11.1 "Motivation and structure of association rules" and §11.2 "Single-dimension association rules", including "Lift of a rule" (pp. 277–283)]),
  ([Students will], [describe transactions, itemsets and rules of the form X → Y; compute a rule's support, confidence and lift and say which rules are strong; explain why rules are mined in two phases, and tell one-dimension rules from rules over several attributes]),
  ([Before class], [The activity's material is on the slide after its red slide. Optionally, keep the "Score the rules" message ready to send to a class WhatsApp group (WhatsApp messages, end of this manual). Students will want calculators. Nothing to print]),
  ([Not from the books], [All figures: the 60 lakh bills, the 25-item menu, the ten Andheri bills and the ten Dadar bills, and the bun maska check. Vercellis's own dataset is ten transactions over bread, milk, cereals, coffee and tea (his Table 11.1); the 0/1 matrix on "Transactions and rules" follows his Table 11.2. The counts of possible itemsets ($2^n - 1$) and rules ($3^n - 2^(n+1) + 1$, his eq. 11.9) are computed for 5, 10 and 25 items: 3.4 crore itemsets and about 85,000 crore rules for 25. The camera and printer figures in the "Strong is not enough" note are his]),
)

== The plan

#table(
  columns: (17mm, 1fr, 30mm),
  table.header[Minutes][Slides][Device],
  [0–4], [What do you remember from L11 to L32?], [Warm-up],
  [4–8], [What goes with chai? · By the end of this lecture], [Case hook, predict, objectives],
  [8–16], [Transactions and rules · Support, confidence, lift], [Teaching],
  [16–27], [Samosa → chai · Strong is not enough · High confidence, low lift], [Worked example, chart, concept check],
  [27–38], [Score the rules, then its material slide], [Activity (pairs)],
  [38–50], [Why not score every rule? · Which measure stays the same? · One dimension or several], [Table and diagram, concept check, teaching],
  [50–51], [Myth or reality?], [Myth],
  [51–60], [L33 in three lines · Read before the next lecture], [Recap, doubts, closing question, reading],
)

== Board work

At minute 8, while the 0/1 matrix is up, write the three measures as fractions of bills:
*support* = both ÷ all · *confidence* = both ÷ bills with X · *lift* = confidence ÷ share
with Y. Keep them up for the rest of the lecture.

At minute 16, fill in the three fractions for samosa → chai with the class: 4/10, 4/5,
(4/5) ÷ (7/10). Then do cold coffee → puff beside it.

At minute 38, write $2^n - 1$ itemsets for $n$ items and let the class try $n = 5$ before
the table appears.

== Talking points

=== 0–8 · Warm-up and hook
Two questions on L32 and two on earlier ideas today needs: L11's conditional
probability (confidence is one) and L29's lift (a different lift, but the same idea of
"better than chance"). The hook: let the class suggest how to find pairs in 60 lakh
bills; most will say "count the pairs", which is right for two items and hopeless for
all sets, the point of the second half.

=== 8–16 · Transactions and the three measures
§11.1: association rules are unsupervised, like clustering: there is no target. A
transaction is an itemset recorded together (a bill, a browsing session); an itemset of
$k$ items is a $k$-itemset. Vercellis writes the dataset as a 0/1 matrix, one row per
transaction and one column per object; point at the red 1s: chai and samosa together.
His uses: market baskets, web navigation, credit card purchases, insurance fraud.

He insists rules be non-trivial and interpretable, and warns that a rule can reverse
cause and effect: "buyers of an insurance policy will also buy a car" (0.98) is useless,
because the car comes first. Tie it to L13: rules show co-occurrence, not cause.

§11.2: confidence (eq. 11.4) is the share of transactions with the body that also hold
the head, approaching $P(H | L)$; support (eq. 11.6) is the share holding both. A
strong rule passes both minimums. Low-support rules may be chance.

=== 16–27 · Worked example, lift and check
Worked example on the board, then the chart. Lift (eq. 11.10) is confidence divided by
the head's share. Above 1, body and head are positively associated; below 1,
negatively. Vercellis's example, in the note: 1,000 sales, 600 with a camera, 750 with a
printer, 400 with both. {camera} → {printer} is strong at 0.3 and 0.6 (support 0.4,
confidence 0.67; Vercellis prints 0.66), yet printers sell to 75% of all buyers: lift about 0.89. Puff → chai is
the same trap at Kettle & Kulhad.

Concept check: answer *B*. Chai is the café's base rate; almost any body "predicts" it.

=== 27–38 · Activity
Pairs, eight minutes, then three minutes of debrief: take the measures for (b) first,
then the combo. Leave the material slide up while pairs work (and send the message if
you use a class WhatsApp group).

=== 38–50 · Mining at scale, check and kinds of rule
§11.2: $N_T = 3^n - 2^(n+1) + 1$ possible rules (eq. 11.9), so complete enumeration is
out. Support depends only on the union of body and head, so all six rules from
{a, b, c} share one support: if the union is rare, all six go without computing a
confidence. Hence two phases: frequent itemsets, then strong rules. The first is the
costly one; L34's Apriori does it.

Concept check: answer *C*. Lift is symmetric: $m f(L union H) \/ (f(L) f(H))$, with $f$ counting bills and $m$
the number of bills; in shares, 0.2 ÷ (0.3 × 0.4) = 1.67 either way. (Vercellis's eq.
11.10 omits the $m$.)

§11.2 also fixes the kind of rule studied: binary (bought or not), asymmetric (a purchase
matters, an absence doesn't) and one-dimensional (only the items). §11.4, in L34,
relaxes all three.

=== 50–60 · Myth, recap and reading
The myth repeats the check's lesson with the Andheri numbers. Then the three lines,
the closing question and the reading slide.

== Answers

=== Activity: Score the rules

#table(
  columns: (8mm, 1fr),
  table.header[][Answer],
  [1], [*(a) bun maska → chai:* support 4/10 = 40%; confidence 4/5 = 80%; chai in 6 of 10 bills, so lift 0.8 ÷ 0.6 ≈ 1.33. *(b) cold coffee → sandwich:* 3/10 = 30%; 3/4 = 75%; lift 0.75 ÷ 0.3 = 2.5. *(c) chai → samosa:* 2/10 = 20%; 2/6 ≈ 33%; lift 0.33 ÷ 0.3 ≈ 1.11.],
  [2], [At 30% and 70%: (a) and (b) are strong. (c) fails both.],
  [3], [Cold coffee with a sandwich: strong, and the highest lift (2.5): buying cold coffee makes a sandwich 2.5 times as likely as usual. Bun maska with chai is also strong, but chai is in 60% of bills anyway, so a discount would mostly go on sales already made. Accept it with that reason.],
)

=== Concept checks
- *High confidence, low lift:* B: lift about 0.98.
- *Which measure stays the same?* C: support and lift.

=== Closing question
"Propose a combo from today's numbers, and justify it with support, confidence and
lift." Answered as a 2-mark question:

#aside(title: [Good answers])[
  Cold coffee and puff at Andheri: in 20% of bills; two in three cold coffee bills have a
  puff; lift 1.67, so they go together well beyond chance. Or cold coffee and a sandwich
  at Dadar (30%, 75%, 2.5). Not samosa and chai: strong, but lift only 1.14, because chai
  is in most bills anyway.
]

- 1 mark: a pair with a lift well above 1.
- 1 mark: its three measures, correctly read, with the base-rate point.

== Misconceptions to watch for

#table(
  columns: (1fr, 1fr),
  table.header[What students say][How to answer],
  ["Support and confidence are the same thing."], [Support divides by all bills; confidence only by the bills with X (the worked example).],
  ["Samosa → chai means samosa makes people buy chai."], [It shows they go together. A rule can even reverse cause: Vercellis's insurance → car.],
  ["Samosa → chai and chai → samosa have the same confidence."], [80% and 57%: confidence divides by the body. Support and lift are the same both ways (the second check).],
  ["90% confidence means a strong link."], [Not if Y is in most bills anyway: check the lift (the first check, the myth).],
  ["A lift below 1 means the sums are wrong."], [It means the items are negatively associated: puff → chai.],
)

== If time runs short or long

*Short:* skip "One dimension or several" and name the two kinds in a sentence (3
minutes). Keep the worked example, the lift chart, the first check and the activity.

*Long:* Vercellis's camera and printer rule. With 1,000 sales, 600 cameras, 750 printers
and 400 both, the class computes support 0.4, confidence 0.67 and lift 0.89. Then ask
about {camera} → {no printer}: confidence 0.33 against a base of 0.25, lift 1.33. His
point: when a rule's lift is below 1, the rule with the head negated has a lift above 1.

== Reading for students

The same list is on the lecture's last slide.

- *Vercellis (2009)*, §11.1–11.2, pp. 277–283: motivation and structure of association
  rules; single-dimension rules; lift
