#import "style.typ": *

// ---- Front matter ----------------------------------------------------------

= Using this manual

This manual goes with the lecture decks, one per module.
It gives, for every lecture, what to say, what to ask, which activity material to
show and what answers to expect. The next chapter, "Syllabus coverage", shows where
each syllabus item is taught. The slides carry little text on purpose; the explanation is
yours, and this manual holds it.

== What each lecture section contains

#table(
  columns: (40mm, 1fr),
  table.header[Part][What it gives you],
  [At a glance], [Syllabus items, course outcome, textbook sections, what to have ready before class],
  [The plan], [Minute-by-minute timing against slide titles, with the teaching device each block uses],
  [Talking points], [What to say for each block. Lines in _italics_ are worth saying close to word for word],
  [Answers], [The concept checks, the activity and the closing question, with model answers and the reasoning behind the wrong options],
  [Misconceptions], [What students commonly get wrong, and how to answer it],
  [Board work], [What to write on the board and keep up all lecture],
  [If time runs short or long], [What to cut first, and what to add],
  [Reading for students], [The textbook sections to read before the next lecture, as on the lecture's last slide],
)

Slides are referred to by their *titles*, not numbers. The red activity slides don't
count towards slide numbers, and the numbers shift between the
presenting and printed versions.

== The three PDFs per module

#table(
  columns: (52mm, 1fr),
  table.header[File][Use],
  [`module-1-present.pdf`], [Dark, with every reveal as a separate page. Project this one],
  [`module-1-softcopy.pdf`], [Dark, one page per slide. For submission and for students],
  [`module-1-print.pdf`], [Light, one page per slide. For printing],
)

== Sources

The decks follow the syllabus textbooks:

- *Module 1:* C. Vercellis, _Business Intelligence: Data Mining and Optimization for
  Decision Making_, Wiley, 2009, chapters 1–2.
- *Module 2:* W. Grossmann and S. Rinderle-Ma, _Fundamentals of Business Intelligence_,
  Springer, 2015, chapter 2.
- *Module 3:* R. Sharda, D. Delen and E. Turban, _Business Intelligence and Analytics:
  Systems for Decision Support_, 10th ed., Pearson, 2014, chapters 3–4, with
  Grossmann and Rinderle-Ma chapters 3–4. How each report is built follows IBM's
  Cognos documentation: the _Cognos Analytics 11.1 Reporting User Guide_, D. Volitich
  and G. Ruppert, _IBM Cognos Business Intelligence 10: The Official Guide_,
  McGraw-Hill, 2012, and the Redbook _IBM Cognos Business Intelligence V10.1
  Handbook_ (SG24-7912). Financial reports also draw on R. Kimball and M. Ross,
  _The Data Warehouse Toolkit_, 3rd ed., Wiley, 2013, chapter 7; Schedule III of the
  Companies Act, 2013; and the IBCS standards, version 2.0.
- *Module 4:* C. Vercellis, _Business Intelligence: Data Mining and Optimization for
  Decision Making_, Wiley, 2009, chapters 6–7.
- *Module 5:* C. Vercellis, _Business Intelligence: Data Mining and Optimization for
  Decision Making_, Wiley, 2009, chapters 10–12.
- *Module 6:* R. Sharda, D. Delen and E. Turban, _Business Intelligence and Analytics:
  Systems for Decision Support_, 10th ed., Pearson, 2014, chapters 1, 3 and 5, with
  C. Vercellis, _Business Intelligence: Data Mining and Optimization for Decision
  Making_, Wiley, 2009, chapters 1, 3, 13 and 14 and appendix A. Details of individual software tools
  come from the tools' own documentation.

Section numbers are given for every lecture, so students can read ahead. Anything on
a slide that is not from these books, such as the running case, is marked as such
in the lecture's section.

= How the lectures work

Every lecture follows the same one-hour pattern. Students learn the pattern in the
first week, and after that each kind of slide tells them what is being asked of
them: listen, recall, vote, work.

== The pattern

