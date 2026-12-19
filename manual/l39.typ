#import "style.typ": *

= L39 · BI in marketing, logistics and production

#at-a-glance(
  ([Syllabus], [6.3: BI applications in marketing, logistics, production]),
  ([Outcome], [CO5 · CO6]),
  ([Sources], [Vercellis (2009) §14.1 "Supply chain optimization" (pp. 362–363); §14.2 "Optimization models for logistics planning": §14.2.1 tactical planning, §14.2.2 extra capacity, §14.2.4 backlogging (pp. 364–369), §14.2.6 bill of materials (p. 370); §14.3 "Revenue management systems" and §14.3.1 (pp. 372–376); §13.1.8–13.1.9 market basket analysis and web mining (pp. 335–338). Sharda, Delen & Turban (2014) §5.3 (pp. 231–232): retailing and logistics, manufacturing and production, and yield management in the travel industry]),
  ([Students will], [describe BI in marketing: targeting, market baskets and revenue management; describe the supply chain and why its total cost is minimized as a whole; plan production across days with capacity and stock, and compare stock, extra capacity and lost sales by cost]),
  ([Before class], [The activity's material is on the slide after its red slide. Optionally, keep the "Plan the festival week" message ready to send to a class WhatsApp group (WhatsApp messages, end of this manual). Students will want calculators. Nothing to print]),
  ([Not from the books], [All figures: Diwali week's demand and the kitchen's 3,000 a day, the costs (₹0.50 a night to hold, ₹3 overtime, ₹8 margin), and the puff week in the activity. Vercellis writes the planning models as linear programs, (14.1), (14.5) and (14.13); the slides give them in words. His own case studies (§14.4) are logistics planning in the food and packaging industries]),
)

== The plan

#table(
  columns: (17mm, 1fr, 30mm),
  table.header[Minutes][Slides][Device],
  [0–4], [What do you remember from L10 to L38?], [Warm-up],
  [4–8], [Diwali week · By the end of this lecture], [Case hook, predict, objectives],
  [8–19], [BI in marketing · Revenue management · Where does revenue management fit?], [Teaching, diagram, concept check],
  [19–26], [BI in logistics · Tactical planning], [Diagram, chart],
  [26–36], [Planning Diwali week · Three ways to meet the peak · Backlog or lost sale?], [Worked examples, concept check],
  [36–39], [BI in production], [Teaching],
  [39–50], [Plan the festival week, then its material slide], [Activity (pairs)],
  [50–51], [Myth or reality?], [Myth],
  [51–60], [L39 in three lines · Read before the next lecture], [Recap, doubts, closing question, reading],
)

== Board work

At minute 4, write the hook's numbers: *12,000 wanted · 3,000 a day · 3,600 on
Thursday*, and collect the class's ideas for Thursday. Most will say "make more
earlier" or "overtime"; keep both for minute 26.

At minute 22, write the balance line from the tactical planning slide:
*make + last night's stock − tonight's stock = demand*, and fill the Diwali table
from it, row by row, with the class.

At minute 30, three lines: *stock ₹1,100 · overtime ₹3,000 · lost sales ₹8,000*.

== Talking points

=== 0–8 · Warm-up and hook
The warm-up recalls L29's lift (for targeting), L38's reorder point, L10's van graph
and L35's prescriptive analytics: today is BI that decides. The hook sets up the
worked examples; don't resolve it yet.

=== 8–19 · Marketing
The table gathers Module 5 as marketing uses it: targeting by lift (L29), combos from
rules (§13.1.8, L33–L34), web mining of app paths (§13.1.9, L12's Markov chain) and
pricing (L12).

§14.3: revenue management maximizes profit by balancing demand and supply, with
marketing levers (prices, promotions, markdowns, assortment, channels) and logistics.
§14.3.1 uses Chapter 13's definition: the appropriate offer for each segment, through
the most suitable channel, at the right time and the best price. Figure 14.2 is the
diagram: segmentation, demand prediction and market response models feed an
optimization. Its pioneers are airlines, hotels, car rental and theatres: a perishable
product, a low marginal cost, dynamic prices, several channels. Sharda calls the
travel industry's version yield management.

Concept check: answer *B*.

=== 19–26 · Logistics
§14.1: a supply chain runs from suppliers through procurement, processing and
distribution to customers (his Figure 14.1). The aim is to minimize the total cost:
purchase, production, inventory and transport. His point: optimizing each phase
alone does not give the lowest total. He also says spreadsheets and ERP planning
modules "at infinite capacity" are inadequate for this; optimization models are
needed.

§14.2.1, tactical planning: choose production and inventory for each period so that
production plus last period's stock minus this period's stock equals demand, within
capacity, at the lowest cost of making and holding. It is a linear program, solved
quickly even with millions of variables.

=== 26–36 · Worked examples and check
First example: fill the table on the board. Since total demand equals total capacity,
every day must run at 3,000; there is no other plan using stock alone.

Second example: Vercellis's two extensions. §14.2.2, extra capacity (overtime,
part-time, a third party) at a cost per unit; §14.2.4, backlogging, demand met late
at a penalty. He adds that consumer businesses more often face *lost sales*: unmet
demand that doesn't come back. With frozen samosas, stock is cheapest; for fresh chai
it isn't an option at all.

