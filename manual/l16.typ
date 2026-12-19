#import "style.typ": *

= L16 · Chart, map and financial reports

#at-a-glance(
  ([Syllabus], [3.1: types of reports: chart, map, financial reports]),
  ([Outcome], [CO3]),
  ([Sources], [Sharda, Delen & Turban (2014) §4.4 "Different Types of Charts and Graphs" (pp. 180–184) and Application Case 4.7, Mace (pp. 198–200); IBM, Cognos Analytics 11.1 Reporting User Guide, ch. 7 "Charts", ch. 9 "Maps" and ch. 1 (the GO Balance Sheet sample); Kimball & Ross (2013) ch. 7 "Accounting" (pp. 203–204, 209–211); Companies Act 2013, Schedule III, Division I, Part II; IBCS 2.0, section UN 3.2 (pp. 42–45)]),
  ([Students will], [choose a chart for a message; say when a map report helps and what location data it needs; lay out a financial report with statement lines, scenarios, totals and variances]),
  ([Before class], [The activity's material is on the slide after its red slide. Optionally, keep "The Andheri P&L" message ready to send to a class WhatsApp group (WhatsApp messages, end of this manual). Students will want calculators. Nothing to print]),
  ([Not from the books], [All Kettle & Kulhad figures: the expense chart, the chain's March P&L and Andheri's ledger. The hook adapts Sharda's Mace case (a 40-tab spreadsheet). The P&L's line names follow Schedule III; its column labels follow IBCS, which is published under CC BY-SA. Colouring variances by their effect is IBCS's rule; the slides simplify its full colour scheme to "red where it hurts"]),
)

== The plan

#table(
  columns: (17mm, 1fr, 30mm),
  table.header[Minutes][Slides][Device],
  [0–4], [What do you remember from L13 to L15?], [Warm-up],
  [4–8], [Did March make money? · By the end of this lecture], [Case hook, predict, objectives],
  [8–20], [Pick the chart for the message · The expense pie, redrawn], [Teaching, worked example],
  [20–26], [Map reports: when the question is "where" · Which chart?], [Teaching, concept check],
  [26–42], [Financial reports · Labels that read the same everywhere · March's P&L, built · Why is +25 red?], [Teaching, worked example, concept check],
  [42–53], [The Andheri P&L, then its material slide], [Activity (pairs)],
  [53–54], [Myth or reality?], [Myth],
  [54–60], [L16 in three lines · Read before the next lecture], [Recap, doubts, closing question, reading],
)

== Board work

At minute 4, write the founder's two questions: *Did we make money? Where did it go?*
Return to them at minute 20 (where it went) and minute 42 (whether we made money).

At minute 26, write the IBCS labels *AC · PY · BU · FC · Δ* down one side, and keep
them up for the activity.

At minute 42, draw an empty P&L frame: *Total income, Total expenses, Profit before
tax*, with columns *AC · BU · ΔBU*.

== Talking points

=== 0–8 · Warm-up and hook
Two questions on L15, one on L14, one on L13. Then the hook, adapted from Sharda's
Mace case: a 40-tab spreadsheet answers neither of the founder's questions quickly.
Most students suggest "a dashboard"; accept it, and ask what would be *on* it.

=== 8–20 · Charts
Sharda §4.4 matches charts to the kind of question. Read the table by message, not by
chart: compare, change, parts, relationship, distribution, progress. His rule of
thumb on pies: with more than about four categories, use bars. IBM's chart chapter
lists many more types; the waterfall ("progressive column") chart returns in the
activity. Dashboards (Sharda §4.6) put several of these charts on one page; the
bullet chart was designed for them. Mention, don't teach.

Worked example: answer the first board question. The pie had eight slices; the bars,
sorted and with one colour, show at once that ingredients and staff are most of the
money. The bars are the ₹840 lakh of operating expenses; the P&L's ₹880 lakh also
holds finance costs (10) and depreciation (30), which the chart's note leaves out.

=== 20–26 · Maps and the check
IBM ch. 9: region maps and point maps, and the need for location data that matches
the map's names or coordinates. Sharda's own example is choosing where to open a
restaurant, which is L4's 41st café: ask what a map would add to that decision.

Concept check: answer *B*.

=== 26–42 · Financial reports
Kimball ch. 7: the general ledger and its chart of accounts; a snapshot with one row
per account per period; budgets as another scenario of the same accounts. Kimball
also says the warehouse shouldn't replace the official statements the accounting
system produces; it adds easier access and trends. Schedule III fixes the Indian
layout of the P&L: revenue from operations, other income, expenses by nature,
profit before exceptional items and tax, exceptional items, profit before tax. Kettle
& Kulhad has no exceptional items in March, so the slide goes straight from total
expenses to profit before tax. IBM's own example of the dimensional style is a balance sheet,
which is the slide's closing point.

IBCS labels: actual, previous year, plan and budget, forecast, and variances. Students
only need the labels and the idea that a variance is coloured by its effect.

Worked example: answer the second board question. Revenue beat budget by ₹20 lakh, but
profit missed by ₹10 lakh, because cost of materials rose by ₹25 lakh.

Concept check: answer *B*.

=== 42–60 · Activity, myth, recap and reading
Pairs, eight minutes, then three minutes of debrief: fill in the board's P&L frame
with the class. Leave the material slide up while pairs work (and send the message if
you use a class WhatsApp group). Then the myth, the three lines, the closing question
and the reading slide.

== Answers

=== Activity: The Andheri P&L

#table(
  columns: (1fr, 18mm, 18mm, 18mm),
  align: (left, right, right, right),
  table.header[₹ thousand][AC][BU][ΔBU],
  [Revenue from operations (4100)], [2,600], [2,500], [+100],
  [Other income (4200)], [12], [10], [+2],
  [*Total income*], [*2,612*], [*2,510*], [*+102*],
  [Cost of materials consumed (5100)], [820], [750], [*+70, bad*],
  [Employee benefits expense (5200)], [560], [570], [−10],
  [Depreciation and amortisation expense (7100)], [70], [70], [0],
  [Other expenses (6100–6500)], [795], [740], [*+55, bad*],
  [*Total expenses*], [*2,245*], [*2,130*], [*+115, bad*],
  [*Profit before tax*], [*367*], [*380*], [*−13, bad*],
)

Other expenses: rent 420 (on budget), electricity and gas 110 (+15), delivery-app
commissions 140 (+20), packaging 90 (+5), repairs 35 (+15). A café has no finance
costs; that line stays empty.

- *3. The story:* sales beat budget by ₹1 lakh, but profit fell ₹13,000 short, because
  ingredients (+₹70,000) and running costs (+₹55,000) grew faster than sales.
  Ingredients went from 30% of sales in the budget to 31.5% in fact.
- *4. The chart:* a waterfall ("progressive column") from budgeted profit to actual
  profit: 380, +102 income, −70 materials, +10 staff, −55 other expenses, ending at
  367. A bar chart of the ΔBU column is also acceptable.

Weak answers to correct: colouring revenue's +100 red because it is a "variance", and
putting depreciation inside other expenses (Schedule III gives it its own line).

=== Concept checks
- *Which chart?* B: a line.
- *Why is +25 red?* B: it hurts profit.

=== Closing question
"Name a Kettle & Kulhad question that needs a map, and the location data it would
need." Answered as a 2-mark question:

#aside(title: [Good answers])[
  Where to open the 41st café (members' home areas by ward, and each café's
  latitude and longitude); which delivery orders come from beyond a café's
  3-kilometre radius (customers' pin codes or delivery coordinates); which wards the
  monsoon menu sold best in (cafés matched to ward names spelled the map's way).
]

- 1 mark: a question about *where*.
- 1 mark: location data that a map could actually use.

== Misconceptions to watch for

#table(
  columns: (1fr, 1fr),
  table.header[What students say][How to answer],
  ["A pie chart works for any breakdown."], [Only a few parts of one whole; otherwise bars (the myth).],
  ["A positive variance is good."], [It depends on the line: good on income, bad on a cost (the second check).],
  ["BI should produce the official accounts."], [Kimball: the accounting system does; BI adds access, trends and comparisons.],
  ["A map is a picture of the data."], [It needs location data that matches the map, or points land in the wrong place.],
  ["Budget and forecast mean the same."], [A budget is the plan made in advance; a forecast is the latest expectation (IBCS).],
)

== If time runs short or long

*Short:* skip "Labels that read the same everywhere" and introduce AC, PY and BU
during the worked example (3 minutes saved). Keep both worked examples and the
activity.

*Long:* ask pairs to sketch the waterfall chart from question 4 to scale on the board.

== Reading for students

The same list is on the lecture's last slide.

- *Sharda, Delen & Turban (2014)*, §4.4, pp. 180–184: basic and specialised charts, and
  what each answers
- *Kimball & Ross (2013)*, ch. 7, pp. 203–204, 209–211: general ledger, chart of
  accounts, financial statements, budgets
- *IBCS 2.0*, section UN 3.2, pp. 42–45 (optional): scenario labels: actual, previous
  year, plan, budget, forecast
