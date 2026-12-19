#import "style.typ": *

= Module 3 at a glance

*Reporting and Authoring.* Seven hours, all mapped to *CO3*: data provisioning,
reporting, visualisation and dashboards. The syllabus names report types and
features in the vocabulary of IBM Cognos, so the concepts come from Sharda, Delen &
Turban (2014) and Grossmann & Rinderle-Ma (2015), and the IBM guides show how each
is built. Students have no Cognos licence and the course has no lab hours: activities
are done on paper, and Cognos appears only as walkthroughs on the slides.

#table(
  columns: (12mm, 1fr, 18mm, 52mm),
  table.header[][Lecture][Syllabus][Main sources],
  [L14], [Business reports and their data], [3.1], [Sharda §4.2, §3.6; Grossmann §3.4.1],
  [L15], [List, crosstab and statistics reports], [3.1], [IBM Reporting Guide ch. 3, 5; Official Guide ch. 13],
  [L16], [Chart, map and financial reports], [3.1], [Sharda §4.4; Kimball ch. 7; Schedule III; IBCS],
  [L17], [Grouping, sorting, filtering and calculations], [3.2], [Official Guide ch. 10; Reporting Guide ch. 11, 13],
  [L18], [Conditional formatting, summaries and drilling], [3.2], [Reporting Guide ch. 11–12, 16, 20],
  [L19], [Running and scheduling reports], [3.3], [Official Guide ch. 5; Reporting Guide ch. 17],
  [L20], [Output formats; Module 3 recap], [3.3], [Reporting Guide ch. 2, App. B],
)

The running thread is Kettle & Kulhad's *Monday report pack* for area managers: it
starts in L14 as a list of bills and ends in L20 as a scheduled pack, burst to the
four area managers, with drilling on screen.

= L14 · Business reports and their data

#at-a-glance(
  ([Syllabus], [3.1: building reports with relational vs multidimensional data models]),
  ([Outcome], [CO3]),
  ([Sources], [Sharda, Delen & Turban (2014) §4.2 "Business Reporting Definitions and Concepts" (pp. 169–175) and §3.6 on OLAP (pp. 139–142); Grossmann & Rinderle-Ma (2015) §3.4.1 "Table Formats and OLAP" (pp. 100–104); IBM, Cognos Analytics 11.1 Reporting User Guide, ch. 1, "Relational and dimensional reporting styles" (pp. 13–15)]),
  ([Students will], [explain what a business report is and the parts of a reporting system; tell OLTP from OLAP; describe facts, dimensions, the cube and its operations; choose a relational or dimensional reporting style for a question]),
  ([Before class], [The activity's material is on the slide after its red slide. Optionally, keep the "List or crosstab?" message ready to send to a class WhatsApp group (WhatsApp messages, end of this manual). Nothing to print]),
  ([Not from the books], [The four cafés' weekly sales and the 11,200 bills; the "net sales" scenario; the Kettle & Kulhad examples of each report kind and OLAP operation; the eight report requests. The Kimball quotation is taken from Grossmann, who cites it. The relational-against-dimensional table condenses IBM's longer table of guidelines]),
)

== The plan

#table(
  columns: (17mm, 1fr, 30mm),
  table.header[Minutes][Slides][Device],
  [0–4], [What do you remember from Modules 1 and 2?], [Warm-up],
  [4–8], [Which café fell behind? · By the end of this lecture], [Case hook, predict, objectives],
  [8–22], [What a business report is · Three kinds of management report · Inside a reporting system · Which part failed?], [Teaching, diagram, concept check],
  [22–34], [Two jobs for data: OLTP and OLAP · Facts and dimensions · The cube and its operations], [Teaching, diagram],
  [34–45], [Same bills, two reports · Relational or dimensional style? · Which style fits?], [Worked example, concept check],
  [45–55], [List or crosstab?, then its material slide], [Activity (pairs)],
  [55–56], [Myth or reality?], [Myth],
  [56–60], [L14 in three lines · Read before the next lecture], [Recap, doubts, closing question, reading],
)

== Board work

At minute 4, write *A: every bill* and *B: 16 cells* and tally the show of hands. Return
to it at minute 34.

At minute 22, write the five OLAP operations down one side (*slice, dice, drill down,
roll up, pivot*) and keep them up; the activity's last question uses them.

At minute 45, draw two columns, *List* and *Crosstab*, for the activity debrief.

== Talking points

