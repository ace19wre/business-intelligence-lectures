#import "style.typ": *

// ---- Syllabus coverage -----------------------------------------------------------
// One row per syllabus item, in the syllabus's order and words. Keep it in step
// with the lectures: when a slide is renamed, added or cut, update its row.

= Syllabus coverage

Every item in the syllabus for Modules 1 to 6 and the course conclusion, in the
syllabus's order and words, with the lecture and slides that teach it and how. Slides
are named by title. Rows in _italics_ aren't syllabus items; they support the ones
around them. Modules 1 to 6 are fully covered, and every module's lecture hours match
the syllabus's split.
Where the syllabus separates items with a semicolon as well as commas, both split rows.

Every lecture also has a warm-up, a case hook, objectives, a recap in three lines
with a closing question, and a reading slide; these aren't repeated below.

#let coverage(..rows) = table(
  columns: (34mm, 1fr, 42mm),
  table.header[Syllabus item][Where][How],
  ..rows,
)

== Module 1 · Introduction to Decision Support Systems and Business Intelligence

CO1, 6 hours: 1.1 in L1–L3 (3 hours), 1.2 in L4–L6 (3 hours).

=== 1.1 Business Intelligence

Vercellis (2009) chapter 1; Grossmann & Rinderle-Ma (2015) §1.1–1.2 and the DPDP Act,
2023, in L3.

