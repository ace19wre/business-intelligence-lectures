// L29 · Evaluating classification models.
// Syllabus 5.1 (evaluation of classification models).
// Sources: Vercellis (2009) §10.2.
// The ROC and cumulative gain charts are drawn with lilaq.
// Timing and talking points: manual, L29.

#import "../deck.typ": *

// Fivefold cross-validation: each round tests on a different fifth (red) and
// trains on the rest, so every member is tested exactly once.
#let fig-folds = context {
  let c = fig-colors()
  set text(size: 14pt, fill: c.ink)
  let cell(test) = box(
    width: 44pt,
    height: 20pt,
    fill: if test { c.accent } else { c.fill },
    stroke: .8pt + if test { c.accent } else { c.line },
  )
  grid(
    columns: 6,
    column-gutter: 4pt,
    row-gutter: 7pt,
    align: horizon,
    ..range(5).map(k => ([Round #(k + 1)#h(6pt)], ..range(5).map(j => cell(j == k)))).flatten(),
  )
}

// The four cells of a confusion matrix, named for the voucher campaign.
#let fig-confusion = context {
  let c = fig-colors()
  set text(size: 16pt)
  let cell(name, what) = [*#name* \ #text(size: 14pt, fill: c.soft, what)]
  table(
    columns: (auto, 1fr, 1fr),
    align: (left, center, center),
    inset: 9pt,
    table.header[][Predicted: leaves][Predicted: stays],
    [*Left*], cell[True positive (TP)][caught: voucher well spent], cell[False negative (FN)][missed: left without one],
    [*Stayed*], cell[False positive (FP)][false alarm: voucher wasted], cell[True negative (TN)][rightly left alone],
  )
}

// The churn model on 1,000 test members: 150 left, 850 stayed.
#let fig-matrix = context {
  let c = fig-colors()
  set text(size: 17pt)
  let hot(body) = text(fill: c.accent, weight: "bold", body)
  table(
    columns: (auto, 1fr, 1fr, auto),
    align: (left, right, right, right),
    table.header[Actual][Predicted: leaves][Predicted: stays][Total],
    [Left], hot[105], [45], [150],
    [Stayed], [55], [795], [850],
    [*Total*], [*160*], [*840*], [*1,000*],
  )
}

// ROC curves for two churn models; the red dot is the worked example at
// threshold 0.5 (6.5% false positives, 70% true positives).
#let fig-roc = context {
  let c = fig-colors()
  set text(size: 13pt, fill: c.ink)
  show: lq.set-diagram(fill: none, xaxis: (mirror: false), yaxis: (mirror: false))
  show lq.selector(lq.spine): set line(stroke: c.soft)
  let ax = (0, 0.02, 0.065, 0.15, 0.3, 0.5, 1)
  let ay = (0, 0.35, 0.70, 0.85, 0.93, 0.97, 1)
  let bx = (0, 0.05, 0.15, 0.3, 0.5, 0.75, 1)
  let by = (0, 0.2, 0.45, 0.65, 0.8, 0.92, 1)
  lq.diagram(
    width: 6.4cm,
    height: 6.4cm,
    xlim: (0, 1),
    ylim: (0, 1.02),
    xlabel: [False positive rate],
    ylabel: [True positive rate],
    xaxis: (ticks: (0, 0.5, 1), subticks: none),
    yaxis: (ticks: (0, 0.5, 1), subticks: none),
    lq.plot((0, 1), (0, 1), mark: none, stroke: (paint: c.soft, thickness: 1pt, dash: "dashed")),
    lq.plot(bx, by, mark: none, stroke: 1.6pt + c.soft),
    lq.plot(ax, ay, mark: none, stroke: 2pt + c.accent),
    lq.scatter((0.065,), (0.70,), color: c.accent, size: (110,)),
  )
}

