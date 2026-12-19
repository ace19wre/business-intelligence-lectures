// L36 · Analytical tools: WEKA, KNIME, RapidMiner, R.
// Syllabus 6.1 (analytical tools: WEKA, KNIME, RapidMiner, R).
// Sources: Sharda, Delen & Turban (2014) §5.6; Vercellis (2009) Appendix A.
// Product details (origins, tab, node and operator names, output layout) are
// from the tools' own documentation, not the books.
// The workflow and the spectrum are drawn with fletcher.
// Timing and talking points: manual, L36.

#import "../deck.typ": *

// WEKA Explorer's six tabs, and the lectures each one carries out.
#let fig-tabs = context {
  let c = fig-colors()
  set text(size: 15pt)
  let hot(body) = text(fill: c.accent, weight: "bold", body)
  table(
    columns: (auto, 1fr, auto),
    align: (left, left, left),
    table.header[Tab][Does][Lectures],
    [Preprocess], [Open data; summaries; filters to clean and transform], [L21–L25],
    hot[Classify], [Train and test classifiers], [L28–L30],
    [Cluster], [K-means, hierarchical and others], [L31–L32],
    [Associate], [Apriori and other rule miners], [L33–L34],
    [Select attributes], [Rank or pick attributes], [L23],
    [Visualize], [Scatter plots of every pair], [L26–L27],
  )
}

// WEKA's output for L29's churn model, abridged: the same 1,000 test members.
#let fig-output = context {
  let c = fig-colors()
  show raw: set text(size: 13.5pt, fill: c.ink)
  block(
    inset: 10pt,
    stroke: .8pt + c.line,
    ```
    Correctly Classified    900  90 %
    Incorrectly Classified  100  10 %

    TP Rate FP Rate Precision Class
     0.700   0.065   0.656    left
     0.935   0.300   0.946    stayed

      a   b  <-- classified as
    105  45 |  a = left
     55 795 |  b = stayed
    ```,
  )
}

// A KNIME workflow for the churn model: each box is a node, each line carries
// a table. Partitioning sends 70% to the learner and 30% to the predictor.
#let fig-workflow = context {
  let c = fig-colors()
  set text(size: 15pt, fill: c.ink)
  let n(body) = box(width: 110pt, align(center, body))
  diagram(
    spacing: (34pt, 34pt),
    node-shape: rect,
    node-stroke: .8pt + c.line,
    node-inset: 7pt,
    edge-stroke: 1pt + c.soft,
    node((0, 0), n[CSV Reader], name: <read>),
    node((1, 0), n[Missing Value], name: <miss>),
    node((2, 0), n[Partitioning], name: <part>),
    node((3, 0), n[Naive Bayes Learner], name: <learn>),
    node((3, 1), n[Naive Bayes Predictor], name: <pred>),
    node((4, 1), n[*Scorer*], stroke: 1.5pt + c.accent, name: <score>),
    edge(<read>, <miss>, "-|>"),
    edge(<miss>, <part>, "-|>"),
    edge(<part>, <learn>, "-|>", label: text(size: 13pt, fill: c.soft)[70%], label-side: left),
    edge(<part>, <pred>, "-|>", label: text(size: 13pt, fill: c.soft)[30%], label-side: right),
    edge(<learn>, <pred>, "-|>", label: text(size: 13pt, fill: c.soft)[model], label-side: left),
    edge(<pred>, <score>, "-|>"),
  )
}

