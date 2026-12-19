#import "style.typ": *

= L27 · Multivariate analysis, and the Module 4 recap

#at-a-glance(
  ([Syllabus], [4.3: multivariate analysis, graphical analysis, correlation measures; the Module 4 recap]),
  ([Outcome], [CO4]),
  ([Sources], [Vercellis (2009) §7.3 "Multivariate analysis": §7.3.1 graphical analysis (scatter-plot matrices, star plots, spider-web charts), §7.3.2 measures of correlation for numerical attributes (covariance and correlation matrices) (pp. 147–152)]),
  ([Students will], [chart several attributes at once; read a correlation matrix and spot redundant attributes; connect the seven lectures of Module 4 and outline a 10-mark answer on them]),
  ([Before class], [The activity's material is on the slide after its red slide. Optionally, keep the "Read the café matrix" message ready to send to a class WhatsApp group (WhatsApp messages, end of this manual). Nothing to print]),
  ([Not from the books], [All figures: the twenty members in the scatter-plot matrix, the three cafés in the spider web, the six-column member matrix (the same one behind L24's components) and the café correlations. The module map and the exam question are ours. Vercellis also notes that his multivariate charts apply only to numerical attributes]),
)

== The plan

#table(
  columns: (17mm, 1fr, 30mm),
  table.header[Minutes][Slides][Device],
  [0–4], [What do you remember from L24 to L26?], [Warm-up],
  [4–7], [Fifteen pairs · By the end of this lecture], [Case hook, predict, objectives],
  [7–14], [Charts for many attributes], [Teaching, charts],
  [14–24], [The correlation matrix · Covariance matrix and total variance · Which pair is redundant?], [Teaching, concept check],
  [24–34], [Read the café matrix, then its material slide], [Activity (pairs)],
  [34–35], [Myth or reality?], [Myth],
  [35–40], [Module 4 on one page], [Recap map],
  [40–52], [Exam practice], [Exam-style question, reveal],
  [52–60], [L27 in three lines · Read before the next lecture], [Recap, doubts, closing question, reading],
)

== Board work

At minute 14, draw an empty 6 × 6 grid, write 1 down the diagonal, and fill in two cells
(0.85 and −0.70) with the class. Point out that each value appears twice, mirrored
across the diagonal, so only fifteen cells carry information: the case's fifteen pairs.

At minute 35, before showing the map, write L21 to L27 down the side of the board and
ask the class what each did to the member table. Keep the list up for the exam practice.

== Talking points

=== 0–7 · Warm-up and hook
Three questions on L26 and one on L24. The hook: six columns make 6 × 5 ÷ 2 = 15 pairs.
Students often say "fifteen slides"; push them towards a grid of small charts, which is
the first chart on the next slide.

=== 7–14 · Charts for many attributes
Vercellis §7.3.1. A *scatter-plot matrix* puts every pair's scatter plot in one grid;
the diagonal names the attributes. In the figure, visits and days since the last visit
move opposite ways (red): more visits, fewer days since the last; average bill shows no pattern with either.

*Star plots* and *spider-web charts* draw one record as a shape: each attribute is a
ray, scaled to 0–1, and the points are joined. A star plot gives each record its own
small chart; a spider web lays several records over one set of rays. They suit a few
records, which is why the slide compares three cafés and not 40. Vercellis stresses that
these charts apply only to numerical attributes.

=== 14–24 · Matrices and the concept check
§7.3.2: the *covariance matrix* holds every pair's covariance, with each attribute's
variance on the diagonal; the *correlation matrix* holds every pair's r, with 1 on the
diagonal. Both are symmetric. Its *trace*, the diagonal's sum, is the data's total
variance; after standardizing (L22) every variance is 1, so six attributes total 6.
This is the bridge back to L24: the components' variances (eigenvalues) add up to the
same 6. Don't derive eigenvalues; just show that the sum matches.

Concept check: answer *B*.

=== 24–34 · Activity and debrief
Pairs, eight minutes, then two minutes of debrief, taking question 3 last: there's no
single right attribute to keep, only a reason. Leave the material slide up while pairs
work (and send the message if you use a class WhatsApp group).

=== 34–52 · Myth, module map and exam practice
The myth leads into the map. Build the list on the board first (board work), then show
the slide: cleaning (L21), transforming (L22), reducing (L23, L24), then exploring one,
two and many attributes (L25 to L27); L27 reuses L24's correlation matrix.

Exam practice: read the question, give five minutes to outline an answer in pairs, then
reveal the marking table and take one answer for each part.

=== 52–60 · Recap, doubts and the closing question
The three lines, then doubts on the whole module, then the closing question and the
reading slide. Module 5 starts the models that this prepared table feeds.

== Answers

=== Activity: Read the café matrix

#table(
  columns: (8mm, 1fr),
  table.header[][Answer],
  [1], [Strongest: sales and footfall, 0.92. Negative: waste and rating, −0.40: cafés that waste more tend to be rated lower. Perhaps badly run cafés do both; the matrix shows association, not cause (L13).],
  [2], [Footfall and rating, 0.05 (sales and rating, 0.10, is close behind): no straight-line relation. Plot it before ruling out a curve (L26).],
  [3], [Sales and footfall (0.92). Keep one, with a reason: sales if the model is about money, footfall if it is about how busy a café is. Staff hours (0.78 and 0.81 with them) is a fair second suggestion. A reason earns the mark.],
  [4], [5: standardized, each attribute has variance 1, and the trace adds the five.],
)

=== Concept check
- *Which pair is redundant?* B: visits last month and the month before (0.85).

=== Exam practice
A full answer, for the 10 marks on the slide:

#aside(title: [Model answer])[
  (a) *Missing ages* (L21): first ask why they're missing; then *substitute* the median,
  which outliers don't pull, or *identify* them with an "Unknown" code if age will be
  banded; *eliminate* the rows only if few are missing and at random. *Outlying bills:*
  find them with a box plot (beyond the outer edge, 3 IQR past the quartiles) or
  |z| > 3 (L25), then *inspect* each: a catering order is real and kept, a typing error
  is corrected or removed.
  (b) *Standardize* the numbers (z-scores, L22) so rupees don't outweigh visits;
  *extract features* such as visit trend and days since the last visit (L22); draw a
  *stratified sample* that keeps the share of leavers (L23); *select* attributes with a
  filter or wrapper method (L23); then *PCA* to reduce correlated columns, or *discretize*
  bills into bands (L24). Each step needs a reason.
  (c) *Univariate* summaries and histograms for each attribute (L25); *bivariate* box
  plots of each number by left and stayed, and contingency tables of each category
  against leaving (L26); a *correlation matrix* to find redundant pairs (L27).
]

=== Closing question
"Which Module 4 step would you never skip before building the churn model, and why?"
Answered as a 2-mark question:

#aside(title: [Good answers])[
  Handling missing values: many models can't use a row with blanks, and dropping them
  can bias the sample. Standardizing: otherwise the average bill in rupees outweighs
  visits a month. Checking outliers: one catering bill can drag a mean or a model.
  The correlation matrix: redundant attributes make a model slower and harder to read.
]

