#import "style.typ": *

= L2 · BI architecture and the role of mathematical models

#at-a-glance(
  ([Syllabus], [1.1: BI components and architecture; the role of mathematical models]),
  ([Outcome], [CO1]),
  ([Sources], [Vercellis (2009) §1.3 "The role of mathematical models" and §1.4 "Business intelligence architectures", with §1.4.1–1.4.3 (pp. 8–17)]),
  ([Students will], [describe the three components of a BI architecture and what ETL does; place a BI method on the BI pyramid and say whether it is passive or active; explain the role of mathematical models and the four phases of a BI analysis]),
  ([Before class], [The activity's material is on the slide after its red slide. Optionally, keep the "Draw the architecture" message ready to send to a class WhatsApp group (WhatsApp messages, end of this manual). Students need notebooks. Nothing to print]),
  ([Not from the books], [The Kettle & Kulhad systems, codes and timings; the puff model's numbers; "buy a good BI tool" as a myth. The pyramid diagram is drawn with the typart package]),
)

== The plan

#table(
  columns: (17mm, 1fr, 30mm),
  table.header[Minutes][Slides][Device],
  [0–4], [What do you remember from L1?], [Warm-up],
  [4–7], [Every Monday, by 9 am · By the end of this lecture], [Case hook, objectives],
  [7–11], [Three components of every BI system · Kettle & Kulhad, as a BI architecture], [Teaching, diagram],
  [11–15], [ETL: extract, transform, load · Warehouse or mart?], [Teaching],
  [15–19], [One vada pav, till to dashboard], [Worked example],
  [19–22], [Which component fixes it?], [Concept check],
  [22–27], [The BI pyramid · Passive and active], [Teaching, diagram],
  [27–37], [Draw the architecture, then its material slide], [Activity (groups)],
  [37–42], [Why mathematical models? · What a model gives you, beyond the answer], [Teaching],
  [42–46], [The cycle of a BI analysis], [Teaching, diagram],
  [46–48], [Which phase is this?], [Concept check],
  [48–51], [What makes a BI project work · Myth or reality?], [Teaching, myth],
  [51–54], [Building one: four phases], [Teaching],
  [54–60], [L2 in three lines · Read before the next lecture], [Recap, doubts, closing question, reading],
)

== Board work

At minute 7, write six column headings across the board and leave them up:

#say[Sources → ETL → Warehouse → Marts → Methods → Users]

Fill in the Kettle & Kulhad systems under them as the architecture slide goes by. The
same skeleton is what the activity's chosen group fills in at minute 35, so they draw
on top of a frame the class already knows.

== Talking points

=== 0–4 · Warm-up
Four questions on L1, books closed. Question 2 is the one to watch: students who say
"knowledge" have not yet separated a meaningful figure from a decision. If more than
a few do, recall the test from L1: "What would you _do_ about it?"

=== 4–7 · The hook and objectives
Read the founder's request. The point of the facts strip: the Thane answer took four
days of copying five systems into one spreadsheet. Doing that weekly for forty cafés
by hand is impossible; doing it automatically needs an architecture. Then the
objectives.

=== 7–15 · The three components, ETL, warehouse and mart
Vercellis (§1.4) gives three components: *data sources*, *data warehouses and data
marts*, and *BI methodologies*. On the architecture slide, walk left to right, filling
in the board skeleton as you go. Point out the external source (weather and
festivals): it comes from outside the company but goes through the same ETL.

ETL is where most of the effort in a real project goes. Spend a moment on "transform":
the till's `THN-01` and payroll's `Thane W` are the same café, and nothing in either
system says so. Someone has to write that rule down once.

Warehouse or mart: one central, integrated store, and smaller stores cut from it for a
department. Finish with the slide's last line:

#say[Operational systems run the business. The warehouse and marts are for analysing it.]

=== 15–22 · Worked example and concept check
Before each click of "One vada pav", ask which component the sale reaches next. Then
the concept check. Answer *B, ETL*. Students who pick *A* think the source should be
changed: possible in principle, but the till works fine for its own job, and changing
every source system is far costlier than one rule in ETL. *C* and *D* fix it too late,
once per report or per person.

=== 22–27 · The pyramid, passive and active
Vercellis's Figure 1.3, bottom to top: data sources; warehouse and marts (where
multidimensional cube analysis happens); data exploration; data mining; optimisation;
decisions. Stress two things:

- *Passive vs active* (§1.4). Exploration is passive: the decision maker brings a
  hypothesis and the tools confirm or reject it. Data mining and optimisation are
  active: they find patterns nobody asked about, or pick the best of many options.
- *Decisions stay with people.* The top of the pyramid is the decision maker, who may
  adjust what the models recommend using information the models never saw.

Click on "Passive and active" for the roles: database administrators at the bottom,
analysts in the middle, decision makers at the top.

=== 27–37 · Activity: Draw the architecture
Groups of four, eight minutes. Leave the material slide up while groups work (and
send the "Draw the architecture" message if you use a class WhatsApp group). Walk round; the common trouble is where the dashboard goes (see the
answers). With two minutes left, pick a group whose drawing has a choice worth
discussing and have one member draw it on the board skeleton.

=== 37–42 · Mathematical models
Vercellis (§1.3): a BI system gets its answers from models, which can be as simple as
a total or as advanced as an optimisation. The rational approach has three steps:
objectives and performance indicators; a model linking *control variables* (what you
decide), *parameters* (what you don't control) and the indicators; then *what-if*
analysis. Read the puff example across the table.

On "What a model gives you", one item per click: understanding, memory (the knowledge
outlives the person who built the model), reuse.

=== 42–48 · The BI cycle and its concept check
Vercellis §1.4.1: analysis, insight, decision, evaluation, then back to analysis. Read
the Thane column; the class has seen every step of it already. Insight is where
information becomes knowledge, which ties back to L1. Evaluation should use indicators
beyond money alone, such as visits and member returns. BI's contribution is a faster
loop.

Concept check: answer *D, evaluation*. Students who say *A* are half right: if the
evaluation shows lunch hasn't recovered, that starts the next analysis.

=== 48–54 · Enabling factors, the myth, and building a BI system
Vercellis §1.4.2: technologies, analytics, people. Spend the time on _people_: a
company with the same tools but staff willing to act on the numbers does better. Then
the myth, with a show of hands first.

"Building one" summarises §1.4.3's four phases. Mention the cheap prototype in
planning: it exposes mismatches between what was asked for and what is needed before
the expensive work starts. L6 covers the same idea for DSS development, so keep this
short.

=== 54–60 · Recap, doubts and the closing question
Read the three lines, take doubts, then click for the closing question and ask two
students.

== Answers

=== Activity: Draw the architecture

#table(
  columns: (8mm, 1fr, 36mm, 34mm),
  table.header[][System][Component][Pyramid level],
  [1], [Till system in each café], [Data source (internal)], [Data sources],
  [2], [Loyalty app's database], [Data source (internal)], [Data sources],
  [3], [IMD rainfall forecasts], [Data source (external)], [Data sources],
  [4], [Nightly job: clean café codes, load bills], [ETL], [Between sources and warehouse],
  [5], [Central sales warehouse], [Data warehouse], [Warehouse and marts],
  [6], [Marketing mart], [Data mart], [Warehouse and marts],
  [7], [Weekly churn model], [BI method], [Data mining (active)],
  [8], [Area manager's Monday dashboard], [BI method, delivered], [Data exploration (passive)],
)

A correct drawing: 1, 2 and 3 → 4 → 5 → 6 → 7, and 5 → 8.

The arguments worth having in the debrief:

- *Where does 8 get its data?* Strong groups notice the list has no operations mart
  and add one between 5 and 8, as on the architecture slide. Drawing 5 → 8 directly is
  acceptable.
- *Is 4 a pyramid level?* No. ETL is the process that fills the warehouse; in Vercellis's
  Figure 1.2 it sits between the sources and the warehouse.
- *Is the dashboard "decisions"?* No. It shows information; the area manager decides.

=== Concept checks
- *Which component fixes it?* B, ETL. Reasoning in "Talking points", 15–22.
- *Which phase is this?* D, evaluation. Reasoning in "Talking points", 42–48.

=== Closing question
"Monday's dashboard still shows Saturday's sales. Which component do you check first,
and why?" Answered as a 2-mark question:

#aside(title: [Model answer])[
  ETL, the nightly load. The dashboard works and shows older data correctly, so the
  newest data never reached the warehouse: Sunday night's extract or load most likely
  failed.
]

- 1 mark: ETL, or the nightly extract and load.
- 1 mark: the reasoning that older data displays correctly, so the problem is new data
  arriving, not the warehouse or the dashboard.

== Misconceptions to watch for

#table(
  columns: (1fr, 1fr),
  table.header[What students say][How to answer],
  ["A data warehouse is a backup of the operational database."], [It holds data from _many_ sources, cleaned and integrated, organised for analysis rather than for running transactions.],
  ["ETL just copies data."], [The T is the hard part: making codes, formats and units consistent across systems that were never designed to fit.],
  ["Optimisation is the top of the pyramid."], [Decisions are, and they belong to people (Vercellis §1.4).],
  ["Active means the system decides by itself."], [Active means the model finds patterns or the best option without being given a hypothesis. A person still decides.],
  ["Models have to be complicated to count."], [A total or a percentage is a model too. What matters is writing down how the problem works.],
)

== If time runs short or long

*Short:* cut "Building one: four phases" (3 minutes) and shorten "What a model gives
you" to one sentence per point. Don't cut the activity or the worked example.

*Long:* show the three departments where Vercellis says BI is mostly used (§1.4,
Figure 1.4): marketing and sales, logistics and production, accounting and control.
Ask the class for one Kettle & Kulhad decision from each.

== Reading for students

The same list is on the lecture's last slide.

- *Vercellis (2009)*, §1.3–1.4, pp. 8–17: Mathematical models; architecture; the pyramid; the BI cycle
- *Vercellis (2009)*, §3.1–3.2, pp. 45–55: Optional: data warehouses and ETL in more depth
