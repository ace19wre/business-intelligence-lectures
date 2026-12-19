#import "style.typ": *

= L15 · List, crosstab and statistics reports

#at-a-glance(
  ([Syllabus], [3.1: types of reports: list, crosstab, statistics]),
  ([Outcome], [CO3]),
  ([Sources], [IBM, Cognos Analytics 11.1 Reporting User Guide, ch. 3 "Lists" (pp. 57–59), ch. 5 "Crosstabs" (pp. 67–74) and ch. 11 on grouping and summaries; Volitich & Ruppert (2012), ch. 13 "Statistical Reporting Overview" (pp. 357–363)]),
  ([Students will], [build a list report with grouping, sorting and summaries; build a crosstab with nesting and totals; explain what a statistics report adds, and read a control chart]),
  ([Before class], [The activity's material is on the slide after its red slide. Optionally, keep the "Pune's weekend" message ready to send to a class WhatsApp group (WhatsApp messages, end of this manual). Nothing to print]),
  ([Not from the books], [The cancelled-bills list, the kitchen sheet, the control chart's data and the Pune weekend figures; the Kettle & Kulhad examples for each family of statistics. The guides show where control limits go but not how they are set: the usual rule is the long-run average plus or minus three standard errors, worked out from the process's own history]),
)

== The plan

#table(
  columns: (17mm, 1fr, 30mm),
  table.header[Minutes][Slides][Device],
  [0–4], [What do you remember from L12 to L14?], [Warm-up],
  [4–8], [Tonight's kitchen sheet · By the end of this lecture], [Case hook, predict, objectives],
  [8–20], [The list report · What does grouping do?], [Teaching, concept check],
  [20–33], [The crosstab report · Tonight's kitchen sheet, built], [Teaching, worked example],
  [33–44], [Statistics reports · A control chart: is the process behaving? · What does day 17 tell you?], [Teaching, chart, concept check],
  [44–54], [Pune's weekend, then its material slide], [Activity (pairs)],
  [54–55], [Myth or reality?], [Myth],
  [55–60], [L15 in three lines · Read before the next lecture], [Recap, doubts, closing question, reading],
)

== Board work

At minute 4, write the three answers to the hook (*a list · a crosstab · both*) and
tally the class. Most say "a list sorted by snack"; return to it at minute 33.

At minute 20, draw an empty crosstab and label its parts: *rows*, *columns*,
*measure* in the cells, *totals* on the edges. Keep it up for the activity.

At minute 44, write *Fri · Sat · Sun* across the top of the board for the debrief.

== Talking points

=== 0–8 · Warm-up and hook
Three questions on L14 and one on L12's standard error, which comes back with the
statistics reports. The hook: 240 lines, two questions (what to bake, what goes in
each crate). Don't answer it yet.

=== 8–20 · Lists
IBM ch. 3: a list shows detail in rows and columns; each column is a data item or a
calculation. Walk the four steps on the slide with the cancelled-bills example:
columns, *grouping* (the café's name shows once, its bills together), *sorting*
within groups, and *summaries* in group footers and an overall footer. IBM's tool can
add group and overall summaries automatically.

Concept check: answer *B*. Grouping arranges rows; it never removes or merges them.

=== 20–33 · Crosstabs
IBM ch. 5: a crosstab (or matrix) shows how three or more items relate: one down
the rows, one across the columns, a measure where they meet. Read the parts table.
IBM calls the pieces on each edge *nodes*; students don't need the term.

The worked example answers the hook: cafés down, snacks across, cafés nested in van
routes, a row total per café (its crate), subtotals per route (its van), and a bottom
row of what to bake. Return to the board tally: the answer is *both* questions in one
crosstab, which a sorted list can't give.

=== 33–44 · Statistics reports
Volitich & Ruppert ch. 13: Cognos Statistics puts IBM SPSS analyses inside a report.
Their five families are on the slide; three of them are Module 2 ideas (L11, L12), so
ask the class which lecture each came from.

The control chart: averages day by day, a centre line, and limits from the process's
own history. Inside the limits is ordinary variation; outside is a signal to
investigate. Contrast with targets: the business sets targets; the process sets its
own limits. Volitich's scenario makes the same point with shampoo: the company
accepts a pH between 4 and 6, but the chart shows whether production is steady.

Concept check: answer *B*.

=== 44–60 · Activity, myth, recap and reading
Pairs, eight minutes, then two minutes of debrief: fill in the board's crosstab with
the class. Leave the material slide up while pairs work (and send the message if you
use a class WhatsApp group). Then the myth, the three lines, the closing question
and the reading slide.

== Answers

=== Activity: Pune's weekend

Masala chai only (question 1):

#table(
  columns: (1fr, 16mm, 16mm, 16mm, 18mm),
  align: (left, right, right, right, right),
  table.header[Cups][Fri][Sat][Sun][Total],
  [FC Road], [520], [610], [580], [1,710],
  [Hinjewadi], [450], [300], [280], [1,030],
  [*Total*], [*970*], [*910*], [*860*], [*2,740*],
)

Both drinks (question 3): FC Road 2,250 (chai 1,710, cold coffee 540); Hinjewadi
1,360 (chai 1,030, cold coffee 330). By day: Friday 1,270, Saturday 1,210, Sunday
1,130. Grand total 3,610.

- *2. Nesting:* either is right with a reason. Drinks under days compares the two drinks
  day by day; drinks under cafés shows each café's mix.
- *4. Finding:* FC Road gets busier at the weekend, while Hinjewadi falls by more than a
  third (610 cups on Friday, 390 on Saturday, 360 on Sunday). Hinjewadi sits in an IT
  park whose offices close at weekends, so its weekend stock and staff can be cut.
- *5. The list:* whoever checks each line against the till, or loads it into another
  system, needs the rows, not the totals.

=== Concept checks
- *What does grouping do?* B.
- *What does day 17 tell you?* B: find the cause.

=== Closing question
"Name a Kettle & Kulhad process you would watch with a control chart, and what a point
outside the limits might mean." Answered as a 2-mark question:

#aside(title: [Good answers])[
  Minutes until an order is ready (staff absent, a machine down); the temperature of
  chai at hand-over (a cold urn); the kitchen's daily waste in kilograms (a wrong
  order, a bad batch of flour); app crashes per day (a faulty release).
]

- 1 mark: a process measured repeatedly over time.
- 1 mark: a plausible special cause for a point outside the limits.

== Misconceptions to watch for

#table(
  columns: (1fr, 1fr),
  table.header[What students say][How to answer],
  ["Grouping adds the rows up."], [It arranges them; summaries are added on top (the first check).],
  ["A crosstab is always better than a list."], [They do different jobs: rows to act on, or totals to compare.],
  ["Every high point needs action."], [Only points outside the limits; reacting to ordinary variation makes things worse.],
  ["Control limits are the targets."], [Targets come from the business; limits come from the process's own history.],
  ["Statistics reports are only for analysts."], [The author must understand the method; the reader only has to read the chart (the myth).],
)

== If time runs short or long

*Short:* on "Statistics reports", name only descriptive statistics and control charts
(3 minutes saved). Keep the worked example, the control chart and the activity.

*Long:* ask what a p chart would track at Kettle & Kulhad: the share of order-ahead
orders ready late (over 8 minutes) each day.

== Reading for students

The same list is on the lecture's last slide.

- *IBM, Cognos Analytics 11.1 Reporting User Guide*, ch. 3, pp. 57–59, and ch. 5,
  pp. 67–74: lists; crosstabs: nodes, nesting, single-edge crosstabs
- *Volitich & Ruppert (2012)*, ch. 13, pp. 357–363: statistical reporting: the five
  families of analysis and a worked scenario