#coverage(
  [BI concepts], [L1: Business intelligence, defined · Where the term came from · Four features of any BI system · The aim: effective and timely decisions · What BI changes about a decision · Why not just trust the manager?], [Case hook (the Thane question), teaching],
  [components architecture], [L2: Three components of every BI system · ETL: extract, transform, load · Warehouse or mart? · Which component fixes it?], [Teaching, concept check],
  [future of BI], [L3: Where BI is heading · Since the textbooks], [Teaching, beyond the books],
  [business user experience], [L3: Different users, different BI · Four ways BI meets the business · KPIs and influential factors · Why nobody opened the dashboard · The numbers don't match], [Case hook, teaching, concept check],
  [data for BI], [L1: Where BI's data comes from; L2: One vada pav, till to dashboard], [Teaching, worked example],
  [data-information-knowledge relationship], [L1: From data to knowledge · Data · Information · Knowledge · The Thane question, from data to action · Data, information or knowledge? · BI and knowledge management], [Worked example, concept check, activity "Sort the statements"],
  [role of mathematical models], [L2: The BI pyramid · Passive and active · Why mathematical models? · What a model gives you, beyond the answer · The cycle of a BI analysis · Which phase is this?], [Pyramid diagram, teaching, concept check],
  [BI architecture], [L2: Kettle & Kulhad, as a BI architecture · What makes a BI project work · Building one: four phases], [Architecture diagram, activity "Draw the architecture", myth],
  [ethics in BI], [L3: A famous case · Ethics in BI · India's DPDP Act, 2023 · Can marketing do this?], [Case study, concept check, activity "The geofence proposal"],
)

=== 1.2 Decision Support Systems

Vercellis (2009) chapter 2.

#coverage(
  [Definition of system], [L4: What is a system? · Feedback: systems that learn · Effective, efficient, or both? · Effectiveness or efficiency?], [Teaching, concept check],
  [representation of decision-making process], [L4: A decision is a choice between alternatives · Five phases of a decision · Symptom or problem? · The 41st café, phase by phase · Which phase is this? · Two ways to classify a decision · Nine kinds of decision · Different decisions need different information], [Case hook (the 41st café), worked example, concept checks, activity "Place the nine decisions"],
  [evolution of information systems], [L5: From data processing to BI · What each step solved · Which kind of system? · Why reports weren't enough], [Timeline, concept check],
  [_The DSS itself_], [_L5: Decision support system, defined · Inside the roster helper · Andheri plans next Friday · What a DSS should be · Which component answers it? · What a DSS gives an organisation_], [_Worked example, concept check, myth, activity "Take the roster helper apart"_],
  [DSS development], [L6: Four phases of DSS development · Build it in small pieces · Why DSS projects succeed or fail · What went wrong? · One answer: the kitchen DSS], [Case hook (the central kitchen), concept check, activity "Plan the kitchen DSS"],
  [common strategies and approaches of decision makers], [L6: Two approaches to deciding · Absolute or bounded rationality? · Which kind of rationality? · Beyond the syllabus: three traps], [Teaching, concept check, beyond the books],
  [_Module 1 recap_], [_L6: Module 1 on one page · Exam practice_], [_Concept map, 5-mark question_],
)

== Module 2 · Modelling in Business Intelligence

CO2, 7 hours: 2.1 in L7–L10 (4 hours), 2.2 in L11–L13 (3 hours). Grossmann &
Rinderle-Ma (2015) chapter 2.

=== 2.1 Models, model building and assessment; logical and graph structures

#coverage(
  [Models and modelling in BI], [L7: Models everywhere · Three ways to represent a business · Three kinds of models of phenomena · Which approach is this? · Iconic or linguistic? · A model structure], [Case hook (the local train map), concept check, myth],
  [Model Presentation], [L7: The language depends on the question · One question, three languages · Which language fits?], [Worked example, activity "One relation, three audiences", concept check],
  [Model Building], [L8: From the business to a model · Three things every modelling method must settle · Which topic is the problem? · Three versions of a forecast], [Case hook (the perfect forecast), worked example with a chart, concept check],
  [Model Assessment and Quality of Models], [L8: Why the perfect forecast failed · Five quality criteria for a model · Criteria for models built from data · Which criterion fails? · Models and patterns], [Activity "Judge the churn score", concept check, myth],
  [Modelling using Logical Structures: ontology & Frame], [L9: Propositional logic · Predicate logic · When is a logical model true? · Which formula says it? · Ontology · An ontology for Kettle & Kulhad · The ontology, drawn · Ontologies in practice · Frames · Default or value? · Closed world or open world?], [Case hook (three "active member" counts), worked example, diagram, concept checks, activity "Write a frame", myth],
  [Modelling using graph structure: Business process model and notation], [L10: Graphs · Special graphs, and the questions they answer · Business Process Model and Notation · Drawing the order-ahead process · The order-ahead process · Follow the token · Which gateway waits? · Petri nets, briefly], [Case hook (cold chai), worked example, BPMN diagrams, concept check, activity "Complete the delivery process", myth],
)

=== 2.2 Probabilistic and analytical structures; model and data

#coverage(
  [Modelling using probabilistic structures], [L11: Why probability belongs in BI models · Joint, marginal, conditional · Independent or not? · Read the table · Bayes' theorem · Will a quiet member leave? · The 1,000 members, drawn · Random variables and distributions · Two families worth knowing · Covariance and correlation · What does 0.85 mean?], [Predict-then-reveal, worked example, icon array and charts, concept checks, activity "Monsoon and pakoras", myth],
  [Modelling using analytical structure], [L12: Functions as models · The best price for masala chai · So charge ₹15? · Population and sample · Estimates and how sure we are · Testing a claim · What does p = 0.03 mean? · Regression: $Y = f(X) + epsilon$ · Markov chains], [Case hook (chai price), worked example with a chart, concept checks, diagram, activity "Read the regression", myth],
  [Model and Data: data Generation], [L13: Where BI data comes from · Association or cause? · Which plan shows a cause? · Measuring the variables], [Case hook (the monsoon combo), concept check],
  [The Role of time], [L13: Time in the order process · Why time is hard to measure · Context changes what a number means], [Teaching, timeline diagram],
  [Data Quality], [L13: Data quality: fit for use · Which dimension? · Improving and managing quality], [Concept check, activity "Audit the extract", myth],
  [_Module 2 recap_], [_L13: Module 2 on one page · Exam practice_], [_Concept map, 10-mark question_],
)

== Module 3 · Reporting and Authoring

CO3, 7 hours: 3.1 in L14–L16 (3 hours), 3.2 in L17–L18 (2 hours), 3.3 in L19–L20
(2 hours). Sharda, Delen & Turban (2014) chapters 3–4 and Grossmann & Rinderle-Ma
(2015) chapters 3–4, with IBM's Cognos guides for how each report is built.

=== 3.1 Building reports; types of reports

#coverage(
  [Building reports with relational vs multidimensional data models], [L14: What a business report is · Three kinds of management report · Inside a reporting system · Which part failed? · Two jobs for data: OLTP and OLAP · Facts and dimensions · The cube and its operations · Same bills, two reports · Relational or dimensional style? · Which style fits?], [Case hook (which café fell behind?), diagrams, worked example, concept checks, activity "List or crosstab?", myth],
  [types of reports: list], [L15: The list report · What does grouping do?], [Teaching, concept check],
  [crosstab], [L15: The crosstab report · Tonight's kitchen sheet, built], [Case hook (the kitchen sheet), worked example, activity "Pune's weekend"],
  [statistics], [L15: Statistics reports · A control chart: is the process behaving? · What does day 17 tell you?], [Teaching, control chart, concept check, myth],
  [chart], [L16: Pick the chart for the message · The expense pie, redrawn · Which chart?], [Case hook (did March make money?), worked example with a chart, concept check, myth],
  [map], [L16: Map reports: when the question is "where"], [Teaching, closing question],
  [financial reports], [L16: Financial reports · Labels that read the same everywhere · March's P&L, built · Why is +25 red?], [Worked example, concept check, activity "The Andheri P&L"],
)

=== 3.2 Grouping, filtering, calculations, formatting and drilling

#coverage(
  [Data grouping and sorting], [L17: Grouping and sorting · Small, medium or large?], [Case hook (the Monday report), teaching, concept check],
  [report filtering], [L17: Detail filters, summary filters and prompts · Detail or summary?], [Teaching, concept check, activity "The cancellations report", myth],
  [calculations], [L17: Calculations · The Monday report, built], [Teaching, worked example],
  [conditional formatting], [L18: Conditional styles · Which style helps?], [Case hook (why did Thane fall?), teaching, concept check, myth],
  [summary lines], [L18: Summary lines · What goes in the total row?], [Teaching, concept check],
  [drill-up], [L18: Drill up and drill down · Drill-through: from report to report], [Teaching, diagram],
  [drill-down], [L18: Drill up and drill down · Drill-through: from report to report], [Teaching, diagram, activity "Make the Monday report clickable"],
  [drill-through capabilities], [L18: Drill-through: from report to report], [Diagram, activity "Make the Monday report clickable"],
)

=== 3.3 Running reports and output formats

#coverage(
  [Running and scheduling reports], [L19: Running a report · Run it live, or save it? · Scheduling a report · What happens at month-end? · A clock or a trigger? · One report, many readers · The Monday pack, scheduled], [Case hook (the Monday pack by hand), diagram, worked example, concept checks, activity "Schedule the kitchen sheet", myth],
  [report output formats: PDF], [L20: Four formats, four jobs · What survives the export? · The Monday pack, in four formats], [Case hook (four complaints), worked example, activity "Which format?"],
  [Excel], [L20: Four formats, four jobs · What survives the export?], [Teaching, myth],
  [CSV], [L20: Four formats, four jobs · What survives the export? · A format for finance], [Teaching, concept check],
  [XML], [L20: Four formats, four jobs · What survives the export?], [Teaching, activity "Which format?"],
  [_Module 3 recap_], [_L20: Module 3 on one page · Exam practice_], [_Concept map, 10-mark question_],
)

