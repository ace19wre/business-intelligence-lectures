// L1 · What BI is: from data to knowledge.
// Syllabus 1.1 (BI concepts; data, information and knowledge; data for BI).
// Sources: Vercellis (2009) §1.1–1.2; Grossmann & Rinderle-Ma (2015) §1.1.
// Timing and talking points: manual, L1.

#import "../deck.typ": *

// Vercellis's Figure 1.1, redrawn for the case: what BI changes about a
// decision. Neutral shapes; red only on the decision BI makes possible.
#let fig-benefits = context {
  let c = fig-colors()
  set text(size: 17pt, fill: c.ink)
  let label(body) = text(size: 12pt, tracking: .1em, weight: "medium", fill: c.soft, upper(body))
  diagram(
    spacing: (28pt, 40pt),
    node-stroke: .8pt + c.line,
    node-inset: 9pt,
    edge-stroke: 1pt + c.soft,
    node((0, 0), label[Gut feel], stroke: none),
    node((1, 0), [Question]),
    edge("-|>"),
    node((2, 0), [Two or three \ options], fill: c.fill),
    edge((2, 0), (4, 0), "-|>"),
    node((4, 0), [A decision]),
    node((0, 1), label[With BI], stroke: none),
    node((1, 1), [Question]),
    edge("-|>"),
    node((2, 1), [Many options \ compared], fill: c.fill),
    edge("-|>"),
    node((3, 1), [More accurate \ conclusions], fill: c.fill),
    edge("-|>"),
    node((4, 1), text(fill: c.accent, weight: "medium")[An effective, \ timely decision], stroke: 1.5pt + c.accent),
  )
}

// The chain from Vercellis §1.2, with a Kettle & Kulhad example under each
// step. Knowledge is the step this lecture is about, so it carries the red.
#let fig-chain = context {
  let c = fig-colors()
  set text(size: 14pt, fill: c.ink)
  let step(name, example, accent: false) = box(width: 136pt, align(left, {
    block(below: 8pt, text(font: heading-font, bottom-edge: "descender", size: 21pt, fill: if accent { c.accent } else { c.ink }, name))
    text(fill: c.soft, example)
  }))
  diagram(
    spacing: 26pt,
    node-stroke: .8pt + c.line,
    node-inset: 12pt,
    edge-stroke: 1pt + c.soft,
    node((0, 0), step([Data], [One bill: Thane, 08:12, vada pav, ₹30, UPI])),
    edge("-|>"),
    node((1, 0), step([Information], [Average bill at Thane fell from ₹155 to ₹146])),
    edge("-|>"),
    node((2, 0), step(accent: true, [Knowledge], [Lunch regulars nearby are trying the new food court]), stroke: 1.5pt + c.accent),
    edge("-|>"),
    node((3, 0), step([Action], [A ₹149 lunch thali for members within 2 km])),
  )
}

= What BI is: from data to knowledge <sec:data-to-knowledge>

// ---- Hook ------------------------------------------------------------------

#case-slide(
  title: [Monday, 9:04 am],
  facts: (
    ([40], [cafés across Mumbai and Pune]),
    ([2.1 lakh], [loyalty-app members]),
    ([60 lakh], [bills last year]),
  ),
)[
  The founder's WhatsApp to the analytics team: *"Thane is down 12% in March. Why? I need it by Friday."*
]

#slide(title: [What would you need to answer her?], repeat: 2, self => {
  let (uncover, ..) = utils.methods(self)
  _tab([Think · pair], time: [1 min])
  v(14pt, weak: true)
  [List what you'd want to look at. Then compare with your neighbour.]
  v(10pt)
  uncover("2-", {
    set text(size: 18pt)
    table(
      columns: (1fr, 1.6fr),
      table.header[Where it lives][What it tells you],
      [The till, UPI records], [Bills by day, hour and item],
      [The loyalty app], [Which members stopped coming, and where they live],
      [Rosters, stock records], [Was the café short-staffed, or out of stock?],
      [Outside the company], [A new food court? Heavy rain? Exam season?],
      [Reviews, WhatsApp], [What customers say, in their own words],
    )
    v(4pt)
    note[Five places, five formats, none built to answer this question. That gap is what BI fills.]
  })
})

#objectives-slide(
  outcome: [CO1],
  [Define business intelligence and say what it is for],
  [Tell data, information and knowledge apart in a real example],
  [Name the internal, external, structured and unstructured data a BI system draws on],
)