Concept check: answer *B*. Catering orders that can be delivered a day late are the
backlog case.

=== 36–39 · Production
§14.2.6: the bill of materials turns the production plan into ingredient needs.
Sharda §5.3 adds machine failures predicted from sensor data (condition-based
maintenance) and patterns behind poor quality.

=== 39–50 · Activity
Pairs, eight minutes, then three minutes of debrief, taking question 1 first. Leave
the material slide up while pairs work (and send the message if you use a class
WhatsApp group).

=== 50–60 · Myth, recap and reading
The myth, the three lines, the closing question and the reading slide.

== Answers

=== Activity: Plan the festival week

#table(
  columns: (8mm, 1fr),
  table.header[][Answer],
  [1], [Demand 2,000 + 2,200 + 2,600 + 3,000 + 3,200 = 13,000; capacity 5 × 2,600 = 13,000. Just enough, with nothing to spare.],
  [2], [Make 2,600 every day. Stock each night: 600, 1,000, 1,000, 600, 0.],
  [3], [Stock builds on Monday and Tuesday, holds on Wednesday (demand equals capacity), and is used on Thursday and Friday.],
  [4], [Score members with a model of who responds to offers (or who bought most last festival) and send it to the top of the list, using lift (L29). Good pairs notice the catch: Friday has no spare puffs, so the offer should push another item, a combo with chai, or come with overtime.],
)

=== Concept checks
- *Where does revenue management fit?* B: fresh samosas at 9 pm.
- *Backlog or lost sale?* B: a lost sale.

=== Closing question
"How would a better forecast change the Diwali plan?" Answered as a 2-mark question:

#aside(title: [Good answers])[
  Less safety stock is needed, so less is held and less thrown away; and fewer sales
  are lost or met with costly overtime. The plan is still rerun each day as real
  sales come in.
]

- 1 mark: less stock or waste.
- 1 mark: fewer lost sales or less overtime, or rerunning the plan.

== Misconceptions to watch for

#table(
  columns: (1fr, 1fr),
  table.header[What students say][How to answer],
  ["Make each day what that day needs."], [Capacity is fixed: peaks are met by making ahead (the first worked example).],
  ["Overtime is the obvious fix."], [It has a cost: compare it with stock and lost sales (the second worked example).],
  ["A backlog and a lost sale are the same."], [A backlog is met later; a lost sale is gone (the second check).],
  ["Cheapest kitchen plus cheapest vans is cheapest overall."], [The total is minimized as a whole (BI in logistics).],
  ["Revenue management means discounts."], [It also raises prices at peaks, by segment and channel (the diagram).],
)

== If time runs short or long

*Short:* skip the BI in production slide and name its four uses in one sentence (3
minutes). Keep both worked examples and the activity.

*Long:* a catering client's 500 samosas are part of Thursday's 3,600, but the client
will take them on Friday for a ₹1 discount each. Is the backlog worth it? Only 500
need building ahead now: make 2,500 on Monday and 3,000 after, stock 100, 500, 100,
0: 700 samosa-nights, ₹350 instead of ₹1,100. Saving ₹750 for ₹500 of discount: yes,
by ₹250, if Friday has 500 spare.

== Reading for students

The same list is on the lecture's last slide.

- *Vercellis (2009)*, §14.1–14.3, pp. 361–376: Supply chain optimization; logistics
  planning models; revenue management
- *Vercellis (2009)*, §13.1, pp. 320–338: Relational marketing
- *Sharda, Delen & Turban (2014)*, §5.3, pp. 231–234: Data mining applications:
  retailing and logistics, manufacturing
