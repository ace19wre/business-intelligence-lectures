#import "style.typ": *

= Module 6 at a glance

*BI Applications.* Six hours mapped to *CO5* in the syllabus's module table; CO6, BI applications across the business, describes L37–L40 better, so their slides show *CO5 · CO6*. Then the one-hour course conclusion. The
module moves from the methods to their use: which software carries out Module 5's
methods (6.1), how analytics and ERP systems relate to BI (6.2), and how each business
function uses BI (6.2 and 6.3). It draws on Sharda, Delen & Turban (2014) for tools,
analytics and industry applications, and on Vercellis (2009) chapters 13 and 14 for the
marketing, salesforce, logistics and production models.

#table(
  columns: (12mm, 1fr, 18mm, 48mm),
  table.header[][Lecture][Syllabus][Main sources],
  [L35], [Tools for business intelligence], [6.1], [Sharda §1.7–1.8, §5.6],
  [L36], [WEKA, KNIME, RapidMiner and R], [6.1], [Sharda §5.6; Vercellis App. A],
  [L37], [Data analytics, business analytics, ERP and BI], [6.2], [Sharda §1.8, §3.3, §3.6; Vercellis §3.1],
  [L38], [BI in operations, inventory, HR and CRM], [6.2], [Sharda §5.3; Vercellis §13.1],
  [L39], [BI in marketing, logistics and production], [6.3], [Vercellis §13.1, §14.1–14.3; Sharda §5.3],
  [L40], [BI in finance, banking, telecom and sales], [6.3], [Sharda §5.3; Vercellis §13.2–13.3],
  [L41], [Course conclusion], [II], [The whole course],
)

Kettle & Kulhad stays the case throughout. L35–L36 choose the software for Module 5's
three models (churn, segments, combos) under a ₹0 licence budget; L37 answers the
founder's question about the new ERP; L38–L40 take each function in turn, from the
milk reorder point to the sales team's calls; L41 ties the six modules together. As in
Module 5, activities use small extracts and a calculator; no software is needed in
class.

= L35 · Tools for business intelligence

