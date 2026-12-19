#import "style.typ": *

= Module 2 at a glance

*Modelling in Business Intelligence.* Seven hours, all mapped to *CO2*: design and
apply BI modelling concepts. The module follows Grossmann & Rinderle-Ma (2015),
chapter 2, section by section. Lectures are numbered on from Module 1.

#table(
  columns: (12mm, 1fr, 22mm, 34mm),
  table.header[][Lecture][Syllabus][Grossmann],
  [L7], [What a model is and how it's presented], [2.1], [§2.1–2.1.2],
  [L8], [Building and judging models], [2.1], [§2.1.3–2.1.6],
  [L9], [Logical structures: ontologies and frames], [2.1], [§2.2],
  [L10], [Graph structures: BPMN], [2.1], [§2.3],
  [L11], [Probabilistic structures], [2.2], [§2.4.2],
  [L12], [Analytical structures], [2.2], [§2.4.1, 2.4.3–2.4.5],
  [L13], [Models and data; Module 2 recap], [2.2], [§2.5–2.6],
)

Grossmann's chapter is more abstract than Vercellis's. The lectures keep its
structure and terms, and put a Kettle & Kulhad example next to every idea.

= L7 · What a model is and how it's presented

#at-a-glance(
  ([Syllabus], [2.1: models and modelling in BI; model presentation]),
  ([Outcome], [CO2]),
  ([Sources], [Grossmann & Rinderle-Ma (2015) §2.1 intro, §2.1.1 "The representation function of models" and §2.1.2 "Model presentation" (pp. 35–41)]),
  ([Students will], [explain what a model is in BI and three ways a model can represent a business; name the parts of a model structure; choose how to present a model for the question and the audience]),
  ([Before class], [The activity's material is on the slide after its red slide. Optionally, keep the "One relation, three audiences" message ready to send to a class WhatsApp group (WhatsApp messages, end of this manual). Nothing to print]),
  ([Not from the books], [The Mumbai local map hook and George Box's line; Kettle & Kulhad's rain, puff and waiting-time data; "a model has to be an equation" as a myth. The scatterplot is drawn with the lilaq package]),
)

== The plan

#table(
  columns: (17mm, 1fr, 30mm),
  table.header[Minutes][Slides][Device],
  [0–4], [What do you remember from Module 1?], [Warm-up],
  [4–9], [The map in every local train], [Hook, think-pair, reveal],
  [9–10], [By the end of this lecture], [Objectives],
  [10–15], [Models everywhere], [Teaching, diagram],
  [15–25], [Three ways to represent a business · Three kinds of models of phenomena], [Teaching],
  [25–28], [Which approach is this?], [Concept check],
  [28–39], [Iconic or linguistic? · The language depends on the question · A model structure], [Teaching],
  [39–44], [One question, three languages], [Worked example, chart],
  [44–54], [One relation, three audiences, then its material slide], [Activity (pairs)],
  [54–57], [Which language fits? · Myth or reality?], [Concept check, myth],
  [57–60], [L7 in three lines · Read before the next lecture], [Recap, doubts, closing question, reading],
)

== Board work

Write *reality → model → answers → action* across the top of the board at minute 10,
and leave it up: every model in Module 2 fits this loop. At minute 28, add four
headings underneath for the activity debrief: *sentence · table or chart ·
equation · question it answers*.

== Talking points

=== 0–9 · Warm-up and hook
The warm-up reaches back across Module 1; question 2 ("mathematical models") is the
bridge into Module 2. Then the local train map: everyone in the room has used it.
Take answers for a minute before clicking. The reveal makes the lecture's point in
miniature: a model keeps what matters for its purpose and drops the rest, so it is
"wrong" and useful at once. The Box quote is a short, widely cited line; quote it
and move on.

=== 10–25 · What a model is, and three ways to represent
Grossmann §2.1 opens by listing the many kinds of model in BI and admitting the word
is used loosely. The common thread, on the slide: a model represents part of a
business process so that precise questions can be asked and analysed. Draw the loop
on the board.

Three approaches to the representation (§2.1.1):

- *Models of phenomena:* choose the features of interest and picture reality through
  them. Grossmann splits them into idealised (process models: "a caricature"),
  analogical (ideas borrowed from physics and elsewhere) and phenomenological
  (a postulated relation plus a random term, as in a churn model).
