#import "style.typ": *

= L12 · Analytical structures

#at-a-glance(
  ([Syllabus], [2.2: modelling using analytical structures]),
  ([Outcome], [CO2]),
  ([Sources], [Grossmann & Rinderle-Ma (2015) §2.4.1 "Calculus" (pp. 58–61), §2.4.3 "Statistical structures" (pp. 67–70), §2.4.4 "Modeling methods using analytical structures" and §2.4.5 summary (pp. 70–74)]),
  ([Students will], [use functions to model a business (response and explanatory variables, distance, optimisation); explain estimation, confidence intervals and significance tests; read a regression model and describe a Markov chain]),
  ([Before class], [The activity's material is on the slide after its red slide. Optionally, keep the "Read the regression" message ready to send to a class WhatsApp group (WhatsApp messages, end of this manual). Students may want calculators. Nothing to print]),
  ([Not from the books], [The chai demand curve and its optimum; the voucher estimate and interval; the thali test; the app-screen Markov chain; the FC Road regression; "significant isn't big" as a myth. The "± 2 standard errors" interval is the usual approximation to 1.96. Charts are drawn with lilaq, the Markov chain with fletcher. Kernels and projections (§2.4.1) are left for later modules]),
)

== The plan

#table(
  columns: (17mm, 1fr, 30mm),
  table.header[Minutes][Slides][Device],
  [0–4], [What do you remember from L9 to L11?], [Warm-up],
  [4–8], [What should a cup of chai cost? · By the end of this lecture], [Case hook, predict, objectives],
  [8–23], [Functions as models · The best price for masala chai · So charge ₹15?], [Teaching, worked example, concept check],
  [23–38], [Population and sample · Estimates and how sure we are · Testing a claim · What does p = 0.03 mean?], [Teaching, concept check],
  [38–46], [Regression: $Y = f(X) + epsilon$ · Markov chains], [Teaching, diagram],
  [46–56], [Read the regression, then its material slide], [Activity (pairs)],
  [56–57], [Myth or reality?], [Myth],
  [57–60], [L12 in three lines · Read before the next lecture], [Recap, doubts, closing question, reading],
)

== Board work

At minute 4, write the class's price predictions on the board as a quick tally
(below ₹15 · ₹15–20 · ₹20 · above ₹20). Return to it after the worked example.

At minute 38, write $Y = f(X) + epsilon$ large, and label the three parts with L8's
three topics: *configuration* ($f$), *link to data* ($X$), *variability*
($epsilon$).

== Talking points

=== 0–8 · Warm-up and hook
Most students predict a price _above_ ₹20: raising prices feels like raising revenue.
Collect the predictions and leave the answer to the worked example.
If someone remembers L11's 600 cups a day at Andheri: Andheri is one of the busiest
cafés; the demand curve is for a typical one.

=== 8–23 · Functions, the worked example and the check
Grossmann §2.4.1: a function maps explanatory (independent, input) variables to a
response (dependent, output). Linear functions weight each input. Distance between
vectors measures similarity; the members example shows that the variable with the
biggest numbers swamps the rest unless variables are standardised first, which
Module 4 teaches.

Worked example: demand $q = 1200 - 40p$, revenue $R = p q$; the slope is zero at
$p = 15$, giving 600 cups and ₹9,000, against ₹8,000 at today's ₹20. Return to the
board tally. Grossmann notes that finding minima and maxima under constraints is the
business of operations research.

Concept check: answer *B*. This links back to L4's criteria: a model optimises one
criterion; a decision weighs several.

=== 23–38 · Statistical structures
§2.4.3. Population (whom conclusions are about, fixed in place and time) versus sample
(who was observed). Then Grossmann's three generic questions: estimation, how reliable
an estimate is, and testing.

- *Estimate:* 63 of 200 voucher holders returned, so $hat(theta) = 0.315$, the maximum
  likelihood estimate.
- *Standard error* $approx 0.033$, and a 95% *confidence interval* of about 0.25 to
  0.38. Stress the meaning Grossmann gives: built this way, 95 in 100 intervals would
  cover the true value.
