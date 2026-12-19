#import "style.typ": *

= L19 · Running and scheduling reports

#at-a-glance(
  ([Syllabus], [3.3: running and scheduling reports]),
  ([Outcome], [CO3]),
  ([Sources], [Volitich & Ruppert (2012) ch. 5 "IBM Cognos Connection": running reports, output versions, report views, scheduling, run history, jobs (pp. 68–76, 80–85); IBM, Cognos Analytics 11.1 Reporting User Guide, ch. 2 "Running a report" (pp. 27–29) and ch. 17 "Bursting Reports" (pp. 413–416); IBM Redbook SG24-7912, §10.3.2–10.3.3 on scheduling options]),
  ([Students will], [run a report with options and explain saved outputs and run history; schedule a report by time or trigger, with formats, delivery and prompt values; choose between copies, report views, jobs and bursting]),
  ([Before class], [The activity's material is on the slide after its red slide. Optionally, keep the "Schedule the kitchen sheet" message ready to send to a class WhatsApp group (WhatsApp messages, end of this manual). Nothing to print]),
  ([Not from the books], [The four areas and their example addresses (the `.example` domain is reserved for examples), the night's timeline, the month-end load, and the kitchen-sheet brief. Scheduling on the data's arrival rather than a clock is standard practice; the sources list the trigger option but don't argue for it]),
)

== The plan

#table(
  columns: (17mm, 1fr, 30mm),
  table.header[Minutes][Slides][Device],
  [0–4], [What do you remember from L16 to L18?], [Warm-up],
  [4–8], [The Monday pack, by hand · By the end of this lecture], [Case hook, predict, objectives],
  [8–20], [Running a report · Run it live, or save it?], [Teaching, concept check],
  [20–34], [Scheduling a report · What happens at month-end? · A clock or a trigger?], [Teaching, concept check, diagram],
  [34–43], [One report, many readers · The Monday pack, scheduled], [Teaching, worked example],
  [43–54], [Schedule the kitchen sheet, then its material slide], [Activity (pairs)],
  [54–55], [Myth or reality?], [Myth],
  [55–60], [L19 in three lines · Read before the next lecture], [Recap, doubts, closing question, reading],
)

== Board work

At minute 4, list the hook's three failures: *by hand · late if she's away · wrong
recipient*. Cross each off as the lecture fixes it: saved outputs and schedules (minute
34), bursting (minute 43).

At minute 20, write *clock* and *trigger* side by side; keep them up for the activity.

== Talking points

=== 0–8 · Warm-up and hook
Two questions on L18, one on L17, one on L16. The hook: the report from L14–L18 is
now built for all 40 cafés (L17's four-café filter, widened to every café), and has
to reach four area managers, each with their own area's cafés. Students usually say "email it
automatically"; ask what happens when the data isn't ready yet.

=== 8–20 · Running a report
Volitich & Ruppert ch. 5 and IBM ch. 2: run options set the format, prompt values,
delivery and language; data mode (all, limited, no data) speeds up testing while a
report is being built. Saved output versions are an archive: readers open the last run
at once and can compare it with earlier weeks. The run history shows what succeeded and
what failed.

Concept check: answer *B*.

=== 20–34 · Scheduling
Volitich & Ruppert ch. 5: a schedule sets frequency (day, week, month, year or trigger),
start and end, priority, formats, languages, delivery and prompt values; each entry
has one schedule, and it can be disabled without losing its settings. The Redbook adds
that administrators can restrict scheduling options and set windows for frequent runs.

Concept check: answer *B*. Then the timeline: the month-end load is the reason to
schedule on the event, not the hour. Add the deadline alert: a trigger that never fires
must also be noticed.

=== 34–43 · One report, many readers
Copies drift apart; report views share one report with their own prompt values,
formats and schedules; jobs run several entries in order; bursting runs once and
splits the result by a key, using a table of recipients (IBM ch. 17). IBM notes that
lists can be burst directly, while crosstabs and charts can be burst only inside a
master-detail list (a list of areas with the crosstab or chart as its detail).

Worked example: the report runs once for all 40 cafés and bursts by area, so each
manager gets only their own cafés (the Pune manager's version holds the Pune cafés,
not an empty page). The three failures on the board are now all crossed off.

=== 43–60 · Activity, myth, recap and reading
Pairs, eight minutes, then three minutes of debrief. Leave the material slide up while
pairs work (and send the message if you use a class WhatsApp group). Then the myth, the
three lines, the closing question and the reading slide.

== Answers

=== Activity: Schedule the kitchen sheet

#table(
  columns: (8mm, 1fr),
  table.header[][Answer],
  [1], [Both: a trigger when all 40 cafés' orders are in, with a fallback at 11:30 pm that runs anyway. Neither a bare 11 pm clock (the brief's mistake) nor a trigger alone (it may never fire).],
  [2], [Kitchen head: PDF of the full sheet, plus Excel to adjust quantities. Drivers: PDF on the phone.],
  [3], [Burst key: route. Recipients: a table of route → driver's phone or email. The kitchen head gets the full sheet through a second view in the same job.],
  [4], [A line shown only when orders are missing (L18's conditional rendering): "No order yet from: Vashi, Dadar", so the kitchen head can phone them.],
  [5], [That last night's run succeeded, when it ran, whether it used the fallback, and that every driver's copy was delivered.],
)

=== Concept checks
- *Run it live, or save it?* B: a saved output.
- *What happens at month-end?* B: wrong numbers, delivered on time.

=== Closing question
"Name a Kettle & Kulhad report that should run on a trigger rather than a clock, and
say what the trigger is." Answered as a 2-mark question:

#aside(title: [Good answers])[
  The kitchen sheet (all orders received); the monthly P&L (finance closing the month's
  books, Kimball's period close, L16); a stock-out alert (a café's stock of an item
  falling below a level); the Monday pack (the warehouse load finishing).
]

- 1 mark: a sensible report.
- 1 mark: a trigger that is an event in the data or the business, not a time.

== Misconceptions to watch for

#table(
  columns: (1fr, 1fr),
  table.header[What students say][How to answer],
  ["The schedule succeeded, so the numbers are right."], [A run can succeed on incomplete data (the second check).],
  ["A saved output is old data."], [It is as fresh as its last run; schedule that run after the data arrives.],
  ["Bursting means emailing copies."], [It is one run, split by a key; each recipient gets only their part.],
  ["One copy per manager is simpler."], [Copies drift apart; report views or bursting keep one report.],
  ["A trigger is always better."], [A trigger that never fires sends nothing: pair it with a deadline or fallback.],
)

== If time runs short or long

*Short:* merge "One report, many readers" into the worked example and name report
views and jobs in one sentence each (4 minutes saved).

*Long:* ask what the run history should show for the Monday pack on a month-end
Monday, with the trigger in place, and on one where the load failed altogether.

== Reading for students

The same list is on the lecture's last slide.

- *Volitich & Ruppert (2012)*, ch. 5, pp. 68–76, 80–85: running reports; output
  versions; report views; scheduling; run history; jobs
- *IBM, Cognos Analytics 11.1 Reporting User Guide*, ch. 17, pp. 413–416 (optional):
  bursting: recipients, burst groups, options
