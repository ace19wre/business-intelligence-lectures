#import "style.typ": *

= L17 · Grouping, sorting, filtering and calculations

#at-a-glance(
  ([Syllabus], [3.2: data grouping and sorting, report filtering, calculations]),
  ([Outcome], [CO3]),
  ([Sources], [Volitich & Ruppert (2012) ch. 10, "Creating List Reports" and "Adding Prompts to Reports" (pp. 233–251); IBM, Cognos Analytics 11.1 Reporting User Guide, ch. 11 "Relational Reporting Style": grouping (pp. 272–273), focusing data with filters (pp. 283–288), sorting (p. 290), calculations (pp. 299–301); ch. 13 on prompts (pp. 355–356)]),
  ([Students will], [group and sort a list, including custom groups; choose between detail filters, summary filters and prompts; add row-level and summary calculations, and put them in the right order]),
  ([Before class], [The activity's material is on the slide after its red slide. Optionally, keep "The cancellations report" message ready to send to a class WhatsApp group (WhatsApp messages, end of this manual). Nothing to print]),
  ([Not from the books], [The Monday report and its figures (L14's weeks 3 and 4), the bill bands, the cancellations request. The order of operations (filter, calculate per row, group and summarise, calculate on totals, sort) is the usual one; IBM notes that a detail filter can be set to apply before or after the summaries]),
)

== The plan

#table(
  columns: (17mm, 1fr, 30mm),
  table.header[Minutes][Slides][Device],
  [0–4], [What do you remember from L14 to L16?], [Warm-up],
  [4–8], [The Monday report, from scratch · By the end of this lecture], [Case hook, predict, objectives],
  [8–19], [Grouping and sorting · Small, medium or large?], [Teaching, concept check],
  [19–31], [Detail filters, summary filters and prompts · Detail or summary?], [Teaching, concept check],
  [31–43], [Calculations · The Monday report, built], [Teaching, worked example],
  [43–54], [The cancellations report, then its material slide], [Activity (pairs)],
  [54–55], [Myth or reality?], [Myth],
  [55–60], [L17 in three lines · Read before the next lecture], [Recap, doubts, closing question, reading],
)

== Board work

At minute 4, write the four verbs in a scrambled row: *sort · calculate · filter ·
group*. Ask for the right order and write the class's answer underneath. Correct it at
minute 31: *filter → calculate per row → group and summarise → calculate on totals →
sort*.

At minute 19, draw two boxes: *Detail filter: tests each row* and *Summary filter:
tests each group's total*. Keep them up for the activity.

== Talking points

=== 0–8 · Warm-up and hook
Two questions on L16, one on L15, and one on L14's business logic, which returns at
minute 31. The hook continues L14: the operations head now wants a ranked page every
Monday. Collect orders of the four verbs; most students put *sort* or *group* first.

=== 8–19 · Grouping and sorting
IBM ch. 11: grouping removes repeated values so that each value spans its rows; groups
can be nested; custom groups turn values into bands or teams; sorting works on values
or labels, and inside groups. Point out IBM's remark that grouping every column of a
list makes a single-edge crosstab: the line between lists and crosstabs is thin.

Concept check: answer *C*.

=== 19–31 · Filtering
IBM ch. 11: detail filters test each row and decide what is retrieved; summary filters
test group totals and remove whole groups; conditions combine with AND, OR and NOT.
IBM ch. 13: a prompt is a parameter, a control that asks for it, and the value given.
One prompted report replaces four copies, one per area manager.

Concept check: answer *B*. Spend a moment on *A*: a detail filter on a total-sized
threshold tests every bill and removes nothing.

=== 31–43 · Calculations and the worked example
IBM ch. 11: calculations per row (net amount) and on totals (% growth, % of total,
rank). IBM's advice to put shared calculations in the model is L14's business logic:
"net sales" should be defined once.

Worked example, one step at a time, then return to the board's order of operations.
Thane's −17.6% is the same story as L14, now found by a one-page report.

=== 43–60 · Activity, myth, recap and reading
Pairs, eight minutes, then three minutes of debrief, taking question 6 last. Leave
the material slide up while pairs work (and send the message if you use a class
WhatsApp group). Then the myth, the three lines, the closing question and the
reading slide.

== Answers

=== Activity: The cancellations report

#table(
  columns: (8mm, 1fr),
  table.header[][Answer],
  [1], [Detail filters: date in last week; area = the prompted value. *Not* status = cancelled (see 6).],
  [2], [Group by area, then café; sort cafés within each area by cancelled bills, highest first.],
  [3], [Per bill: a cancelled flag (1 if cancelled, else 0) and a cancelled amount (the amount if cancelled, else 0). Per café: cancelled bills = total of the flag; ₹ cancelled = total of the cancelled amount; % of sales = ₹ cancelled ÷ total amount of all bills.],
  [4], [Summary filter: cancelled bills per café ≥ 10.],
  [5], [Prompt: "Which area?", feeding the area filter in 1.],
  [6], [If only cancelled bills are kept, each café's "sales" are its cancelled bills, so the % is 100% everywhere. Keep all bills and pick out the cancelled ones with a calculation, or use a second query for sales.],
)

Accept "% of sales" defined against paid bills only, if the pair says so: that choice is
business logic, and the point is that it should be agreed and written down once.

=== Concept checks
- *Small, medium or large?* C: custom groups.
- *Detail or summary?* B: a summary filter.

=== Closing question
"Write the filter that keeps only the cafés whose sales fell by more than 5%, and say
whether it is a detail or a summary filter." Answered as a 2-mark question:

#aside(title: [Good answers])[
  (Last week's net sales − the week before's) ÷ the week before's < −5%, tested on
  each café's totals: a summary filter. In the Monday report it keeps only Thane
  (−17.6%).
]

- 1 mark: a correct condition on growth.
- 1 mark: "summary filter", because it tests group totals.

== Misconceptions to watch for

#table(
  columns: (1fr, 1fr),
  table.header[What students say][How to answer],
  ["Grouping is just sorting."], [Grouping keeps each value's rows together and allows group totals; sorting only orders.],
  ["Any filter on sales is a detail filter."], [A condition on a total needs a summary filter (the second check).],
  ["Filters can go at the end."], [Detail filters decide what is added up (the myth).],
  ["Work out growth for every bill."], [Growth compares totals: it belongs after the summaries.],
  ["Each author writes their own 'net sales'."], [Define it once, in the model, so every report agrees.],
)

== If time runs short or long

*Short:* skip the first check (2 minutes); mention custom groups in one sentence. Keep
the worked example and the activity.

*Long:* turn the cancellations data into a crosstab of reasons by area (L15), and ask
which reason each area manager should act on first.

== Reading for students

The same list is on the lecture's last slide.

- *Volitich & Ruppert (2012)*, ch. 10, pp. 233–251: list reports: grouping, filtering,
  query calculations, summary lines, prompts
- *IBM, Cognos Analytics 11.1 Reporting User Guide*, ch. 11, pp. 272–273, 283–290,
  299–301 (optional): grouping, detail and summary filters, sorting, calculations
