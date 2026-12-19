#import "style.typ": *

= L40 · BI in finance, banking, telecommunications and salesforce management

#at-a-glance(
  ([Syllabus], [6.3: BI applications in finance, banking, telecommunications, salesforce management]),
  ([Outcome], [CO5 · CO6]),
  ([Sources], [Sharda, Delen & Turban (2014) §5.3 "Data mining applications" (pp. 231–234): banking, brokerage and securities trading, insurance. Vercellis (2009) §13.2 "Salesforce management": §13.2.1 decision processes, §13.2.3 response functions, §13.2.4 sales territory design, §13.2.5 calls planning (pp. 338–351); §13.3.1 "Retention in telecommunications" (pp. 352–354)]),
  ([Students will], [describe BI in finance and banking, and set a credit threshold from the cost of each mistake; describe BI in telecommunications: churn models and usage segments; explain the three groups of salesforce decisions, and allocate calls using response functions]),
  ([Before class], [The activity's material is on the slide after its red slide. Optionally, keep the "Allocate the calls" message ready to send to a class WhatsApp group (WhatsApp messages, end of this manual). Nothing to print]),
  ([Not from the books], [All figures: the loan (₹50 lakh, ₹6 lakh interest, ₹30 lakh lost on a default) and both applicants' default chances, the response curves' parameters (only the formula is Vercellis's (13.1)), and every territory's contracts per call. Giving each call to the largest next gain is a classroom shortcut that is exact when returns diminish; Vercellis states calls planning as a nonlinear integer optimization model (13.8), solved by piecewise-linear approximation and branch and bound. The break-even threshold is L29's cost reasoning, not a figure from either book. Vercellis's telecom case gives no numbers ("for confidentiality reasons")]),
)

== The plan

#table(
  columns: (17mm, 1fr, 30mm),
  table.header[Minutes][Slides][Device],
  [0–4], [What do you remember from L16 to L39?], [Warm-up],
  [4–8], [A loan, a phone company and a sales team · By the end of this lecture], [Case hook, predict, objectives],
  [8–20], [BI in finance and banking · Which mistake costs more? · Where to set the threshold], [Teaching, concept check, worked example with chart],
  [20–26], [BI in telecommunications], [Diagram],
  [26–38], [Salesforce management · Response functions · Four calls, two territories · Sales are flat], [Diagram, chart, worked example, concept check],
  [38–49], [Allocate the calls, then its material slide], [Activity (pairs)],
  [49–50], [Myth or reality?], [Myth],
  [50–60], [L40 in three lines · Read before the next lecture], [Recap, doubts, closing question, reading],
)

== Board work

At minute 4, write the hook's question and collect what the bank would look at:
turnover, years trading, existing loans, repayment history. Return to it at minute 8:
these are the attributes of a credit-scoring classifier (L28).

At minute 14, write *6 × (1 − p) − 30 × p* and solve for zero with the class: *p = 1/6*.

At minute 32, draw the two-territory table and number the calls 1 to 4 in the order
they are given.

== Talking points

=== 0–8 · Warm-up and hook
The warm-up pulls in L29's costs of errors, L16's variance, L25's outliers and L39's
stock: today's banking and sales examples use all four. The hook puts Kettle &
Kulhad on the other side of three BI systems: a bank scoring it, an operator selling
to it, and its own sales team.

=== 8–20 · Finance and banking
Sharda §5.3 lists four uses of data mining in banking: predicting the most probable
defaulters to automate loan approval, detecting fraudulent card and online
transactions, cross-selling products customers are most likely to buy, and
forecasting cash at ATMs and branches. Brokerage (bond and stock movements, fraud in
trading) and insurance (claim amounts, rate plans, fraudulent claims) follow on p.
232. Point out the methods column: every one is a lecture they have had.

Concept check: answer *A*. Then the worked example puts numbers on it. The expected
profit line crosses zero at one in six: the bank should refuse well before a 50%
chance of default. The second applicant is more likely to repay than not, and is
still refused. This is L28's threshold, chosen by L29's costs.

=== 20–26 · Telecommunications
Vercellis §13.3.1: mobile operators were among the first to use data mining, for
churn, because prepaid cards make switching cheap. Walk down the diagram: about 100
variables in the marketing data mart (traffic, services, complaints, billing);
exploratory analysis removes outliers and missing values and derives new variables,
leaving about 150; for prepaid cards, where nobody gives notice, "churning" is
defined from outgoing and incoming calls falling below thresholds; customers are
split into macro-segments (business or private, prepaid or subscription, tenure,
area), confirmed by clustering, with one classifier for each. Every step is a
lecture from Modules 4 and 5.

=== 26–38 · Salesforce management
§13.2.1: decisions fall into design (structure, sizing, territories), planning
(allocating calls to customers, products and segments) and assessment (criteria,
rewards, motivation), linked both ways (his Figure 13.15). Operational work such as
contacts and orders goes to salesforce automation software.

§13.2.3: a response function relates sales to the intensity of sales action. Concave:
returns diminish, and sales stay above zero with no calls, from earlier effort.
Sigmoidal: slow, then fast, then flat. Both come from his formula (13.1); the four
parameters are fitted by regression on past data and checked against the agents' own
estimates of sales at a few points.

Worked example: number the calls on the board. Then the check: answer *C*. Vercellis
(p. 341) notes that cutting the salesforce to save costs is often followed by lower
sales, and that better allocation of the existing team usually works better than
changing its size.

=== 38–49 · Activity
Pairs, eight minutes, then three minutes of debrief: take the order of calls first,
then the even split. Leave the material slide up while pairs work (and send the
message if you use a class WhatsApp group).

=== 49–60 · Myth, recap and reading
The myth, the three lines, the closing question and the reading slide.

== Answers

=== Activity: Allocate the calls

#table(
  columns: (8mm, 1fr),
  table.header[][Answer],
  [1], [Call 1: BKC (6). Call 2: BKC (5). Calls 3 and 4: BKC's 3rd and Andheri East's 1st (4 each, either order). Call 5: Powai's 1st (3). Call 6: Andheri East's 2nd (2). So BKC 3, Andheri East 2, Powai 1.],
  [2], [6 + 5 + 4 + 4 + 3 + 2 = *24* contracts.],
  [3], [Two each: BKC 6 + 5, Andheri East 4 + 2, Powai 3 + 1 = *21*.],
  [4], [The even split spends a call on Powai's 2nd (1) while BKC's 3rd (4) goes unused. Returns diminish at different rates, so effort belongs where the next call still gains most.],
)