#warm-up-slide(
  title: [What you already know from DBMS],
  time: [3 min],
  ([In DBMS terms, what does a *transaction* record?], [an event that changes data: a sale, a payment, a delivery]),
  ([Name one *entity* a café chain's database would hold.], [customer, café, menu item, supplier]),
  ([Is a customer review *structured* or *unstructured* data?], [unstructured: free text with no fixed fields]),
)

// ---- Segment 1: why BI, and what it is -------------------------------------

#slide(title: [Decisions, all day, at every level])[
  #table(
    columns: (auto, auto, 1fr),
    table.header[Who][Horizon][Decision],
    [Counter staff], [minutes], [How many vada pav to keep hot before the 6 pm rush?],
    [Café manager], [a week], [Who works next week, and when?],
    [Area manager], [a month], [Which cafés get the new cold-coffee machine?],
    [Founder], [years], [Where should the 41st café open?],
  )
  #v(6pt)
  People who decide using information are *knowledge workers*. How well they decide drives how well the company does.
]

#slide(title: [Gut feel has limits])[
  #grid(
    columns: (1fr, 1fr),
    column-gutter: 26pt,
    [
      *Intuition* = experience + knowledge of the business + whatever information is to hand.

      It works when conditions are stable.
    ],
    [
      #pause
      Conditions rarely are: a new food court opens, delivery apps start a price war, the monsoon comes early.

      Decisions get *too complex and too fast* for intuition alone. They need analytical methods and mathematical models.
    ],
  )
]

#case-slide(
  title: [A decision too big for gut feel],
  facts: (([2,000], [win-back offers the budget allows]), ([2.1 lakh], [members to choose from])),
)[
  Members are drifting away. Marketing can send a ₹100 voucher to 2,000 of them. *Which 2,000?*
]

#slide(title: [How BI answers "which 2,000?"])[
  + Estimate, for every member, the *probability of leaving* from their visit history.
  #pause
  + Keep the members worth the most to the business.
  #pause
  + Send the vouchers to the 2,000 of those most likely to leave.
  #pause
  #v(6pt)
  #note[Without data and models (classification, Module 5), this is a guess. Vercellis opens his book with the same problem at a mobile phone company.]
]

#slide(title: [Business intelligence, defined])[
  BI is a set of *mathematical models and analysis methods* that use *the data available* to produce *information and knowledge* for *complex decisions*.
  #v(2pt)
  #note[After Vercellis (2009), ch. 1.]
  #v(10pt)
  #context {
    let c = fig-colors()
    let part(label, body) = block(width: 100%, inset: 10pt, stroke: .8pt + c.line)[
      #text(size: 12pt, tracking: .1em, weight: "medium", fill: c.accent, upper(label)) \
      #text(size: 17pt, body)
    ]
    grid(
      columns: (1fr,) * 4,
      column-gutter: 12pt,
      part[How][models and methods, from totals to optimisation],
      part[From][data the organisation already has, or can get],
      part[Produces][information and knowledge],
      part[For][decisions too complex for gut feel],
    )
  }
]

#slide(title: [Where the term came from])[
  #context {
    let c = fig-colors()
    let when(year, body) = [
      #block(below: 8pt, text(font: heading-font, size: 30pt, fill: c.accent, bottom-edge: "descender", year))
      #text(size: 16pt, body)
    ]
    grid(
      columns: (1fr,) * 4,
      column-gutter: 18pt,
      when[1958][Hans Peter Luhn (IBM): a system that sends the right information to the people who must act on it],
      when[1989][Howard Dresner: BI as an umbrella term for fact-based decision support],
      when[1990s][Data warehouses, OLAP and reporting; then data mining and "business analytics"],
      when[Today][Cloud, mobile, real-time and AI-assisted BI (more in L3)],
    )
  }
  #v(14pt)
  #note[Grossmann & Rinderle-Ma (2015), §1.1. The words changed; the aim, better decisions from facts, did not.]
]

#slide(title: [Four features of any BI system])[
  #table(
    columns: (auto, 1.2fr, 1fr),
    table.header[Feature][What it means][At Kettle & Kulhad],
    [Task], [Decision support for business goals], [Win back the Thane lunch crowd],
    [Foundation], [Mostly data, plus knowledge and theory], [Bills, app visits, a manager's know-how],
    [Realisation], [Built as an IT system], [Till, app and warehouse, joined up],
    [Delivery], [Right information, right time, right people, right form], [A Monday alert on the area manager's phone],
  )
  #note[Grossmann & Rinderle-Ma (2015), §1.1.]
]

