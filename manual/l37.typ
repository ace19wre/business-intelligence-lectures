#import "style.typ": *

= L37 · Data analytics, business analytics, ERP and BI

#at-a-glance(
  ([Syllabus], [6.2: data analytics, business analytics, ERP and BI]),
  ([Outcome], [CO5 · CO6]),
  ([Sources], [Sharda, Delen & Turban (2014) §1.7–1.8 (pp. 44–57): BI and business analytics, INFORMS's three levels; §3.3 "Data warehousing process overview" (pp. 117–120): warehouse data "may also come from an OLTP or ERP system"; §3.6 "OLAP versus OLTP" (p. 140). Vercellis (2009) §3.1 "Definition of data warehouse" (pp. 45–50): ERP as the transactional applications, and four reasons to keep the warehouse apart: integration, quality, efficiency, extendability]),
  ([Students will], [tell data analytics from business analytics, with the three kinds of analytics; explain what an ERP system does and how it differs from BI; show how ERP data feeds BI, and why the warehouse is kept apart]),
  ([Before class], [The activity's material is on the slide after its red slide. Optionally, keep the "ERP or BI?" message ready to send to a class WhatsApp group (WhatsApp messages, end of this manual). Nothing to print]),
  ([Not from the books], [The split between data analytics (producing findings) and business analytics (deciding with them) is common usage; Sharda treats "analytics" as one term with three levels. The ERP modules drawn around one database are a typical set, not a list from the books. All case figures are invented: the 30% pakora rise (it echoes L11's activity), the 18 months of bills the ERP keeps online, the cafés' different codes for kulhad chai. The four reasons are Vercellis's; the slide calls his "extendability" *history*]),
)

== The plan

#table(
  columns: (17mm, 1fr, 30mm),
  table.header[Minutes][Slides][Device],
  [0–4], [What do you remember from L2 to L36?], [Warm-up],
  [4–8], [The ERP will do it · By the end of this lecture], [Case hook, predict, objectives],
  [8–14], [Data analytics and business analytics], [Diagram, table],
  [14–17], [Which step decides?], [Concept check],
  [17–30], [What an ERP does · ERP and BI side by side · ERP feeds BI], [Diagrams, table],
  [30–37], [Why not ask the ERP?], [Worked example],
  [37–40], [Which needs BI?], [Concept check],
  [40–51], [ERP or BI?, then its material slide], [Activity (pairs)],
  [51–52], [Myth or reality?], [Myth],
  [52–60], [L37 in three lines · Read before the next lecture], [Recap, doubts, closing question, reading],
)

== Board work

At minute 4, write the founder's question and two columns, *the ERP can* · *the ERP
can't*. Students fill them now and correct them at minute 37.

At minute 30, write Vercellis's four words down the side, *integration, history,
efficiency, quality*, and fill one line for each step of the worked example.

== Talking points

=== 0–8 · Warm-up and hook
The warm-up recalls L2's operational systems and ETL, L35's three levels and L36's
workflows. The hook is a real question founders ask when an ERP project starts: if one
system now holds everything, why keep the warehouse?

=== 8–17 · Data analytics and business analytics
§1.8: "analytics" has largely replaced older labels, and many now use it in place of
BI. Sharda's definition: developing actionable decisions or recommendations from
insights in historical data. INFORMS: computer technology, management science and
statistics combined to solve real problems. The diagram separates the two halves of
that definition: data analytics produces the finding; business analytics is the
decision taken with it. The three levels (L35) describe how far the analytics goes.

Concept check: answer *C*.

=== 17–30 · ERP
Vercellis §3.1: internal data live in "transactional systems or operational systems",
gathered by applications that run administration, accounting, production and logistics,
and "this collection of transactional software applications is termed enterprise
resource planning (ERP)". Sharda §2.2 lists ERP among the enterprise information
systems. The diagram's point: one shared database, so a goods receipt entered once is
seen by purchasing, inventory and finance.

Side by side: Sharda §3.6 calls these OLTP systems (ERP, CRM, SCM, point of sale); they
automate daily transactions but "are not designed for ad hoc analysis and complex
queries". OLAP uses the data OLTP captures, and OLTP runs the processes OLAP's decisions
manage.

ERP feeds BI: Sharda §3.3's list of warehouse sources includes OLTP and ERP systems and
external data such as the census. Mention that ERP vendors also sell BI modules: they
still keep a separate analytical store.

=== 30–40 · Worked example and check
Each step is one of Vercellis's four reasons for a warehouse kept apart from the
operational systems. *Integration*: decision support needs several sources, including
outside data. *Extendability*: operational systems keep a limited span and archive the
rest; BI needs all past data. *Efficiency*: a "killer" query on the transactional
systems would slow the company's routine work. *Quality*: data are checked and
corrected as they are loaded.

Concept check: answer *C*.

=== 40–51 · Activity
Pairs, eight minutes, then three minutes of debrief, taking question 3 last: it shows
that most BI needs start in ERP data. Leave the material slide up while pairs work (and
send the message if you use a class WhatsApp group).

=== 51–60 · Myth, recap and reading
The myth answers the founder. Then the three lines, the closing question and the
reading slide.

== Answers

=== Activity: ERP or BI?

#table(
  columns: (8mm, 1fr),
  table.header[][Answer],
  [a], [ERP: a purchase order is a transaction.],
  [b], [BI, descriptive: three months of history by café. The wastage entries come from the ERP's inventory records.],
  [c], [ERP: payroll.],
  [d], [BI, predictive. Its data are mainly the tills' sales (and weather, festivals), not the ERP.],
  [e], [ERP: a goods receipt.],
  [f], [BI, descriptive: a dashboard of actual against budget (L16). The budget and the costs come from the ERP's finance records.],
  [g], [BI, prescriptive: shortest routes over the café network (L10, L39). The café list and the orders to deliver come from the ERP.],
  [h], [ERP: one current figure, read from the inventory screen.],
  [3], [(b), (f) and (g) use ERP data; (d) uses mainly the tills.],
)

=== Concept checks
- *Which step decides?* C: sending the fryer because of the finding.
- *Which needs BI?* C: three years of monsoon sales with rainfall.

=== Closing question
"Name one ERP report and one BI analysis Kettle & Kulhad's finance team would use."
Answered as a 2-mark question:

#aside(title: [Good answers])[
  ERP report: invoices due for payment this week, today's cash book, or a supplier's
  ledger. BI analysis: actual against budget by area over the year with drill-down to
  cafés (L16), the trend in cost per cup, or a cash forecast for the ten new cafés.
]

- 1 mark: an ERP report on current transactions.
- 1 mark: a BI analysis needing history, several sources or a model.

== Misconceptions to watch for

#table(
  columns: (1fr, 1fr),
  table.header[What students say][How to answer],
  ["The ERP has all the data, so it's the warehouse."], [It holds current transactions, not years of history or outside data (the worked example).],
  ["Data analytics and business analytics are the same."], [One produces the finding, the other decides with it (the first check).],
  ["Run the reports on the ERP; it's the same data."], [Heavy queries slow the transactions everyone depends on (Vercellis's efficiency).],
  ["An ERP is a BI tool."], [It is an operational (OLTP) system; BI is analytical (OLAP), though vendors sell both.],
  ["BI replaces the ERP."], [BI needs the ERP as its main source (ERP feeds BI).],
)

== If time runs short or long

*Short:* skip "ERP and BI side by side" and say its two rows that matter: purpose
(run against analyse) and time span (recent against all years) (3 minutes). Keep the
worked example and the activity.

*Long:* ask the class to draw L2's architecture again with the ERP in it, then add the
CRM and the loyalty app. Then ask which of the four reasons would still hold if the
ERP vendor sold a BI module (all four: the module still needs its own store).

== Reading for students

The same list is on the lecture's last slide.

- *Sharda, Delen & Turban (2014)*, §1.7–1.8, pp. 44–57: a framework for BI; business
  analytics
- *Sharda, Delen & Turban (2014)*, §3.3, pp. 117–120: the data warehousing process:
  ERP among the sources
- *Vercellis (2009)*, §3.1, pp. 45–50: why the warehouse is kept apart from the
  operational (ERP) systems
