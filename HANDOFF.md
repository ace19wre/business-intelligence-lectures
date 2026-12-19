# Hand-off: BIDV lecture decks (AIDLC7041 Business Intelligence)

Last updated 2026-12-19. **The project is complete.**

## Where things stand

All 41 lectures and the instructor's manual are finished and cover every syllabus
item, including the one-hour course conclusion.

| Module | Lectures | Deck | Slides | Manual | Light (print) checked |
|---|---|---|---|---|---|
| 1 | L1–L6 | `module-1.typ` | done, reviewed | done | yes |
| 2 | L7–L13 | `module-2.typ` | done, reviewed | done | yes |
| 3 | L14–L20 | `module-3.typ` | done, reviewed | done | yes |
| 4 | L21–L27 | `module-4.typ` | done, reviewed | done | yes |
| 5 | L28–L34 | `module-5.typ` | done, reviewed | done | yes |
| 6 | L35–L41 | `module-6.typ` | done, reviewed | done | yes |

L31–L41 were first built in a rush (2026-12-09/10) as dark decks only. On
2026-12-19 they were rebuilt to the L28–L30 standard: every lecture now has two
concept checks, one or two worked examples, three to five real figures (lilaq or
fletcher), source notes, an activity, a myth and a reading slide. The manual
sections, the WhatsApp appendix, the coverage table (Modules 1–6 and the course
conclusion) and `plan/outline.md` were completed at the same time.

Outputs in `out/` (rebuild with `python build.py`): each module's `-present`
(dark, with reveals), `-softcopy` (dark, handout) and `-print` (light);
`manual.pdf` (162 pages); `BI-all-modules-dark.pdf`, the six dark softcopies
merged (749 pages; `build.py` does not make it, see below).

## Review, 2026-12-19

All 41 lectures were reviewed module by module (correctness, content, diagrams) and
75 verified findings fixed: see `REVIEW-FINDINGS.md`. Case figures that changed:
- Thane (L1–L2): about 12,100 March bills (391 a day) against 420 a day in February;
  average bill ₹155 → ₹146; lunch *sales* down 31% (lunch ≈ 40% of sales), so −12%.
- Churn (L11): 15% a year, as in L26–L30: 150 of 1,000 leave, 120 of them went quiet;
  280 stayers went quiet; P(leaves | quiet) = 120/400 = 30%.
- M-60117 is (7, ₹215) in both L12 and L22. L22's min-max uses max ₹430.
- L29 gain chart: from the same model as the worked example; top 10% hold 47%, lift 4.7.
- L19 bursts the Monday report built for all 40 cafés; L20's model answer is a list.
- Digits in the heading font come from Fira Sans (`heading-font` in `kjsit/brand.typ`,
  via `covers`): Marcellus has only old-style figures, so "L11" read as "LII" in
  titles, section slides, case numbers, years and module maps. Letters stay Marcellus.

## Check answers, L31–L41

| Lecture | First check | Second check |
|---|---|---|
| L31 | Who decides the clusters? B | When does K-means stop? A |
| L32 | How many clusters? B | A negative silhouette B |
| L33 | High confidence, low lift B | Which measure stays the same? C |
| L34 | Which candidate to skip? B | How many rules? C (14) |
| L35 | Which tool for which job? B | Which kind of analytics? A |
| L36 | Which tab? C | Which tool? B |
| L37 | Which step decides? C | Which needs BI? C |
| L38 | Which method? B | Where should the money go? B |
| L39 | Where does revenue management fit? B | Backlog or lost sale? B |
| L40 | Which mistake costs more? A | Sales are flat C |
| L41 | Which module? B | Which method? C |

Full activity answers are in each lecture's manual section.

## Source page offsets (checked)

- Vercellis: printed page = PDF index − 6 in ch. 12 (0-based index); about − 4 in
  ch. 13–14. Check one page before trusting an offset in another chapter.
- Sharda: printed page = PDF index (0-based), i.e. one less than the viewer's page
  number.
- L36's tool details (tabs, nodes, functions) and the reorder-point formula in L38
  are not from the books; the manual's "Not from the books" says so.

## How to check

- `python build.py` builds every deck and the manual.
- To remake the merged PDF, append the six `out/module-N-softcopy.pdf` files with
  PyMuPDF.
- Overflow: consecutive pages with the same first line (the title) in a softcopy
  or print PDF mean a slide spilled over. None at 2026-12-19.
- Plan rows: every slide name in a manual plan row must match a `title: [...]` in
  the lecture file. All match (L4's "Activity debrief" is a plan step, not a slide).

## Rules that still apply

- Slides never mention a class WhatsApp group; it appears only in the manual. (Module
  1's case uses WhatsApp as a data source and as the founder's message: that is
  fine.)
- Charts: primary colours first; no grid or minor ticks (`chart-readability`);
  tick numbers stay in the serif math font.
- Every lecture ends with a reading slide matching the manual's reading list.
- The `typart` "Font Awesome 7 Free" warning at build time is harmless.
- Never commit unless told.