- *Test:* the four steps, with his judge analogy. The null hypothesis is "innocent
  until proved guilty".

Concept check: answer *B*. *A* and *C* are the classic misreadings of a p-value.

=== 38–46 · Regression and Markov chains
§2.4.4. Regression: $Y = f(X) + epsilon$, which is L8's three topics in one equation.
Mention the three kinds of $f$ (linear, nonlinear, nonparametric), logistic regression
for yes-or-no outcomes (Module 5), and dummy variables: a category with $k$ values
needs $k - 1$ of them, Grossmann's example being grades good, passed and failed.

Markov chains: states, transition probabilities, and the Markov property (the next
state depends only on the current one). Grossmann's example is web browsing; the app
screens are the same idea. Multiply along the red path: 0.21.

=== 46–60 · Activity, myth, recap and reading
Pairs, eight minutes, then two minutes of debrief. Leave the material slide up while
pairs work (and send the message if you use a class WhatsApp group). Then the myth,
the three lines, the closing question, and the reading slide.

== Answers

=== Activity: Read the regression

#table(
  columns: (8mm, 1fr),
  table.header[][Answer],
  [1], [Response: daily cold-coffee sales. Explanatory: temperature and weekend.],
  [2], [Each extra degree Celsius goes with about 9.5 more cups, on the same kind of day.],
  [3], [Weekend days sell about 35 more cups than weekdays at the same temperature. Weekend is a *dummy variable*: two categories, so one dummy.],
  [4], [$-120 + 9.5 times 34 + 35 = 238$ cups.],
  [5], [Yes: temperature ($p < 0.001$) and weekend ($p = 0.014$) are both below 0.05.],
  [6], [Anything the model leaves out: a college festival nearby, a sudden shower, a broken machine, a promotion, or plain chance.],
)

Weak answers to correct: "temperature causes 9.5 cups" (the model describes
association, L11); and predictions that forget the intercept.

=== Concept checks
- *So charge ₹15?* B: only if it also suits the other goals.
- *What does p = 0.03 mean?* B: the probability of a result this extreme if the null
  were true.

=== Closing question
"Name a Kettle & Kulhad decision where a deterministic model, with no $epsilon$, is good
enough." Answered as a 2-mark question:

#aside(title: [Good answers])[
  Ordering cups and lids in a fixed ratio to chai sold; the minimum staff the law
  requires on a shift; the cost of a van trip from a fixed rate per kilometre. In each,
  the variability is small, or being slightly wrong is cheap.
]

- 1 mark: a plausible decision.
- 1 mark: why ignoring variability is safe there.

== Misconceptions to watch for

#table(
  columns: (1fr, 1fr),
  table.header[What students say][How to answer],
  ["Raising the price raises revenue."], [Only while demand falls slowly enough; here ₹20 is already past the peak (the worked example).],
  ["The model's optimum is the decision."], [It optimises one criterion; the decision weighs several (the first check).],
  ["p = 0.03 means a 3% chance the null is true."], [It's computed assuming the null is true (the second check).],
  ["Significant means important."], [Significant means unlikely by chance; size and importance are separate (the myth).],
  ["The error term is a mistake in the data."], [It's everything the inputs don't explain, including real but unmeasured causes.],
)

== If time runs short or long

*Short:* cut "Population and sample" to one sentence while showing the estimates
slide, and cut the Markov chain (4 minutes). Keep the worked example and the
activity.

*Long:* ask how the best price changes if each cup costs ₹5 to make, so the café
maximises profit instead of revenue: profit $(p - 5)(1200 - 40p)$ peaks at $p = 17.5$.

== Reading for students

The same list is on the lecture's last slide.

- *Grossmann & Rinderle-Ma (2015)*, §2.4.1, pp. 58–61: calculus: functions,
  distances, optimisation
- *Grossmann & Rinderle-Ma (2015)*, §2.4.3–2.4.5, pp. 67–74: statistical structures;
  Markov chains; regression models; summary
