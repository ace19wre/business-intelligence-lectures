#import "style.typ": *

= L18 · Conditional formatting, summaries and drilling

#at-a-glance(
  ([Syllabus], [3.2: conditional formatting, summary lines, drill-up, drill-down, drill-through capabilities]),
  ([Outcome], [CO3]),
  ([Sources], [Volitich & Ruppert (2012): drilling down and up (pp. 219–220), summary lines (pp. 243–244), conditional highlighting (pp. 255–256), drill-through access (pp. 297–301); IBM, Cognos Analytics 11.1 Reporting User Guide, ch. 11 on summaries (from p. 275), ch. 12 "Drilling Up and Drilling Down" (pp. 350–352), ch. 16 "Using conditions" (pp. 403–405), ch. 20 "Drill through access" (pp. 443–447)]),
  ([Students will], [design conditional styles that flag exceptions; choose the right summary for each column, recomputing ratios from totals; tell drilling down and up from drilling through, and specify both]),
  ([Before class], [The activity's material is on the slide after its red slide. Optionally, keep the "Make the Monday report clickable" message ready to send to a class WhatsApp group (WhatsApp messages, end of this manual). Nothing to print]),
  ([Not from the books], [The Monday report's figures (from L14 and L17), the bills, roster and stock-out reports, and the hierarchies. The rule "recompute ratios from totals" is standard practice; IBM's guide explains summary functions but not this pitfall]),
)

== The plan

#table(
  columns: (17mm, 1fr, 30mm),
  table.header[Minutes][Slides][Device],
  [0–4], [What do you remember from L15 to L17?], [Warm-up],
  [4–8], [Why did Thane fall? · By the end of this lecture], [Case hook, predict, objectives],
  [8–19], [Conditional styles · Which style helps?], [Teaching, concept check],
  [19–30], [Summary lines · What goes in the total row?], [Teaching, concept check],
  [30–42], [Drill up and drill down · Drill-through: from report to report], [Teaching, diagram],
  [42–53], [Make the Monday report clickable, then its material slide], [Activity (pairs)],
  [53–54], [Myth or reality?], [Myth],
  [54–60], [L18 in three lines · Read before the next lecture], [Recap, doubts, closing question, reading],
)

== Board work

At minute 4, write the hook's two complaints: *Thane doesn't stand out* and *she can't
ask the report anything*. Tick the first at minute 19 and the second at minute 42.

At minute 30, draw the three hierarchies as short chains (*area → café*, *week → day →
hour*, *all items → category → item*). Keep them up for the activity.

== Talking points

=== 0–8 · Warm-up and hook
Two questions on L17, one on L16, one on L15. The hook takes L17's finished report one
step further: it is correct but silent. Collect ideas; students usually say "make it
red" and "let her click"; those are the lecture's two halves.

=== 8–19 · Conditional styles
IBM ch. 16: a conditional style applies a format when a condition holds: on numbers,
dates, times or text. Several styles can apply to one item; the last one wins.
Conditional rendering shows or hides a whole object. Tie the colour back to L16: red
means action, and should mean the same in every report.

Concept check: answer *B*. *C* is the instructive wrong answer: a rule that is true for
half the rows every week is noise.

=== 19–30 · Summary lines
IBM ch. 11 and Volitich & Ruppert ch. 10: totals, counts, averages, minimums and
maximums in group headers and footers, overall footers, and crosstab edges. The
slide's box is the point to spend time on: add up amounts and counts, but recompute
ratios (growth, average bill, % of sales) from the totals.

Concept check: answer *B*.

=== 30–42 · Drilling
IBM ch. 12: drilling up and down moves along a hierarchy in the same report, and needs
dimensional data with the hierarchy defined (L14). IBM ch. 20: drill-through moves to
another report and filters it with values from the one clicked; the target's
parameters are L17's prompts. The diagram shows both from the Monday report.

=== 42–60 · Activity, myth, recap and reading
Pairs, eight minutes, then three minutes of debrief: take question 4 last. Leave the
material slide up while pairs work (and send the message if you use a class WhatsApp
group). Then the myth, the three lines, the closing question and the reading slide.

== Answers

=== Activity: Make the Monday report clickable

#table(
  columns: (8mm, 1fr),
  table.header[][Answer],
  [1], [Growth below −5%: red. A second rule tied to action, such as last week's net sales below ₹5 lakh: amber; or a café with no data: grey. Accept any two that flag exceptions.],
  [2], [Net sales (both weeks): total (₹21.2 and ₹20.4 lakh). Growth: recomputed from the totals (−3.8%), never the sum of the cafés' growth figures (−15.1%).],
  [3], [Click Thane's last week; drill down Time from week to day to find the weak day; then drill down Product from all items to category to item on that day.],
  [4], [From the café name to *Bills*, passing café and the week's date range. From the café to *Staff roster*, passing café and week. From a day cell, after drilling down, to *Stock-outs*, passing café and date.],
)

The point to draw out in 4: *Stock-outs* needs a date, which exists only after drilling
down to a day. Drill paths and drill-through links work together.

=== Concept checks
- *Which style helps?* B.
- *What goes in the total row?* B: recompute from totals.

=== Closing question
"Name one drill-through link you would add to a Kettle & Kulhad report: from which
report, to which, passing what?" Answered as a 2-mark question:

#aside(title: [Good answers])[
  From the kitchen sheet's café row (L15) to that café's order history, passing café
  and date. From the P&L's cost of materials (L16) to the ingredient purchases report,
  passing account and month. From the cancellations report (L17) to the staff
  member's bills, passing staff member and week.
]

- 1 mark: a sensible source and target.
- 1 mark: the values passed match what the target needs.

== Misconceptions to watch for

#table(
  columns: (1fr, 1fr),
  table.header[What students say][How to answer],
  ["Colour everything so it looks finished."], [Colour works by contrast; keep it for exceptions (the myth).],
  ["Add up the growth column for the total."], [Recompute ratios from the totals (the second check).],
  ["Drill-down and drill-through are the same."], [Down stays in one report along a hierarchy; through opens another.],
  ["Any report can drill down."], [It needs hierarchies defined in the model; a plain list can still drill through.],
  ["A conditional style removes rows."], [It changes how rows look; removing them is filtering (L17).],
)

== If time runs short or long

*Short:* teach drilling from the diagram alone and skip the "Drill up and drill down"
table (4 minutes). Keep both concept checks and the activity.

*Long:* design a conditional rendering for the Monday report: a line that appears only
when every café grew, and says so.

== Reading for students

The same list is on the lecture's last slide.

- *Volitich & Ruppert (2012)*, pp. 219–220, 243–244, 255–256, 297–301: drilling down
  and up; summary lines; conditional highlighting; drill-through access
- *IBM, Cognos Analytics 11.1 Reporting User Guide*, ch. 16, pp. 403–405, and ch. 20,
  pp. 443–447 (optional): conditional styles; drill-through concepts
