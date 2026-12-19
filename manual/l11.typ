#import "style.typ": *

= L11 · Probabilistic structures

#at-a-glance(
  ([Syllabus], [2.2: modelling using probabilistic structures]),
  ([Outcome], [CO2]),
  ([Sources], [Grossmann & Rinderle-Ma (2015) §2.4.2 "Probabilistic structures" (pp. 61–67): probability and odds, distributions and quantiles, joint and conditional distributions, independence, Bayes' theorem, covariance and correlation, binomial and normal distributions]),
  ([Students will], [use probability, odds and conditional probability on business data; apply Bayes' theorem without falling for the base rate; describe random variables, the binomial and normal distributions, and correlation]),
  ([Before class], [The activity's material is on the slide after its red slide. Optionally, keep the "Monsoon and pakoras" message ready to send to a class WhatsApp group (WhatsApp messages, end of this manual). Students may want calculators. Nothing to print]),
  ([Not from the books], [The churn figures, the icon array, the binomial and normal examples, the pakora table, the term "base-rate neglect" and the 95% rule for the normal distribution. The two-way table and the independence check use Grossmann's own numbers (Example 2.1), relabelled. The outline's Poisson and Bayesian-network ideas were dropped: Grossmann covers neither here. Charts are drawn with lilaq]),
)

== The plan

#table(
  columns: (17mm, 1fr, 30mm),
  table.header[Minutes][Slides][Device],
  [0–4], [What do you remember from L8 to L10?], [Warm-up],
  [4–8], [How worried should we be? · By the end of this lecture], [Predict, objectives],
  [8–12], [Why probability belongs in BI models], [Teaching],
  [12–24], [Joint, marginal, conditional · Independent or not? · Read the table], [Teaching, concept check],
  [24–34], [Bayes' theorem · Will a quiet member leave? · The 1,000 members, drawn], [Teaching, worked example, chart],
  [34–46], [Random variables and distributions · Two families worth knowing · Covariance and correlation], [Teaching, charts],
  [46–48], [What does 0.85 mean?], [Concept check],
  [48–57], [Monsoon and pakoras, then its material slide], [Activity (pairs)],
  [57–58], [Myth or reality?], [Myth],
  [58–60], [L11 in three lines · Read before the next lecture], [Recap, doubts, closing question, reading],
)

== Board work

At minute 4, write the predict question's four bands on the board and tally the show of
hands under them: *over 80% · 50–80% · 20–50% · under 20%*. Return to the tally at
minute 34.

At minute 12, keep the formula $P(A | B) = P(A inter B) \/ P(B)$ on the board for the
rest of the lecture; the activity uses it four times.

== Talking points

=== 0–8 · Warm-up and predict
Most of the class will vote "over 80%" or "50–80%": they read "80% of leavers went
quiet" as "80% of quiet members leave". Don't correct them; tally the votes and say
the answer comes in the worked example, by minute 34.

=== 8–24 · Probability, tables and independence
Grossmann §2.4.2 places probability in BI as the way to model variability, L8's third
topic. Probability and odds: Grossmann's own example is a customer quitting with
probability 0.2, odds 1:4.

The two-way table uses Grossmann's numbers (Example 2.1) with members instead of forum
users. Show joint (cells), marginal (edges) and conditional (a row or column rescaled),
then $P(A | B)$. The independence slide uses his two pairs: moderate use and age are
independent; high use and age are not.

Concept check: answer *B*. *C* is the most instructive wrong answer: it is the
conditional the other way round, and it sets up Bayes.

=== 24–34 · Bayes and the worked example
Bayes' theorem in Grossmann's words: priors, the probability of the observation in
each state, and posteriors. Then the worked example, one click at a time. Before step 5
ask the class to do the division. The answer, 30%, usually lands with a gasp.

"The 1,000 members, drawn": point at the grey dots. Most quiet members stay, because
staying is so much more common than leaving. Return to the board tally: the "20–50%"
band was right. The error has a name, base-rate neglect, though Grossmann doesn't use
it.

=== 34–48 · Distributions and correlation
Random variables, distribution functions, quantiles (the median, quartiles), discrete
versus continuous, mean and standard deviation, all from §2.4.2. Grossmann describes
a *family* of distributions as fixed by its parameters.

The two families he names: binomial for counts, normal for measurements. The charts
show 20 vouchers with a 0.3 chance each (expect about 6), and daily chai sales with
mean 600 and standard deviation 60 (about 95% of days between 480 and 720, the dashed
lines).

Correlation measures how well a straight line fits, from −1 to +1; Grossmann calls
$|rho| > 0.8$ strong and $|rho| < 0.2$ almost none. Concept check: answer *A*. Spend a
moment on *B*: correlation isn't causation.

=== 48–60 · Activity, myth, recap and reading
Pairs, eight minutes, then a one-minute debrief on questions 3 and 4. Leave the
material slide up while pairs work (and send the message if you use a class WhatsApp
group). Then the myth, the three lines, the closing question, and the reading slide.

== Answers

=== Activity: Monsoon and pakoras

#table(
  columns: (8mm, 1fr, 1fr),
  table.header[][Question][Answer],
  [1], [$P("sell-out")$], [$42 \/ 120 = 0.35$],
  [2], [$P("sell-out" | "rain")$ and $P("sell-out" | "dry")$], [$36 \/ 48 = 0.75$ and $6 \/ 72 approx 0.08$],
  [3], [Independent?], [No: $P("rain" inter "sell-out") = 36 \/ 120 = 0.30$, but $P("rain") times P("sell-out") = 0.4 times 0.35 = 0.14$],
  [4], [$P("rain" | "sell-out")$], [$36 \/ 42 approx 0.86$, by Bayes or straight from the table],
  [5], [Odds of a sell-out on a rainy day], [$36:12 = 3:1$],
)

The common slip: answering question 4 with 0.75, which is question 2's conditional the
other way round. It's the same mistake as the hook.

=== Concept checks
- *Read the table:* B, 0.33.
- *What does 0.85 mean?* A: a strong, positive, roughly linear relation.

=== Closing question
"Name one Kettle & Kulhad quantity that is clearly random, and a distribution that
might fit it." Answered as a 2-mark question:

#aside(title: [Good answers])[
  How many of 20 voucher holders come back (binomial); a day's chai sales or a
  customer's wait in minutes (normal, at least roughly); whether a member leaves this
  year (a single yes-or-no trial, a binomial with $N = 1$).
]

- 1 mark: a quantity that really varies by chance.
- 1 mark: a sensible distribution, with counts matched to binomial and measurements to
  normal.

== Misconceptions to watch for

#table(
  columns: (1fr, 1fr),
  table.header[What students say][How to answer],
  ["80% of leavers went quiet, so 80% of quiet members leave."], [That reverses the conditional and ignores the base rate (the worked example).],
  ["Correlation 0.85 means one causes the other."], [Correlation measures a straight-line fit; a third factor may drive both.],
  ["Independent means the events can't happen together."], [Independent means one tells you nothing about the other; they can co-occur.],
  ["Odds and probability are the same."], [Odds compare happening with not happening: 0.2 is odds of 1:4.],
  ["Random means there's nothing to model."], [Distributions describe random behaviour very usefully (the myth).],
)

== If time runs short or long

*Short:* cut "Covariance and correlation" and its check (5 minutes); L12's regression
covers relations between variables. Keep the worked example and the activity.

*Long:* ask what share of voucher holders would come back if the chance were 0.5
instead of 0.3, and where the binomial chart's peak would move (to 10).

== Reading for students

The same list is on the lecture's last slide.

- *Grossmann & Rinderle-Ma (2015)*, §2.4.2, pp. 61–67: probability, conditional
  distributions, Bayes' theorem, correlation, binomial and normal
