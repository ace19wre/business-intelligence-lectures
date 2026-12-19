#import "style.typ": *

= L8 · Building and judging models

#at-a-glance(
  ([Syllabus], [2.1: model building; model assessment and quality of models]),
  ([Outcome], [CO2]),
  ([Sources], [Grossmann & Rinderle-Ma (2015) §2.1.3 "Model building", §2.1.4 "Model assessment and quality of models", §2.1.5 "Models and patterns" and §2.1.6 summary (pp. 41–46)]),
  ([Students will], [describe how a model is built from the business's concepts and questions; judge a model against quality criteria, including how it does on unseen data; tell a model from a pattern]),
  ([Before class], [The activity's material is on the slide after its red slide. Optionally, keep the "Judge the churn score" message ready to send to a class WhatsApp group (WhatsApp messages, end of this manual). Nothing to print]),
  ([Not from the books], [The vada pav forecast and its error figures; the churn score; the term "overfitting" (Grossmann's relevance criterion covers the idea without the word). The chart is drawn with the lilaq package]),
)

== The plan

#table(
  columns: (17mm, 1fr, 30mm),
  table.header[Minutes][Slides][Device],
  [0–4], [What do you remember from L5 to L7?], [Warm-up],
  [4–8], [The perfect forecast · By the end of this lecture], [Case hook, objectives],
  [8–18], [From the business to a model · Three things every modelling method must settle], [Teaching],
  [18–21], [Which topic is the problem?], [Concept check],
  [21–30], [Three versions of a forecast · Why the perfect forecast failed], [Worked example, chart],
  [30–40], [Judge the churn score, then its material slide], [Activity (groups)],
  [40–49], [Five quality criteria for a model · Criteria for models built from data], [Teaching],
  [49–51], [Which criterion fails?], [Concept check],
  [51–55], [Models and patterns · Myth or reality?], [Teaching, myth],
  [55–60], [L8 in three lines · Read before the next lecture], [Recap, doubts, closing question, reading],
)

== Board work

At minute 4, write the hook's question at the top of the board: *"98% fit last year.
Worse than 'same as last week' in January. Why?"* Leave it unanswered until minute 27.

At minute 30, write the eight criteria down the side of the board for the activity:
*correctness, relevance, economic efficiency, clarity, comparability, objectivity,
reliability, validity*. The debrief marks each one with a tick, a cross or a question
mark.

== Talking points

=== 0–8 · Warm-up and hook
The warm-up's last question picks up L7's negative waiting time: a model built on two
to four baristas has nothing to say about five. The hook pushes the same idea further:
a forecast that explained 98% of last year did worse in January than repeating last
week. Take a few guesses ("something changed", "January is different"); don't
confirm any yet.

=== 8–21 · Building a model
Grossmann §2.1.3: building a model maps part of the business's *domain semantics* (its
concepts and the questions about them) into a model structure, so the data can answer
the questions. The table shows that different questions about the same business call
for different structures, which previews L9 to L12.

The three topics of a modelling method:

- *Configuration:* the particular expression in the model structure that turns the
  goal into a question about the model.
- *Link to observations:* how the model connects to the data actually available. Data
  are often the limit.
- *Variability:* how noise and chance enter. Grossmann stresses it matters most for
  customers, whose motives aren't fully known.

Concept check: answer *B*. The configuration is easy to write; the data can't support
it.

=== 21–30 · The worked example and the reveal
Before each step, ask whether the next version will do better on the held-out week.
Most students expect version 3 to win. Point at the chart: the grey line (error on
the weeks it learned from) keeps falling, while the red one (the unseen week) turns
up. That's overfitting.

On "Why the perfect forecast failed", answer the board question: the forecast learned
last year's noise, such as the week the urn broke, which won't repeat. Grossmann's
*relevance* criterion asks for both explaining the past _and_ predicting the future.

=== 30–40 · Activity: Judge the churn score
Groups of four, eight minutes, then two minutes of debrief. Leave the material slide
up while groups work (and send the message if you use a class WhatsApp group). They
won't have seen the criteria slides yet: that is deliberate. Let them judge from the
names alone, and use the next two slides to confirm or correct.

=== 40–55 · Quality criteria, patterns and myth
Two lists from §2.1.4. The five criteria for process models (correctness, relevance,
economic efficiency, clarity, comparability) come from the Guidelines of Modeling.
The three empirical ones (objectivity, reliability, validity) come from the social
sciences. Return to the board and correct the groups' marks as you go.

Concept check: answer *A*. The distinction students blur is objectivity (same data,
different people, different results) versus reliability (same model, similar data,
different results).

Models and patterns (§2.1.5): a model describes global behaviour, a pattern local
behaviour. The 20-chai accounts are a good example of why patterns matter: they turn
out to be offices, a market nobody had noticed.

=== 55–60 · Recap, doubts, closing question and reading
Read the three lines, take doubts, click for the closing question, then the reading
slide.

== Answers

=== Activity: Judge the churn score

#table(
  columns: (34mm, 18mm, 1fr),
  table.header[Criterion][Verdict][Why],
  [Correctness], [?], [Nobody else can open the spreadsheet, so nobody can check it],
  [Relevance], [✓], [70% of flagged members did leave: it predicts something real],
  [Economic efficiency], [?], [40 inputs a month: worth it only if they're collected anyway],
  [Clarity], [✗], [Marketing can't tell why a member was flagged, so can't act well],
  [Comparability], [✗], [Two definitions of "gone" (30 and 60 days) across cafés],
  [Objectivity], [✗], [The results depend on one analyst and his laptop],
  [Reliability], [✗], [Nobody can rerun it to reproduce the results],
  [Validity], [?], [Criterion validity looks good (70%), but the mixed definitions blur what it measures],
)

*Decision:* fix it, don't drop it: it does predict. Move it to a shared tool,
document it, agree one definition of "gone", show the top reasons for each flag, then
test it on a quarter it hasn't seen. Groups that say "drop it" should be asked what
they'd use instead.

=== Concept checks
- *Which topic is the problem?* B, the link to observations.
- *Which criterion fails?* A, objectivity.

=== Closing question
"What's one question you would ask before trusting a model?" Answered as a 2-mark
question; good answers include:

#aside(title: [Model answers])[
  How does it do on data it hasn't seen? (relevance, validity) · Can someone else
  rerun it and get the same result? (reliability, objectivity) · Do the people who use
  it understand why it says what it says? (clarity)
]

- 1 mark: a sensible question.
- 1 mark: naming the criterion it tests.

== Misconceptions to watch for

#table(
  columns: (1fr, 1fr),
  table.header[What students say][How to answer],
  ["The model that fits best is best."], [It may have learned the noise; test it on unseen data (the worked example).],
  ["More factors make a better model."], [They can make it worse, and cost more to collect (economic efficiency).],
  ["Maths makes a model objective."], [A model that only one person can run, or that depends on their choices, isn't.],
  ["A pattern is a small model."], [A pattern describes local behaviour, a few events or records; a model describes the whole process.],
  ["We can model anything we want."], [Only what the available data can support: the 6 pm rush needs hourly data.],
)

== If time runs short or long

*Short:* cut "Models and patterns" to one sentence, and shorten the activity debrief to
the three ✗ criteria. Keep the worked example: it's the lecture's core.

*Long:* ask which of the eight criteria a _pattern_ (the 20-chai accounts) should be
judged on. Relevance and validity still apply; comparability matters less.

== Reading for students

The same list is on the lecture's last slide.

- *Grossmann & Rinderle-Ma (2015)*, §2.1.3–2.1.6, pp. 41–46: model building; quality
  criteria; models and patterns; summary
