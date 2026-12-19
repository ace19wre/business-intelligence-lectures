#import "style.typ": *

= L3 · The business user, the future of BI, and ethics

#at-a-glance(
  ([Syllabus], [1.1: business user experience; future of BI; ethics in BI]),
  ([Outcome], [CO1]),
  ([Sources], [Grossmann & Rinderle-Ma (2015) §1.1 (features and "actual challenges" of BI, pp. 2–3) and §1.2.1, 1.2.4 (scenarios, KPIs, pp. 4–5, 11–13). Vercellis (2009) §1.5 "Ethics and business intelligence" (pp. 17–18). India's Digital Personal Data Protection Act, 2023]),
  ([Students will], [explain how business users meet BI and what makes them use and trust it; name the trends shaping BI's future and the problems they don't solve; judge a BI proposal against ethical principles and the DPDP Act]),
  ([Before class], [The activity's material is on the slide after its red slide. Optionally, keep the "Geofence proposal" message ready to send to a class WhatsApp group (WhatsApp messages, end of this manual). Check the DPDP Act's current status (see the box under "Talking points", 32–38). Nothing to print]),
  ([Not from the books], [The Kettle & Kulhad dashboard story; "Since the textbooks"; the Target case (reported by _The New York Times_, 2012); the DPDP Act; the anonymisation myth. The syllabus names Sharda, Delen & Turban for this lecture; it isn't among the books used here, and Grossmann covers the same ground]),
)

== The plan

#table(
  columns: (17mm, 1fr, 30mm),
  table.header[Minutes][Slides][Device],
  [0–4], [What do you remember from L1 and L2?], [Warm-up],
  [4–6], [Three weeks later · By the end of this lecture], [Case hook, objectives],
  [6–14], [Different users, different BI · Four ways BI meets the business · KPIs and influential factors], [Teaching],
  [14–19], [Why nobody opened the dashboard], [Think-pair, reveal],
  [19–22], [The numbers don't match], [Concept check],
  [22–28], [Where BI is heading · Since the textbooks], [Teaching],
  [28–32], [A famous case], [Case discussion],
  [32–38], [Ethics in BI · India's DPDP Act, 2023], [Teaching],
  [38–41], [Can marketing do this?], [Concept check],
  [41–53], [The geofence proposal, then its material slide], [Activity (role-play)],
  [53–55], [Myth or reality?], [Myth],
  [55–60], [L3 in three lines · Read before the next lecture], [Recap, doubts, closing question, reading],
)

== Board work

Draw a line down the middle of the board. On the left, under *Users*, write the
three levels as the first slide goes by: strategic, tactical, operational. On the right,
under *Ethics*, collect the principles as they come up: privacy, purpose, stakeholders,
consent. The right-hand side is what students use in the activity.

== Talking points

=== 0–6 · Warm-up and hook
Four questions across L1 and L2, books closed. Then the hook: the Monday dashboard
from L2 went live, and by week three only two of forty-four managers open it. Don't
explain why yet; it comes back at minute 14.

=== 6–14 · Users, scenarios and KPIs
"Different users, different BI": the same warehouse serves the founder, the area
managers and the café managers, each at a different level and in a different form.
Point back to Grossmann's fourth feature from L1: delivery.

"Four ways BI meets the business" (Grossmann §1.2.1): from standard reports
separated from strategy, up to BI as a strategic resource that shapes the strategy
itself. Make the slide's point: higher isn't automatically better. A small business
with little data does well with scenario 1 or 2.

"KPIs and influential factors" (Grossmann §1.2.4): a KPI is a measurable quantity
that links activity to an objective; influential factors explain why it moves. Ask for
one more Kettle & Kulhad KPI and one factor that could move it.

=== 14–22 · Why nobody opened it, and the concept check
Two minutes in pairs, then take answers before clicking. Students usually find the
first two problems (too much on screen, arrives too late); few spot the mismatch with
the till report, which is the most damaging. Each fix maps to delivery: right
information, right time, right people, right form, plus numbers people can trust.

Concept check: answer *A*. Some students argue *D*. Accept that differences can have
good reasons, such as refunds processed late or a different cut-off time, but the
user must be told, or the numbers must agree. That links back to ETL in L2.

=== 22–28 · The future of BI
"Where BI is heading" is Grossmann's list of current challenges (§1.1), across the
four features: a process view and process mining; web and text data, opinion mining
and social networks; cloud and software as a service; mobile, real-time delivery.
Note the caveat on the slide: real-time data is harder to check for quality.

"Since the textbooks" brings it up to date: plain-language questions, AI assistants,
BI inside everyday apps. Spend the time on the right-hand column. The class will use
AI tools; the useful lesson is that a fluent answer from bad data is still wrong.

=== 28–32 · The Target case
Read the slide, then click for the question and give a minute in pairs. Look for two
kinds of answer: the customers never expected their purchases to reveal something so
personal (a privacy and expectations problem), and hiding the targeting among random
offers was a way to avoid _seeming_ intrusive rather than to stop being intrusive.

#aside(title: [About the case])[
  The story was reported by Charles Duhigg in _The New York Times_ in 2012. One widely
  retold detail, a father learning of his daughter's pregnancy from Target's coupons,
  has been questioned since. Present the scoring and Target's response as reported,
  and avoid presenting the anecdote as established fact.
]

=== 32–38 · Ethics in BI and the DPDP Act
Vercellis §1.5: privacy, the trap of "data enrichment", stakeholders beyond
shareholders, and the point that analysts can't stay neutral. Mention his two
examples (cost allocation to avoid tax; a car's fuel tank placed to save money at the
passengers' risk) and ask which one is a BI decision: both are, because both are
optimisation models.

Then India's Digital Personal Data Protection Act, 2023, rule by rule. Stress consent
and purpose: they are what the next check and the activity turn on.

#aside(title: [Check before you teach])[
  The DPDP Act received assent in August 2023. Its Rules were notified in November 2025
  and take effect in phases over about 18 months, with most duties due by May 2027. The
  slide's penalty is the Act's maximum, for failing to take reasonable security
  safeguards. Check for later amendments or notifications before the lecture.
]

=== 38–41 · Concept check: "Can marketing do this?"
Answer *C*. *B* is the important wrong answer: a phone number identifies a person on
its own, so removing the name doesn't make the data anonymous. Use it to set up the
myth at the end.

=== 41–53 · Activity: the geofence proposal
Groups of three, one role each: ten minutes of work, then a two-minute debrief. Leave
the material slide up while groups work (and send the message if you use a class
WhatsApp group). The data protection officer should quote the
board's ethics column and the DPDP slide.

Debrief: take a show of hands for yes, no, and yes with conditions, then hear the
conditions from two groups. Answers are below.

=== 53–60 · Myth, recap and closing question
The myth follows from the bank check: removing names isn't enough, and even truly
anonymous data can be used unfairly. Then the three lines, doubts, and the closing
question.

== Answers

=== Activity: the geofence proposal
There's no single right answer, but strong groups land on *yes with conditions* or a
reasoned *no*. Conditions that hold up under the DPDP Act and Vercellis's principles
(the activity allows up to three, so any three of these will do):

- *Separate, explicit opt-in* for background location, not bundled with points. Consent
  has to be specific and given by a clear action.
- *A plain notice* of exactly what is tracked and why, and *withdrawal as easy as the
  opt-in*: one switch in the app.
- *Data minimisation and storage limits:* keep only "near a rival café: yes or no" for
  the moment of the offer; don't store location history.
- *Use it for this purpose only*, never for profiling or sale.

A group that says *no* should give an ethical reason beyond the law: following people
around the city to intercept them near a competitor feels like surveillance, and the
Target case shows customers react badly when they notice.

Weak answers to correct:
- "Members accepted the app's terms, so it's fine." Bundled, unread terms don't make
  consent specific or informed.
- "It's anonymous, the app only sees a device." The device belongs to a known member.

=== Concept checks
- *The numbers don't match:* A. Reasoning in "Talking points", 14–22.
- *Can marketing do this?* C. Reasoning in "Talking points", 38–41.

=== Closing question
"Name one ethical principle, and one Kettle & Kulhad practice it would rule out."
Answered as a 2-mark question; any well-matched pair earns both marks, for example:

#aside(title: [Model answers])[
  Purpose limitation rules out selling loyalty members' phone numbers to a bank.
  Respect for privacy rules out tracking members' locations in the background
  without a separate opt-in.
]

- 1 mark: a principle named correctly (privacy, consent, purpose limitation,
  minimisation, stakeholders).
- 1 mark: a practice that the principle actually rules out.

== Misconceptions to watch for

#table(
  columns: (1fr, 1fr),
  table.header[What students say][How to answer],
  ["If it's legal, it's ethical."], [Vercellis: even without a law, analysts must respect individuals' rights. The law sets a floor.],
  ["They clicked 'I agree', so they consented."], [Under the DPDP Act, consent has to be free, specific, informed, unconditional and unambiguous; one bundled tick-box covering everything doesn't qualify.],
  ["Removing the name makes data anonymous."], [Phone numbers, device IDs and location trails identify people on their own.],
  ["More dashboards means more BI use."], [Users open what fits their decision, time and device, and what they trust.],
  ["AI will make BI analysts unnecessary."], [Someone still defines KPIs, checks the data and owns the decision and its ethics.],
)

== If time runs short or long

*Short:* cut "Since the textbooks" (3 minutes) and shorten the Target discussion to a
show of hands. Keep the DPDP slide and the activity: they are the core of the ethics
part.

*Long:* in the activity debrief, have the marketing leads argue the strongest case for
_no conditions at all_, and let the data protection officers answer.

== Reading for students

The same list is on the lecture's last slide.

- *Grossmann & Rinderle-Ma (2015)*, §1.1–1.2.1, pp. 1–5; §1.2.4, pp. 11–13: Where BI is heading; four scenarios; KPIs
- *Vercellis (2009)*, §1.5, pp. 17–18: Ethics and business intelligence
- *Digital Personal Data Protection Act, 2023*, MeitY website: The Act's text: consent, purpose, rights
- *Sharda, Delen & Turban (2014)*, ch. 14: Optional: emerging trends in analytics
