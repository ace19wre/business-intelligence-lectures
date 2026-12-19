#import "style.typ": *

= L34 · The Apriori algorithm, and the Module 5 recap

#at-a-glance(
  ([Syllabus], [5.3: association rules, Apriori algorithm; the Module 5 recap]),
  ([Outcome], [CO5]),
  ([Sources], [Vercellis (2009) §11.3 "Apriori algorithm": Theorem 11.1 (the Apriori principle), §11.3.1 generation of frequent itemsets (Procedure 11.1), §11.3.2 generation of strong rules (Procedure 11.2); §11.4 "General association rules" (pp. 284–290). For the recap, ch. 10–12]),
  ([Students will], [state the Apriori principle and use it to skip itemsets; run Apriori level by level and split frequent itemsets into strong rules; connect Module 5's lectures and answer a 10-mark question on them]),
  ([Before class], [The activity's material is on the slide after its red slide. Optionally, keep the "Apriori by hand" message ready to send to a class WhatsApp group (WhatsApp messages, end of this manual). Students will want calculators. Nothing to print]),
  ([Not from the books], [All figures: L33's Andheri and Dadar bills, the Bandra week's supports, the 25-item menu (3.4 crore possible itemsets, $2^25 - 1$), the count of candidates in the chart, the examples of general rules, and the exam question with its marks. Vercellis's own run of Apriori uses his Table 11.1 at minimum support 0.2 (13 frequent itemsets) and confidence 0.55 (his Table 11.6). The rule count $2^k - 2$ per frequent $k$-itemset is his]),
)

== The plan

#table(
  columns: (17mm, 1fr, 30mm),
  table.header[Minutes][Slides][Device],
  [0–4], [What do you remember from L28 to L33?], [Warm-up],
  [4–7], [Too many itemsets · By the end of this lecture], [Case hook, predict, objectives],
  [7–14], [The Apriori principle · Apriori, step by step], [Diagram, teaching, chart],
  [14–20], [Apriori on the Andheri bills · Which candidate to skip?], [Worked example, concept check],
  [20–31], [Apriori by hand, then its material slide], [Activity (pairs)],
  [31–38], [Six rules from one triple · How many rules?], [Worked example, concept check],
  [38–41], [General association rules], [Teaching],
  [41–45], [Module 5 on one page], [Diagram, recap],
  [45–52], [Exam practice], [Exam-style question, reveal],
  [52–53], [Myth or reality?], [Myth],
  [53–60], [L34 in three lines · Read before the next lecture], [Recap, doubts, closing question, reading],
)

== Board work

At minute 7, write the principle and its flip side on one line each: *frequent ⇒ every
subset frequent* · *rare ⇒ every superset rare*. Underline the second: it is the one
that saves work.

At minute 14, draw three columns, *level 1 · level 2 · level 3*, and fill them with the
class from the Andheri bills, crossing out vada pav and the five rare pairs.

At minute 41, before showing the module map, ask the class for the three questions of
Module 5 (who leaves, which segments, what goes together) and write a method beside each.
Keep the list up for the exam practice.

== Talking points

=== 0–7 · Warm-up and hook
Two questions on L33, then one each on L29 and L31: the recap needs all of them. The
hook: $2^25 - 1$ is about 3.4 crore itemsets, each needing a pass over 60 lakh bills.
Take suggestions for what to skip; someone usually says "the rare items", which is the
principle.

=== 7–14 · The principle and the procedure
§11.3: a dataset over $n$ objects can hold up to $2^n - 1$ frequent itemsets, so complete
enumeration is impractical. Theorem 11.1: if an itemset is frequent, all its subsets
are; so once an itemset is found rare, every itemset containing it is rare and can be
eliminated without counting. On the lattice, every dashed box holds vada pav.

§11.3.1, Procedure 11.1: count single objects and drop the rare; build candidate
$k$-itemsets from the frequent $(k - 1)$-itemsets; count them in one scan; drop the
rare; stop when no candidate is generated. The chart: Apriori counts 11 of the 31
possible itemsets on L33's bills. Vercellis's ways to go faster, in the note: better data
structures, partitioning the transactions, and sampling (at some cost in accuracy).

=== 14–20 · Worked example and check
Level 1 drops vada pav (20%); six pairs of the four remaining items, of which only
{chai, samosa} reaches 30%; one frequent pair can't make a triple. Rules: samosa → chai
80% passes 60%; chai → samosa 57% fails.

Concept check: answer *B*. A candidate is dropped as soon as one subset is rare.

=== 20–31 · Activity
Pairs, eight minutes, then three minutes of debrief, taking question 3 last: it is the
principle in action. Leave the material slide up while pairs work (and send the message
if you use a class WhatsApp group).

=== 31–38 · Strong rules
§11.3.2, Procedure 11.2: each frequent $k$-itemset splits into $2^k - 2$ candidate rules
(no empty body or head). Confidence is the itemset's support over the body's, and both
are known from the first phase, so no transaction is scanned again (eq. 11.11). Work
two rows of the table with the class, then let them check the rest.

Concept check: answer *C*, $2^4 - 2 = 14$.

=== 38–41 · General rules
§11.4: the rules so far are binary, asymmetric and one-dimensional. Symmetric binary
attributes (consent or no consent) and categorical attributes (city) become one yes-or-no
item per value; continuous attributes are discretized first (Vercellis ch. 6, our L24);
multidimensional rules mix dimensions of the warehouse; multi-level rules move up a
concept hierarchy when single items are too rare; sequential rules respect time. All are
mined by extensions of Apriori.

=== 41–52 · Module 5 recap and exam practice
Fill the board list first, then show the map: L28 sets up classification, L29 judges it,
L30 gives two methods; with no target, L31–L32 cluster; with bills, L33–L34 find rules.

Exam practice: read the question, give five minutes to outline an answer in pairs, then
reveal the marking table and take one answer for each part.

=== 52–60 · Myth, recap and reading
The myth, the three lines, doubts on the whole module, the closing question and the
reading slide. Module 6 turns from methods to tools and applications.

== Answers

=== Activity: Apriori by hand

#table(
  columns: (8mm, 1fr),
  table.header[][Answer],
  [1], [Bun maska 50%, chai 60%, cold coffee 40%, samosa 30%, sandwich 30%: all five frequent at 30%.],
  [2], [Ten candidate pairs. Bun maska with chai 40%; cold coffee with sandwich 30%; chai with samosa 20%; four pairs at 10% (bun maska with cold coffee, bun maska with samosa, cold coffee with samosa, samosa with sandwich); three never together (bun maska with sandwich, chai with cold coffee, chai with sandwich). Frequent: {bun maska, chai} and {cold coffee, sandwich}.],
  [3], [None. A triple is a candidate only if all three of its pairs are frequent; the two frequent pairs share no item, so every triple has a rare pair.],
  [4], [Bun maska → chai 4/5 = 80%, strong. Chai → bun maska 4/6 ≈ 67%, not strong. Cold coffee → sandwich 3/4 = 75%, strong. Sandwich → cold coffee 3/3 = 100%, strong.],
)

=== Concept checks
- *Which candidate to skip?* B: {chai, puff, samosa}, which holds the rare pair.
- *How many rules?* C: 14.

=== Exam practice
A full answer, for the 10 marks on the slide:

#aside(title: [Model answer])[
  (a) *Who will leave:* classification, because last year's members come with a known
  outcome (left or stayed); naive Bayes or logistic regression gives each member a score,
  and a threshold picks who gets the voucher (L28, L30). *Segments:* clustering, because
  there is no target; K-means on standardized attributes, or hierarchical clustering,
  whose dendrogram helps choose the number of segments (L31–L32). *Combos:* association
  rules on bills, judged by support, confidence and lift (L33).

  (b) Test on members the model never saw: a 70/30 holdout or cross-validation (L29).
  Build the confusion matrix. Accuracy misleads when only 15% leave, so report recall
  (leavers caught) and precision (vouchers well spent), weighing a missed leaver (about
  ₹1,440 a month) against a ₹150 voucher. Compare models across thresholds with the ROC
  curve, and read the cumulative gain chart: the top-scored tenth holds about 47% of leavers (lift 4.7).

  (c) If an itemset is frequent, all its subsets are; so a rare itemset makes all its
  supersets rare. At 30% minimum support, vada pav (20%) is rare, so every itemset with
  vada pav is skipped uncounted; on ten bills, Apriori counts 11 of the 31 possible
  itemsets.
]

=== Closing question
"Which Module 5 method would you use first at Kettle & Kulhad, and on what question?"
Answered as a 2-mark question:

#aside(title: [Good answers])[
  Classification, on who will leave: last year's outcomes are already in the member table
  from Module 4, and the voucher costs ₹3.15 crore if sent to everyone, so a good score
  pays at once. Clustering for segments or rules for the monsoon combo are fair answers
  with a reason of the same kind.
]

- 1 mark: a method matched to the right kind of question.
- 1 mark: a reason from the data or the payoff.

== Misconceptions to watch for

#table(
  columns: (1fr, 1fr),
  table.header[What students say][How to answer],
  ["Apriori still counts every itemset, just in order."], [It never counts a candidate with a rare subset: 11 of 31 on L33's bills (the chart).],
  ["Subsets of a rare itemset are rare."], [The other way round: supersets of a rare itemset are rare; its subsets may be frequent.],
  ["If both items are frequent, the pair is too."], [Bun maska and sandwich are both frequent at Dadar, and never together (the activity).],
  ["Each rule needs another pass over the bills."], [Confidence uses supports from phase 1 (the second worked example).],
  ["A frequent triple gives three rules."], [$2^3 - 2 = 6$: every split into a non-empty body and head.],
)

== If time runs short or long

*Short:* skip "General association rules" and the second check, naming the kinds of rule
in a sentence (5 minutes). Keep the worked examples, the activity, the module map and the
exam practice.

*Long:* run Apriori again on the Andheri bills at 20%. All five items are frequent, and
four pairs: chai with samosa, puff and vada pav, and cold coffee with puff. Every
candidate triple has a rare pair, so none survives the principle: ask the class to show
it for {chai, samosa, vada pav} (samosa with vada pav, 10%).

== Reading for students

The same list is on the lecture's last slide.

- *Vercellis (2009)*, §11.3–11.4, pp. 284–290: the Apriori principle; generating
  frequent itemsets and strong rules; general association rules
- *Vercellis (2009)*, ch. 10–12: to revise all of Module 5