== Module 4 · Data Preparation

CO4, 7 hours: 4.1 in L21–L22 (2 hours), 4.2 in L23–L24 (2 hours), 4.3 in L25–L27 (3 hours).
Vercellis (2009) chapters 6–7.

=== 4.1 Data validation and transformation

#coverage(
  [Data validation: incomplete data], [L21: Three ways data goes wrong · Which problem? · Four treatments for missing values · The members with no age · What fills the gap?], [Case hook (the member table), worked example, concept checks, activity "Clean the member sample", myth],
  [noisy data], [L21: Three ways data goes wrong · Finding outliers], [Teaching, chart, activity "Clean the member sample"],
  [Data transformation: standardization], [L22: Why scale? · Three standardizations · What was the bill? · Who is M-58213 most like, scaled? · What does z = 2.5 mean?], [Case hook (who is M-58213 most like?), worked example, concept checks, myth],
  [feature extraction], [L22: Feature extraction: new columns from old · Features for the churn model], [Teaching, chart, activity "Extract the features"],
)

=== 4.2 Data reduction

#coverage(
  [Data reduction: sampling], [L23: Why reduce the data? · Sampling · A sample that keeps the leavers · Which sample keeps Pune at 30%?], [Case hook (six hours a try), worked example, concept check],
  [feature selection], [L23: Three kinds of feature selection · Searching for a good subset · Which method today?], [Teaching, concept check, activity "Pick the features", myth],
  [principal component analysis], [L24: Principal component analysis · How many components? · How many for 80%? · What do the components mean?], [Case hook (columns that say the same thing), charts, worked example, concept check, myth],
  [data discretization], [L24: Discretization · Banding nine average bills · Which discretization?], [Worked example, concept check, activity "Band the bills"],
)