#slide(title: [The aim: effective and timely decisions])[
  #context {
    let c = fig-colors()
    let side(label, body, example) = block(width: 100%, inset: 12pt, stroke: .8pt + c.line)[
      #block(below: 12pt, text(font: heading-font, bottom-edge: "descender", size: 24pt, fill: c.accent, label))
      #block(below: 12pt, text(size: 17pt, body))
      #text(size: 15pt, fill: c.soft, example)
    ]
    grid(
      columns: (1fr, 1fr),
      column-gutter: 18pt,
      side(
        [Effective],
        [Rigorous methods give more dependable information, and force you to state how options are compared and how the problem works.],
        [Pick the 2,000 members by measured risk, not by hunch.],
      ),
      side(
        [Timely],
        [Competitors and markets move fast. Reacting quickly can decide whether a business survives.],
        [See the Thane dip in the first week of March, not in April's accounts.],
      ),
    )
  }
  #note[Vercellis (2009), §1.1: providing tools for effective and timely decisions is the main purpose of a BI system.]
]

#slide(title: [What BI changes about a decision])[
  #v(10pt)
  #align(center, fig-benefits)
  #v(14pt)
  #note[After Vercellis (2009), Figure 1.1. The decision maker still decides; BI widens and sharpens what they decide from.]
]

#check-slide(
  title: [Why not just trust the manager?],
  [The Thane manager has 15 years' experience and is usually right. Why use BI at all?],
  options: (
    [Experience stops counting once you have data],
    [BI makes the decision, so the manager isn't needed],
    [Conditions change fast; BI lets more options be checked, more accurately, in time],
    [BI is cheaper than paying for experience],
  ),
  answer: 2,
  why: [*C.* BI adds to experience: more options compared, more accurate conclusions, sooner.

    *A, B:* knowledge is information _plus_ the decision maker's experience. *D:* BI costs money; its case is better decisions, not cheaper ones.],
)

// ---- Segment 2: data, information, knowledge -------------------------------

#slide(title: [From data to knowledge])[
  #v(18pt)
  #align(center, fig-chain)
  #v(18pt)
  Raw data can't be used for decisions directly. It has to be *extracted and processed* into information, and information has to be *used* by someone before it becomes knowledge.
]

#slide(title: [Data])[
  A structured record of *primary entities*, and of *transactions* between two or more of them.
  #v(8pt)
  #table(
    columns: (1fr, 1.4fr),
    table.header[Primary entities][Transactions],
    [Customer, café, menu item, supplier], [A bill: a customer buys items at a café],
    [Loyalty member, staff member], [A UPI payment; a delivery from a supplier],
  )
  #v(8pt)
  ```
  T-0412 | Thane | 2026-03-09 08:12 | vada pav | ₹30 | UPI | M-58213
  ```
  #note[Vercellis (2009), §1.2. One row means little on its own: that is what makes it data.]
]

#slide(title: [Information])[
  The result of *extracting and processing* data, which means something to the person who receives it.
  #v(8pt)
  - Share of Thane bills above ₹300, week by week
  - Members whose monthly spend fell by more than half in the last three months
  - Lunch sales at Thane: down 31% since 4 March
  #pause
  #v(8pt)
  *Meaningful to whom?* The lunch figure is information to the area manager, and noise to the milk supplier.
]

#slide(title: [Knowledge])[
  Information *put to work*: used, with experience, to make a decision and act on it.
  #v(8pt)
  #boxed(accent: true)[
    Members who live near the new mall food court have cut their lunch visits. #sym.arrow.r Offer them a ₹149 lunch thali.
  ]
  #pause
  #v(10pt)
  Knowledge can come out of data two ways:
  - *Passively:* analysts ask the questions, through queries and reports
  - *Actively:* models find it, through learning (Module 5) and optimisation (L12, Module 6)
]