#at-a-glance(
  ([Syllabus], [6.1: tools for business intelligence, role of analytical tools in BI]),
  ([Outcome], [CO5]),
  ([Sources], [Sharda, Delen & Turban (2014) §1.7 "A framework for business intelligence" (pp. 44–49, Figure 1.4, the four components); §1.8 "Business analytics overview" (pp. 49–57, Figure 1.5, the three levels); §5.6 "Data mining software tools" (pp. 258–264, Figure 5.13, the 2012 poll). Vercellis (2009) §1.4 for L2's architecture]),
  ([Students will], [place BI tools in the components and layers of a BI system; explain the role of analytical tools as moving BI from descriptive to predictive and prescriptive; compare commercial and free tools, and choose one for a job with stated criteria]),
  ([Before class], [The activity's material is on the slide after its red slide. Optionally, keep the "Match the tool" message ready to send to a class WhatsApp group (WhatsApp messages, end of this manual). Nothing to print]),
  ([Not from the books], [The tools in each component and the ETL and warehouse examples (Informatica, SQL Server, Pentaho, Teradata, Tableau, Power BI) are common products, not Sharda's lists. The worked example's weights and scores are invented to show the method; Sharda only asks, in §5.6's review question 5, for "your top five selection criteria". The ₹0 budget is the case's. The poll figures are Sharda's Figure 5.13, the top eight of its 38 bars; the red for free tools is ours, not the figure's]),
)

== The plan

#table(
  columns: (17mm, 1fr, 30mm),
  table.header[Minutes][Slides][Device],
  [0–4], [What do you remember from L2 to L34?], [Warm-up],
  [4–8], [Which software? · By the end of this lecture], [Case hook, predict, objectives],
  [8–20], [Four components of a BI system · Tools across the architecture · The role of analytical tools], [Diagrams, table],
  [20–23], [Which tool for which job?], [Concept check],
  [23–31], [Commercial or free? · What analysts used in 2012 · Choosing a tool], [Table, chart],
  [31–38], [Choosing the churn tool · Which kind of analytics?], [Worked example, concept check],
  [38–49], [Match the tool, then its material slide], [Activity (pairs)],
  [49–50], [Myth or reality?], [Myth],
  [50–60], [L35 in three lines · Read before the next lecture], [Recap, doubts, closing question, reading],
)

== Board work

At minute 4, write the hook's question as two columns: *Cognos can* · *Cognos can't*.
Fill them as the class predicts, and return to them at minute 20 (the first check).

At minute 31, draw the worked example's table with the class: criteria down the side,
three tools across. Cross out Cognos's column first, then fill the weights and scores and
multiply.

== Talking points

=== 0–8 · Warm-up and hook
The warm-up recalls L2's layers, Module 3's Cognos and Module 5's three models: today
places the software in those layers. The hook is deliberately close to home: the
reporting tool the company already pays for cannot build Module 5's models, and there
is no money for another licence.

=== 8–20 · Components, layers and the role of analytics
§1.7: BI is "an umbrella term" combining architectures, tools, databases, analytical
tools, applications and methodologies. Sharda gives four major components (Figure 1.4):
a data warehouse with its sources; business analytics, the tools for manipulating,
mining and analysing the warehouse's data; business performance management; and a user
interface such as a dashboard. He adds MicroStrategy's five styles of BI (report delivery
and alerting, enterprise reporting, cube analysis, ad hoc queries, statistics and data
mining): mention them if a student asks why one product can't do everything.

The second slide maps the same idea onto L2's layers and names real products. Sharda's
§5.6 point: BI suites such as Cognos have "some level" of data mining, but focus on
multidimensional modelling and visualization, so they don't compete with mining tools.

§1.8: "analytics" has largely replaced the older labels, and INFORMS's three levels are
descriptive, predictive and prescriptive (Figure 1.5, drawn by Sharda both as a ladder
and as overlapping circles). Descriptive analytics includes reporting, OLAP and alerts;
predictive includes classification, clustering and association (pp. 52–53); prescriptive
is management science's optimization. Analytical tools are what move a company up the
ladder.

=== 20–23 · Concept check
Answer *B*. Ask a pair who chose *A* what Cognos would need for the churn model: the
learning methods of the red box, which it barely has.

=== 23–31 · Choosing a tool
§5.6 names the commercial leaders (IBM SPSS Modeler, SAS Enterprise Miner, Statistica)
and explains why statistics firms make them. Among free tools it describes Weka ("probably
the most popular free" tool, from Waikato), RapidMiner (free for non-commercial use) and
KNIME. "The main difference" between commercial and free tools "is computational
efficiency": the same task on a large dataset may take far longer, or crash for lack of
memory.

The poll chart: KDnuggets' May 2012 poll asked which tools analysts had used for a real
project in the past year. For the first time free-tool users outnumbered commercial-tool
users; 28% used only commercial tools, 30% only free ones, 41% both. Point out that the
red bars dominate the top, and that Excel, second, is a reminder of what analysts really
use. SPSS Modeler, the worked example's commercial candidate, came eleventh with 54
votes, behind MATLAB (80) and SPSS Statistics (62). Cognos, at 16 votes, is far down the
list: a reporting tool, not a mining tool.

Choosing: the five criteria are the slide's; the boxed line is the method for the worked
example: a missing method is a must-have, applied before any weighing.

=== 31–38 · Worked example and check
Uncover the steps one at a time. Cognos goes out on the must-have. Cost gets weight 3
because of the ₹0 budget; the others 2. SPSS Modeler 10 + 8 + 6 + 3 = 27; KNIME 8 + 8 +
6 + 15 = 37. Ask what would change with a ₹10 lakh budget (cost weight 1: SPSS 25, KNIME
27, much closer). The last step brings back L23's sample.

Concept check: answer *A*. Some students will say "prescriptive, because it tells the
manager to order": an alert says what is happening; it recommends no quantity.

=== 38–49 · Activity
Pairs, eight minutes, then three minutes of debrief, taking (d) and (e) last, because
they are where students disagree about the kind of analytics. Leave the material slide
up while pairs work (and send the message if you use a class WhatsApp group).

=== 49–60 · Myth, recap and reading
The myth, the three lines, the closing question and the reading slide.

== Answers

=== Activity: Match the tool

#table(
  columns: (8mm, 1fr),
  table.header[][Answer],
  [a], [Sources and ETL. Not itself analytics: it prepares data for all three kinds. A free ETL tool (Pentaho's community edition) or a KNIME workflow; SQL Server Integration Services if the company already licenses SQL Server.],
  [b], [Reporting. Descriptive. Cognos: already licensed, and it bursts the report to the four managers (L19).],
  [c], [Analytics and mining. Predictive (classification, L28–L30). KNIME, WEKA, RapidMiner or R: free, with the methods.],
  [d], [Analytics and mining. Clustering (L31–L32): Sharda lists it under predictive analytics; accept "descriptive" if the pair explains that it describes groups that exist now. Any of the four free tools.],
  [e], [Analytics and mining. Association rules (L33–L34): predictive in Sharda's scheme. WEKA's Associate tab, KNIME or R.],
  [f], [Analytics (optimization). Prescriptive (L39's production plan). A spreadsheet solver, or R's optimization packages; mining tools are the wrong kind.],
)

=== Concept checks
- *Which tool for which job?* B: Cognos for the report, a mining tool for the model.
- *Which kind of analytics?* A: descriptive.

=== Closing question
"Which Kettle & Kulhad question is still only descriptive, and how could it become
predictive?" Answered as a 2-mark question:

#aside(title: [Good answers])[
  The Monday report shows last week's sales by café: descriptive. Forecasting next
  week's sales per café from past weeks, festivals and rainfall (L8; regression, L12) makes it
  predictive. Or: the wastage report shows which cafés wasted milk; a model of tomorrow's
  demand would predict it before it happens.
]

- 1 mark: a descriptive question from the case, named as such.
- 1 mark: a predictive version, with what it would learn from.

== Misconceptions to watch for

#table(
  columns: (1fr, 1fr),
  table.header[What students say][How to answer],
  ["Cognos is a BI tool, so it does all of BI."], [It covers reporting and OLAP; few products cover all four components well (the first slide).],
  ["Free tools are worse."], [Same methods; the difference is speed on large data (Commercial or free?).],
  ["An alert is prescriptive: it tells you to act."], [It reports what is happening; no recommendation is computed (the second check).],
  ["Pick the tool with the highest score."], [Only after ruling out tools that lack a must-have (the worked example).],
  ["Clustering is descriptive, so it can't be predictive analytics."], [Sharda files clustering and association under predictive; the labels overlap (Figure 1.5's circles).],
)

== If time runs short or long

*Short:* skip "Tools across the architecture" and name two products per layer aloud (4
minutes). Keep the worked example and the activity.

*Long:* repeat the worked example with a ₹10 lakh budget (cost weight 1): SPSS Modeler
25, KNIME 27. Ask what else would now tip the decision (support, the analysts' skills).
Then ask where Excel, second in the poll, fits among the components.

== Reading for students

The same list is on the lecture's last slide.

- *Sharda, Delen & Turban (2014)*, §5.6, pp. 258–264: data mining software tools; the
  2012 poll
- *Sharda, Delen & Turban (2014)*, §1.7–1.8, pp. 44–57: a framework for BI; business
  analytics: descriptive, predictive, prescriptive