// Cumulative gain for the same churn model as the ROC curve: each ROC point
// (FPR, TPR) contacts 15%·TPR + 85%·FPR of members and reaches TPR of the
// leavers, so the threshold-0.5 example sits at (16%, 70%). The top 10% hold
// about 47% of the leavers, against 10% for a random tenth.
#let fig-gain = context {
  let c = fig-colors()
  set text(size: 13pt, fill: c.ink)
  show: lq.set-diagram(fill: none, xaxis: (mirror: false), yaxis: (mirror: false))
  show lq.selector(lq.spine): set line(stroke: c.soft)
  let xs = (0, 6.95, 16.025, 25.5, 39.45, 57.05, 100)
  let gain = (0, 35, 70, 85, 93, 97, 100)
  lq.diagram(
    width: 6.8cm,
    height: 6cm,
    xlim: (0, 100),
    ylim: (0, 102),
    xlabel: [% of members contacted],
    ylabel: [% of leavers reached],
    xaxis: (ticks: (0, 20, 40, 60, 80, 100), subticks: none),
    yaxis: (ticks: (0, 20, 40, 60, 80, 100), subticks: none),
    lq.plot((0, 100), (0, 100), mark: none, stroke: (paint: c.soft, thickness: 1pt, dash: "dashed")),
    lq.plot(xs, gain, mark: none, stroke: 2pt + c.accent),
    lq.scatter((10,), (46.8,), color: c.accent, size: (110,)),
  )
}

= Evaluating classification models <sec:evaluation>

#warm-up-slide(
  title: [What do you remember from L13 to L28?],
  time: [4 min],
  ([A classifier's three phases are...?], [training, test, prediction (L28)]),
  ([A threshold turns...?], [a score into a class (L28)]),
  ([A sample that keeps each group's share is...?], [stratified (L23)]),
  ([A fair test splits cafés by...?], [tossing a coin, so only the change differs (L13)]),
)

#case-slide(
  title: [85% accurate],
  facts: (([85%], [the vendor's churn model, on test members]), ([85%], [the rule "nobody leaves"]), ([0], [leavers that rule catches])),
)[
  A vendor offers Kettle & Kulhad a churn model: "85% accurate on held-out members." The analyst points out that saying "nobody leaves" scores the same, because 85% of members stay. *Predict: what would you ask the vendor to show you instead?*
]

#objectives-slide(
  outcome: [CO5],
  [Estimate a classifier's accuracy by holdout, repeated random sampling or cross-validation],
  [Build a confusion matrix and read accuracy, true and false positive rates, and precision from it],
  [Compare classifiers with ROC curves, cumulative gain and lift],
)

// ---- Segment 1: criteria and test methods ------------------------------------------------

#slide(title: [Judging a classifier])[
  #set text(size: 17pt)
  #table(
    columns: (auto, 1fr, 1fr),
    table.header[Criterion][Asks][For the churn model],
    [Accuracy], [How many predictions are right?], [On held-out members, never the training set (L28)],
    [Speed], [How long does it take to train and run?], [Ten models to try (L23)],
    [Robustness], [Do the rules hold when the data changes, or has gaps and outliers?], [Same rules from different samples (L23)],
    [Scalability], [Can it learn from a large dataset?], [2.1 lakh members, 40 attributes],
    [Interpretability], [Can people read the rules?], [Marketing must trust who gets a voucher],
  )
  #note[Vercellis (2009), §10.2.]
]

#slide(title: [Three ways to test])[
  #grid(
    columns: (1.15fr, 1fr),
    column-gutter: 22pt,
    align: horizon,
    [
      #set text(size: 17pt)
      *Holdout:* train on a half to two thirds, test on the rest. One split, so luck matters.
      #v(6pt)
      *Repeated random sampling:* repeat the holdout several times and average.
      #v(6pt)
      *Cross-validation:* split into equal parts; each part is the test set once. Tenfold is common.
    ],
    [
      #align(center, fig-folds)
      #v(4pt)
      #align(center, text(size: 14pt)[Fivefold: red is tested, grey trains])
    ],
  )
  #note[Vercellis (2009), §10.2.1–10.2.3. Each part should keep the 15% share of leavers: stratified, as in L23.]
]

#check-slide(
  title: [Which method?],
  [The team wants every member in the data to be tested exactly once. Which method does that?],
  options: (
    [Holdout],
    [Repeated random sampling],
    [Cross-validation],
    [Accuracy on the training set],
  ),
  answer: 2,
  why: [*C.* Each part is the test set exactly once, and the training set the rest of the time.

    *A* tests only one part. *B* draws at random, so some members are tested often and some never. *D* doesn't test at all (L28).],
)

// ---- Segment 2: the confusion matrix ----------------------------------------------------

#slide(title: [The confusion matrix])[
  #align(center, fig-confusion)
  #v(8pt)
  #set text(size: 17pt)
  #grid(
    columns: (1fr, 1fr),
    column-gutter: 22pt,
    row-gutter: 8pt,
    [*Accuracy:* (TP + TN) ÷ all], [*True positive rate* (recall): TP ÷ all who left],
    [*False positive rate:* FP ÷ all who stayed], [*Precision:* TP ÷ all predicted to leave],
  )
  #note[Vercellis (2009), §10.2.4. He lists the negative class first; the cells mean the same. He also defines an F-measure that combines precision and recall.]
]

