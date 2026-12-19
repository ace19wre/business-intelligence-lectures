// L3 · The business user, the future of BI, and ethics.
// Syllabus 1.1 (business user experience, future of BI, ethics in BI).
// Sources: Grossmann & Rinderle-Ma (2015) §1.1–1.2; Vercellis (2009) §1.5;
// India's Digital Personal Data Protection Act, 2023.
// Timing and talking points: manual, L3.

#import "../deck.typ": *

// Two labelled panels side by side, used for contrasts on this lecture's slides.
#let pair(left-label, left-body, right-label, right-body, accent: true) = context {
  let c = fig-colors()
  let side(label, body) = block(width: 100%, inset: 12pt, stroke: .8pt + c.line)[
    #block(below: 12pt, text(font: heading-font, bottom-edge: "descender", size: 22pt, fill: if accent { c.accent } else { c.ink }, label))
    #text(size: 16pt, body)
  ]
  grid(columns: (1fr, 1fr), column-gutter: 18pt, side(left-label, left-body), side(right-label, right-body))
}

= The business user, the future of BI, and ethics <sec:users-and-ethics>

#warm-up-slide(
  title: [What do you remember from L1 and L2?],
  time: [4 min],
  ([What does the T in ETL do?], [makes data consistent: codes, formats, duplicates]),
  ([_"Query lunch bills by week to test a hunch."_ Passive or active?], [passive: you bring the hypothesis]),
  ([The four phases of a BI analysis, in order?], [analysis, insight, decision, evaluation]),
  ([_"Member M-58213 joined in 2023."_ Data, information or knowledge?], [data: one record, unprocessed]),
)

#case-slide(
  title: [Three weeks later],
  facts: (([44], [area and café managers given the dashboard]), ([2], [opened it in week 3]), ([42], [still asking the analysts by WhatsApp])),
)[
  The Monday dashboard from L2 went live. *By week three, almost nobody opens it.* The analysts are getting the same questions as before.
]

#objectives-slide(
  outcome: [CO1],
  [Explain how business users meet BI, and what makes them use and trust it],
  [Name the trends shaping BI's future, and the old problems they don't solve],
  [Judge a BI proposal against ethical principles and India's DPDP Act, 2023],
)

// ---- Segment 1: the business user ------------------------------------------

#slide(title: [Different users, different BI])[
  #table(
    columns: (auto, auto, 1fr, 1fr),
    table.header[User][Level][Decides][Needs, in what form],
    [Founder], [Strategic], [Which city next; which cafés to close], [A monthly scorecard of a few KPIs],
    [Area manager], [Tactical], [Targets, staffing, where the new machine goes], [A weekly dashboard, café by café],
    [Café manager], [Operational], [Today's stock and shifts], [A morning alert on the phone],
  )
  #v(6pt)
  One warehouse, three very different experiences. Grossmann's fourth feature of BI is delivery: *the right information, at the right time, to the right people, in the right form*.
  #note[Grossmann & Rinderle-Ma (2015), §1.1; Vercellis (2009), §1.4 on roles.]
]

#slide(title: [Four ways BI meets the business])[
  #table(
    columns: (auto, 1fr, 1fr),
    table.header[Scenario][What BI does][At Kettle & Kulhad],
    [1. Separate from strategy], [Standard reports for one department], [The kitchen's daily waste report],
    [2. Monitors strategy], [Tracks targets set by strategy], [Sales per café against plan],
    [3. Feeds back on strategy], [Tests whether the strategy works], [Did the app raise visits?],
    [4. A strategic resource], [Its findings shape the strategy], [Open where members travel from],
  )
  #note[Grossmann & Rinderle-Ma (2015), §1.2.1. Higher isn't always better: it depends on size, resources and data.]
]

