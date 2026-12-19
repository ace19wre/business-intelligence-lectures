# Review findings, 2026-12-19

18 reviewers (Sonnet: correctness; Haiku: content; Haiku: diagrams), one module at a time. Every finding below was checked against the files, the renders or the sources before being kept; rejected findings are listed under each block. **All 75 kept findings were fixed on 2026-12-19** (the owner approved fixing all of them); every module, the manual and the merged PDF were rebuilt with no overflow and no plan or coverage mismatches. Extra fixes made along the way: materials slides now keep a list's own numbers (a list resuming after a paragraph used to restart at 1; kjsit/themes/teaching.typ, whatsapp-text), and the L11 manual's answer timing.


## Module 1

### Content (Haiku), verified
1. [low] lectures/l5.typ:78 fig-dss-extended warehouse node "13 months of bills"; L2 says the warehouse holds every bill since 2022 (13 months is the mart). Fix: "every bill since 2022".
2. [medium] lectures/l1.typ:311 "learning and optimisation (Modules 4 and 5)"; Module 4 is data preparation. Fix: "(learning in Module 5; optimisation in L12)".
3. [nit] manual/l4.typ:47 "the founder has three sites" → "three candidate sites".
4. [low] manual/l3.typ:10 points to a box under "38–44"; the box is under "32–38". Fix the reference.
5. [nit] manual/l3.typ:131 lists four conditions; the activity allows up to three. Add "any three of these".