#worked-slide(
  title: [Two models, 1,000 test members],
  aside: fig-matrix,
  [*"Nobody leaves":* 850 right, *85%*. It catches 0 of the 150 leavers.],
  [*The churn model:* 105 + 795 right, *90%*.],
  [*Recall:* 105 of 150 leavers caught, *70%*. *Precision:* 105 of 160 vouchers reach real leavers, *66%*.],
  [*False positive rate:* 55 of 850 stayers get a voucher they didn't need, *6.5%*.],
)

#check-slide(
  title: [Precision or recall?],
  [Marketing can afford only 5,000 vouchers and wants as few as possible wasted on members who would have stayed. Which rate should they look at?],
  options: (
    [Recall],
    [Precision],
    [Accuracy],
    [True negative rate],
  ),
  answer: 1,
  why: [*B.* Precision is the share of vouchers that reach real leavers.

    *A* asks how many leavers were caught, which matters when missing a leaver costs most. *C* mixes both kinds of error. *D* is about stayers.],
)

#activity-slide(title: [Score the model], mode: [Pairs], time: [8 min])[
  Twenty test members and their churn scores are on the next slide. Build the confusion matrix at two thresholds.
][
  Two confusion matrices, their rates, and the threshold that costs Kettle & Kulhad less.
]

#materials-slide(title: [Score the model])[
  #whatsapp-text(read("../whatsapp/l29-score-the-model.txt"))
]

// ---- Segment 3: ROC, gain and lift -------------------------------------------------------

#slide(title: [ROC curves])[
  #grid(
    columns: (auto, 1fr),
    column-gutter: 24pt,
    align: horizon,
    fig-roc,
    [
      #set text(size: 17pt)
      Each threshold gives one point: false positive rate across, true positive rate up. Lowering it moves up and to the right.
      #v(6pt)
      Top left is perfect; the dashed line is random. The red dot is the worked example.
      #v(6pt)
      #boxed(accent: true)[The curve with the *larger area* below it is the better model: red, not grey.]
    ],
  )
  #note[Vercellis (2009), §10.2.5. Your two thresholds from the activity are two points on such a curve.]
]

#slide(title: [Cumulative gain and lift])[
  #grid(
    columns: (auto, 1fr),
    column-gutter: 24pt,
    align: horizon,
    fig-gain,
    [
      #set text(size: 17pt)
      Rank members by churn score, highest first, and contact from the top.
      #v(6pt)
      The top 10% (21,000 vouchers, ₹31.5 lakh) hold *47%* of the leavers. A random 10% would hold 10%.
      #v(6pt)
      #boxed(accent: true)[*Lift* = 47% ÷ 10% = *4.7*: the list finds leavers 4.7 times as well as chance.]
    ],
  )
  #note[Vercellis (2009), §10.2.6. Compare models at the number of vouchers the budget actually allows.]
]

#myth-slide(
  [The most accurate model is always the one to use.],
  [Accuracy hides which mistakes a model makes. In the activity, both thresholds are 80% accurate, yet one costs far less, because a missed leaver costs more than a voucher.],
)

// ---- Close -------------------------------------------------------------------

#slide(title: [L29 in three lines])[
  + Judge a classifier on accuracy, speed, robustness, scalability and interpretability; test it by *holdout*, *repeated sampling* or *cross-validation*.
  + The *confusion matrix* shows which mistakes it makes: *recall* counts leavers caught, *precision* counts vouchers well spent.
  + *ROC curves* compare models across thresholds; *gain* and *lift* show how well a ranked list beats chance.
  #pause
  #v(8pt)
  #boxed(accent: true)[*Before you go:* for the voucher campaign, would you rather raise recall or precision, and why?]
]

#reading-slide(
  ([Vercellis (2009)], [§10.2, pp. 226–236], [Evaluating classification models: holdout, cross-validation, confusion matrices, ROC curves, gain and lift]),
)