=== 4.3 Data exploration

#coverage(
  [Data exploration: univariate analysis], [L25: Charts for one attribute · The centre: mean, median, mode · Spread · How many within 2 sd? · The shape of a distribution · Reading the summary · How varied is a category? · Mean or median?], [Case hook (what is a typical bill?), worked example, concept checks, activity "Summarize the waits", myth],
  [bivariate analysis], [L26: Four kinds of pair · App share, left against stayed · Covariance and correlation · r for five hot days · Contingency tables · Does tier go with leaving?], [Case hook (does the app keep members?), charts, worked examples, activity "Pairs at Kettle & Kulhad"],
  [multivariate analysis], [L27: Fifteen pairs · Charts for many attributes · The correlation matrix · Covariance matrix and total variance · Which pair is redundant?], [Case hook (fifteen pairs), scatter-plot matrix and spider web, concept check, activity "Read the café matrix", myth],
  [graphical analysis], [L25: Charts for one attribute · Quartiles, box plots and outliers; L26: Four kinds of pair · App share, left against stayed; L27: Charts for many attributes], [Histogram, box plots, scatter plots, scatter-plot matrix, spider web],
  [correlation measures], [L26: Covariance and correlation · r for five hot days · What does r = 0.02 say?; L27: The correlation matrix · Covariance matrix and total variance · Which pair is redundant?], [Worked example, concept checks, myth, activity "Read the café matrix"],
  [contingency tables], [L26: Contingency tables · Does tier go with leaving? · Independent or not?], [Worked example, concept check, activity "Pairs at Kettle & Kulhad"],
  [identification of outliers], [L21: Finding outliers; L25: Quartiles, box plots and outliers · Reading the summary], [Box plot, worked example, activity "Summarize the waits"],
  [_Module 4 recap_], [_L27: Module 4 on one page · Exam practice_], [_Concept map, 10-mark question_],
)

== Module 5 · Machine Learning in the BI Process

CO5, 7 hours: 5.1 in L28–L30 (3 hours), 5.2 in L31–L32 (2 hours), 5.3 in L33–L34 (2 hours).
Vercellis (2009) chapters 10–12, in the syllabus's order.

=== 5.1 Classification

#coverage(
  [Classification problems], [L28: Who gets the voucher? · A classification problem · Which is a classification problem? · Three phases · A rule on ten held-out members · Which accuracy to report? · Four families of classifier · Scores and thresholds], [Case hook (who gets the voucher?), diagram, worked example, concept checks, activity "Test the rule", chart, myth],
  [evaluation of classification models], [L29: 85% accurate · Judging a classifier · Three ways to test · Which method? · The confusion matrix · Two models, 1,000 test members · Precision or recall? · ROC curves · Cumulative gain and lift], [Case hook (85% accurate), diagram, worked example, concept checks, activity "Score the model", charts, myth],
  [Bayesian methods], [L30: Three warning signs · Bayes, for classification · The naive assumption · Naive Bayes for M-90311 · Counting twice? · Bayesian networks], [Case hook (three warning signs), worked example, concept check, diagram, activity "Naive Bayes by hand", myth],
  [Logistic Regression], [L30: Logistic regression · Reading a churn model · What does −1.2 say?], [Chart, worked example, concept check],
)

=== 5.2 Clustering

#coverage(
  [Clustering methods: partition methods], [L31: Segments, not labels · Clustering · How alike are two members? · Who decides the clusters? · K-means · Two clusters from six members · When does K-means stop? · K-medoids], [Case hook (segments, not labels), charts, concept checks, worked example, activity "K-means by hand", myth],
  [hierarchical methods], [L32: How many groups? · Merge or split · How close are two clusters? · Five cafés, single linkage · The dendrogram · How many clusters?], [Case hook (how many groups?), chart, worked example, dendrogram, concept check, activity "Build the dendrogram"],
  [evaluation of clustering models], [L32: Judging clusters · Silhouettes for the five cafés · A negative silhouette], [Worked example, chart, concept check, myth],
)

=== 5.3 Association rules

