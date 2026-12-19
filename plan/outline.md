# BIDV lecture decks: outline for Modules 1–6

Course AIDLC7041 Business Intelligence. One deck file per module (`module-1.typ`,
`module-2.typ`, `module-3.typ`, `module-4.typ`, `module-5.typ`, `module-6.typ`), each compiled three ways: dark with reveals for projecting, dark for the softcopy, light for the printout. One instructor's
manual (Typst PDF, same brand style).

## Sources

| Module | Follows | Notes |
|---|---|---|
| 1 | Vercellis, *Business Intelligence: Data Mining and Optimization for Decision Making*, Wiley 2009, ch. 1–2 | Syllabus 1.1 and 1.2 use Vercellis's section titles almost word for word |
| 1 (gaps) | Sharda, Delen & Turban, *Business Intelligence and Analytics: Systems for Decision Support*, 10e, Pearson 2014, ch. 1 | "Business user experience" and "future of BI" are not Vercellis headings |
| 2 | Grossmann & Rinderle-Ma, *Fundamentals of Business Intelligence*, Springer 2015, ch. 2 (pp. 35–85) | Syllabus 2.1 = book 2.1–2.3; syllabus 2.2 = book 2.4–2.5. Probabilistic structures are book 2.4.2, inside "Analytical Structures". Full book in `sources/` (ISBN 978-3-662-46530-1) |
| 3 | Sharda, Delen & Turban (10e Global) ch. 3 (OLAP) and ch. 4 (business reporting, visualisation); IBM Cognos Analytics 11.1 Reporting User Guide; Volitich & Ruppert, *IBM Cognos BI 10: The Official Guide*, McGraw-Hill 2012; IBM Redbook SG24-7912 | The syllabus's report types and features are Cognos's own vocabulary. Concepts come from Sharda and Grossmann ch. 3–4; the IBM guides supply how each is built |
| 4 | Vercellis, ch. 6 (data preparation) and ch. 7 (data exploration) | Syllabus 4.1–4.3 follow Vercellis §6.1–7.3 almost heading by heading |
| 5 | Vercellis, ch. 10 (classification), ch. 12 (clustering) and ch. 11 (association rules) | Syllabus 5.1–5.3 use Vercellis's section titles; taught in the syllabus's order, so ch. 12 comes before ch. 11 |
| 6 | Sharda, Delen & Turban ch. 1 (analytics), ch. 3 (ERP as a source) and ch. 5 (applications, software); Vercellis ch. 1, 3, 13 (marketing, salesforce, case studies), ch. 14 (logistics, production, revenue management), appendix A | Tool details for WEKA, KNIME, RapidMiner and R come from the tools' own documentation |
| 3 (financial reports) | Kimball & Ross, *The Data Warehouse Toolkit*, 3e, Wiley 2013, ch. 7; Schedule III, Companies Act 2013 (Division I); IBCS 2.0 (CC BY-SA) | The ledger data behind a P&L, the Indian layout, and how to label actuals, budgets and variances |

Primary sources quoted on slides (one short quote each, with attribution): Simon on
bounded rationality, Gorry & Scott Morton's decision grid, Minsky (1974) on frames,
Gruber (1993) on ontologies, Box's "all models are wrong", OMG's BPMN 2.0 spec.

