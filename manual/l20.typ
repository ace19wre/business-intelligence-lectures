#import "style.typ": *

= L20 · Output formats, and the Module 3 recap

#at-a-glance(
  ([Syllabus], [3.3: report output formats: PDF, Excel, CSV, XML]),
  ([Outcome], [CO3]),
  ([Sources], [IBM, Cognos Analytics 11.1 Reporting User Guide, ch. 2, "Producing a Report in CSV Format", "Producing a report in Microsoft Excel format" and "Producing a Report in XML Format" (pp. 30–32), and Appendix B, "Limitations When Producing Reports in Microsoft Excel Format" (pp. 489–494); Volitich & Ruppert (2012) ch. 5 on run options and PDF settings (pp. 68–71)]),
  ([Students will], [say what each format keeps and loses; choose a format from the reader's next action; connect Module 3's lectures and answer a 10-mark question]),
  ([Before class], [The activity's material is on the slide after its red slide. Optionally, keep the "Which format?" message ready to send to a class WhatsApp group (WhatsApp messages, end of this manual). Nothing to print]),
  ([Not from the books], [The four readers, the eight requests and the exam question. The "What survives the export?" table condenses IBM's notes: maps and drill-through are listed as unsupported in Excel; CSV can't hold maps, styling or more than one query; plain-data Excel drops colours and conditional highlighting. The PDF column follows general practice: whether drill-through links survive in PDF depends on the version, so the slide says "limited" and treats drilling as an on-screen feature]),
)

== The plan

#table(
  columns: (17mm, 1fr, 30mm),
  table.header[Minutes][Slides][Device],
  [0–4], [What do you remember from L16 to L19?], [Warm-up],
  [4–7], [One report, four complaints · By the end of this lecture], [Case hook, predict, objectives],
  [7–20], [Four formats, four jobs · What survives the export?], [Teaching],
  [20–22], [A format for finance], [Concept check],
  [22–27], [The Monday pack, in four formats], [Worked example],
  [27–37], [Which format?, then its material slide], [Activity (pairs)],
  [37–38], [Myth or reality?], [Myth],
  [38–42], [Module 3 on one page], [Recap, concept map],
  [42–52], [Exam practice], [Exam-style question, reveal],
  [52–60], [L20 in three lines · Read before the next lecture], [Recap, doubts, closing question, reading],
)

== Board work

At minute 4, write the hook's three complaints and leave a gap beside each for the
format that fixes it. Fill the gaps at minute 27.

At minute 7, write the four verbs *read · work · load · exchange* with a format under
each. This is the lecture's one rule.

At minute 38, clear the board for the Module 3 map: write L14 to L20 and ask what each
added to the Monday report.

== Talking points

=== 0–7 · Warm-up and hook
Two questions on L19, one on L18, one on L16. The hook: the pack now runs itself, but
in the same formats for everyone, and each reader complains. Students usually answer
"Excel"; the myth at minute 37 returns to that.

=== 7–27 · Formats
IBM ch. 2: CSV holds plain values (Cognos writes it tab-delimited, with Unicode text,
whatever the name suggests), and can't hold maps, styling or a second query. Excel
comes in two forms: with formatting (charts become pictures, cells may be merged) or
as plain data (first list only; no colours, borders or conditional highlighting).
XML carries the data with its structure, defined by a schema, and can even serve as a
data source for another report. Volitich & Ruppert ch. 5: PDF options set orientation,
paper size and a password. Appendix B adds the Excel row limit per sheet and the
features Excel output drops.

Concept check: answer *C*, with XML as an acceptable alternative. Worked example: one
job (L19; Volitich & Ruppert ch. 5) delivers four formats to four readers.

=== 27–38 · Activity and myth
Pairs, eight minutes, then two minutes of debrief, taking question 3 last. Leave the
material slide up while pairs work (and send the message if you use a class WhatsApp
group). Then the myth.

=== 38–52 · Module 3 recap and exam practice
Ask the class what each lecture added to the Monday report before showing the map:
types (L14–L16), shape (L17), readability (L18), delivery (L19), format (L20).

