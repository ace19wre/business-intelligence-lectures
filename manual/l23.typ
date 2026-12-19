#import "style.typ": *

= L23 · Sampling and feature selection

#at-a-glance(
  ([Syllabus], [4.2: data reduction: sampling, feature selection]),
  ([Outcome], [CO4]),
  ([Sources], [Vercellis (2009) §6.3 "Data reduction" (efficiency, accuracy, simplicity), §6.3.1 "Sampling" and §6.3.2 "Feature selection" (filter, wrapper and embedded methods; forward, backward and forward–backward search) (pp. 100–104)]),
  ([Students will], [explain why and when to reduce data; draw simple and stratified samples and check a model across samples; choose filter, wrapper or embedded feature selection and describe greedy search]),
  ([Before class], [The activity's material is on the slide after its red slide. Optionally, keep the "Pick the features" message ready to send to a class WhatsApp group (WhatsApp messages, end of this manual). Nothing to print]),
  ([Not from the books], [All figures: the six-hour training run, the strata, the forward-search accuracies, the ten correlations. The range of about 700 to 800 leavers comes from the binomial standard deviation (about 25) of L11. Data leakage, the activity's question 4, is standard machine-learning practice, not in Vercellis]),
)

== The plan

#table(
  columns: (17mm, 1fr, 30mm),
  table.header[Minutes][Slides][Device],
  [0–4], [What do you remember from L11 to L22?], [Warm-up],
  [4–8], [Six hours a try · By the end of this lecture], [Case hook, predict, objectives],
  [8–29], [Why reduce the data? · Sampling · A sample that keeps the leavers · Which sample keeps Pune at 30%?], [Teaching, worked example, concept check],
  [29–43], [Three kinds of feature selection · Searching for a good subset · Which method today?], [Teaching, concept check],
  [43–54], [Pick the features, then its material slide], [Activity (pairs)],
  [54–55], [Myth or reality?], [Myth],
  [55–60], [L23 in three lines · Read before the next lecture], [Recap, doubts, closing question, reading],
)

== Board work

At minute 4, draw the member table as a big rectangle: *2.1 lakh rows × 40 columns*. Ask
where to cut, and mark the class's answers. By minute 43 it should show a horizontal cut
(sampling) and a vertical one (feature selection), with L24's projection and
discretization pencilled in.

At minute 29, write *filter · wrapper · embedded* with "before", "with" and "inside" the
model under each.

== Talking points

=== 0–8 · Warm-up and hook
Two questions on L22, one on L12, one on L11 (correlation returns in the filter method).
The hook: sixty hours for ten models. Most students say "cut rows"; some say "use a
faster computer". Both are fair; today shows how to cut safely.

=== 8–29 · Why reduce, and sampling
Vercellis §6.3: three criteria for reducing data (efficiency, accuracy, simplicity), and
three directions (rows, columns, values). §6.3.1: a sample sized for the accuracy needed;
a few thousand observations train most models; simple or stratified sampling; and
several independent samples to test robustness.

Worked example: 750 leavers expected in a simple sample, but chance moves it (L11's
binomial: about 25 either way, so roughly 700 to 800). Stratifying fixes it at 750. The
three-samples step is Vercellis's robustness check: compare the models.

Concept check: answer *A*. Spend a moment on *D*: tables are usually sorted, so the first
rows are a biased sample.

=== 29–43 · Feature selection
§6.3.2: filters rank attributes before modelling (simplest: correlation with the target);
wrappers test subsets with the model itself; embedded methods select inside the model,
as classification trees do at each split (Module 5). Vercellis recommends filters for
very large data and wrappers or embedded methods for moderate problems, where they are
usually more accurate.

Searching: 2#super[40] subsets is about a trillion, so wrappers search greedily: forward,
backward, or both, each with a stopping threshold. Walk through the forward-search
table: the fifth attribute adds 0.2 points, below the half-point threshold, so the
search stops.

Concept check: answer *A*.

=== 43–60 · Activity, myth, recap and reading
Pairs, eight minutes, then three minutes of debrief: take question 4 last; it surprises
most students. Leave the material slide up while pairs work (and send the message if you
use a class WhatsApp group). Then the myth, the three lines, the closing question and the
reading slide.

== Answers

=== Activity: Pick the features

#table(
  columns: (8mm, 1fr),
  table.header[][Answer],
  [1], [Feedback calls (0.65), days since last visit (0.48), visits in the last month (0.41), visits in the last 30 days (0.40), visit trend (0.39), offers redeemed (0.27), cafés visited (0.22), app share (0.15), average bill (0.08), age (0.03).],
  [2], [The first seven: feedback calls, days since last visit, both visits attributes, visit trend, offers redeemed, cafés visited.],
  [3], [Visits in the last month and in the last 30 days (0.97 with each other): keep one.],
  [4], [Feedback calls after cancelling: they happen only *after* a member has left, so they won't exist when the model must predict. Using them is *data leakage*: a model that looks excellent in testing and fails in use.],
  [5], [A wrapper, such as forward search, now that about five attributes remain and the problem is moderate (Vercellis's advice); or an embedded method if the model will be a classification tree.],
)

The filter's blind spot is worth a sentence: average bill scores 0.08 alone, but may
help in combination with the trend, and only a wrapper or embedded method would notice.

=== Concept checks
- *Which sample keeps Pune at 30%?* A: stratified by city.
- *Which method today?* A: a filter.

=== Closing question
"When would you choose a wrapper method over a filter method?" Answered as a 2-mark
question:

#aside(title: [Good answers])[
  When the number of attributes is moderate, the model has been chosen, and accuracy
  matters more than computing time; a filter suits very large data, or a choice made
  before the model is known.
]

- 1 mark: a situation that favours a wrapper.
- 1 mark: the reason (accuracy with the actual model, against the cost of training it
  many times).

== Misconceptions to watch for

#table(
  columns: (1fr, 1fr),
  table.header[What students say][How to answer],
  ["The first 5,000 rows are a sample."], [Tables are sorted; take a random or stratified sample.],
  ["Stratified just means bigger."], [It keeps each group's share; size is a separate choice.],
  ["More attributes, better model."], [Useless attributes slow and confuse the model (the myth).],
  ["Keep the strongest correlation."], [Not if it is only known after the outcome: leakage (question 4).],
  ["A filter sees attributes in combination."], [It scores them one at a time; wrappers and embedded methods see combinations.],
)

== If time runs short or long

*Short:* skip the worked example and show the strata table during "Sampling" (5 minutes).
Keep both concept checks and the activity.

*Long:* run backward search on the forward-search table's five attributes, starting
from 81.2% and dropping the attribute whose removal costs least. Does it stop at the same
four?

== Reading for students

The same list is on the lecture's last slide.

- *Vercellis (2009)*, §6.3–6.3.2, pp. 100–104: data reduction: criteria, sampling,
  feature selection, forward and backward search