- *Models of data:* no theory first; the model is learned from the data. This is
  data mining, and Grossmann notes it still needs clean data and candidate models.
- *Models of theories:* a formal structure first, such as a database design or an
  ontology, with the data as one realisation of it. L9 returns to this.

Concept check: answer *B*. Students who choose *A* have spotted that churn is a
phenomenon; the difference is whether the relation is postulated (phenomena) or
learned (data).

=== 28–44 · Presenting a model, and the worked example
§2.1.2. Iconic models look like what they model; linguistic ones are written in a
model language with a syntax, a meaning and a notation, and most BI models are
linguistic. Read the language table row by row: the question decides the language.

A *model structure* is a language plus its elements plus its generic questions,
supported by tools. Use the slide's three generic questions as examples; they
preview L10 (can two events happen at once?), L11 (how strong is the relation?) and
graphs (can B be reached from A?).

Worked example: Grossmann's own illustration is a relation shown as a table and query,
an equation and a scatterplot. Before each click ask which presentation the area
manager, the analyst and the café manager would each want. The data are invented and
fit the line closely on purpose.

=== 44–54 · Activity: One relation, three audiences
Pairs, eight minutes, then two minutes of debrief. Leave the material slide up while
pairs work (and send the message if you use a class WhatsApp group). In the debrief,
write one pair's answers under each board heading, then ask the question in the
answers below about five baristas.

=== 54–60 · Concept check, myth, recap and reading
Concept check: answer *D*. Then the myth, the three lines, doubts, the closing
question, and the reading slide.

== Answers

=== Activity: One relation, three audiences

#table(
  columns: (34mm, 1fr, 1fr),
  table.header[Presentation][A good answer][The question it answers best],
  [Sentence], [Each extra barista at 6 pm cuts the wait by a little over 3 minutes], [Should I put another barista on Friday's 6 pm shift?],
  [Table or chart], [Baristas 2, 3, 4 against waits 9.5, 6.2, 2.8 minutes; a bar or line chart], [How does Andheri compare with other cafés, or with last month?],
  [Equation], [wait ≈ 16.2 − 3.35 × baristas, in minutes], [What wait should we expect with a given number of baristas?],
)

*Ask the class:* what does the equation predict for five baristas? It gives about
−0.5 minutes, a negative wait. The model was built from two to four baristas and
breaks outside that range. That's the bridge to L8, on judging models.

=== Concept checks
- *Which approach is this?* B, model of data. Reasoning in "Talking points", 10–25.
- *Which language fits?* D, a graph language: reachability is a generic question
  of graphs.

=== Closing question
"Name one thing the local train map leaves out on purpose, and why that makes it more
useful." Answered as a 2-mark question:

#aside(title: [Model answer])[
  It leaves out real distances and the curves of the track. Commuters only need the
  order of stations and where lines meet, so dropping the rest makes the map clearer
  for its purpose.
]

- 1 mark: something the map omits (distance, curves, geography, scale).
- 1 mark: why the omission helps its purpose (clarity for choosing trains and changes).

== Misconceptions to watch for

#table(
  columns: (1fr, 1fr),
  table.header[What students say][How to answer],
  ["A model has to be an equation."], [Process diagrams, database designs, tables and sentences are models too (the myth slide).],
  ["A good model includes everything."], [It includes what its question needs. The train map is good because it leaves things out.],
  ["Models of data need no assumptions."], [They still need clean data, candidate models and a check on new data (Grossmann §2.1.1).],
  ["One model language can do every job."], [Different questions have different generic questions and tools; BI uses many languages.],
  ["An equation is true everywhere."], [Only over the data it was built on: the five-barista question.],
)

== If time runs short or long

*Short:* cut "Three kinds of models of phenomena" (4 minutes): mention idealised and
phenomenological while showing "Three ways to represent a business". Keep the worked
example and the activity.

*Long:* ask pairs to name a model at Kettle & Kulhad for each of the three approaches
that hasn't come up in the lecture.

== Reading for students

The same list is on the lecture's last slide.

- *Grossmann & Rinderle-Ma (2015)*, §2.1–2.1.2, pp. 35–41: models in BI; the
  representation function; model presentation
- *Vercellis (2009)*, §1.3, pp. 8–9: optional, a recap of the role of mathematical
  models (L2)
