// L20 · Output formats, and the Module 3 recap.
// Syllabus 3.3 (report output formats: PDF, Excel, CSV, XML).
// Sources: IBM Cognos Analytics 11.1 Reporting User Guide, ch. 2 (producing
// reports in CSV, Excel and XML) and Appendix B (Excel limitations);
// Volitich & Ruppert (2012), ch. 5 (run options and PDF settings).
// The Module 3 map is drawn with fletcher.
// Timing and talking points: manual, L20.

#import "../deck.typ": *

// Who gets the Monday pack in which format: the L19 schedule, completed.
#let fig-readers = context {
  let c = fig-colors()
  set text(size: 16pt)
  table(
    columns: (auto, auto, 1fr),
    table.header[Reader][Format][Why],
    [Area managers], [PDF], [Read on the phone; looks the same everywhere],
    [Operations head], [Excel], [Works with the numbers],
    [Finance], [CSV], [Loaded into the accounts each week],
    [Head-office system], [XML], [Imports the data with its structure],
  )
}

// Module 3 on one page: what each lecture adds to the Monday report.
#let fig-module-map = context {
  let c = fig-colors()
  set text(size: 13pt, fill: c.ink)
  let lec(n, body) = box(width: 140pt, align(center)[#text(font: body-font, weight: "medium", size: 16pt, fill: c.accent, bottom-edge: "descender", n) \ #body])
  let link(body) = text(size: 11pt, fill: c.soft, body)
  diagram(
    spacing: (52pt, 50pt),
    node-shape: rect,
    node-stroke: .8pt + c.line,
    node-inset: 7pt,
    edge-stroke: .9pt + c.soft,
    node((0, 0), lec[L14][business reports; OLTP and OLAP; relational or dimensional], name: <l14>),
    node((1, 0), lec[L15][lists, crosstabs, statistics reports], name: <l15>),
    node((2, 0), lec[L16][charts, maps, financial reports], name: <l16>),
    node((0, 1), lec[L17][group, sort, filter, calculate], name: <l17>),
    node((1, 1), lec[L18][conditional styles, summaries, drilling], name: <l18>),
    node((2, 1), lec[L19][run, schedule, burst], name: <l19>),
    node((3, 1), lec[L20][PDF, Excel, CSV, XML], name: <l20>),
    edge(<l14>, <l15>, "-|>", link[types]),
    edge(<l15>, <l16>, "-|>", link[more]),
    edge(<l14>, <l17>, "-|>", link[shape it], label-side: right),
    edge(<l17>, <l18>, "-|>", link[readable]),
    edge(<l18>, <l19>, "-|>", link[deliver]),
    edge(<l19>, <l20>, "-|>", link[format]),
  )
}

= Output formats, and the Module 3 recap <sec:formats>

#warm-up-slide(
  title: [What do you remember from L16 to L19?],
  time: [4 min],
  ([Schedule by a clock or a trigger, when data loads late?], [a trigger, with a deadline (L19)]),
  ([Bursting means...?], [one run, split by a key, each reader gets their part (L19)]),
  ([Drill-through needs...?], [a target report with parameters (L18)]),
  ([Which chart for a few parts of one whole?], [a pie, four slices or fewer (L16)]),
)

#case-slide(
  title: [One report, four complaints],
  facts: (([PDF], [finance can't add it up]), ([Excel], [the auditor says it can be edited]), ([CSV], [the area manager sees no colours])),
)[
  The Monday pack now runs itself (L19), in the same formats for everyone. Every reader complains about something different. *Predict: what decides the right format for each reader?*
]

#objectives-slide(
  outcome: [CO3],
  [Say what PDF, Excel, CSV and XML keep and lose],
  [Choose a format from the reader's next action: read, work, load or exchange],
  [Connect Module 3's lectures, and answer a 10-mark question on them],
)

// ---- Segment 1: output formats --------------------------------------------------------

#slide(title: [Four formats, four jobs])[
  #set text(size: 17pt)
  #table(
    columns: (auto, 1fr, 1fr),
    table.header[Format][What it is][Best when the reader will...],
    [PDF], [Fixed pages; looks and prints the same everywhere; page size, orientation and a password can be set], [*Read* or file it: managers, auditors, notice boards],
    [Excel], [A spreadsheet; either with the report's formatting, or as plain data], [*Work* with the numbers: re-sort, add, adjust],
    [CSV], [Plain values in rows, no formatting, one query only], [*Load* it into another program],
    [XML], [Data with its structure, described by a schema], [*Exchange* it with another system, or use it as a data source],
  )
  #v(4pt)
  HTML stays for on-screen use, where the reader can drill and answer prompts.
  #note[IBM, Cognos Analytics 11.1 Reporting User Guide, ch. 2; Volitich & Ruppert (2012), ch. 5, on PDF options.]
]

#slide(title: [What survives the export?])[
  #set text(size: 17pt)
  #table(
    columns: (auto, 1fr, 1fr, 1fr, 1fr),
    align: (left, center, center, center, center),
    table.header[][PDF][Excel][CSV][XML],
    [Layout and page breaks], [✓], [partly], [✗], [✗],
    [Colours and conditional styles], [✓], [✓ (✗ as plain data)], [✗], [✗],
    [Charts], [✓], [as pictures], [✗], [✗],
    [Maps], [✓], [✗], [✗], [✗],
    [Drill-through], [limited], [✗], [✗], [✗],
    [Numbers you can recalculate], [✗], [✓], [✓], [✓],
  )
  #note[IBM, Cognos Analytics 11.1 Reporting User Guide, ch. 2 and Appendix B. Excel also has a row limit per sheet; large reports may be cut or split. Drilling lives in HTML.]
]