=== Concept checks
- *Which mistake costs more?* A: lending to someone who defaults.
- *Sales are flat:* C: move the existing calls to where the next call gains most.

=== Closing question
"Name one decision in each of the four areas that Kettle & Kulhad faces too." Answered
as a 4-mark question:

#aside(title: [Good answers])[
  *Finance:* how much to borrow for the ten cafés, tracked against budget (L16).
  *Banking:* spotting fraudulent refunds or UPI payments at the tills. *Telecom:*
  churn: which members will stop coming (L28–L30). *Sales:* which offices the six
  salespeople call on this week.
]

- 1 mark for each area, with a decision that is Kettle & Kulhad's own.

== Misconceptions to watch for

#table(
  columns: (1fr, 1fr),
  table.header[What students say][How to answer],
  ["Lend when default is less likely than repaying."], [A default costs five times the interest, so the break-even is one in six (the worked example).],
  ["Telecom BI is about network equipment."], [Its first big use is customers: churn and segments (§13.3.1).],
  ["Put all calls where the first call wins most."], [The 3rd and 4th calls there win less than a 1st call elsewhere (the worked example).],
  ["Fewer salespeople, same sales, more profit."], [Vercellis: cutting the team usually cuts sales; reallocate first (the second check).],
  ["Salesforce software decides the plan."], [SFA handles contacts and orders; planning needs optimization models (§13.2).],
)

== If time runs short or long

*Short:* drop the telecom diagram's walk-through and give it in one sentence (5
minutes); keep both worked examples and the activity.

*Long:* sigmoidal response. Three calls to give; BKC's win 3, 2, 1 and Powai's win 0,
1, 6 (slow, then fast). Giving each call to the largest next gain puts all three in
BKC for 6 contracts, but all three in Powai win 7. Ask the class why the rule failed:
it only looks one call ahead. This is why Vercellis uses an optimization model, not a
one-call-at-a-time rule, when the response function is not concave.

== Reading for students

The same list is on the lecture's last slide.

- *Vercellis (2009)*, §13.2–13.3, pp. 338–360: salesforce management; response
  functions; business case studies, including telecom retention
- *Sharda, Delen & Turban (2014)*, §5.3, pp. 231–234: data mining applications in
  banking and other industries