Without the books in hand, slide content comes from standard treatments of each topic
and is aligned to the books' section structure. Wording that is specific to a book
(for example, Vercellis's list of DSS properties) is marked in the manual as "check
against the textbook".

## The running case: Kettle & Kulhad

A fictional chai-and-snacks café chain with 40 cafés across Mumbai and Pune, a loyalty
app with about 2.1 lakh members, and a central kitchen in Navi Mumbai that makes pav,
puffs and snacks overnight. Most bills are paid by UPI, and some orders come through
delivery apps. The IT is ordinary: a till (point of sale) system, the app, a supplier
portal, payroll, and accounts kept in spreadsheets. Demand follows the monsoon,
festivals (Ganeshotsav, Diwali) and college exam seasons, which gives Module 2's "role
of time" real examples. Every lecture uses the case once or more, so new ideas land on
familiar ground. Ethics in L3 uses India's Digital Personal Data Protection Act, 2023.

| Lecture | What Kettle & Kulhad shows |
|---|---|
| L1 | The founder asks why the Thane café's sales fell 12% in March; 1.2 crore bills and no answer by Friday |
| L2 | One vada pav, paid by UPI, traced from the till to the area manager's dashboard |
| L3 | Marketing wants to ping loyalty members who walk near a rival café; is that allowed under the DPDP Act? |
| L4 | Should the 41st café go in Kharghar, Mira Road or Wakad? Walked through Simon's phases |
| L5 | A staffing DSS for café managers, taken apart into its components |
| L6 | Planning a DSS for the central kitchen: how many pav, puffs and samosas to make tonight |
| L7 | The same demand model told three ways: a sentence, a diagram, an equation |
| L8 | Building and testing a vada pav demand model on a held-out week, with and without rain |
| L9 | An ontology of Product (snack, beverage), Customer, Order, Café; a frame for Loyalty Member |
| L10 | The order-ahead process (app order → UPI payment → prepare → pick up) in BPMN |
| L11 | Will a member who hasn't opened the app in 30 days leave? Bayes with natural frequencies |
| L12 | Pricing masala chai; reading a regression of cold-coffee sales on temperature |
| L13 | An A/B test of a monsoon combo; a 12-row data extract with six hidden quality problems |
| L14–L20 | The Monday report pack for area managers: it starts as a list of bills and ends as a scheduled pack, burst to the four area managers |
| L21–L27 | The member table (2.1 lakh rows), prepared and explored for the churn model Module 5 will build |
| L28–L34 | The churn model that decides who gets a ₹150 win-back voucher; member segments for marketing; what goes in the same bill |
| L35–L40 | Choosing the software for those three models on a ₹0 budget; the ERP and the warehouse; BI in each function, from milk reorders and Diwali week to a bank loan and the sales team |
| L41 | Back to the Thane question from L1, answered with the whole course |

## Lecture template (60 minutes)

| Minutes | Part | Device |
|---|---|---|
| 0–5 | Warm-up: 3–4 questions on earlier lectures, older ones mixed in | Retrieval practice, spacing |
| 5–8 | Hook from the case; objectives; where this lecture sits | Advance organiser |
| 8–25 | Segment 1, ending in a concept check | Predict-then-reveal, peer instruction |
| 25–35 | Activity (pairs or groups) | Think-pair-share, worked then partly filled examples |
| 35–52 | Segment 2, ending in a concept check | Dual coding (diagram plus talk), myth vs reality |
| 52–60 | Three-line recap, doubts, and one exam-style closing question asked aloud | Summarising, formative assessment |

Each lecture is about 18–24 slides, so each module deck is about 120–160 slides.

Numbering: lectures are sections, numbered L1–L13 across both modules. The agenda
slide of each deck lists its lectures, and each content slide's corner shows, for
example, "L4 · DECISIONS".

---

## Module 1: Introduction to Decision Support Systems and Business Intelligence (CO1, 6 h)

### L1 · What BI is: from data to knowledge
Syllabus 1.1 (BI concepts; data, information and knowledge; data for BI). Vercellis 1.1–1.2.

- **Hook:** the Thane question. Students predict how long it would take to answer with spreadsheets.
- **Segment 1:** what BI is (Vercellis's definition); effective and timely decisions; why intuition alone fails at scale.
- **Check:** "Average bill at the Thane café fell from ₹155 to ₹146." Is this data, information or knowledge?
- **Activity (pairs, 6 min):** sort 8 Kettle & Kulhad statements, sent to the class WhatsApp group, into data, information and knowledge.
- **Segment 2:** the data → information → knowledge chain; data for BI: internal (bills, UPI records), external (monsoon forecasts, festival calendar, competitors), personal; structured and unstructured.
- **Closing question (aloud):** what turns information into knowledge?

### L2 · BI architecture and the role of mathematical models
Syllabus 1.1 (components, architecture, role of mathematical models). Vercellis 1.3–1.4.

- **Warm-up:** L1.
- **Segment 1:** components as a pyramid: data sources → data warehouses and marts → exploration → data mining → optimisation → decisions. The cycle of a BI analysis: analysis, insight, decision, evaluation.
- **Worked example:** one vada pav sale traced through each layer.
- **Check:** till and payroll use different café codes. Which layer fixes that? (ETL)
- **Activity (groups, 8 min):** draw Kettle & Kulhad's architecture from a list of 8 systems.
- **Segment 2:** why mathematical models: assumptions made explicit, repeatable, what-if questions. Enabling factors: technology, analytics, people.
- **Closing question (aloud):** name the layer you'd blame for a dashboard that's a day late.

### L3 · The business user, the future of BI, and ethics
Syllabus 1.1 (future of BI, business user experience, ethics). Sharda et al. ch. 1; Vercellis 1.5.

- **Warm-up:** L1–L2.
- **Segment 1:** who uses BI (strategic, tactical, operational); what users see (dashboards, self-service, mobile, alerts); what makes it trusted (relevance, timeliness, consistency).
- **Segment 2:** where BI is heading: cloud, real-time data, natural-language and AI-assisted analysis, embedded analytics, wider access to data. Presented as trends, not predictions.
- **Case discussion:** Target's pregnancy prediction (reported 2012), then what India's DPDP Act, 2023 says about consent and purpose.
- **Activity (role-play, 10 min):** the loyalty-app geofencing idea. Roles: marketing, a customer, the data protection officer. Each group recommends yes, no, or yes with conditions.
- **Myth vs reality:** "If the data is anonymised, there's no ethical problem."
- **Closing question (aloud):** one ethical principle and one Kettle & Kulhad practice it rules out.

### L4 · Systems and how decisions get made
Syllabus 1.2 (definition of system; representing the decision-making process). Vercellis 2.1–2.2.

- **Warm-up:** L2–L3.
- **Segment 1:** a system: inputs, outputs, feedback, environment, open and closed; effectiveness vs efficiency.
- **Segment 2:** Simon's phases (intelligence, design, choice) plus implementation and control; rationality and bounded rationality.
- **Worked example:** the 41st café (Kharghar, Mira Road or Wakad), walked through each phase.
- **Activity (pairs, 8 min):** place 9 Kettle & Kulhad decisions in the Gorry & Scott Morton grid (structured / semi-structured / unstructured × operational / tactical / strategic).
- **Check:** which phase is "listing three candidate sites"? (design)
- **Closing question (aloud):** one decision that's hard to classify, and why.

### L5 · From information systems to decision support systems
Syllabus 1.2 (evolution of information systems; definition of DSS). Vercellis 2.3–2.4.

- **Warm-up:** L3–L4.
- **Segment 1:** timeline: transaction processing → MIS → DSS → executive IS → data warehouses and OLAP → BI → big data, cloud and AI-assisted analytics. What problem each step solved.
- **Check:** the till is a TPS, an MIS or a DSS? (TPS)
- **Segment 2:** what a DSS is; its parts (data management, model management, user interface, plus knowledge management); the properties a DSS should have.
- **Activity (groups, 8 min):** take apart the café-manager staffing DSS into its parts.
- **Closing question (aloud):** what makes a DSS different from a report?

### L6 · Building a DSS, how decision makers decide, Module 1 recap
Syllabus 1.2 (DSS development; strategies and approaches of decision makers). Vercellis 2.5, 2.2.

- **Warm-up:** L1–L5 mixed.
- **Segment 1:** development phases (planning and feasibility, analysis, design, implementation), prototyping, why DSS projects fail.
- **Segment 2:** rational vs political-organisational approaches; optimising vs satisficing; individual vs group decisions; common biases (anchoring, confirmation, overconfidence), flagged as beyond the syllabus.
- **Activity (groups, 10 min):** plan the central-kitchen DSS (tonight's pav, puffs and samosas): feasibility, phases, users.
- **Recap:** class builds a concept map of Module 1.
- **Exam practice:** one 5-mark question, with the marking points shown after a pause.

---

## Module 2: Modelling in Business Intelligence (CO2, 7 h)

### L7 · What a model is and how it's presented
Syllabus 2.1 (models and modelling; model presentation). Grossmann 2.1.1–2.1.2.

- **Hook:** the London Underground map, a model that is wrong about distance and still useful. Box's quote.
- **Segment 1:** a model represents part of reality for a purpose: it maps, it reduces, it serves someone. Descriptive and prescriptive models.
- **Activity (pairs, 6 min):** the same Kettle & Kulhad demand model as a sentence, a diagram and an equation. Who is each one for?
- **Segment 2:** ways to present a model (text, graphics, formal notation) and choosing one for the audience.
- **Closing question (aloud):** one thing the Tube map leaves out on purpose.

### L8 · Building and judging models
Syllabus 2.1 (model building; model assessment and quality). Grossmann 2.1.3–2.1.5.

- **Warm-up:** L5–L7.
- **Segment 1:** building from data vs from knowledge; problem → structure → parameters → validation.
- **Worked example:** vada pav demand: average by weekday, then add rain, tested on a held-out week.
- **Predict-then-reveal:** a model that fits last year perfectly fails this year. Why? (overfitting)
- **Segment 2:** quality: validity, accuracy, generalisation, understandability, usefulness, cost. Models (global) vs patterns (local).
- **Closing question (aloud):** one question to ask before trusting a model.

### L9 · Logical structures: ontologies and frames
Syllabus 2.1 (logical structures: ontology and frame). Grossmann 2.2.

- **Warm-up:** L6–L8.
- **Hook:** three Kettle & Kulhad departments count "active customers" three different ways.
- **Segment 1:** propositions, predicates and rules; ontologies: concepts, relations, instances, axioms (Gruber's definition).
- **Worked example:** an ontology of Product (bakery item, drink), Customer, Order, Café.
- **Segment 2:** frames (Minsky): slots, fillers, defaults, is-a inheritance; why BI needs this (shared vocabulary, metadata, the semantic layer).
- **Activity (pairs, 8 min):** write a Loyalty Member frame that inherits from Customer.
- **Check:** what happens to a default when a filler is given?
- **Closing question (aloud):** an ontology vs a database schema, in one line.

### L10 · Graph structures: BPMN
Syllabus 2.1 (graph structures; BPMN). Grossmann 2.3.

- **Warm-up:** L7–L9.
- **Segment 1:** graphs: nodes, edges, directed, weighted, trees, DAGs; which business questions are graph questions.
- **Segment 2:** BPMN core: events, activities, gateways (exclusive, parallel, inclusive), sequence and message flows, pools and lanes, data objects. Reading a model by following a token.
- **Worked example:** the order-ahead process, built step by step.
- **Partly filled example:** the supplier delivery process with a gateway missing; students complete it.
- **Check:** exclusive vs parallel gateway: which one waits for both branches?
- **Closing question (aloud):** one thing BPMN can't show well.

### L11 · Probabilistic structures
Syllabus 2.2 (probabilistic structures). Grossmann 2.4.2.

- **Warm-up:** L8–L10.
- **Segment 1:** events, conditional probability, independence, Bayes' theorem.
- **Predict-then-reveal:** base-rate neglect. 80% of churners went quiet, but most quiet members don't churn.
- **Worked example:** churn given 30 days of silence, using natural frequencies and a grid of 1,000 member icons.
- **Segment 2:** random variables and distributions (Bernoulli, binomial, Poisson for arrivals, normal); a Bayesian network as a graph plus probabilities, linking to L10.
- **Activity (pairs, 8 min):** Poisson arrivals at the Andheri café at 6 pm, in a five-minute window: how many staff at the counter?
- **Closing question (aloud):** one Kettle & Kulhad quantity that is clearly random.

### L12 · Analytical structures
Syllabus 2.2 (analytical structures). Grossmann 2.4.1, 2.4.3–2.4.4.

- **Warm-up:** L9–L11.
- **Segment 1:** calculus models: functions, rates of change, optimisation.
- **Worked example:** a café sells q = 1200 − 40p cups of masala chai a day at ₹p, so revenue = p·q; the best price is ₹15 (600 cups, ₹9,000). Students predict the price first.
- **Segment 2:** statistical structures: population and sample, estimation, regression with an error term. Modelling methods: deterministic vs stochastic, simulation, optimisation.
- **Activity (pairs, 8 min):** interpret a regression of cold-coffee sales on temperature and weekend.
- **Check:** what the error term stands for.
- **Closing question (aloud):** a decision where a deterministic model is good enough.

### L13 · Models and data; Module 2 recap
Syllabus 2.2 (model and data: data generation, the role of time, data quality). Grossmann 2.5.

- **Warm-up:** L10–L12.
- **Segment 1:** how data is generated: observational vs experimental (an A/B test of a monsoon chai-and-pakora combo), designed vs found data, process logs.
- **Segment 2:** the role of time: cross-sectional, time series and panel data; event time vs recording time; trend and seasonality (monsoon, Diwali, exam weeks); freshness. Data quality dimensions: accuracy, completeness, consistency, timeliness, uniqueness, validity.
- **Activity (groups, 10 min):** audit a 12-row extract and find the six problems.
- **Recap:** Module 2 concept map.
- **Exam practice:** one 10-mark question, with the marking points shown after a pause.

---

## Module 3: Reporting and Authoring (CO3, 7 h)

Syllabus 3.1 (3 h) in L14–L16, 3.2 (2 h) in L17–L18, 3.3 (2 h) in L19–L20. Students have
no Cognos licence and the course has no lab hours, so activities are done on paper:
sketching layouts, choosing report types, marking drill paths. Cognos appears as
walkthroughs on the slides, built from the IBM guides.

### L14 · Business reports and their data
Syllabus 3.1 (building reports with relational vs multidimensional data models). Sharda
§4.2 and §3.6 (OLAP); Grossmann §3.4.1; IBM Reporting Guide ch. 1.

- **Hook:** the operations head asks which of the four busiest cafés fell behind last week. One analyst
  sends 11,200 bills; the other sends 16 cells. Predict which answers her.
- **Segment 1:** what a business report is and what it is for; three kinds of
  management report (metric, dashboard, scorecard); the parts of a reporting system.
- **Segment 2:** OLTP against OLAP; facts and dimensions; the cube and its operations
  (slice, dice, drill down, roll up, pivot); relational against dimensional reporting
  styles.
- **Activity (pairs, 8 min):** eight report requests: list or crosstab, and what goes
  in the rows and columns.

### L15 · List, crosstab and statistics reports
Syllabus 3.1 (types of reports: list, crosstab, statistics). Reporting Guide ch. 3, 5;
Official Guide ch. 10, 13; Redbook §7.10.

- **Hook:** the kitchen gets tonight's orders as 240 lines; what should the report look like?
- **Segments:** building a list (columns, grouping, sorting, footers); building a
  crosstab (rows, columns, measure, nesting, totals), worked on the kitchen sheet;
  statistics reports (Cognos's five families) and a control chart of order-ahead
  waiting times.
- **Activity (pairs, 8 min):** turn twelve figures from two Pune cafés' weekend into a
  crosstab with totals, and find what the list hid.

### L16 · Chart, map and financial reports
Syllabus 3.1 (chart, map, financial reports). Sharda §4.4; Reporting Guide ch. 7,
9 and ch. 1 (the GO Balance Sheet sample); Kimball ch. 7; Schedule III; IBCS 2.0.

- **Hook:** the founder's March P&L arrives as a 40-tab spreadsheet (Sharda's Mace case).
- **Segments:** choosing a chart for the message; maps for where; the financial report
  as a dimensional crosstab: accounts down, periods across, actual against budget,
  calculated subtotal rows, Schedule III layout, IBCS labels.
- **Activity:** lay out a café's monthly P&L from a ledger extract and mark the variances.

### L17 · Grouping, sorting, filtering and calculations
Syllabus 3.2 (data grouping and sorting, report filtering, calculations). Reporting
Guide ch. 11–13; Official Guide ch. 10.

- **Hook:** the operations head wants the Monday report as one ranked page; in what order
  do you filter, group, calculate and sort?
- **Segments:** grouping, custom groups and sorting; detail against summary filters,
  and prompts; calculations per row and on totals; the Monday report built step by step.
- **Activity (pairs, 8 min):** specify the cancellations report: filters, grouping,
  calculations, summary filter, prompt, and why filtering to cancelled bills breaks
  the % of sales.

### L18 · Conditional formatting, summaries and drilling
Syllabus 3.2 (conditional formatting, summary lines, drill-up, drill-down,
drill-through capabilities). Reporting Guide ch. 11–12, 16, 20; Official Guide ch. 11–12.

- **Hook:** Thane's −17.6% hides among the other numbers, and finding out why takes two
  days of emails.
- **Segments:** conditional styles (exceptions in red); summary lines, recomputing ratios
  from totals; drill up and down a hierarchy; drill-through to a detail report.
- **Activity (pairs, 8 min):** make the Monday report clickable: two conditional styles,
  the total row, a drill-down path to the weak day and item, two drill-through links.

### L19 · Running and scheduling reports
Syllabus 3.3 (running and scheduling reports). Official Guide ch. 5; Reporting
Guide ch. 2, 17; Redbook §10.3.

- **Hook:** the analyst runs the Monday pack four times by hand, one per area; the
  day she was ill, nobody got it.
- **Segments:** running with options; saved outputs and run history; schedules by time
  or trigger (the month-end load); report views, jobs and bursting.
- **Activity (pairs, 8 min):** schedule L15's kitchen sheet: trigger and fallback,
  formats, burst by route, and what the sheet says when an order is missing.

### L20 · Output formats and the Module 3 recap
Syllabus 3.3 (report output formats: PDF, Excel, CSV, XML). Reporting Guide ch. 2 and
Appendix B.

- **Hook:** the self-running pack goes out in one format, and every reader complains.
- **Segments:** what PDF, Excel, CSV and XML keep and lose; choosing by the reader's
  next action (read, work, load, exchange); the Monday pack in four formats.
- **Activity (pairs, 8 min):** a format for each of eight requests, what it loses, and
  the one request (drilling) that none of the four suits.
- **Recap:** Module 3 concept map; exam practice (one 10-mark question).

---

## Module 4: Data Preparation (CO4, 7 h)

Syllabus 4.1 (2 h) in L21–L22, 4.2 (2 h) in L23–L24, 4.3 (3 h) in L25–L27. One table runs
through the module: the member table, one row per loyalty member (age, city, join date,
visits a month, average bill, app use, consent to offers, and whether they left). The
analytics team cleans, transforms, reduces and explores it so that Module 5 can predict
who will leave. Activities are on paper with small extracts and a calculator.

### L21 · Incomplete and noisy data
Syllabus 4.1 (data validation: incomplete data, noisy data). Vercellis §6.1.

- **Hook:** 2.1 lakh member rows; 18% have no age; "Mumbai" is spelled 14 ways; some
  average bills are ₹4,800. What do you do with the members who have no age?
- **Segments:** incompleteness, noise, inconsistency; four treatments for missing values
  (elimination, inspection, identification, substitution); outliers by dispersion and by
  clustering, and what to do with them.
- **Activity (pairs, 8 min):** clean ten member rows: name each problem and its treatment.

### L22 · Standardization and feature extraction
Syllabus 4.1 (data transformation: standardization, feature extraction). Vercellis §6.2.

- **Hook:** which of two members is most like M-58213? The raw distance and the scaled
  distance disagree.
- **Segments:** why scale matters (L12's member distances); decimal scaling, min-max and
  z-index; feature extraction: trends, ratios, recency; features for the churn model.
- **Activity (pairs, 8 min):** extract five features from one member's six months, scale
  the average bill two ways, and decide whether the member is leaving.

### L23 · Sampling and feature selection
Syllabus 4.2 (data reduction: sampling, feature selection). Vercellis §6.3.1–6.3.2.

- **Hook:** six hours to train one churn model on all 2.1 lakh rows and 40 attributes;
  the team wants to try ten.
- **Segments:** why reduce (efficiency, accuracy, simplicity); simple and stratified
  sampling, several samples for robustness; filter, wrapper and embedded selection;
  forward and backward search.
- **Activity (pairs, 8 min):** pick features from ten filter scores: a duplicate to drop
  and a leaked attribute to reject.

### L24 · Principal components and discretization
Syllabus 4.2 (principal component analysis, data discretization). Vercellis §6.3.3–6.3.4.

- **Hook:** activity columns that repeat each other, and a rule about bills between
  ₹187.40 and ₹213.90 that marketing can't use.
- **Segments:** PCA as uncorrelated combinations ordered by variance (components computed
  from a made-up correlation matrix); how many to keep; reading the weights;
  discretization: subjective, equal size, equal width, hierarchical.
- **Activity (pairs, 8 min):** band twelve bills three ways, and choose how many
  components keep 85%.

### L25 · Univariate analysis and outliers
Syllabus 4.3 (univariate analysis, graphical analysis, identification of outliers).
Vercellis §7.1.

- **Hook:** mean ₹180, median ₹160, maximum ₹1,450: which is the "typical" bill?
- **Segments:** histograms and bar charts; mean, median, mode, trimmed mean; spread,
  coefficient of variation, Chebyshev; quartiles, box plots and outliers; skewness and
  kurtosis; reading a summary table; Gini and entropy for categories.
- **Activity (pairs, 8 min):** summarize fifteen waiting times, build the box-plot edges,
  and find the outlier.

### L26 · Bivariate analysis
Syllabus 4.3 (bivariate analysis, graphical analysis, correlation measures, contingency
tables). Vercellis §7.2.

- **Hook:** stayers order through the app more than leavers; how to show app share
  against leaving?
- **Segments:** charts for pairs (scatter, box plots by group, time series); covariance
  and correlation, with r worked by hand; contingency tables and independence (a
  chi-square test named, not taught, since Vercellis §7.2.3 doesn't use one).
- **Activity (pairs, 8 min):** a chart for each of six pairs, a consent-by-leaving
  table, and three correlations to read.

### L27 · Multivariate analysis and the Module 4 recap
Syllabus 4.3 (multivariate analysis, graphical analysis, correlation measures).
Vercellis §7.3, pp. 147–152.

- **Hook:** six activity columns make fifteen pairs; how to show them on one slide?
- **Segments:** a scatter-plot matrix and a spider-web chart (three cafés); the
  correlation matrix and redundant pairs; the covariance matrix's trace as total
  variance, linked to L24's components.
- **Activity (pairs, 8 min):** read ten café correlations: strongest, negative and
  near-zero pairs, a redundant pair to cut, the total variance.
- **Recap:** Module 4 on one page (L21–L27 map); exam practice (one 10-mark question on
  preparing the member table for the churn model).

---

## Module 5: Machine Learning in the BI Process (CO5, 7 h)

Syllabus 5.1 (3 h) in L28–L30, 5.2 (2 h) in L31–L32, 5.3 (2 h) in L33–L34. Vercellis
ch. 10 (classification), ch. 12 (clustering) and ch. 11 (association rules), in the
syllabus's order. The prepared member table from Module 4 runs through 5.1 and 5.2:
first the churn model, which decides who gets a ₹150 win-back voucher, then member
segments for marketing. 5.3 turns to bills: which items go in the same bill.
Activities stay on paper with small extracts and a calculator; the tools come in
Module 6.

### L28 · Classification problems
Syllabus 5.1 (classification problems). Vercellis §10.1, pp. 221–226.

- **Hook:** a ₹150 win-back voucher for every one of 2.1 lakh members costs ₹3.15
  crore; last year 15% left. Which members should get it?
- **Segments:** examples, explanatory attributes and the target class; binary and
  multiclass; classification against regression (L12); the training, test and
  prediction phases (L8's held-out week); four families of classifier (heuristic,
  separation, regression, probabilistic); scores and thresholds.
- **Activity (pairs, 8 min):** decide which of six questions are classification
  problems; apply a two-condition rule to eight held-out members and count what it
  gets right and wrong.

### L29 · Evaluating classification models
Syllabus 5.1 (evaluation of classification models). Vercellis §10.2, pp. 226–236.

- **Hook:** a vendor's churn model is "85% accurate". So is predicting that nobody
  leaves.
- **Segments:** what to judge a classifier on; holdout, repeated random sampling and
  cross-validation; the confusion matrix and the rates read from it; ROC curves;
  cumulative gain and lift charts.
- **Activity (pairs, 8 min):** confusion matrices for twenty test members at thresholds
  0.5 and 0.3: both 80% accurate, but ₹3,780 against ₹1,500 once a missed leaver
  (about ₹1,440 a month) is weighed against a ₹150 voucher.

### L30 · Bayesian methods and logistic regression
Syllabus 5.1 (Bayesian methods, logistic regression). Vercellis §10.4–10.5, pp. 251–258.

- **Hook:** L11's Bayes, now with several attributes at once.
- **Segments:** naive Bayes: priors, class-conditional probabilities, the independence
  assumption, a worked example; Bayesian networks named; logistic regression: the
  S-shaped curve, odds, and reading coefficients.
- **Activity (pairs, 8 min):** naive Bayes by hand from twenty training members' counts:
  classify two new members and score one. (Reading coefficients is a worked example
  and a concept check.)

### L31 · Clustering and partition methods
Syllabus 5.2 (clustering methods: partition methods). Vercellis §12.1–12.2, pp. 293–307.

- **Hook:** marketing wants member segments, and there is no label to learn from.
- **Segments:** clustering as unsupervised learning; the taxonomy of methods; affinity
  measures (Euclidean against Manhattan, on standardized attributes, L22); K-means step
  by step on six members; K-medoids and outliers.
- **Activity (pairs, 8 min):** K-means by hand on eight members; it stops in round 2.

### L32 · Hierarchical clustering and evaluating clusters
Syllabus 5.2 (hierarchical methods, evaluation of clustering models). Vercellis
§12.3–12.4, pp. 307–315.

- **Hook:** how many segments should there be?
- **Segments:** agglomerative and divisive methods; the five ways to measure how close
  two clusters are; single linkage on five cafés and the dendrogram; cohesion,
  separation and silhouettes; choosing the number of clusters.
- **Activity (pairs, 8 min):** build a dendrogram from a small distance matrix, cut it,
  and work out two silhouettes.

### L33 · Association rules
Syllabus 5.3 (structure of association rules). Vercellis §11.1–11.2, pp. 277–283.

- **Hook:** chai and samosa: what goes in the same bill, and what should a combo hold?
- **Segments:** transactions and itemsets as a 0/1 bill matrix; rules of the form X → Y;
  support, confidence and lift; strong rules, and why strong is not enough; why every
  rule can't be scored; single- and multi-dimension rules.
- **Activity (pairs, 8 min):** support, confidence and lift from ten bills.

### L34 · The Apriori algorithm, and the Module 5 recap
Syllabus 5.3 (Apriori algorithm). Vercellis §11.3–11.4, pp. 284–290.

- **Segments:** frequent itemsets level by level; the Apriori principle and pruning;
  Apriori on the Andheri bills; six rules from one triple; general association rules.
- **Activity (pairs, 8 min):** Apriori by hand on the Dadar bills at 30% and 70%.
- **Recap:** Module 5 on one page; exam practice (one 10-mark question).

---

## Module 6: BI Applications (CO5, 6 h), and the course conclusion (1 h)

Syllabus 6.1 (2 h) in L35–L36, 6.2 (2 h) in L37–L38, 6.3 (2 h) in L39–L40, and the
course conclusion in L41. Sharda, Delen & Turban for tools, analytics and industry
applications; Vercellis ch. 13–14 for the marketing, salesforce, logistics and
production models. Kettle & Kulhad stays the case: first the software for Module 5's
three models, then BI in each part of the business.

### L35 · Tools for business intelligence
Syllabus 6.1 (tools for BI, role of analytical tools). Sharda §1.7–1.8, §5.6.

- **Hook:** Cognos runs the Monday reports; three models to build and ₹0 for licences.
- **Segments:** the four components of a BI system; tools in each architecture layer;
  descriptive, predictive and prescriptive analytics; commercial against free tools and
  the 2012 poll; choosing a tool, worked for the churn model.
- **Activity (pairs, 8 min):** match six jobs to a layer, a kind of analytics and a tool.

### L36 · WEKA, KNIME, RapidMiner and R
Syllabus 6.1 (analytical tools: WEKA, KNIME, RapidMiner, R). Sharda §5.6; Vercellis
appendix A; the tools' documentation.

- **Hook:** one churn model, four tools.
- **Segments:** the four tools at a glance; WEKA's Explorer and reading its output (L29's
  confusion matrix); the churn model as a KNIME workflow and in R; Module 5's methods in
  each tool; choosing among the four, from clicks to code.
- **Activity (pairs, 8 min):** pick a tool for four jobs and give a reason.

### L37 · Data analytics, business analytics, ERP and BI
Syllabus 6.2 (data analytics, business analytics, ERP and BI). Sharda §1.8, §3.3, §3.6;
Vercellis §3.1.

- **Hook:** "the ERP will do it".
- **Segments:** data analytics and business analytics; what an ERP does; ERP and BI side
  by side (OLTP and OLAP); the ERP as a source for the warehouse; why not ask the ERP.
- **Activity (pairs, 8 min):** sort eight jobs into ERP or BI.

### L38 · BI in operations, inventory, HR and CRM
Syllabus 6.2 (BI in operations management, inventory management, HR management, CRM).
Sharda §5.3; Vercellis §13.1.

- **Hook:** four managers, one warehouse.
- **Segments:** staffing to the forecast; the reorder point (when to order milk); staff
  churn as classification; relational marketing and lifetime value (what is a regular
  worth?).
- **Activity (pairs, 8 min):** brief the four managers: data, method and measure for each;
  Dadar's reorder point is 200 litres.

### L39 · BI in marketing, logistics and production
Syllabus 6.3 (marketing, logistics, production). Vercellis §13.1, §14.1–14.3; Sharda §5.3.

- **Hook:** Diwali week.
- **Segments:** BI in marketing and revenue management; the supply chain and tactical
  planning; planning Diwali week; stock, overtime or lost sales; BI in production.
- **Activity (pairs, 8 min):** plan five festival days: 2,600 a day, stock 600, 1,000,
  1,000, 600, 0.

### L40 · BI in finance, banking, telecom and sales
Syllabus 6.3 (finance, banking, telecommunications, salesforce management). Sharda §5.3;
Vercellis §13.2–13.3.

- **Hook:** a bank loan, a phone company and a sales team.
- **Segments:** credit scoring, fraud and where to set the threshold; telecom retention;
  salesforce decisions and response functions; four calls in two territories.
- **Activity (pairs, 8 min):** allocate six calls across three territories: 24 contracts
  against 21 for an even split.

### L41 · Course conclusion
Course conclusion (recap of modules, outcomes, applications and summarization).

- **Hook:** back to L1's Thane question.
- **Segments:** the course on one page; where each module sits in the architecture; the
  course outcomes; the Thane question answered; the BI cycle; exam practice and how to
  write a 10-mark answer.
- **Activity (pairs, 8 min):** trace one decision through all six modules.

---

## Slide types (style C, in `kjsit/themes/teaching.typ`; see README.md, "Teaching slides")

| Type | What it holds |
|---|---|
| Objectives | 2–3 "you will be able to…" lines, tagged with the CO |
| Warm-up | 3–4 numbered questions; answers appear on the next click |
| Concept check | A question with options A–D; then the answer and why each wrong option is wrong |
| Activity | Task, mode (solo / pairs / groups), time box, what to produce |
| Worked example | Numbered steps that build up; the partly filled version leaves gaps |
| Case beat | A recurring Kettle & Kulhad panel, so the case is recognisable at a glance |
| Myth vs reality | Two columns |

## Figures

Data → information → knowledge pyramid; BI component pyramid; BI architecture; Simon's
phases; the Gorry & Scott Morton grid; IS timeline; DSS components; Tube-map style
illustration; ontology graph; frame boxes; BPMN diagrams (order-ahead, supplier
delivery); icon array of 1,000 members; Poisson bar chart; revenue curve; regression
scatter; data-quality table.

Per AGENTS.md, each one starts with a package search (Typst Universe, then the web, then
CTAN). Likely candidates, all still to be confirmed: fletcher (graphs, architecture,
frames), lilaq or cetz-plot (charts), a timeline package, and for BPMN either a Typst or
LaTeX BPMN package or fletcher with BPMN shapes.

## Instructor's manual (Typst PDF)

Per module: course outcomes covered, a case primer, then per lecture:

- objectives and CO mapping
- minute-by-minute plan with slide ranges
- what to have ready before class (WhatsApp messages; nothing is printed)
- talking points per segment
- activity instructions with model answers
- likely misconceptions and how to answer them
- board work
- what to cut if running long, what to add if running short
- answers to the warm-up, checks and closing question
- readings with section numbers

Appendix: a question bank for Test-1 (short and long answers) with model answers and
marking points, and the ESE weighting (Module 1 = 6 h, Module 2 = 7 h of 42).

## Build order

1. This outline: your review.
2. Mock-ups of the slide types: you pick a style.
3. Pilot: L1 in full plus its manual section, both variants.
4. L2–L6 (finishes Module 1), then L7–L13.
5. Question bank; final compile, layout stress-test, page checks.