#table(
  columns: (20mm, 46mm, 1fr),
  table.header[Minutes][Part][Why],
  [0–5], [Warm-up, or a hook from the case], [Recalling earlier lectures from memory strengthens them more than re-reading does],
  [5–8], [Objectives], [Students know what they should be able to do by the end],
  [8–25], [First teaching block, ending in a concept check], [Short blocks; the check shows you whether to move on],
  [25–35], [Activity], [Students use the idea while it's fresh],
  [35–52], [Second teaching block, with a check or a myth], [As above],
  [52–60], [Recap in three lines, doubts, a closing question asked aloud, and what to read], [Summarising the core; the answers to one exam-style question show what didn't land, before the next lecture],
)

== The slide types and how to run them

=== Warm-up (a red "Warm-up" tab)
Three or four questions on earlier lectures, answered from memory with books closed.
Give a minute of silence, take answers from the room, then click to show the answers.
Questions deliberately reach back more than one lecture: spacing out recall is what
makes it stick.

=== Case (a red "Case" tab with the company's name)
A moment in the life of Kettle & Kulhad, the running case (fact sheet below). Read the
slide aloud as a story. Each case beat sets up the idea that follows.

=== Concept check (a red "Concept check" tab)
A multiple-choice question whose wrong options are real misconceptions. Run it as
*peer instruction*:

+ Students think alone, then vote by holding up 1–4 fingers for A–D. Don't comment.
+ Look at the spread of answers.
  - Fewer than about a third right: reteach the idea briefly, then vote again.
  - Between about a third and two-thirds right: "Turn to someone who voted differently
    and convince them." Give two minutes, then vote again.
  - More than about two-thirds right: one student explains, and you move on.
+ Click to show the answer and why each wrong option is wrong.

=== Worked example (a red "Worked example" tab)
Steps appear one at a time. Before each click, ask the room what the next step should
be. A worked example comes before the activity that practises the same idea:
students learn faster from studying a solved problem than from solving one cold.

=== Activity (a full red "Your turn" slide)
The red slide is the signal to stop listening and start working. Read the task, say
who works with whom and how long they have, and start a visible timer. Nothing is
printed: material students need, such as statements to sort, is on the next slide.
If you use a class WhatsApp group, you can also send it there; the messages are at
the end of this manual.

=== Activity material (a red "Activity material" tab)
The slide after every red "Your turn" slide shows the activity's material. Leave it
on screen during the activity. It is read from the same text file as the optional
WhatsApp message, so the two always match, and it keeps the softcopy complete for
anyone reading it later. Walk around.
End with a short debrief: two or three groups share, and you resolve disagreements.

=== Myth vs reality (a red "Myth vs reality" tab)
Read the myth and ask for a show of hands: who agrees? Then click to the correction.
Naming a misconception and correcting it outright works better than only teaching
the right idea.

=== Reading (a red "Reading" tab)
The last slide of every lecture lists what to read before the next one: book,
sections and pages, and what each covers. Optional items are marked. Give it ten
seconds; it's mainly there for the softcopy.

=== Closing question (on the recap slide)
After the recap and doubts, one exam-style question appears on the recap slide. Give
thirty seconds, then ask two or three students for their answer. If the answers show
a confusion, open the next lecture's warm-up with it.

= The running case: Kettle & Kulhad

A fictional chai-and-snacks café chain, used in every lecture. Keep the numbers
consistent when you improvise. Kettle & Kulhad is invented: any likeness to a real
business is unintended.

== Fact sheet

#at-a-glance(
  key-width: 32mm,
  ([Cafés], [40: 28 in the Mumbai region (including Andheri, Dadar, Thane and Vashi) and 12 in Pune (including FC Road and Hinjewadi). No café yet in Kharghar, Mira Road or Wakad (L4)]),
  ([Customers], [About 60 lakh bills a year, roughly 400 a day per café. The average bill is about ₹180]),
  ([Loyalty app], [About 2.1 lakh members. Members earn points and get offers by app notification]),
  ([Payments], [Mostly UPI, then cards and cash. Some orders arrive through food-delivery apps]),
  ([Menu (examples)], [Masala chai ₹20, vada pav ₹30, bun maska ₹40, cold coffee ₹90]),
  ([Central kitchen], [In Navi Mumbai. Makes pav, puffs and snacks overnight; vans deliver to cafés in the morning and mid-afternoon]),
  ([Seasons], [Hot chai and pakoras surge in the monsoon; festival weeks (Ganeshotsav, Diwali) and college exam weeks shift demand]),
  ([Systems], [Till (point of sale), UPI settlement reports, the loyalty app, delivery-app partner portals, a supplier portal, payroll and rosters in spreadsheets, accounting software]),
  ([People], [The founder; four area managers; a manager at each café; a small analytics team of three]),
)

== Where the case goes

#at-a-glance(
  key-width: 18mm,
  ([L1], [Thane's sales fall 12% in March. Why? A vada pav sale shows what data is]),
  ([L2], [One vada pav traced from the till to the area manager's dashboard]),
  ([L3], [Marketing wants to ping members near a rival café: the DPDP Act, 2023]),
  ([L4], [Where should the 41st café open: Kharghar, Mira Road or Wakad?]),
  ([L5], [A staffing DSS for café managers, taken apart]),
  ([L6], [A DSS for the central kitchen's overnight plan]),
  ([L7–L13], [Demand models, an ontology of the business, the order-ahead process in BPMN, churn and Bayes, pricing chai, and a messy data extract]),
)
