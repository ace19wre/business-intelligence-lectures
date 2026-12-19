#import "style.typ": *

= L6 · Building a DSS, how decision makers decide, and the Module 1 recap

#at-a-glance(
  ([Syllabus], [1.2: DSS development; common strategies and approaches of decision makers. Plus the Module 1 recap]),
  ([Outcome], [CO1]),
  ([Sources], [Vercellis (2009) §2.5 "Development of a decision support system" (pp. 40–43) and §2.2.4 "Approaches to the decision-making process" (pp. 33–35)]),
  ([Students will], [describe the phases of developing a DSS and why DSS projects succeed or fail; compare rational and political approaches, and absolute and bounded rationality; connect the ideas of Module 1 and answer an exam question on them]),
  ([Before class], [The activity's material is on the slide after its red slide. Optionally, keep the "Plan the kitchen DSS" message ready to send to a class WhatsApp group (WhatsApp messages, end of this manual). Nothing to print]),
  ([Not from the books], [The central kitchen case and its numbers; "satisficing" (Herbert Simon's term, not used by Vercellis); the three biases slide, from behavioural decision research and marked on the slide as beyond the syllabus; the exam question and marking scheme]),
)

== The plan

#table(
  columns: (17mm, 1fr, 30mm),
  table.header[Minutes][Slides][Device],
  [0–4], [What do you remember from L4 and L5?], [Warm-up],
  [4–6], [11 pm at the central kitchen · By the end of this lecture], [Case hook, objectives],
  [6–11], [Four phases of DSS development], [Teaching, diagram],
  [11–14], [Build it in small pieces], [Teaching, reveal],
  [14–18], [Why DSS projects succeed or fail], [Teaching],
  [18–21], [What went wrong?], [Concept check],
  [21–31], [Plan the kitchen DSS, then its material slide], [Activity (groups)],
  [31–34], [One answer: the kitchen DSS], [Debrief],
  [34–38], [Two approaches to deciding], [Teaching],
  [38–42], [Absolute or bounded rationality?], [Teaching],
  [42–44], [Which kind of rationality?], [Concept check],
  [44–46], [Beyond the syllabus: three traps], [Teaching (cut first)],
  [46–49], [Module 1 on one page], [Recap, concept map],
  [49–56], [Exam practice], [Exam-style question, reveal],
  [56–60], [L6 in three lines · Read before the next lecture], [Recap, doubts, closing question, reading],
)

== Board work

Write the four development phases across the board at minute 6, each with its
question: *Planning: why? · Analysis: what, who, when, how? · Design: how will it
work? · Implementation: build, test, install*. Leave space under each: the activity
debrief writes groups' answers there.

At minute 46, clear the rest of the board for the Module 1 map. Write L1 to L6 as six
boxes and ask the class for the links before showing the slide.

== Talking points

=== 0–6 · Warm-up and hook
Four questions across L4 and L5. Then the central kitchen: every night at 11 pm one
person decides how much of six items to make for forty cafés, from memory and a
notebook, and about ₹18,000 of food is thrown away on an average day. The founder
wants a DSS. Today is about _how_ to build one, and why so many fail.

=== 6–21 · Developing a DSS
Vercellis §2.5. Unlike office software, a DSS usually can't be bought ready-made; it
needs a project. The four phases, each with its question:

- *Planning:* why build it? A feasibility study sets objectives, users, benefits, time
  and cost. Vercellis notes the benefit is usually better decisions, which are hard to
  value in advance.
- *Analysis:* what should it do, and who will use it, when and how? This includes
  mapping the current decision process and checking what data exists.
- *Design:* how will it work? Architecture, screens and reports, and the make-or-buy
  choice.
- *Implementation:* build, test, install, and manage the change, so that nobody feels
  excluded and rejects the system.

The dashed arrows on the diagram are revisions: a phase can send the project back to
an earlier one.

"Build it in small pieces": rapid prototyping, one point per click. The boxed timeline
is a concrete prototype plan for the kitchen.

"Why DSS projects succeed or fail": Vercellis's three critical factors. Spend the time
on *involvement*: the classic failure is treating a DSS as an IT project and leaving
out the people who will use it.

Concept check: answer *B*. If students pick *D*, point out that Vercellis says cost is
rarely the issue: better decisions usually pay for the system.

=== 21–34 · Activity and debrief
Groups of four, eight minutes. Leave the material slide up while groups work (and send the message
if you use a class WhatsApp group). For the
debrief, take one answer per phase from different groups and write them under the
board headings. Then show "One answer: the kitchen DSS" as a model to compare with,
not as the only right answer.

=== 34–46 · Approaches of decision makers
Vercellis §2.2.4, held back from L4 for this lecture.

*Rational vs political-organisational.* The rational decision maker sets criteria and
compares options; the political-organisational one works more instinctively,
negotiating without clear alternatives or criteria. Make the slide's point about
support: a DSS helps the first actively and passively, the second only passively.

*Absolute vs bounded rationality*, both within the rational approach. Absolute: every
indicator converts to one figure (usually money), so an optimisation model finds the
best. Bounded: criteria can't be merged, so an option is accepted if each indicator
meets its threshold. Vercellis says most decisions in companies are of this kind.
Mention that Herbert Simon, whose phases students met in L4, called it "satisficing".

Concept check: answer *B*. Students who choose *D* think "not optimising" means "not
rational"; thresholds are a rational method.

"Beyond the syllabus" is optional. If time allows, read one row and ask for a
Kettle & Kulhad example of the others.

=== 46–56 · Module 1 map and exam practice
Ask the class for one link between any two lectures before showing the map; write
the links on the board. Then the slide.

Exam practice: read the question, give four minutes to outline an answer in
notebooks, then click for the marking points. Ask two or three students how many
marks their outline would earn. Point out the common loss: a diagram with no labels,
or no example.

=== 56–60 · Recap, doubts and the closing question
Read the three lines, take doubts, click for the closing question and ask two or three
students. There's no single answer; the point is to hear Module 1 ideas applied.

== Answers

=== Activity: Plan the kitchen DSS
The slide "One answer: the kitchen DSS" is one model. What to look for in groups'
answers:

#table(
  columns: (28mm, 1fr),
  table.header[Phase][A strong answer includes],
  [Planning], [A measurable benefit (waste down by a set share, fewer sell-outs) and who benefits],
  [Analysis], [The kitchen manager as the main user, at 11 pm; data: bills by hour and café, weather, festivals, oven capacity],
  [Design], [A screen of quantities per café and item that the manager can adjust; a reasoned build-or-buy choice],
  [Implementation], [A small first prototype (one item, a few cafés) and the kitchen manager involved from the start],
)

Weak answers to correct: an implementation plan that starts with all forty cafés and
all items (no prototype), and any plan where the kitchen manager first sees the system
at launch.

=== Concept checks
- *What went wrong?* B, involvement. Reasoning in "Talking points", 6–21.
- *Which kind of rationality?* B, bounded. Reasoning in "Talking points", 34–46.

=== Exam practice
"Define a decision support system. Explain its structure with a neat diagram and an
example." (5 marks)

#aside(title: [Marking points])[
  - *1 mark:* definition: an interactive computer system that helps decision makers
    combine data and models to solve semi-structured and unstructured problems.
  - *2 marks:* labelled diagram: data, models and interface around the decision maker
    (one mark); knowledge management, or the data mart fed by the warehouse,
    operational and external data, as in Vercellis's Figure 2.9 (second mark).
  - *1 mark:* the role of each component.
  - *1 mark:* an example, such as a roster helper or a kitchen-planning DSS, mapped
    onto the components.
]

=== Closing question
"Which idea from Module 1 would you use first if you ran Kettle & Kulhad?" Not
marked. Good answers name an idea and say what it would change: a warehouse so every
café's numbers agree; the five phases for the next big decision; involving managers
before building any DSS.

== Misconceptions to watch for

#table(
  columns: (1fr, 1fr),
  table.header[What students say][How to answer],
  ["The IT department builds the DSS."], [IT builds it _with_ the decision makers; leaving them out is the most common cause of failure.],
  ["Build the whole system, then test it."], [Prototypes find mistakes early and cheaply, and let the project stop early if it's wrong.],
  ["Bounded rationality means irrational."], [It's rational: clear criteria with thresholds, just not one optimised figure.],
  ["A political approach is always bad."], [Many decisions involve negotiation between people; a DSS can still support them with information.],
  ["A DSS project fails because it's too expensive."], [Vercellis: cost is rarely the problem; uncertainty and lack of involvement are.],
)

== If time runs short or long

*Short:* cut "Beyond the syllabus" (2 minutes) and shorten the debrief to one answer
per phase. Keep the exam practice: it's the module's last chance to rehearse a
long answer before Test-1.

*Long:* run a second exam question aloud: "Distinguish between structured,
semi-structured and unstructured decisions, with an example of each." (L4)

== Reading for students

The same list is on the lecture's last slide.

- *Vercellis (2009)*, §2.2.4, pp. 33–35; §2.5, pp. 40–43: Approaches to deciding; developing a DSS
- *Vercellis (2009)*, ch. 1–2: To revise for Test-1: all of Module 1