#coverage(
  [Association Rules: structure of association rules], [L33: What goes with chai? · Transactions and rules · Support, confidence, lift · Samosa → chai · Strong is not enough · High confidence, low lift · Why not score every rule? · Which measure stays the same? · One dimension or several], [Case hook (what goes with chai?), bill matrix, worked example, lift chart, concept checks, diagram, activity "Score the rules", myth],
  [Apriori Algorithm], [L34: Too many itemsets · The Apriori principle · Apriori, step by step · Apriori on the Andheri bills · Which candidate to skip? · Six rules from one triple · How many rules? · General association rules], [Case hook (too many itemsets), lattice diagram, chart, worked examples, concept checks, activity "Apriori by hand", myth],
  [_Module 5 recap_], [_L34: Module 5 on one page · Exam practice_], [_Concept map, 10-mark question_],
)

== Module 6 · BI Applications

CO5, 6 hours: 6.1 in L35–L36 (2 hours), 6.2 in L37–L38 (2 hours), 6.3 in L39–L40 (2 hours).
Then the one-hour course conclusion, L41. Sharda, Delen & Turban (2014) chapters 1, 3
and 5, and Vercellis (2009) chapters 1, 3, 13 and 14.

=== 6.1 Tools for Business Intelligence

#coverage(
  [Tools for Business Intelligence], [L35: Which software? · Four components of a BI system · Tools across the architecture · Commercial or free? · What analysts used in 2012 · Choosing a tool · Choosing the churn tool], [Case hook (which software?), diagram, chart, worked example, activity "Match the tool", myth],
  [role of analytical tools in BI], [L35: The role of analytical tools · Which tool for which job? · Which kind of analytics?], [Diagram, concept checks],
  [analytical tools: WEKA, KNIME, RapidMiner, R], [L36: One model, four tools · Four tools at a glance · WEKA's Explorer · Which tab? · Reading WEKA's output · The churn model in KNIME · The churn model in R · Module 5 in each tool · Which tool? · Choosing among the four], [Case hook (one model, four tools), tables, diagrams, worked example, concept checks, activity "Pick a tool", myth],
)

=== 6.2 Analytics, ERP and BI in business functions

#coverage(
  [Data analytics, business analytics], [L37: The ERP will do it · Data analytics and business analytics · Which step decides?], [Case hook (the ERP will do it), diagram, concept check],
  [ERP and BI], [L37: What an ERP does · ERP and BI side by side · ERP feeds BI · Why not ask the ERP? · Which needs BI?], [Diagrams, table, worked example, concept check, activity "ERP or BI?", myth],
  [BI in operations management], [L38: Four managers, one warehouse · BI in four functions · Operations: staff to the forecast], [Case hook (four managers, one warehouse), table, chart],
  [inventory management], [L38: Inventory: the reorder point · When to order milk], [Chart, worked example],
  [HR management], [L38: HR: churn, for staff · Which method?], [Table, concept check],
  [CRM], [L38: CRM: relational marketing · A member's lifetime · What is a regular worth? · Where should the money go?], [Chart, worked example, concept check, activity "Brief the four managers", myth],
)

=== 6.3 BI applications

#coverage(
  [BI applications in marketing], [L39: Diwali week · BI in marketing · Revenue management · Where does revenue management fit?], [Case hook (Diwali week), diagram, concept check],
  [logistics], [L39: BI in logistics · Tactical planning · Planning Diwali week · Three ways to meet the peak · Backlog or lost sale?], [Diagram, chart, worked examples, concept check, activity "Plan the festival week", myth],
  [production], [L39: BI in production; the kitchen plans in Planning Diwali week and Three ways to meet the peak are production plans], [Teaching slide, worked examples],
  [finance, banking], [L40: A loan, a phone company and a sales team · BI in finance and banking · Which mistake costs more? · Where to set the threshold], [Case hook (a loan, a phone company and a sales team), table, concept check, chart, worked example],
  [telecommunications], [L40: BI in telecommunications], [Diagram],
  [salesforce management], [L40: Salesforce management · Response functions · Four calls, two territories · Sales are flat], [Diagram, chart, worked example, concept check, activity "Allocate the calls", myth],
)

== Course conclusion

1 hour, L41.

#coverage(
  [Recap of Modules], [L41: Back to Thane · The course on one page · Where each module sits], [Case hook (back to Thane), course map, architecture diagram],
  [Outcomes], [L41: Course outcomes · Which module?], [Table, concept check],
  [Applications], [L41: The Thane question, answered · The cycle, not a line · Which method?], [Worked example, chart, diagram, concept check, activity "Trace one decision", myth],
  [Summarization], [L41: Exam practice · Writing a 10-mark answer · The course in three lines], [10-mark question, answer plan],
)