// From clicks to code: where each tool sits, and what that costs and buys.
#let fig-spectrum = context {
  let c = fig-colors()
  set text(size: 14pt, fill: c.ink)
  let n(head, body) = box(width: 118pt, align(center)[#text(weight: "bold", head) \ #text(size: 12.5pt, fill: c.soft, body)])
  diagram(
    spacing: (18pt, 20pt),
    node-shape: rect,
    node-stroke: .8pt + c.line,
    node-inset: 8pt,
    edge-stroke: 1pt + c.soft,
    node((0, 0), n[WEKA Explorer][point and click]),
    node((1, 0), n[KNIME, RapidMiner][visual workflows]),
    node((2, 0), n[R][code]),
    edge((0, 0), (1, 0), "-"),
    edge((1, 0), (2, 0), "-"),
    node((0, 1), text(size: 13pt, fill: c.soft)[Quickest to learn], stroke: none),
    node((2, 1), text(size: 13pt, fill: c.soft)[Most flexible], stroke: none),
    edge((0, 1), (2, 1), "<|-|>", stroke: 1pt + c.accent),
  )
}

= WEKA, KNIME, RapidMiner and R <sec:four-tools>

#warm-up-slide(
  title: [What do you remember from L28 to L35?],
  time: [4 min],
  ([Cross-validation tests each member...?], [exactly once (L29)]),
  ([Recall divides by...?], [everyone who actually left (L29)]),
  ([K-means needs, before it starts...?], [the number of clusters, K (L31)]),
  ([The free tools in Sharda's poll are...?], [R, RapidMiner, KNIME and Weka (L35)]),
)

#case-slide(
  title: [One model, four tools],
  facts: (([4], [free tools]), ([1], [churn model from L30]), ([1], [analyst who must pick])),
)[
  The analyst will build L30's churn model, test it as in L29, and hand it over to be rerun every Monday. All four free tools can do it. *Predict: what would make you choose one over the others?*
]

#objectives-slide(
  outcome: [CO5],
  [Describe WEKA, KNIME, RapidMiner and R: origin, interface, strengths],
  [Find Module 5's methods in each tool, and read a tool's model output],
  [Choose a tool for a given team and task],
)

// ---- Segment 1: the four tools, and WEKA ----------------------------------------------

#slide(title: [Four tools at a glance])[
  #set text(size: 16pt)
  #table(
    columns: (auto, 1fr, 1fr, 1fr),
    table.header[Tool][What it is][How you work][Good at],
    [*WEKA*], [Open source, from the University of Waikato, New Zealand; written in Java], [Point and click: the Explorer's tabs], [Trying many algorithms on one dataset quickly],
    [*KNIME*], [Open source, begun at the University of Konstanz, Germany], [Visual workflows: nodes joined by lines], [Pipelines from database to model; links to R and Python],
    [*RapidMiner*], [From Rapid-I, Germany; free for non-commercial use], [Visual processes: operators dragged and connected], [Many algorithms and built-in visualization],
    [*R*], [A language for statistics, with thousands of add-on packages], [Code, in scripts], [Any statistical method; repeatable analyses],
  )
  #note[Sharda, Delen & Turban (2014), §5.6; Vercellis (2009), Appendix A (R and Weka, both open source). Other details are from each tool's own documentation.]
]

#slide(title: [WEKA's Explorer])[
  #grid(
    columns: (1.25fr, 1fr),
    column-gutter: 24pt,
    align: horizon,
    fig-tabs,
    [
      #set text(size: 17pt)
      One window, one tab per step. Open the member table (CSV, or WEKA's own ARFF format) on the first tab; every other tab works on it.
      #v(6pt)
      #boxed(accent: true)[The tabs follow Modules 4 and 5 almost exactly: a good tool for learning the methods.]
    ],
  )
  #note[Sharda, Delen & Turban (2014), §5.6: "a large number of algorithms" and "an intuitive user interface". Tab names from the WEKA manual.]
]

#check-slide(
  title: [Which tab?],
  [The analyst wants to find snacks that go in the same bill, for a combo. Which Explorer tab does that?],
  options: (
    [Classify],
    [Cluster],
    [Associate],
    [Select attributes],
  ),
  answer: 2,
  why: [*C.* Associate runs Apriori: frequent itemsets, then strong rules (L34).

    *A* needs a target class to learn. *B* groups whole bills or members, not items that go together. *D* picks attributes for a model (L23).],
)

#worked-slide(
  title: [Reading WEKA's output],
  intro: [L29's churn model, run in WEKA with tenfold cross-validation on 1,000 members.],
  aside: fig-output,
  [*Top lines:* 900 of 1,000 right: *90%* accuracy.],
  [*Matrix:* rows are the actual class, columns the predicted. 105 leavers caught, 45 missed.],
  [*TP Rate* for "left" is recall: 105 ÷ 150 = *0.700*. *Precision:* 105 ÷ 160 = *0.656*.],
  [*FP Rate:* 55 of 850 stayers flagged, *0.065*. L29's numbers, on the screen WEKA prints.],
)

// ---- Segment 2: workflows and code ------------------------------------------------------

#slide(title: [The churn model in KNIME])[
  #align(center, fig-workflow)
  #v(10pt)
  #set text(size: 17pt)
  Each node does one job; each line carries a table to the next. Save the workflow, and next Monday it reruns on fresh data with one click.
  #v(4pt)
  RapidMiner works the same way: *operators* joined into a *process*.
  #note[Node names as KNIME labels them. The syllabus lists KNIME's quick-start guide as an e-book.]
]

#slide(title: [The churn model in R])[
  #set text(size: 17pt)
  // Raw text is set small by default; code here is the point of the slide.
  #show raw: set text(size: 1.3em)
  ```r
  members <- read.csv("members.csv")
  model <- glm(left ~ days + trend + silver,
               data = members, family = binomial)
  summary(model)          # coefficients, as in L30
  members$score <- predict(model, type = "response")
  ```
  #v(4pt)
  The same few lines rerun next month on new data: a script is a record of exactly what was done.
  #note[`glm` with `family = binomial` fits a logistic regression. Vercellis (2009), Appendix A: R covers classification, regression, clustering and association rules through its packages.]
]

