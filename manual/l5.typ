#import "style.typ": *

= L5 · From information systems to decision support systems

#at-a-glance(
  ([Syllabus], [1.2: evolution of information systems; definition of DSS. DSS development is in L6]),
  ([Outcome], [CO1]),
  ([Sources], [Vercellis (2009) §2.3 "Evolution of information systems" and §2.4 "Definition of decision support system" (pp. 35–40)]),
  ([Students will], [trace how information systems grew from data processing to BI and the problem each step solved; define a DSS and name its components; explain what sets a DSS apart from a report or an information system]),
  ([Before class], [The activity's material is on the slide after its red slide. Optionally, keep the "Take the roster helper apart" message ready to send to a class WhatsApp group (WhatsApp messages, end of this manual). Nothing to print]),
  ([Not from the books], [Kettle & Kulhad's own history in the "At Kettle & Kulhad" column; the roster helper, its IPL-night forecast and the staff names. "Transaction processing" is the usual name for what Vercellis calls data processing]),
)

== The plan

#table(
  columns: (17mm, 1fr, 30mm),
  table.header[Minutes][Slides][Device],
  [0–4], [What do you remember from L3 and L4?], [Warm-up],
  [4–6], [The 6 pm problem · By the end of this lecture], [Case hook, objectives],
  [6–12], [From data processing to BI · What each step solved], [Teaching, timeline],
  [12–15], [Which kind of system?], [Concept check],
  [15–19], [Why reports weren't enough], [Teaching, reveal],
  [19–24], [Decision support system, defined · Inside the roster helper], [Teaching, diagrams],
  [24–29], [Andheri plans next Friday], [Worked example],
  [29–34], [What a DSS should be], [Teaching],
  [34–37], [Which component answers it?], [Concept check],
  [37–41], [Myth or reality? · What a DSS gives an organisation], [Myth, teaching],
  [41–53], [Take the roster helper apart, then its material slide], [Activity (groups), debrief],
  [53–60], [L5 in three lines · Read before the next lecture], [Recap, doubts, closing question, reading],
)

== Board work

At minute 19, draw the three boxes of the basic DSS on the board, *Data*, *Models*
and *Interface*, joined to a stick figure for the decision maker. Add *Knowledge* as a
fourth box when "Inside the roster helper" comes up. The activity debrief writes the
feature numbers into these four boxes.

== Talking points

=== 0–6 · Warm-up and hook
Four questions across L3 and L4. Then the hook: Andheri's 6 pm rush from L4 needs
the right people on shift as well as a second urn, and forty managers spend two hours
each a week building rosters by hand. The founder doesn't want another report; she wants help _deciding_. That
distinction is the lecture.

=== 6–15 · How information systems evolved
Vercellis §2.3, left to right along the timeline:

- *Data processing* (from the 1950s): automating routine operations for efficiency.
- *Management information systems* (1970s): regular information for managers, held
  back by mainframes, character terminals and a centralised IT department with long
  delays.
- *Personal computers and end-user computing* (late 1980s): managers built their own
  spreadsheets and local databases. Vercellis calls these the true ancestors of
  today's BI.
- *Decision support systems* appear in the same period.
- *Executive information systems* (late 1980s): passive, quick access to information
  for top managers' unstructured decisions.
- *Data warehouses and marts* (1990s): analysis separated from operational systems.
- *Business intelligence* (late 1990s): the umbrella term (L1).

"What each step solved" puts the same history into Kettle & Kulhad's terms; ask the
class which row they recognise from their own families' businesses or part-time jobs.

Concept check: answer *A*. The till records transactions. The report built _from_
those records is the MIS; nothing in the till helps anyone choose.

=== 15–19 · Why reports weren't enough
One point per click (Vercellis §2.4): MIS often didn't deliver timely, flexible
information; the models of the time suited single-objective operational decisions;
but most managers' decisions are semi-structured. The boxed roster example is the
argument in one sentence.

=== 19–29 · What a DSS is, and the worked example
Read the definition slowly: *interactive*, *data and models*, *semi-structured and
unstructured*. Each word excludes something: a printed report isn't interactive; a
dashboard of data alone has no models; a structured decision can be automated
without a DSS.

"Inside the roster helper" is Vercellis's Figure 2.9 in the case's terms: data
management fed by the warehouse (which is fed by operational and external sources),
model management with a standard model (the forecast) and an external one (the
optimiser), the interface, and knowledge management.

Worked example: before each click, ask which component does the next step. Step 4 is
the one to stop on: the manager changes the plan and asks a what-if, which is the
interaction that sets a DSS apart from a report.

=== 29–41 · Features, concept check, myth and advantages
The five features (§2.4). Stress the second: *models are what set a DSS apart from a
simple information system*. Vercellis says so in nearly those words.

Concept check: answer *B*. Students who pick *C* are half right, and it's worth
saying so: the interface carries the question and shows the answer, but the model
computes it.

The myth comes straight from Vercellis's first feature: a DSS aims at effectiveness,
and he notes it may take a decision maker _more_ time. The advantages slide is
Vercellis's list of nine; read it quickly.

=== 41–53 · Activity and debrief
Groups of four, eight minutes. Leave the material slide up while groups work (and send the message
if you use a class WhatsApp group). For the
debrief, write each number in the board's four boxes as groups call them out. Spend
the time on 6 and 8 (see the answers).

=== 53–60 · Recap, doubts and the closing question
Read the three lines, take doubts, click for the closing question, and ask two
students.

== Answers

=== Activity: Take the roster helper apart

#table(
  columns: (8mm, 1fr, 34mm),
  table.header[][Feature][Component],
  [1], [Bills per hour from the operations mart], [Data],
  [2], [Staff availability and leave, from payroll], [Data (operational source)],
  [3], [IPL schedule and festival dates], [Data (external source)],
  [4], [Forecast of customers per hour], [Models (standard)],
  [5], [Cheapest-roster optimiser], [Models (external)],
  [6], [Drag shifts and watch the queue estimate], [Interface #super[\*]],
  [7], [Managers' notes on local patterns], [Knowledge],
  [8], [Record of who changed what and why], [Data #super[\*]],
)

#super[\*] The ones worth discussing:

- *6* is the interface, but the queue estimate it shows comes from a model: the two work
  together on every what-if. It also shows the _flexibility_ feature: the manager adapts
  the plan rather than accepting it.
- *8* is stored as data, and the bonus answer is *organisational role*: a DSS keeps
  track of the analysis and information behind a decision (Vercellis §2.4). Accept
  "interface" for the component if a group argues the log is part of how users work
  with the system.

=== Concept checks
- *Which kind of system?* A, data processing. Reasoning in "Talking points", 6–15.
- *Which component answers it?* B, model management. Reasoning in "Talking points",
  29–41.

=== Closing question
"What makes a DSS different from a report?" Answered as a 2-mark question:

#aside(title: [Model answer])[
  A report presents information. A DSS is interactive and combines data with models,
  so the decision maker can compare alternatives and ask what-if questions for a
  semi-structured or unstructured decision.
]

- 1 mark: models (or what-if analysis, or comparing alternatives).
- 1 mark: interactive use, for semi-structured or unstructured decisions.

== Misconceptions to watch for

#table(
  columns: (1fr, 1fr),
  table.header[What students say][How to answer],
  ["A dashboard is a DSS."], [Without models and interaction for a decision, it's an information system. Models set a DSS apart.],
  ["A DSS decides for you."], [It supports the decision maker, who adapts its proposals; the definition says "helps".],
  ["A DSS makes decisions faster."], [It aims at better decisions and may take more time (the myth slide).],
  ["MIS and DSS are the same thing."], [An MIS reports; a DSS helps choose between alternatives with models.],
  ["An executive information system is an advanced DSS."], [EIS gave top managers quick, passive access to information; it had no models for choosing.],
)

== If time runs short or long

*Short:* cut "What a DSS gives an organisation" (2 minutes) and run "What each step
solved" quickly, reading only the DSS and data warehouse rows. Keep the worked example
and the activity.

*Long:* ask groups to design one more feature for the roster helper and say which
component it belongs to. Good answers: a weather feed (data), a model of how rain
changes demand (models), a warning when a roster breaks labour rules (interface).

== Reading for students

The same list is on the lecture's last slide.

- *Vercellis (2009)*, §2.3–2.4, pp. 35–40: How information systems evolved; what a DSS is
- *Sharda, Delen & Turban (2014)*, ch. 1: Optional: DSS and BI frameworks