- 1 mark: a named Module 4 step.
- 1 mark: what goes wrong in the model without it.

== Misconceptions to watch for

#table(
  columns: (1fr, 1fr),
  table.header[What students say][How to answer],
  ["The covariance matrix has 1s on the diagonal."], [That's the correlation matrix. The covariance matrix has each attribute's variance there.],
  ["Drop one of a correlated pair at random."], [Choose with a reason: what the model is for, or which is cheaper to collect.],
  ["A spider web works for all 40 cafés."], [Forty shapes on one set of rays is clutter; it suits a few records (the myth).],
  ["A scatter-plot matrix shows how three attributes interact."], [Only pairs: each cell is one scatter plot of two attributes.],
  ["Strongly correlated means one causes the other."], [Association only, as in L26; causes need a fair test (L13).],
)

== If time runs short or long

*Short:* skip the covariance-matrix slide (4 minutes) and state only that the trace of a
standardized matrix equals the number of attributes. Keep the module map and the exam
practice.

*Long:* draw a spider web on the board for two cafés the class knows, with five values
scaled to 0–1 that the class proposes, and ask what each shape says. Or hold a
short revision quiz on Module 4: one question per lecture, L21 to L27, taken from the
warm-ups.

== Reading for students

The same list is on the lecture's last slide.

- *Vercellis (2009)*, §7.3, pp. 147–152: multivariate analysis: scatter-plot matrices,
  star and spider-web charts, covariance and correlation matrices
- *Vercellis (2009)*, ch. 6–7: to revise all of Module 4