=== 0–8 · Warm-up and hook
Four questions reaching back to L2, L12 and L13; the ETL question sets up today's
reporting system. Then the hook: most students say B, but some defend A ("she can
check anything"). Don't settle it; the worked example does.

=== 8–22 · Business reports
Sharda §4.2. A report is any document made to carry information to whoever needs it,
recurring or ad hoc; Sharda's five purposes are on the slide with café examples. His
test of a good report is *clarity, brevity, completeness and correctness*.

The three kinds of management report (Sharda, after Hill): metric management (KPIs
inside, service-level agreements outside), dashboards, and balanced scorecards
(Kaplan and Norton's four perspectives). Name them only; Sharda §4.6–4.9 has the
detail, and L16 returns to dashboards briefly.

The reporting system: Sharda's seven components. Walk the U on the slide: tills to
supply to ETL to storage, then business logic and publication; *assurance* covers the
whole chain. Link back to L2's architecture.

Concept check: answer *C*. The trap is *B*: students blame ETL for any wrong number.
Ask: was the data wrong, or the definition?

=== 22–34 · Relational and multidimensional data
Sharda §3.6 Table 3.5: OLTP runs the business, OLAP analyses it, and each needs the
other. Grossmann §3.4.1: Kimball's facts and dimensions, with hierarchies inside each
dimension, so a report can roll up and drill down. A star schema keeps one table per
dimension; Grossmann contrasts it with the snowflake schema, which splits each
dimension by level (mention only).

The cube: a metaphor, not a 3D object; it can have any number of dimensions. Read the
five operations with the café examples. Drilling gets its own lecture (L18).

=== 34–45 · The worked example and reporting styles
Build the example one click at a time. At step 4, return to the board tally: B wins
for *this* question. Then ask when A wins: when someone must check individual bills,
which is the next check.

IBM's guide makes the same split: relational style for lists, dimensional style for
crosstabs, chosen by how you think about the data and the question. Both read the
same warehouse.

Concept check: answer *B*.

=== 45–60 · Activity, myth, recap and reading
Pairs, eight minutes, then two minutes of debrief: take one request at a time and
write it under *List* or *Crosstab*. Leave the material slide up while pairs work (and
send the message if you use a class WhatsApp group). Then the myth, the three lines,
the closing question and the reading slide.

== Answers

=== Activity: List or crosstab?

#table(
  columns: (7mm, 22mm, 1fr, 32mm),
  table.header[][Report][Rows (and columns)][Next],
  [1], [List], [Cancelled bills: time, staff member, amount, items; filtered to Dadar, yesterday, cancelled], [Sort by staff member],
  [2], [Crosstab], [Regions down, quarters across, ₹ sales in the cells], [Drill down to areas and cafés, or to months],
  [3], [Crosstab], [Cafés down, snacks across, quantities in the cells, totals for the kitchen], [Roll up to totals; slice one café],
  [4], [List], [Members: name, join date, consent; filtered to October], [Filter by consent],
  [5], [Crosstab], [Cafés down, days of the week across, average bill], [Drill down to hours; pivot],
  [6], [List], [Failed payments: time, café, amount, bank; filtered to last week], [Sort by amount, filter by bank],
  [7], [Crosstab], [Drinks down, months across, cups; Mumbai and Pune as a second column level, or as a slice], [Slice to one city; pivot],
  [8], [List], [Staff: café, course, due date; filtered to overdue], [Sort by café or due date],
)

Accept a well-argued alternative. Request 3 can be a list grouped by café if the
kitchen packs café by café. Request 6 becomes a crosstab only if the question changes to
"which bank fails most?". The rule to draw out: requests that say *every* or *with its*
are lists; requests that say *by* twice are crosstabs.

=== Concept checks
- *Which part failed?* C: business logic.
- *Which style fits?* B: a filtered list.

=== Closing question
"Name one Kettle & Kulhad report that should be a list, and one that should be a
crosstab, and say why." Answered as a 2-mark question:

#aside(title: [Good answers])[
  A list: today's cancelled bills, or members whose birthday is this week, because each
  row will be acted on one by one. A crosstab: sales by café by month, or cups by drink
  by city, because the reader compares totals across two dimensions.
]

- 1 mark: a sensible list and a sensible crosstab.
- 1 mark: a reason based on the question (individual rows against totals compared
  across dimensions).

== Misconceptions to watch for

#table(
  columns: (1fr, 1fr),
  table.header[What students say][How to answer],
  ["The wrong number must be an ETL problem."], [Ask whether the data or the definition is wrong; definitions are business logic (the first check).],
  ["A cube has three dimensions."], [It is a metaphor; a cube can have any number of dimensions.],
  ["OLAP replaces the transaction database."], [OLAP reads what OLTP records; each needs the other.],
  ["A crosstab is just an Excel pivot table."], [It looks like one; dimensional data adds hierarchies, so the report can roll up and drill down.],
  ["A good report shows everything."], [A report serves one decision; detail belongs a drill-down away (the myth).],
)

== If time runs short or long

*Short:* cut "Three kinds of management report" (4 minutes); L16 returns to
dashboards. Keep the worked example and the activity.

*Long:* ask pairs to sketch a star schema for the app's orders: facts (order value,
minutes until ready) and dimensions (member, café, time, channel), with one hierarchy
each.

== Reading for students

The same list is on the lecture's last slide.

- *Sharda, Delen & Turban (2014)*, §4.2, pp. 169–175: what a business report is; kinds
  of report; the reporting system
- *Sharda, Delen & Turban (2014)*, §3.6, pp. 139–142: OLTP and OLAP; the cube and its
  operations
- *Grossmann & Rinderle-Ma (2015)*, §3.4.1, pp. 100–104: facts and dimensions; star
  schema; roll up, drill down, slice, dice