#check-slide(
  title: [A format for finance],
  [Finance wants each week's café sales loaded into the accounting software automatically. Which format?],
  options: ([PDF], [Excel, with the report's formatting], [CSV], [HTML on screen]),
  answer: 2,
  why: [*C.* A program needs plain values, not layout. (XML also works, if the software expects structure.)

    *A* and *D* are for people. *B* carries merged cells and styling that a loader may trip over.],
)

#worked-slide(
  title: [The Monday pack, in four formats],
  aside: fig-readers,
  [Start from the reader's *next action*.],
  [Read: *PDF*, burst to each area manager (L19).],
  [Work and load: *Excel* to the operations head, *CSV* to finance.],
  [Exchange: *XML* to head office's system. One job delivers all four.],
)

#activity-slide(title: [Which format?], mode: [Pairs], time: [8 min])[
  Eight requests for Kettle & Kulhad reports are on the next slide. Choose a format for each, and say what it loses.
][
  A format for each request, one thing it loses, and the request none of the four suits.
]

#materials-slide(title: [Which format?])[
  #whatsapp-text(read("../whatsapp/l20-which-format.txt"))
]

#myth-slide(
  [Excel is the safe format for everything.],
  [An Excel export can drop drill-through, maps and, as plain data, every colour, and a large report can hit the sheet's row limit. Choose by what the reader does next.],
)

// ---- Module 3 recap -------------------------------------------------------------

#slide(title: [Module 3 on one page])[
  #v(6pt)
  #align(center, fig-module-map)
  #note[Before showing it: ask the class what each lecture added to the Monday report.]
]

#slide(title: [Exam practice], repeat: 2, self => {
  let (uncover, ..) = utils.methods(self)
  _tab([Exam-style · 10 marks], time: [5 min to outline])
  v(14pt, weak: true)
  [*The operations head wants each of the 40 cafés' weekly net sales, with its change on the week before, delivered every Monday to the four area managers, each getting only their own area's cafés. (a) Relational or dimensional, list or crosstab? Justify. (b) Name the filters, grouping, calculations and summary lines. (c) How would it be scheduled and delivered, and in which formats?*]
  v(8pt)
  uncover("2-", {
    set text(size: 16pt)
    table(
      columns: (1fr, auto),
      table.header[What earns the marks][Marks],
      [(a) A list grouped by café, which can be burst (a crosstab only inside a master-detail list)], [2],
      [(b) Detail filter and prompt; grouping by café; net amount, growth recomputed from totals; totals], [4],
      [(c) Trigger after the load; burst by area; PDF for managers, Excel or CSV for analysis; saved outputs], [4],
    )
  })
})

// ---- Close -------------------------------------------------------------------

#slide(title: [L20 in three lines])[
  + *PDF* to read and file, *Excel* to work with, *CSV* to load, *XML* to exchange; HTML for drilling on screen.
  + Every export loses something: layout, colour, charts, maps, drilling or recalculation. Choose by the reader's *next action*.
  + Module 3 built one report from data to delivery: style and type, shape, readability, schedule, format.
  #pause
  #v(8pt)
  #boxed(accent: true)[*Before you go:* for one Kettle & Kulhad report, name its reader, their next action, and the format that fits.]
]

#reading-slide(
  ([IBM, Cognos Analytics 11.1 Reporting User Guide], [ch. 2, pp. 30–32; App. B, pp. 489–494], [Producing CSV, Excel and XML; what Excel output can't do]),
  ([Sharda, Delen & Turban (2014)], [§4.2–4.4; Volitich & Ruppert ch. 10], [To revise all of Module 3]),
)