#slide(title: [KPIs and influential factors])[
  #pair(
    [KPI],
    [A *key performance indicator* is a measurable quantity that links what the business does to an objective. \ #v(4pt) Average bill · lunch visits · member churn rate · waste per café],
    [Influential factors],
    [What moves a KPI, whether or not a manager can act on it. \ #v(4pt) A food court opening · heavy rain · a price change · a short-staffed shift],
  )
  #v(10pt)
  A dashboard of KPIs tells a user _that_ something changed. Influential factors tell them _why_, and what to do.
  #note[Grossmann & Rinderle-Ma (2015), §1.2.4.]
]

#slide(title: [Why nobody opened the dashboard], repeat: 2, self => {
  let (uncover, ..) = utils.methods(self)
  _tab([Think · pair], time: [2 min])
  v(14pt, weak: true)
  [Back to week three. Give two reasons the managers might have stopped opening it.]
  v(10pt)
  uncover("2-", {
    set text(size: 18pt)
    table(
      columns: (1fr, 1fr),
      table.header[What went wrong][What good BI does instead],
      [Forty numbers on one screen], [The three KPIs that matter to _this_ user],
      [Arrived Monday noon, after the 10 am meeting], [Ready before the decision it serves],
      [Thane's sales didn't match the café's own till report], [One version of the numbers, fixed in ETL],
      [Only opened on a laptop], [Works on the phone the manager actually carries],
      [Showed _what_ changed, never _why_], [Lets users ask their own follow-up questions (self-service)],
    )
  })
})

#check-slide(
  title: [The numbers don't match],
  [An area manager notices the dashboard's Thane sales differ from the café's own till report by ₹4,000. What's the biggest risk?],
  options: (
    [She stops trusting the dashboard, and stops using it],
    [The dashboard loads more slowly],
    [The dashboard shows too many KPIs],
    [None: small differences are normal],
  ),
  answer: 0,
  why: [*A.* A BI system nobody trusts is a BI system nobody uses. One unexplained mismatch can undo months of work.

    *D:* differences can have good reasons (late refunds, cut-off times), but users must be told why, or the numbers must agree.],
)

// ---- Segment 2: the future of BI -------------------------------------------

#slide(title: [Where BI is heading])[
  #table(
    columns: (auto, 1fr, 1fr),
    table.header[Feature][What's changing][At Kettle & Kulhad],
    [Task], [A process view of the business; process mining; collective intelligence], [Mine the order-ahead app's logs to see where orders get stuck],
    [Foundation], [Web and text data; opinion mining; social network analysis], [Read every app review and complaint, not just star ratings],
    [Realisation], [Cloud, software as a service, big data], [A cloud warehouse instead of a server in the office],
    [Delivery], [Mobile and real time], [Stock alerts as they happen, not next morning],
  )
  #note[Grossmann & Rinderle-Ma (2015), §1.1, "actual challenges of BI". Real-time data brings its own problem: its quality is harder to check.]
]

#slide(title: [Since the textbooks])[
  #pair(
    accent: false,
    [What's new],
    list(
      [Asking questions in plain language: "why is Thane down?"],
      [AI assistants that draft the analysis or the chart],
      [BI built into everyday apps, not a separate tool],
      [Many more people doing their own analysis],
    ),
    [What isn't],
    list(
      [Bad data still gives bad answers, only faster],
      [Someone still has to define the KPIs],
      [A fluent answer can still be wrong],
      [Decisions, and their ethics, still belong to people],
    ),
  )
  #note[Trends since the textbooks were written (2009, 2015), not predictions.]
]

// ---- Segment 3: ethics -----------------------------------------------------

#slide(title: [A famous case], repeat: 2, self => {
  let (uncover, ..) = utils.methods(self)
  [Target, a US retailer, built a score that guessed from shopping baskets (unscented lotion, certain supplements) which customers were pregnant, so it could send baby coupons early. Customers who noticed felt watched; Target started mixing baby offers in among unrelated ones so they'd look random.]
  v(4pt)
  note[Reported by The New York Times, 2012.]
  v(10pt)
  uncover("2-", boxed(accent: true)[
    *Discuss with your neighbour (1 min):* the data was Target's own sales records, and the model worked. So what, if anything, was wrong?
  ])
})

