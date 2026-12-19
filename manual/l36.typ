#import "style.typ": *

= L36 · WEKA, KNIME, RapidMiner and R

#at-a-glance(
  ([Syllabus], [6.1: analytical tools: WEKA, KNIME, RapidMiner, R]),
  ([Outcome], [CO5]),
  ([Sources], [Sharda, Delen & Turban (2014) §5.6 "Data mining software tools" (pp. 258–264): Weka, RapidMiner and KNIME, the free-versus-commercial difference, the 2012 poll. Vercellis (2009) Appendix A "Software tools" (pp. 399–400): R and Weka, both open source. The syllabus also lists KNIME's quick-start guide as an e-book]),
  ([Students will], [describe WEKA, KNIME, RapidMiner and R by origin, interface and strengths; find Module 5's methods in each tool, and read a tool's model output; choose a tool for a given team and task]),
  ([Before class], [The activity's material is on the slide after its red slide. Optionally, keep the "Pick a tool" message ready to send to a class WhatsApp group (WhatsApp messages, end of this manual). If a projector and a laptop with WEKA or KNIME are at hand, a two-minute live look at the Explorer or a workflow helps, but nothing depends on it. Nothing to print]),
  ([Not from the books], [Everything specific to a tool comes from its own documentation, not the books: KNIME's start at the University of Konstanz, the Explorer's tab names, the node, operator and function names, WEKA's output layout, the KNIME workflow and the R code. The R packages e1071 (`naiveBayes`) and arules (`apriori`) are add-ons from CRAN. WEKA's output uses L29's confusion matrix, so the numbers match. Sharda describes RapidMiner as free for non-commercial use from Rapid-I; it has since changed owners and editions, so check the current terms before recommending it to students]),
)

== The plan

#table(
  columns: (17mm, 1fr, 30mm),
  table.header[Minutes][Slides][Device],
  [0–4], [What do you remember from L28 to L35?], [Warm-up],
  [4–8], [One model, four tools · By the end of this lecture], [Case hook, predict, objectives],
  [8–17], [Four tools at a glance · WEKA's Explorer], [Table, figure],
  [17–20], [Which tab?], [Concept check],
  [20–27], [Reading WEKA's output], [Worked example],
  [27–36], [The churn model in KNIME · The churn model in R · Module 5 in each tool], [Diagram, code, table],
  [36–42], [Which tool? · Choosing among the four], [Concept check, diagram],
  [42–53], [Pick a tool, then its material slide], [Activity (pairs)],
  [53–54], [Myth or reality?], [Myth],
  [54–60], [L36 in three lines · Read before the next lecture], [Recap, doubts, closing question, reading],
)

== Board work

At minute 4, write the four names across the board and, under each, the class's guesses
at "what would make you choose it". Return to them at minute 39 with the spectrum: clicks,
workflows, code.

At minute 20, copy WEKA's confusion matrix and label its rows *actual* and its columns
*predicted*: the layout trips students who learnt L29's table first.

== Talking points

=== 0–8 · Warm-up and hook
The warm-up brings back L29's two test ideas and L35's poll. The hook sets one fixed job,
L30's churn model tested as in L29 and rerun every Monday, so the tools can be compared
on the same work.

=== 8–20 · The four tools and WEKA
§5.6: Weka is "probably the most popular free (and open source)" tool, from the
University of Waikato, with many algorithms and "an intuitive user interface";
RapidMiner, from Rapid-I, is free for non-commercial use and stands out for its
graphical interface, number of algorithms and visualization; KNIME is free and open
source with an "appealing graphical user interface". Vercellis's Appendix A recommends
only open source tools: R, "an environment for data analysis and graph plotting" with a
language and packages covering classification, regression, clustering, association rules
and optimization; and Weka, written in Java under the GNU licence.

The Explorer's six tabs follow Modules 4 and 5 almost one for one, which is why WEKA is
the common teaching tool.

Concept check: answer *C*.

=== 20–27 · Worked example
WEKA's tenfold cross-validation tests every member once, so the matrix adds to 1,000.
The numbers are L29's: say so after step 4 and let students recognise them. WEKA reports
each rate per class; the "left" row is the one marketing cares about. Precision 0.656 is
L29's 66%.

=== 27–36 · KNIME, R and the method table
The workflow is read left to right: each node does one job and passes a table on.
Partitioning splits 70/30 (L28's split); the learner's model goes to the predictor,
which scores the 30%; the Scorer prints the confusion matrix. RapidMiner calls the same
ideas operators and processes.

The R slide is L30's logistic model, `glm` with `family = binomial`; `summary` prints the
coefficients whose signs L30 taught students to read. The point is reproducibility: the
script is the record.

The method table is for reference, not memorizing. The one thing to say aloud:
RapidMiner mines frequent itemsets with FP-Growth, a faster relative of Apriori that
gives the same itemsets.

=== 36–42 · Check and choosing
Concept check: answer *B*. Then the spectrum: quickest to learn on the left, most
flexible on the right. All four read files and databases; size is handled by sampling
first (L23).

=== 42–53 · Activity
Pairs, eight minutes, then three minutes of debrief. Accept any tool with a reason from
L35's criteria; the table below gives the expected ones. Leave the material slide up while
pairs work (and send the message if you use a class WhatsApp group).

=== 53–60 · Myth, recap and reading
The myth uses the poll from L35: free tools are mainstream, their limit is efficiency on
very large data. Then the three lines, the closing question and the reading slide.

== Answers

=== Activity: Pick a tool

#table(
  columns: (8mm, 1fr),
  table.header[][Answer],
  [a], [*WEKA*: the Explorer tries many algorithms on one dataset in an afternoon, no code. (People, tasks.)],
  [b], [*KNIME* (or RapidMiner): a saved workflow reads the warehouse and reruns every Monday. (Data, interface.)],
  [c], [*R*: packages offer almost any method, and the script records every step. (Tasks.)],
  [d], [*KNIME* or *RapidMiner*: visual, no code, with k-Means as a node or operator. WEKA's Cluster tab also works. (People, interface.)],
  [3], [Any reasoned pair, for example: team (b) could schedule an R script instead; team (d) could start in WEKA; team (a) could compare with RapidMiner.],
)

=== Reading WEKA's output (worked example)
Accuracy 900 ÷ 1,000 = 90%; recall (TP Rate, left) 105 ÷ 150 = 0.700; precision
105 ÷ 160 = 0.656; FP Rate 55 ÷ 850 = 0.065. For "stayed": TP Rate 795 ÷ 850 = 0.935,
FP Rate 45 ÷ 150 = 0.300, precision 795 ÷ 840 = 0.946.

=== Concept checks
- *Which tab?* C: Associate.
- *Which tool?* B: KNIME.

=== Closing question
"Which tool would you learn first, and why?" Answered as a 2-mark question:

#aside(title: [Good answers])[
  WEKA first, to learn the methods: its tabs follow the modules and it needs no code.
  Or KNIME first, because workflows are what a company reruns every week. Or R first,
  because a script records every step and any method is available.
]

- 1 mark: a tool.
- 1 mark: a reason tied to a criterion from L35 (tasks, data, interface, people, cost).

== Misconceptions to watch for

#table(
  columns: (1fr, 1fr),
  table.header[What students say][How to answer],
  ["WEKA's matrix is the other way round from L29's."], [Same layout: rows actual, columns predicted (the worked example).],
  ["R is only for statisticians."], [It is the most used tool in the poll; a few lines fit the churn model (the R slide).],
  ["Visual tools can't be rerun."], [A saved KNIME workflow or RapidMiner process reruns on new data (the KNIME slide).],
  ["Each tool has different methods."], [The same Module 5 methods, under different names (Module 5 in each tool).],
  ["Free means unsupported."], [Communities and documentation support them; the real limit is very large data (the myth).],
)

== If time runs short or long

*Short:* skip "Module 5 in each tool" and point to it as reference (3 minutes). Keep the
worked example and the activity.

*Long:* a live demonstration, if a laptop is available: open a small CSV in WEKA's
Explorer, run NaiveBayes with tenfold cross-validation, and read the output with the
class as in the worked example. Without a laptop, ask pairs to write the KNIME workflow
for K-means segments (CSV Reader, Normalizer, k-Means, a scatter plot).

== Reading for students

The same list is on the lecture's last slide.

- *Sharda, Delen & Turban (2014)*, §5.6, pp. 258–264: data mining software tools
- *Vercellis (2009)*, Appendix A, pp. 399–400: software tools: R and Weka
