#import "style.typ": *

= L41 · Course conclusion

#at-a-glance(
  ([Syllabus], [Course conclusion: recap of modules, outcomes, applications and summarization]),
  ([Outcome], [CO1–CO6]),
  ([Sources], [The whole course. New material only from Vercellis (2009) §1.4 "Business intelligence architectures" (pp. 9–11, Figure 1.2) and §1.4.1 "Cycle of a business intelligence analysis" (pp. 11–13, Figure 1.5)]),
  ([Students will], [connect the six modules into one story from data to decision; match each course outcome to the lectures that built it; outline an exam answer that draws on several modules]),
  ([Before class], [The activity's material is on the slide after its red slide. Optionally, keep the "Trace one decision" message ready to send to a class WhatsApp group (WhatsApp messages, end of this manual). Groups of four. Nothing to print]),
  ([Not from the books], [Thane's weekly lunch sales (₹181,000 a week in February, ₹125,000 from 4 March) are chosen to match L1's figures: lunch down 31%, about 40% of Thane's sales, so the café is down 12%. The 600 flagged members, the exam question and its marking, and the five-part answer structure are this course's own. The course outcomes are the syllabus's six, in its own verbs (Execute, Design and apply, Perform, Apply, Implement, Analyze), lightly shortened and without its sports metaphors ("like a floor general", "championship-level"). The syllabus's module table maps Module 6 to CO5, yet CO6 (BI applications in management, inventory, production, logistics, finance, marketing and enterprise operations) is what L37–L40 teach, so their slides show CO5 · CO6 and this table credits CO6 to them]),
)

== The plan

#table(
  columns: (17mm, 1fr, 30mm),
  table.header[Minutes][Slides][Device],
  [0–5], [One question from each module], [Warm-up],
  [5–8], [Back to Thane · By the end of this lecture], [Case hook, predict, objectives],
  [8–17], [The course on one page · Where each module sits · Course outcomes], [Diagrams, teaching],
  [17–26], [The Thane question, answered · Which module?], [Worked example with chart, concept check],
  [26–40], [Trace one decision, then its material slide], [Activity (groups of four)],
  [40–45], [The cycle, not a line · Which method?], [Diagram, concept check],
  [45–54], [Exam practice · Writing a 10-mark answer], [Exam practice, teaching],
  [54–55], [Myth or reality?], [Myth],
  [55–60], [The course in three lines · Read before the next lecture], [Recap, closing question, reading],
)

== Board work

At minute 5, write the founder's L1 message: *"Thane is down 12% in March. Why? I need
it by Friday."* Under it, collect the class's predictions of how the team would answer
now. Return to it at minute 17 and tick off each step as the worked example reaches it.

During the activity, draw a six-row grid (Modules 1 to 6) with three columns, (a),
(b) and (c), and fill one cell from each group in the debrief.

== Talking points

=== 0–8 · Warm-up and hook
One question each from Modules 1, 5, 3 and 4; Module 6 is still fresh. The hook
closes the loop on L1, where the founder's question could only be answered by
intuition and a few queries. Let several students answer the prediction before moving
on; the worked example is the answer.

=== 8–17 · The course as one system
Before showing the course map, ask for one thing each module added to Kettle & Kulhad
(the note on the slide). Then the architecture: L2's figure, with each module placed
where it did its work: ERP among the sources (L37), ETL (L2) and preparation (Module
4), the warehouse (L2, L14), reports and OLAP (Module 3), models (Module 2's
representations, Module 5's learning), and the decision itself (Module 1; the
applications in L38–L40). Tools (L35–L36) span the whole row. The outcomes table
then names what each module built.

=== 17–26 · The Thane question, and the first check
Walk down the four steps with the chart. The bars show weekly lunch sales; the drop
comes in one week, the week the food court opened, and stays. Each step names its
module, so students see the course as one method, not six topics.

Concept check: answer *B*.

=== 26–40 · Activity
Groups of four, ten minutes, then four minutes of debrief: take Module 1 from one
group, Module 2 from the next, and so on, filling the board grid. Leave the material
slide up while groups work (and send the message if you use a class WhatsApp group).

