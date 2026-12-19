// L19 · Running and scheduling reports.
// Syllabus 3.3 (running and scheduling reports).
// Sources: Volitich & Ruppert (2012), ch. 5 (running, output versions, report
// views, scheduling, run history, jobs); IBM Cognos Analytics 11.1 Reporting User
// Guide, ch. 2 (running a report) and ch. 17 (bursting); IBM Redbook SG24-7912,
// §10.3 (scheduling options).
// The night's timeline is drawn with fletcher.
// Timing and talking points: manual, L19.

#import "../deck.typ": *

// The burst table: one recipient per area. Example addresses only.
#let fig-burst = context {
  let c = fig-colors()
  // The shared domain goes in a line under the table, so the header stays one
  // row and the addresses fit at a readable size.
  set text(size: 16pt)
  table(
    columns: (auto, 1fr),
    table.header[Burst key: area][Recipient],
    [Mumbai City], [city.manager],
    [Mumbai Suburbs], [suburbs.manager],
    [Thane & Navi Mumbai], [thane.manager],
    [Pune], [pune.manager],
  )
  v(4pt)
  text(size: 13pt, fill: c.soft)[Every address ends in \@kk.example.]
}

// Monday night: the report should run when the warehouse has finished loading,
// not at a fixed hour that month-end loads overrun.
#let fig-night = context {
  let c = fig-colors()
  set text(size: 14pt, fill: c.ink)
  let step(time, what) = box(width: 88pt, align(center)[*#time* \ #text(size: 12pt, fill: c.soft, what)])
  diagram(
    spacing: (58pt, 20pt),
    node-shape: rect,
    node-stroke: .8pt + c.line,
    node-inset: 6pt,
    edge-stroke: 1pt + c.soft,
    node((0, 0), step[02:00][tills upload the day], name: <a>),
    node((1, 0), step[03:30][ETL loads the warehouse], name: <b>),
    node((2, 0), text(fill: c.accent)[#step[Load finished][04:00; 06:00 at month-end]], stroke: 1.5pt + c.accent, name: <c>),
    node((3, 0), step[Report runs][once, then bursts], name: <d>),
    node((4, 0), step[Four inboxes][one area each], name: <e>),
    edge(<a>, <b>, "-|>"),
    edge(<b>, <c>, "-|>"),
    edge(<c>, <d>, "-|>", text(size: 12pt, fill: c.accent)[trigger], stroke: 1.4pt + c.accent, label-side: left, label-sep: 3pt),
    edge(<d>, <e>, "-|>"),
  )
}

= Running and scheduling reports <sec:scheduling>

#warm-up-slide(
  title: [What do you remember from L16 to L18?],
  time: [4 min],
  ([The growth column's total: add them up, or...?], [recompute it from the totals (L18)]),
  ([A drill-through target needs...?], [parameters, filled by the values clicked (L18)]),
  ([A summary filter tests...?], [each group's total (L17)]),
  ([A map report needs...?], [location data that matches the map (L16)]),
)

#case-slide(
  title: [The Monday pack, by hand],
  facts: (([4], [runs by hand every Monday, one per area]), ([45 min], [of the analyst's morning, every week]), ([0], [reports the Monday she was ill])),
)[
  The Monday report works, and is now built for all 40 cafés: L17's four-café filter, widened to every café. Each of the four area managers needs their own area's cafés by 9 am. The analyst runs it four times, exports PDFs and emails them. Last month Pune's went to Thane. *Predict: how should the pack reach the four managers?*
]

#objectives-slide(
  outcome: [CO3],
  [Run a report with options, and say what a saved output and the run history are for],
  [Schedule a report: frequency or trigger, formats, delivery and prompt values],
  [Use report views, jobs and bursting so one report serves many readers],
)

// ---- Segment 1: running ----------------------------------------------------------

#slide(title: [Running a report])[
  #set text(size: 17pt)
  #table(
    columns: (auto, 1fr, 1fr),
    table.header[Run option][What it sets][For the Monday pack],
    [Format], [HTML on screen; PDF, Excel, CSV or XML (L20)], [PDF to read, Excel to work with],
    [Prompt values], [The answers to the report's prompts (L17)], [Area = Pune],
    [Delivery], [View now, save, email or print], [Email the PDF],
    [Language], [Labels and data in the reader's language], [English or Marathi],
    [Data mode], [All, limited or no data, while authoring], [Limited, to test quickly],
  )
  #v(4pt)
  *Saved outputs* keep each run, so readers open it at once and compare weeks; the *run history* shows which runs succeeded or failed.
  #note[Volitich & Ruppert (2012), ch. 5; IBM, Cognos Analytics 11.1 Reporting User Guide, ch. 2.]
]

#check-slide(
  title: [Run it live, or save it?],
  [All four area managers open the Monday report at 9:05. Its query takes four minutes. What should they open?],
  options: (
    [The report, run live by each of them],
    [A saved output, produced before 9],
    [A CSV extract of the bills],
    [The analyst's email from last week],
  ),
  answer: 1,
  why: [*B.* A saved output opens at once, and everyone sees the same numbers.

    *A* makes four people wait four minutes each, and loads the server at the busiest moment. *C* is data, not the report. *D* is last week's.],
)

// ---- Segment 2: scheduling ----------------------------------------------------------

#slide(title: [Scheduling a report])[
  #set text(size: 17pt)
  #table(
    columns: (auto, 1fr, 1fr),
    table.header[Setting][What it does][For the Monday pack],
    [Frequency], [By day, week, month or year, or on a *trigger*], [Every Monday, once the warehouse has loaded],
    [Start and end], [When the schedule begins and stops], [From 1 April; no end],
    [Formats and delivery], [Override the report's defaults], [PDF and Excel, by email, and saved],
    [Prompt values], [Stored in the schedule, so nobody is asked], [The area, for each area's version],
    [Priority; disable], [Order in the queue; pause without losing settings], [Default priority; paused during upgrades],
  )
  #note[Volitich & Ruppert (2012), ch. 5: each entry has one schedule. Redbook SG24-7912, §10.3: administrators can limit which schedule options users get.]
]

#check-slide(
  title: [What happens at month-end?],
  [The warehouse usually finishes loading by 4 am, but at month-end it runs until 6. The Monday pack is scheduled for 5 am. What happens on month-end Mondays?],
  options: (
    [The schedule waits for the load],
    [The pack runs on half-loaded data, and managers act on wrong numbers],
    [The run is skipped],
    [Nothing: the pack always has complete data],
  ),
  answer: 1,
  why: [*B.* A clock knows nothing about the data. The run succeeds, so nobody notices the numbers are short.

    *A*, *C* and *D* assume the schedule checks the load. A time-based schedule doesn't; a *trigger* does.],
)

#slide(title: [A clock or a trigger?])[
  #v(6pt)
  #align(center, fig-night)
  #v(12pt)
  #boxed(accent: true)[Schedule on the event the report depends on: *when the load finishes*, not "5 am". Add a deadline alert in case the load never finishes.]
  #note[Volitich & Ruppert (2012), ch. 5, list a trigger among the frequency options; Redbook SG24-7912, §10.3, schedules by minute, day, week, month or trigger.]
]

// ---- Segment 3: one report, many readers ---------------------------------------------

#slide(title: [One report, many readers])[
  #set text(size: 17pt)
  #table(
    columns: (auto, 1fr, 1fr),
    table.header[Approach][How it works][For the Monday pack],
    [Copies], [A separate report per reader], [Four reports to keep in step: avoid],
    [Report views], [One report; each view keeps its own prompt values, formats and schedule], [A view per area],
    [Jobs], [Several reports or views in one schedule, in order], [The four views, then the operations head's summary],
    [Bursting], [Runs once, splits the result by a key, sends each recipient only their part], [One run, split by area, four emails],
  )
  #note[Volitich & Ruppert (2012), ch. 5; IBM, Cognos Analytics 11.1 Reporting User Guide, ch. 17: lists burst; crosstabs and charts only inside a master-detail list.]
]

#worked-slide(
  title: [The Monday pack, scheduled],
  aside: fig-burst,
  [*One report* for all 40 cafés: L17's café filter widened to every café.],
  [*Burst* on area, using a table of recipients: each manager gets only their own cafés.],
  [*Schedule* on the trigger "warehouse loaded", Mondays only; PDF and Excel.],
  [*Deliver* by email and save each output. Check the run history by 8 am.],
)

#activity-slide(title: [Schedule the kitchen sheet], mode: [Pairs], time: [8 min])[
  L15's kitchen sheet has to reach the kitchen and the van drivers every night. The facts are on the next slide. Design its schedule.
][
  The trigger or time, formats, burst key and recipients, and what the sheet says when an order is missing.
]

#materials-slide(title: [Schedule the kitchen sheet])[
  #whatsapp-text(read("../whatsapp/l19-schedule-the-kitchen-sheet.txt"))
]

#myth-slide(
  [Scheduling a report is just setting a timer.],
  [A schedule also fixes the prompt values, formats and recipients, and decides what happens when the data is late. Get it wrong and the wrong numbers reach everyone, on time, automatically.],
)

// ---- Close -------------------------------------------------------------------

#slide(title: [L19 in three lines])[
  + *Run* with options: format, prompt values, delivery. *Saved outputs* open instantly; the *run history* shows what failed.
  + *Schedule* by frequency or, better, by a *trigger* on the data it needs; store the prompt values and formats in the schedule.
  + *Report views*, *jobs* and *bursting* let one report serve many readers, each getting only their part.
  #pause
  #v(8pt)
  #boxed(accent: true)[*Before you go:* name a Kettle & Kulhad report that should run on a trigger rather than a clock, and say what the trigger is.]
]

#reading-slide(
  ([Volitich & Ruppert (2012)], [ch. 5, pp. 68–76, 80–85], [Running reports; output versions; report views; scheduling; run history; jobs]),
  ([IBM, Cognos Analytics 11.1 Reporting User Guide], [ch. 17, pp. 413–416], [Optional: bursting: recipients, burst groups, options]),
)