#slide(title: [Module 5 in each tool])[
  #set text(size: 15pt)
  #table(
    columns: (auto, 1fr, 1fr, 1fr, 1fr),
    table.header[Method][WEKA][KNIME node][RapidMiner][R],
    [Naive Bayes (L30)], [NaiveBayes], [Naive Bayes Learner], [Naive Bayes], [`naiveBayes()`, e1071],
    [Logistic regression (L30)], [Logistic], [Logistic Regression Learner], [Logistic Regression], [`glm(..., binomial)`],
    [K-means (L31)], [SimpleKMeans], [k-Means], [k-Means], [`kmeans()`],
    [Hierarchical (L32)], [HierarchicalClusterer], [Hierarchical Clustering], [Agglomerative Clustering], [`hclust()`],
    [Rules (L33–L34)], [Apriori], [Association Rule Learner], [FP-Growth + Create Association Rules], [`apriori()`, arules],
    [Testing (L29)], [10-fold cross-validation], [X-Partitioner, Scorer], [Cross Validation], [by script],
  )
  #note[Names as the tools label them. RapidMiner finds frequent itemsets with FP-Growth, a faster relative of Apriori.]
]

#check-slide(
  title: [Which tool?],
  [The team wants one saved, visual workflow that reads the warehouse, cleans the data, trains the model and writes scores back, rerun every week. Which fits best?],
  options: (
    [WEKA's Explorer],
    [KNIME],
    [R typed at the console],
    [A spreadsheet],
  ),
  answer: 1,
  why: [*B.* KNIME workflows join data access, preparation and modelling, and can be saved and rerun.

    *A* is built for exploring one dataset by hand. *C*: R can do it, but as a script, not at the console and not visually. *D* can't train the model.],
)

#slide(title: [Choosing among the four])[
  #align(center, fig-spectrum)
  #v(10pt)
  #set text(size: 17pt)
  - *Learning the methods, one dataset:* WEKA.
  - *A pipeline rerun every week, by people who don't code:* KNIME or RapidMiner.
  - *A method no menu offers, every step recorded:* R.
  #note[All four read CSV files and databases; for 2.1 lakh rows test on a sample first (L23, L35).]
]

#activity-slide(title: [Pick a tool], mode: [Pairs], time: [8 min])[
  Four teams and their jobs are on the next slide. Pick a tool for each.
][
  A tool for each team, with a reason from L35's criteria.
]

#materials-slide(title: [Pick a tool])[
  #whatsapp-text(read("../whatsapp/l36-pick-a-tool.txt"))
]

#myth-slide(
  [Free tools are toys; real companies use commercial ones.],
  [In the 2012 poll Sharda reports, users of free tools outnumbered users of commercial ones, with R, RapidMiner and KNIME the most used. The limit is very large data, not seriousness.],
)

// ---- Close -------------------------------------------------------------------

#slide(title: [L36 in three lines])[
  + *WEKA* (point and click) and *KNIME* and *RapidMiner* (visual workflows) need no code; *R* is a language.
  + Every Module 5 method is in all four, under slightly different names, and their outputs report L29's measures.
  + Choose by the team's skills, the need to rerun, and the size of the data.
  #pause
  #v(8pt)
  #boxed(accent: true)[*Before you go:* which tool would you learn first, and why?]
]

#reading-slide(
  ([Sharda, Delen & Turban (2014)], [§5.6, pp. 258–264], [Data mining software tools]),
  ([Vercellis (2009)], [Appendix A, pp. 399–400], [Software tools: R and Weka]),
)