Exam practice: read the question, give five minutes to outline an answer in notebooks,
then click for the marking points. Ask two or three students how many marks their
outline would earn. The common losses: no justification in (a), and growth added up
instead of recomputed in (b).

=== 52–60 · Recap, doubts and reading
The three lines, the closing question, and time for doubts about the whole module. The
reading slide points to Module 3 revision.

== Answers

=== Activity: Which format?

#table(
  columns: (8mm, 22mm, 1fr),
  table.header[][Format][What it loses],
  [1], [PDF], [Recalculation: the founder can read but not change the numbers.],
  [2], [Excel], [Drill-through and maps; charts become pictures.],
  [3], [CSV (or XML)], [All formatting; only one query can go out.],
  [4], [PDF], [Editability, which is the point: the approved version can't change. A password can be set.],
  [5], [CSV], [All formatting. Excel risks the sheet's row limit: two lakh rows exceed IBM's default of about 65,000.],
  [6], [None of the four], [Drilling needs the on-screen (HTML) report; every export loses it.],
  [7], [XML], [Layout; it keeps the data's structure and codes.],
  [8], [PDF], [Recalculation; it prints the same everywhere.],
)

=== Concept check
- *A format for finance:* C: CSV (XML also acceptable).

=== Exam practice
A full answer, for the 10 marks on the slide:

#aside(title: [Model answer])[
  (a) *Relational list grouped by café*, with each café's two weekly totals and its
  growth, because the report must be burst by area in (c), and Cognos bursts lists
  but cannot burst a crosstab or chart report on its own (IBM Reporting Guide, ch. 17,
  p. 413). A crosstab, cafés down and weeks across, earns the marks only if placed
  inside a master-detail list (a list of areas, the crosstab as its detail) and
  justified. (b) *Detail filters:* the last two
  weeks, cancelled bills out; the area as a prompt. *Per row:* net amount = amount −
  discount. *Grouping* by café, with a summary for each week. *Growth* = (last week −
  week before) ÷ week before, computed from the totals; the total row recomputed, not
  added up. A conditional style for growth below −5% and a sort by last week earn
  credit. (c) *Schedule* on a trigger after the warehouse load, Mondays, with a
  deadline alert; *burst* by area using a recipients table, so each manager gets only their own
  area's cafés out of the 40; *PDF* to the area managers,
  *Excel* or *CSV* for analysis; saved outputs and the run history checked.
]

=== Closing question
"For one Kettle & Kulhad report, name its reader, their next action, and the format that
fits." Answered as a 2-mark question:

#aside(title: [Good answers])[
  The kitchen sheet: van drivers, read it on the phone, PDF. The cancellations report:
  the operations head, sorts and annotates it, Excel. The daily milk order: the
  supplier's system, loads it, CSV. The monthly figures: head office's system,
  imports them with their codes, XML.
]

- 1 mark: a reader and their next action.
- 1 mark: a format that matches the action.

== Misconceptions to watch for

#table(
  columns: (1fr, 1fr),
  table.header[What students say][How to answer],
  ["Excel works for everything."], [It drops drill-through and maps, and has a row limit (the myth).],
  ["CSV always means commas."], [Cognos writes tab-delimited CSV by default; the delimiter can be configured.],
  ["You can drill in the PDF."], [Drilling is an on-screen feature; exported files mostly lose it.],
  ["XML is for people to read."], [It is for programs: data with its structure.],
  ["One format for every reader is simpler."], [One job can deliver several formats (the worked example).],
)

== If time runs short or long

*Short:* skip the worked example (5 minutes); the activity covers the same idea. Keep the
exam practice.

*Long:* hold a short revision quiz on Module 3: one question per lecture, L14 to L20,
taken from the warm-ups.

== Reading for students

The same list is on the lecture's last slide.

- *IBM, Cognos Analytics 11.1 Reporting User Guide*, ch. 2, pp. 30–32, and Appendix B,
  pp. 489–494: producing CSV, Excel and XML; what Excel output can't do
- *Sharda, Delen & Turban (2014)*, §4.2–4.4, and *Volitich & Ruppert (2012)*, ch. 10: to
  revise all of Module 3