#slide(title: [Ethics in BI])[
  #table(
    columns: (auto, 1fr),
    table.header[Principle][What it means],
    [Privacy], [Using data in ways that don't respect individuals' right to privacy is not acceptable, even when no law forbids it],
    ["Data enrichment"], [Personal data on people and households circulates under harmless names. Available doesn't mean ethical to use],
    [Stakeholders], [Customers, employees and society are affected too, not only shareholders],
    [No neutral analyst], [The people who build a model and those who decide with it must take an ethical stance],
  )
  #note[Vercellis (2009), §1.5. His examples: optimising costs to dodge tax, and placing a car's fuel tank to save money at the passengers' risk.]
]

#slide(title: [India's DPDP Act, 2023])[
  #table(
    columns: (auto, 1fr),
    table.header[Rule][In short],
    [Consent], [Free, specific, informed, unconditional and unambiguous, given by a clear action, for a stated purpose. Withdrawing it must be as easy as giving it],
    [Purpose], [Personal data is used only for the purpose it was collected for, and erased when that purpose is done],
    [Rights], [People can ask what is held about them, correct it, erase it, and complain],
    [Duties], [Keep data secure; report breaches to the Data Protection Board and to the people affected],
    [Penalties], [Up to ₹250 crore, for failing to keep data secure],
  )
  #note[Digital Personal Data Protection Act, 2023. Its Rules were notified in November 2025 and come into force in phases until 2027.]
]

#check-slide(
  title: [Can marketing do this?],
  [Members gave their phone numbers to collect loyalty points. A bank offers to pay for the list, to sell credit cards. Can Kettle & Kulhad sell it?],
  options: (
    [Yes: members gave the numbers freely],
    [Yes, if the names are removed first],
    [No: they consented to loyalty points, a different purpose],
    [Yes, if the bank pays enough],
  ),
  answer: 2,
  why: [*C.* Consent under the DPDP Act is for a specific purpose. Selling to a bank is a new purpose that needs its own, fresh consent.

    *B:* a phone number with the name removed still identifies a person: it's still personal data.],
)

#activity-slide(title: [The geofence proposal], mode: [Groups of three, one role each], time: [10 min])[
  Marketing wants to track members' locations in the background and ping them a ₹20 offer when they walk near a rival café. The proposal and your roles are on the next slide.
][
  A group decision: yes, no, or yes with up to three conditions.
]

#materials-slide(title: [The geofence proposal])[
  #whatsapp-text(read("../whatsapp/l3-the-geofence-proposal.txt"))
]

#myth-slide(
  [If the data is anonymised, there's no ethical problem.],
  [Anonymised data can often be re-identified by joining it with other data, and _using_ it can still be unfair or manipulative. Ethics covers how data is used, not only who it names.],
)

// ---- Close -------------------------------------------------------------------

#slide(title: [L3 in three lines])[
  + Users meet BI at different levels and in four scenarios; they use it only if it brings the *right KPIs, at the right time, in the right form*, and the numbers can be trusted.
  + BI is moving to the cloud, to text and web data, to phones and real time, and to plain-language AI questions; bad data and unclear KPIs remain problems.
  + Ethics in BI means privacy, purpose and stakeholders; in India, the *DPDP Act, 2023* makes consent and purpose limitation law.
  #pause
  #v(8pt)
  #boxed(accent: true)[*Before you go:* name one ethical principle, and one Kettle & Kulhad practice it would rule out.]
]

#reading-slide(
  ([Grossmann & Rinderle-Ma (2015)], [§1.1–1.2.1, pp. 1–5; §1.2.4, pp. 11–13], [Where BI is heading; four scenarios; KPIs]),
  ([Vercellis (2009)], [§1.5, pp. 17–18], [Ethics and business intelligence]),
  ([Digital Personal Data Protection Act, 2023], [MeitY website], [The Act's text: consent, purpose, rights]),
  ([Sharda, Delen & Turban (2014)], [ch. 14], [Optional: emerging trends in analytics]),
)