#worked-slide(
  title: [The Thane question, from data to action],
  intro: [Back to Monday's WhatsApp.],
  aside: context {
    let c = fig-colors()
    set text(size: 15pt)
    block(width: 100%, inset: 12pt, stroke: .8pt + c.line)[
      #text(size: 12pt, tracking: .1em, weight: "medium", fill: c.soft)[WHICH STEP IS WHICH] \
      Step 1: data \
      Steps 2–3: information \
      Step 4: #text(fill: c.accent)[knowledge] \
      Step 5: action
    ]
  },
  [*Data:* about 12,100 March bills from Thane (391 a day), and February's (420 a day) to compare with.],
  [Average bill ₹155 #sym.arrow.r ₹146. Breakfast is flat; *lunch sales are down 31%*.],
  [The drop starts on 4 March, the week the mall food court opened. Members within 1 km fell most.],
  [*Knowledge:* nearby lunch regulars are trying the food court, for variety and price.],
  [*Action:* a ₹149 lunch thali for members within 2 km; track lunch bills for four weeks.],
)

#check-slide(
  title: [Data, information or knowledge?],
  [_"Average bill at the Thane café fell from ₹155 to ₹146."_],
  options: ([Data], [Information], [Knowledge], [None of these]),
  answer: 1,
  why: [*B. Information:* bills (data) were summarised into a figure that means something.

    *Not knowledge:* that needs the _why_ and what to do. "Lunch regulars are trying the food court, so a thali will win them back" is knowledge.],
)

#activity-slide(title: [Sort the statements], mode: [Pairs], time: [6 min])[
  Eight Kettle & Kulhad statements are on the next slide. Mark each one *D* (data), *I* (information) or *K* (knowledge) in your notebook.
][
  A letter for each of the eight, and the one you argued about.
]

#materials-slide(title: [Sort the statements])[
  #whatsapp-text(read("../whatsapp/l1-sort-the-statements.txt"))
]

// ---- Segment 3: data for BI -------------------------------------------------

#slide(title: [Where BI's data comes from])[
  #table(
    columns: (auto, 1fr, 1fr),
    table.header[][Structured][Unstructured],
    [*Internal*], [Bills, UPI payments, app visits, stock, rosters], [App reviews, WhatsApp complaints, emails],
    [*External*], [Monsoon forecasts, festival dates, rivals' menu prices], [News of a new mall, social media posts],
  )
  #v(6pt)
  Different in origin, content and format. Even when it's stored neatly, it can't feed a decision until it is *extracted, cleaned and combined*: that's L2.
  #note[Vercellis (2009), ch. 1 and §1.2.]
]

#slide(title: [BI and knowledge management])[
  #context {
    let c = fig-colors()
    let side(label, body) = block(width: 100%, inset: 12pt, stroke: .8pt + c.line)[
      #block(below: 12pt, text(font: heading-font, bottom-edge: "descender", size: 22pt, label))
      #text(size: 17pt, body)
    ]
    grid(
      columns: (1fr, 1fr),
      column-gutter: 18pt,
      side([Knowledge management], [Mostly *unstructured*, often unwritten: documents, conversations, experience. The Thane manager's feel for the monsoon rush.]),
      side([Business intelligence], [Mostly *structured* and numeric, kept in databases. Lunch bills by week and café.]),
    )
  }
  #v(10pt)
  Same goal: helping knowledge workers decide. The line is blurring: text mining lets BI read reviews and complaints too.
  #note[Vercellis (2009), §1.2.]
]

#myth-slide(
  [BI is just dashboards and charts.],
  [Dashboards are how BI _delivers_. BI itself is the models and methods that turn data into knowledge for a decision. Sometimes a total and a bar chart is enough; sometimes it takes prediction or optimisation.],
)

// ---- Close -------------------------------------------------------------------

#slide(title: [L1 in three lines])[
  + BI uses models and methods to turn available data into information and knowledge, for decisions too complex for gut feel.
  + *Data* records entities and transactions; *information* is processed data that means something to someone; *knowledge* is information put to work in a decision.
  + BI draws on internal and external data, mostly structured; its aim is decisions that are *effective and timely*.
  #pause
  #v(8pt)
  #boxed(accent: true)[*Before you go:* in one sentence, what turns information into knowledge?]
]

#reading-slide(
  ([Vercellis (2009)], [§1.1–1.2, pp. 3–7], [What BI is for; data, information and knowledge]),
  ([Grossmann & Rinderle-Ma (2015)], [§1.1, pp. 1–3], [How the definition of BI changed; its four features]),
  ([Sharda, Delen & Turban (2014)], [ch. 1], [Optional: the syllabus textbook's overview of BI and decision support]),
)