### Correctness (Sonnet), verified
6. [medium] Thane numbers don't reconcile: lectures/l1.typ:52, 72, 295, 328–329; l2.typ:118, 296. Avg bill ₹182→₹161 (−11.5%) plus "lunch BILLS down 31%" can't give a 12% sales fall (the bill count would be almost flat). L41 frames it as lunch SALES down 31%, lunch ≈ 40% of sales. Fix: say "lunch sales down 31%" everywhere and recompute the average-bill pair (and bill counts) so everything gives −12%.
7. [medium] lectures/l2.typ:195–211: the vada pav is sold Monday 8:12 am, loaded by ETL at 2 am (Tuesday), yet shown on the phone "Monday breakfast at 9 am". Fix: sell it on Sunday, or show it Tuesday 9 am.
8. (= content #1) plus whatsapp/l5-take-the-roster-helper-apart.txt:4 "last 13 months, from the warehouse" → "from the operations mart".
9. [low] lectures/l1.typ:197 dates data warehouses/OLAP/reporting to the "2000s"; Grossmann §1.1 says the 1990s. Fix: "1990s".
10. [low] lectures/l3.typ:182 and manual/l3.typ:177: DPDP s.6(1) consent is "free, specific, informed, unconditional and unambiguous"; "unconditional" is missing.
11. [nit] lectures/l3.typ:76 influential factors "what a manager can act on"; Grossmann: what influences the KPI (rain isn't actionable). Fix: "What moves a KPI".

### Diagrams (Haiku), verified (3 of 10 kept)
12. [low] L5 "Inside the roster helper": the caption calls the roster optimiser "external", but the figure puts it in model management with no external tag. Fix: label it "roster optimiser (external)".
13. [low] L4 "Five phases of a decision": the Choice→Implementation arrow is very short and the dashed frame's edge runs over it. Fix: widen the gap.
14. [low] L6 "Why DSS projects succeed or fail": "kitchen." touches the bottom of the Integration box. Fix: give it room.
Rejected: red labels/headers (the deck's table and heading style), the architecture arrow "grazing" (not visible), box heights, era dates (the slide says approximate), the manual citing a book figure, footer n/124 (activity slides don't count, by design).

## Module 2

### Diagrams (Haiku), verified (2 of 6 kept)
15. [low] L13 "Module 2 on one page": the edge label "built, judged" touches the L8 box. Fix: wider spacing, or "built".
16. [low, deck-wide] Marcellus (the heading font) draws old-style numerals, so L-number tags in figures and headings read "LII", "LIO", "LI3" (module maps, the L-tags in Module 1's map too). Fix: lining figures (`number-type: "lining"`, if Marcellus has them) or set the tags in Fira Sans.
Rejected: the faint 680 dots (muted on purpose, visible), the ontology caption, a cramped bullet, the 45 mm point.

### Content (Haiku), verified (3 of 6 kept)
17. [low] lectures/l12.typ:154 vs :162: the thali test table gives p = 0.01; the next check says "A test of the thali gives p = 0.03". Fix: "Another test gives p = 0.03" (keep the options), or align to one value.
18. [nit] manual/l7.typ:98: "L12 (how strong is the relation?)": correlation strength is L11. Fix: "L11".
19. [nit] lectures/l9.typ:181 vs :212 and whatsapp/l9-write-a-frame.txt: the ontology has no Customer class, but the frame activity builds on a "Customer" frame. Fix: one line in the manual, or rename the parent frame "Person".
Rejected: "Andheri is one of the busiest" (a harmless manual aside), the ontology caption (duplicate, rejected), "table" vs list wording.

### Correctness (Sonnet), verified (4 of 5 kept)
20. [medium] Churn base rate: L11 (lectures/l11.typ:95, 119, 182, 201 + manual) uses 10% of members leaving per QUARTER (≈ 34% a year); L26, L28 and L30 use 15% leaving per YEAR. Fix: make L11 annual at 15% (redo the 1,000-member example: 150 leave, 120 of them went quiet first, plus quiet stayers), or say L11's is an illustrative quarter for another segment. The first fix is cleaner but touches the L11 figures, check, activity and manual.
21. [low] M-60117 is (6, ₹210) in lectures/l12.typ:96 but (7, ₹215) in L22 (which says "as in L12"). Fix: L12 → (7, ₹215), d = √(1² + 35²) ≈ 35.
22. [nit] manual/l7.typ:129 "−0.6 minutes"; the exact fit gives −0.53. Fix: "about −0.5".
23. [nit] whatsapp/l12-read-the-regression.txt:7 and manual/l12.typ:102: weekend p = 0.015; t = 2.5 on 87 df gives 0.014.
Rejected: the L13 quality-dimension labels (the manual already accepts either), Petri-net wording (a standard simplification).

## Module 3

### Diagrams (Haiku), verified (3 of 6 kept)
24. [low] L16 "The expense pie, redrawn": the bars sum to ₹840 lakh, the P&L's total expenses are ₹880 lakh; finance costs (10) and depreciation (30) are left out silently. Fix: a note "operating expenses; finance costs and depreciation (₹40 lakh) left out", or add the two bars.
25. [nit] L19 "A clock or a trigger?": the "trigger" edge label is squeezed between two boxes. Fix: wider spacing in fig-night.
26. [nit] L15 "Tonight's kitchen sheet, built": the "Puffs" and "Samosa" headers almost touch. Fix: widen the columns.
Rejected: the L20 map margin (within the slide), grey favourable variances (deliberate, readable), the list-report note gap.

### Content (Haiku), verified (5 of 6 kept)
27. [medium] Monday report scope: L14 (l14.typ:191) and L17 (l17.typ:91) define it as four Mumbai cafés (Andheri, Dadar, Thane, Vashi); L19 bursts it to four areas including Pune (l19.typ:20–24, 69), whose version would be empty; L20's exam says each café to the four area managers. Fix: on L19, burst the pack built for all 40 cafés ("the L17 filter widened to every café"), or keep four cafés and burst to three Mumbai-region managers. One sentence on L19 plus the manual.
28. [low] whatsapp/l18-make-the-monday-report-clickable.txt:2 lists bills and average-bill columns that the L17/L18 report never has. Fix: drop them from the text (or add them to the figures).
29. [nit] lectures/l15.typ:217 "Twelve lines": the material has six lines with two figures each. Fix: "Six lines".
30. [nit] manual/l19.typ:83 calls the 11 pm clock "the hook's mistake"; it's in the activity brief. Fix: "(the brief's mistake)".
31. [low] Add to #6: L1's 15,500 March bills at Thane (500 a day) vs the deck's 400 bills a day per café (L14: 11,200 rows for four cafés a week). Settle both when fixing the Thane figures.
Rejected: "Sharda's seven components" (six boxes plus the assurance bar = seven).

### Correctness (Sonnet), verified (7 of 8 kept)
32. [medium] manual/l20.typ:104 exam model answer: (a) a crosstab, then (c) bursts it; the IBM Reporting Guide (ch. 17, p. 413) says "You cannot burst crosstab or chart reports" unless in a master-detail container; and (b) describes a list. Fix: the primary answer is a list grouped by café; a crosstab only inside a master-detail list. The L19 note "only inside a list" (l19.typ:163, manual/l19.typ:67) should also say "master-detail".
33. [low] lectures/l14.typ:191: "four Mumbai cafés, last week: about 11,200 rows", yet the crosstab beside it shows four weeks (≈44,800 rows). Fix: "four weeks: about 45,000 rows".
34. [low] lectures/l16.typ:51–54: "the Schedule III lines, in their order" but uses "Depreciation" (Schedule III: "Depreciation and amortisation expense") and "Profit before tax" (Schedule III has profit before exceptional items first). Fix: the full depreciation name, and a note "no exceptional items".
35. [nit] lectures/l20.typ:68 and manual/l20.typ:46: "in one format for everyone", but L19 already sends PDF and Excel. Fix: "in the same formats for everyone".
36. [nit] lectures/l19.typ:172 "Check the run history at 6 am": the month-end load finishes at 06:00. Fix: "by 8 am".
37. [nit] lectures/l20.typ:127 "One schedule delivers all four" (a burst PDF plus fixed-recipient Excel, CSV and XML). Fix: "One job delivers all four" (V&R ch. 5 jobs).
38. [nit] L19 reading slide stops at p. 82; the jobs section runs pp. 82–85.
Rejected: L15 control limits (the manual says they come from the process's long history, not these 20 days; the check's answer holds either way).

## Module 4

### Diagrams (Haiku), verified (3 of 6 kept)
39. [low] lectures/l27.typ:11, :160 and manual/l27.typ:49 say visits and days since the last visit "fall together"; r = −0.70, so they move in opposite directions. Fix: "move opposite ways: more visits, fewer days since the last".
40. [nit] lectures/l26.typ:203 "Gold members leave half as often": 9% against Silver's 18% (the total is 15%). Fix: "half as often as Silver".
41. [nit] L27 "Module 4 on one page": the "feeds" edge runs from L27 back to L24 (l27.typ:121); L24 introduced the matrix and L27 reuses it. Fix: reverse the edge (L24 → L27, "matrix reused").
Rejected: "z-index" (Vercellis's own term), "barely overlap" (fair for an 8-point overlap), the histogram axis (shows the bulk, outliers covered by the box plot), the "or" edge.

### Correctness (Sonnet), verified (4 of 8 kept)
42. (extends #21) L22's own warm-up (l22.typ:54) quotes L12's (6, ₹210), while its slides use (7, ₹215). Fix choice: change L22 to (6, ₹210) (z −0.4/0.5, raw 30.1, scaled 0.64; the flip still works), or change L12 and the L22 warm-up to (7, ₹215). Changing L12 touches less.
43. [low] lectures/l21.typ:57: "A bill with no amount breaks which dimension? accuracy". L13 defines that as completeness. Fix: "completeness".
44. [low] L22's min-max max ₹640 "with outliers set aside" (l22.typ:88, 98, 101, manual, whatsapp/l22) is above L25's outlier fence of ₹430. Fix: a smaller max (e.g. ₹430: (180−40)/390 = 0.36; the check becomes 40 + 0.5×390 = ₹235, re-space its options), or drop "outliers set aside".
45. [nit] lectures/l26.typ:108 "Three kinds of pair" has four rows (number–time added). Fix: "Four kinds of pair" (and the manual plan row).
Rejected: the ₹155 mode (a fair estimate), the chi-square note wording, Tukey's inner/outer edges (standard), "leakage" (taught in L23's activity).

### Content (Haiku), verified (6 new kept; M-60117 and accuracy already listed)
46. [low] PCA attribute count: L24 slides say 6 columns after L23 (l24.typ:81, 130, weights table); the L24 activity gives 7 cumulative shares and manual/l24.typ:91 says "seven attributes"; manual/l23.typ:89 says about five remain. Fix: six everywhere: activity shares e.g. 41, 63, 78, 87, 96, 100% (85% still gives four); manual "six attributes".
47. [nit] lectures/l22.typ:161 app share "App orders ÷ all orders"; the L22 activity and manual use app orders ÷ visits. Fix: the slide → "÷ visits".
48. [nit] lectures/l21.typ:86 "BOM"; the L21 sample and manual use "Bombay". Fix: "Bombay".
49. [nit] M-58213's home: "Thane West" (manual/l1.typ:199, whatsapp/l1-sort-the-statements.txt:5) vs "Andheri, says the loyalty system" (l13.typ:223). Fix: L1 → "Andheri".
50. [nit] lectures/l23.typ:107: 220 Pune members in a random 1,000 at 30% is 5.5 sd off. Fix: 270.
51. [nit] L21's sample has M-10024 at ₹4,800 ("keep and flag if real"); L25's summary max is ₹1,450. Fix: a line in the L25 manual (the ₹4,800 was a typo for ₹480, found in L21), or leave.
Rejected: "leakage" (taught in L23's activity).

## Module 5

### Diagrams (Haiku), verified (3 of 4 kept)
52. [low] L34 "Module 5 on one page": the edge labels "two methods" and "how many?" run into the L30, L31 and L32 boxes; "K-means" also breaks as "K-/means". Fix: wider spacing in fig-module-map (or shorter labels), and a non-breaking hyphen.
53. [nit] L32 "How close are two clusters?": the dashed "complete" line runs through its own label. Fix: move the label up.
54. [nit] L33 "Transactions and rules": the 0/1 bill matrix is set at about half the body size. Fix: larger text.
Rejected: "0.38 should be 0.43": recomputed, 0.38 is right (A and B drop too: 0.67, 0.60, 0, 0.25, 0.40).

### Correctness (Sonnet), verified (4 of 4 kept, the 25% toy prior left)
55. [medium] L29 gain chart vs the worked example: the confusion matrix flags 160 of 1,000 members (16%) and catches 70% of leavers, yet the gain curve (l29.typ:94, gain 0, 32, 55, …) reaches only ~46% at 16%. Same churn model, never said to differ. Fix: regenerate the gain points to match (top 10% ≈ 47%, lift ≈ 4.7; top 20% ≈ 76%) and update the slide (l29.typ:268–270), manual/l29.typ (the 55% ÷ 20%) and manual/l34.typ:136; or label the chart as a weaker second model.
56. [low] manual/l33.typ:87 lift "f(L∪H)/(f(L) f(H))" with counts gives 0.17, not 1.67 (Vercellis eq. 11.10 omits m). Fix: m·f(L∪H)/(f(L)·f(H)), or in shares 0.2/(0.3×0.4) = 1.67.
57. [nit] lectures/l30.typ:186 and whatsapp/l30-naive-bayes-by-hand.txt:12 "four class-conditional probabilities"; members A and B need six (the manual lists six). Fix: "the class-conditional probabilities you need".
58. [nit] lectures/l30.typ:138 cites §10.4.1 for Vercellis's worked example, which is §10.4.2. Fix: "§10.4.1–10.4.2".

### Content (Haiku), verified (3 of 6 kept; 2 duplicates)
59. [nit] lectures/l34.typ:192 "Apriori on L33's bills" uses L33's Andheri bills, while the L34 activity uses "L33's ten Dadar bills". Fix: title "Apriori on the Andheri bills" (and the manual plan row and coverage row).
60. [nit] manual/l31.typ: the plan has a 17–20 row (the "Who decides the clusters?" check), but the talking points have no 17–20 heading; its answer sits under 8–17. Fix: add the heading.
61. [nit] manual/l33.typ:69 has camera → printer confidence 0.66, while :145 has 0.67 (400/600). Fix: "0.67 (Vercellis prints 0.66)".
Rejected: L28 "Ten of them are on the right" (means the table on the right of the slide).

## Module 6

### Diagrams (Haiku), verified (5 of 7 kept)
62. [low, visible] lectures/l38.typ:71: "[+ 30]" renders as a list, showing a stray red "1." before 30 on "When to order milk". Fix: `[\+ 30]`. (Check the other "+ N" table cells in the deck the same way.)
63. [low] L41 "The course on one page": the "deeper" edge (Module 3 → Module 4) clips the Module 2 box's corner, and its label floats. Fix: bend the edge.
64. [low] L40 "Response functions": the "sigmoidal" label sits beside the solid concave curve, far from the dotted one. Fix: move it near the dotted curve's steep part (x ≈ 3).
65. [nit] L38 "A member's lifetime": the "joins" label touches the marker; "acquisition" sits above zero. Fix: nudge both.
66. [nit] L40 "Where to set the threshold": the two dots (p = 0.05, 0.25) have no labels. Fix: small labels.
Rejected: L39 bar fill (readable with outlines), the L41 ETL tag "Module 4, L13" (L13 audits the extract; defensible).

### Content (Haiku), verified (7 of 8 kept)
67. [low] L41 "Where each module sits" (l41.typ:63) and manual/l41.typ:50: ETL is tagged "Module 4, L13", but L13 has no ETL (it's taught in L2). Fix: "L2; preparation Module 4". (Overrides the earlier rejection.)
68. [low] "Forecasting (L12)": lectures/l38.typ:151, l40.typ:152, l35.typ:165 ("tomorrow's pav (L12, …)") and manual/l35.typ:156. L12 has no forecasting; the pav/vada pav demand forecast is L8 (and regression L12). Fix: cite L8 (and L12 for regression).
69. [nit] manual/l37.typ:105 answer (g) "cheapest van routes": the answer talks about an optimised plan and stock transfers. Fix: "shortest routes over the café network (L10, L39); café list and orders from the ERP".
70. [nit] manual/l35.typ: the plan has a 20–23 check row but no 20–23 talking-points heading. Fix: add it.
71. [nit] manual/l41.typ:95 M3 "map or crosstab (L15, L20)": maps are L16. Fix: "(L15, L16)".
72. [nit] manual/l35.typ:70 "Module 5's two model types": three models. Fix: "three models".
73. [nit] lectures/l35.typ:163 "Thane's dip (Module 3, L1)": L1 is Module 1. Fix: "(L1; Module 3's drill-down)".
Rejected: "40 lectures since" (L1 to L41 is 40 on).

### Correctness (Sonnet), verified (4 of 8 kept)
74. [low] L35 poll chart and note "top eight of 39 tools" (l35.typ:53, :222, manual): Sharda's Figure 5.13 has 38 bars, and the chart skips RapidAnalytics 83, MATLAB 80, SPSS Statistics 62 while including SPSS Modeler 54. Fix: "eight of the 38 tools, selected" (or show the real top eight / top eleven).
75. [nit] manual/l38.typ:154: "between 100 and 150 litres … expected use 240": the midpoint gives 250. Fix: "averaging 120 a day, up to 150".
76. [nit] L41 "Course outcomes": use the syllabus's verbs (Execute, Design and apply, Perform, Apply, Implement, Analyze) and CO6's list of areas, dropping only the sports phrases.
77. [nit] L37–L40 objectives say CO5 (the syllabus table) while L41 says L37–L40 build CO6. Fix: objectives "CO5 (applications: CO6)".
Rejected: Cognos 19 votes (the figure shows 16; the manual is right), the Sharda chapters on L41's reading slide, the telecom "no numbers", the retention diagram order.