=== 40–45 · The cycle, and the second check
§1.4.1: every BI analysis follows a cycle of analysis, insight, decision and
evaluation. Evaluation measures the decision's effect and so starts the next analysis.
Map the Thane story onto it: the four-week dashboard is the evaluation.

Concept check: answer *C*.

=== 45–54 · Exam practice
Give five minutes to outline the answer in pairs, then reveal the marking table.
Then the answer structure: define, draw, work, apply, compare. Each lecture's "in
three lines" slide is a ready-made set of points to revise from.

=== 54–60 · Myth, recap and close
The myth, the three lines and the closing question, taken aloud from three or four
students. The reading slide lists where each module's material is in the books.

== Answers

=== Activity: Trace one decision

Any sound line per module earns credit; these are model answers.

#table(
  columns: (16mm, 1fr, 1fr, 1fr),
  table.header[][(a) The 41st café][(b) Win-back vouchers][(c) Diwali puffs],
  [M1], [Strategic, unstructured; the founder (L4)], [Tactical, semi-structured; the marketing head], [Operational, structured; the kitchen head],
  [M2], [Regression of a café's sales on footfall, rent and competitors (L12)], [Probability: the chance a member leaves, by Bayes (L11)], [A process model of the kitchen's day (L10); demand as a function of the day (L12)],
  [M3], [Sales by area on a map or crosstab (L15, L16)], [A list of flagged members, burst to each café manager (L19)], [The kitchen sheet, scheduled every night (L19)],
  [M4], [Add external data (rents, population); fill gaps (L21)], [Clean the member table; derive days since last visit; standardize (L21–L23)], [Flag festivals and holidays, a feature extraction (L22); treat outliers such as strike days (L25)],
  [M5], [Cluster existing cafés' catchments to find a similar one (L31)], [A churn classifier and a threshold (L28–L30)], [Association rules for puff combos (L33); the forecast itself is L8's],
  [M6], [Check: the new café against its forecast after three months], [Check: churn among flagged members with and without the voucher], [The production plan within capacity (L39); check wastage against stock-outs],
)

=== Concept checks
- *Which module?* B: Module 4, a treatment for missing values.
- *Which method?* C: association rules.

=== Exam practice
The marking table on the slide is the scheme. A full answer draws the architecture
for (a), names at least three preparation steps with a reason each for (b), and in
(c) names the forecast, the capacity constraint and a held-out test period, with
wastage and stock-outs as the two errors to trade off (L29's costs).

=== Closing question
"Which lecture changed how you think about data, and why?" Not marked: take three or
four answers aloud. Good answers name a lecture and a before-and-after: "I thought
accuracy was enough; L29 showed a missed leaver costs more than a wasted voucher."

== Misconceptions to watch for

#table(
  columns: (1fr, 1fr),
  table.header[What students say][How to answer],
  ["The modules are separate topics."], [They are steps of one system (the architecture slide).],
  ["The model is the end of BI."], [The decision, and checking it, is the end (the cycle).],
  ["Missing data is a reporting problem."], [It is preparation, before any report or model (the first check).],
  ["Any method fits any question."], [The question decides: a target means classification; items together means rules (the second check).],
  ["Long answers score more."], [Ten clear points with a diagram score more (the answer structure).],
)

== If time runs short or long

*Short:* skip "The cycle, not a line" (3 minutes) and give the debrief from two groups
only. Keep the exam practice.

*Long:* a second exam question to outline: "Compare classification and clustering,
with a Kettle & Kulhad example of each." Expect a table: target or no target,
training and test or no test, evaluation by confusion matrix or by silhouette, and
the churn model against the member segments.

== Reading for students

The same list is on the lecture's last slide.

- *Vercellis (2009)*, ch. 1–2, 6–7, 10–14: Modules 1, 4, 5 and 6
- *Grossmann & Rinderle-Ma (2015)*, ch. 2: Module 2
- *Sharda, Delen & Turban (2014)*, ch. 1, 3–5: Modules 3 and 6
