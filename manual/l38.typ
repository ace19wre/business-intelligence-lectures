#import "style.typ": *

= L38 · BI in operations, inventory, HR and CRM

#at-a-glance(
  ([Syllabus], [6.2: BI in operations management, inventory management, HR management, CRM]),
  ([Outcome], [CO5 · CO6]),
  ([Sources], [Sharda, Delen & Turban (2014) §5.3 "Data mining applications" (pp. 231–234): customer relationship management, retailing and logistics, and employee attrition under travel and healthcare. Vercellis (2009) §13.1 "Relational marketing" (pp. 320–338): §13.1.3 lifetime value, §13.1.5 acquisition, §13.1.6 retention, §13.1.7 cross-selling and up-selling]),
  ([Students will], [match questions in operations, inventory, HR and CRM to data and a method; work out a reorder point from daily use, delivery time and safety stock; describe CRM's analytics: acquisition, retention, cross-selling and lifetime value]),
  ([Before class], [The activity's material is on the slide after its red slide. Optionally, keep the "Brief the four managers" message ready to send to a class WhatsApp group (WhatsApp messages, end of this manual). Students will want calculators. Nothing to print]),
  ([Not from the books], [All figures: the bills by hour, one barista to 30 bills an hour, Andheri's 120 litres and 30 litres of safety stock, the 360-litre order, the Gold regular's visits, bill and 40% margin. The reorder point is standard inventory practice; neither book gives the formula (Vercellis's chapter 14 plans production with optimization models instead, L39). The lifetime curve is a sketch after Vercellis's Figure 13.10, not data. The "5 to 9 times" is Vercellis's, §13.1.6]),
)

== The plan

#table(
  columns: (17mm, 1fr, 30mm),
  table.header[Minutes][Slides][Device],
  [0–4], [What do you remember from L6 to L37?], [Warm-up],
  [4–8], [Four managers, one warehouse · By the end of this lecture], [Case hook, predict, objectives],
  [8–12], [BI in four functions], [Teaching],
  [12–16], [Operations: staff to the forecast], [Chart],
  [16–23], [Inventory: the reorder point · When to order milk], [Chart, worked example],
  [23–28], [HR: churn, for staff · Which method?], [Teaching, concept check],
  [28–40], [CRM: relational marketing · A member's lifetime · What is a regular worth? · Where should the money go?], [Teaching, chart, worked example, concept check],
  [40–51], [Brief the four managers, then its material slide], [Activity (pairs)],
  [51–52], [Myth or reality?], [Myth],
  [52–60], [L38 in three lines · Read before the next lecture], [Recap, doubts, closing question, reading],
)

== Board work

At minute 4, write the four managers across the board: *operations · inventory · HR
· CRM*, and collect one predicted question under each. Tick them off as the slides
reach them.

At minute 16, draw one tooth of the sawtooth: stock falling, the reorder point, the
delivery a day later, and the safety stock left when it arrives. Label *use while
waiting* and *safety stock*; the reorder point is their sum.

At minute 34, write the regular's value as one line: 8 × 150 × 0.40 × 12 × 3 =
₹17,280, and ₹150 under it.

== Talking points

=== 0–8 · Warm-up and hook
The warm-up recalls L37's ERP (where most of today's data comes from), L6's kitchen
DSS, L29's recall and L14's dashboard. The hook's point is in its third fact: no new
data. Every answer today reuses the tills, the app, the ERP and Module 5's methods.

=== 8–16 · Four functions; operations
§5.3 lists data mining applications by industry. Three of its items map onto today:
CRM (profiling responders, churn analysis, associations between products, the most
profitable customers), retailing and logistics (sales at each location to set
inventory levels; perishable products in the supply chain), and employee attrition,
which Sharda lists under travel and healthcare.

Operations: the chart joins bills by hour with the IPL fixture list. At one barista
to 30 bills an hour, Tuesday's peak of 60 needs two; the match night's 110 at 8 pm
needs four (110 ÷ 30 = 3.7, rounded up). The forecast decides the roster, not the
other way round.

=== 16–23 · Inventory
Walk the sawtooth: stock falls 120 litres a day; at 150 the café orders 360 litres;
a day later 30 are left when the delivery brings it back to 390. The reorder point is
use while waiting plus safety stock. Ask what happens on a busy day of 150 litres: the
order arrives with nothing left, which is exactly what the safety stock was for.

Worked example: four steps; stress the last. BI's part is keeping the 120 and the 30
current, from the tills and the wastage records, café by café.

=== 23–28 · HR
The table puts member churn and barista attrition side by side: a target known for
the past, attributes, an action. The method and its evaluation are L28–L30's. Sharda's
wording is "root causes for attrition": a model that names who will leave should also
show why, by comparing leavers with stayers on each attribute.

Concept check: answer *B*.

=== 28–40 · CRM
§13.1 calls it relational marketing: initiate, strengthen and preserve relationships
with customers. The table maps each aim onto a Module 5 method. Cross-selling in
§13.1.7 is a binary classification (did the customer take the offer?); market basket
analysis (§13.1.8) is L33–L34's rules.

§13.1.3 and Figure 13.10: a prospect costs money (acquisition actions, lost
proposals) until she joins; then each period adds value, and cross-selling, up-selling
and retention extend and steepen the curve; it ends when the customer leaves,
voluntarily, forcibly or unintentionally (she moves away).

Worked example: compute on the board. The point is step 4: the win-back voucher costs
under 1% of a regular's value, so churn scores should be combined with value. §13.1.6:
target "high-value customers considered at risk of churning".

Concept check: answer *B*. §13.1.6: acquiring or winning back a customer costs about
5 to 9 times as much as retaining one at risk.

=== 40–51 · Activity
Pairs, eight minutes, then three minutes of debrief, taking (b)'s number first. Leave
the material slide up while pairs work (and send the message if you use a class
WhatsApp group).

=== 51–60 · Myth, recap and reading
The myth, the three lines, the closing question and the reading slide.

== Answers

=== Activity: Brief the four managers

#table(
  columns: (8mm, 1fr),
  table.header[][Answer],
  [(a)], [*Data:* bills by hour and café from the tills; rosters from the ERP. *Method:* a dashboard of bills per barista-hour, by café and hour, with a forecast for coming Fridays. *Measure:* bills per barista-hour on Friday evenings, or the longest queue wait.],
  [(b)], [*Data:* sales and deliveries from the tills and the ERP. *Method:* a calculation: 80 × 2 + 40 = *200 litres*. *Measure:* days Dadar ran out, and litres thrown away, each week.],
  [(c)], [*Data:* HR records in the ERP: rosters, pay, commute, months served, exit records. *Method:* classification, trained on past baristas who resigned or stayed, and a comparison of leavers with stayers for the root causes. *Measure:* resignations a month in Pune, or the model's recall (L29).],
  [(d)], [*Data:* Gold members' bills and app use. *Method:* association rules (members who buy cold coffee often buy...; L33) or a cross-selling classifier trained on who tried the last new drink. *Measure:* the share of offered members who try cold brew, against those not offered.],
)

=== Concept checks
- *Which method?* B: classification on past staff.
- *Where should the money go?* B: offers to valuable members at risk.

=== Closing question
"Which of the four functions would you start with at Kettle & Kulhad, and why?"
Answered as a 2-mark question:

#aside(title: [Good answers])[
  CRM: the member table is clean (Module 4) and the churn model is built (Module 5),
  so the voucher can go out this month. Or inventory: the kitchen throws away ₹18,000
  of snacks a day (L6), and reorder points need only data the tills already hold.
]

- 1 mark: a function.
- 1 mark: a reason tied to data already held or money at stake.

== Misconceptions to watch for

#table(
  columns: (1fr, 1fr),
  table.header[What students say][How to answer],
  ["Reorder when the milk runs out."], [The delivery takes time: reorder at use while waiting plus safety stock (the worked example).],
  ["Safety stock is wasted milk."], [It is used on busy days; without it those days run dry (the sawtooth).],
  ["HR needs its own methods."], [Attrition is churn for staff: the same classification and evaluation (the HR slide).],
  ["Winning new members matters most."], [Keeping one at risk usually costs far less (the second check).],
  ["Lifetime value is what a member spends."], [It is the margin, over the years she stays (the worked example).],
)

== If time runs short or long

*Short:* skip the operations slide and name it in one sentence (4 minutes). Keep the
reorder point, both checks, the lifetime value and the activity.

*Long:* ask what the reorder point should be if Andheri's daily use averages
120 litres, up to 150 on a busy day, and delivery takes two days. Expected use while waiting is 240;
the worst case is 300; so 60 litres of safety stock covers it, a reorder point of 300.
Then ask what a two-day delivery costs Andheri in extra milk held.

== Reading for students

The same list is on the lecture's last slide.

- *Sharda, Delen & Turban (2014)*, §5.3, pp. 231–234: Data mining applications, by
  industry
- *Vercellis (2009)*, §13.1, pp. 320–338: Relational marketing: lifetime value,
  acquisition, retention, cross-selling
