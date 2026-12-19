#import "style.typ": *

= Module 1 at a glance

*Introduction to Decision Support Systems and Business Intelligence.* Six hours, all
mapped to *CO1*: execute the fundamentals of decision support systems and business
intelligence.

#table(
  columns: (12mm, 1fr, 30mm, 34mm),
  table.header[][Lecture][Syllabus][Vercellis],
  [L1], [What BI is: from data to knowledge], [1.1], [§1.1–1.2],
  [L2], [BI architecture and the role of mathematical models], [1.1], [§1.3–1.4],
  [L3], [The business user, the future of BI, and ethics], [1.1], [§1.5; Grossmann §1.1–1.2],
  [L4], [Systems and how decisions get made], [1.2], [§2.1–2.2],
  [L5], [From information systems to decision support systems], [1.2], [§2.3–2.4],
  [L6], [Building a DSS, how decision makers decide, recap], [1.2], [§2.5, 2.2],
)

= L1 · What BI is: from data to knowledge

#at-a-glance(
  ([Syllabus], [1.1: BI concepts; data, information and knowledge; data for BI]),
  ([Outcome], [CO1]),
  ([Sources], [Vercellis (2009) §1 intro, §1.1 "Effective and timely decisions" and §1.2 "Data, information and knowledge" (pp. 3–7). Grossmann & Rinderle-Ma (2015) §1.1 "Definition of Business Intelligence" (pp. 1–3)]),
  ([Students will], [define BI and say what it's for; tell data, information and knowledge apart in a real example; name the internal, external, structured and unstructured data a BI system draws on]),
  ([Before class], [The activity's material is on the slide after its red slide. Optionally, keep the "Sort the statements" message ready to send to a class WhatsApp group (WhatsApp messages, end of this manual). Nothing to print]),
  ([Not from the books], [The Kettle & Kulhad case and its numbers; the DBMS warm-up; "BI is just dashboards" as a myth. Luhn's affiliation (IBM) and Dresner's 1989 coinage are standard history; Grossmann gives the dates]),
)

== The plan

#table(
  columns: (17mm, 1fr, 30mm),
  table.header[Minutes][Slides][Device],
  [0–4], [Monday, 9:04 am · What would you need to answer her?], [Case hook, think-pair],
  [4–6], [By the end of this lecture], [Objectives],
  [6–9], [What you already know from DBMS], [Warm-up (prior knowledge)],
  [9–13], [Decisions, all day, at every level · Gut feel has limits], [Teaching],
  [13–17], [A decision too big for gut feel · How BI answers "which 2,000?"], [Case, step-by-step reveal],
  [17–23], [Business intelligence, defined · Where the term came from · Four features of any BI system], [Teaching],
  [23–27], [The aim: effective and timely decisions · What BI changes about a decision], [Teaching, diagram],
  [27–31], [Why not just trust the manager?], [Concept check],
  [31–39], [From data to knowledge · Data · Information · Knowledge], [Teaching, diagram],
  [39–43], [The Thane question, from data to action], [Worked example],
  [43–45], [Data, information or knowledge?], [Concept check],
  [45–52], [Sort the statements, then its material slide], [Activity (pairs)],
  [52–56], [Where BI's data comes from · BI and knowledge management · Myth or reality?], [Teaching, myth],
  [56–60], [L1 in three lines · Read before the next lecture], [Recap, doubts, closing question, reading],
)

== Board work

Before class, write the founder's question at the top left of the board and leave it
there all lecture:

#say["Thane is down 12% in March. Why? I need it by Friday."]

At minute 31, draw the chain *Data → Information → Knowledge → Action* across the
board, and fill in the Thane example under each step as you go. During the worked
example, point to the step each line belongs to.

== Talking points

=== 0–4 · The hook
Read the WhatsApp message aloud, as the founder. Then show "What would you need to
answer her?" and give one minute to list, alone and then with a neighbour.

Take four or five answers before clicking. Most groups name bills and maybe staffing;
few name things outside the company (a new food court, the weather) or customers'
own words (reviews). Click, and make the point of the last line:

#say[Five places, five formats, and none of them was built to answer this question. Closing that gap is what this course is about.]

=== 4–9 · Objectives and warm-up
Read the three objectives. The warm-up checks DBMS ideas they will need today:
transactions, entities, and structured versus unstructured data. If they struggle with
"transaction", tie it back: a bill *is* a transaction between a customer, a café and
some menu items. This is exactly how Vercellis defines data a few slides later.

=== 9–17 · Why decisions need BI
"Decisions, all day, at every level": decisions happen all the time, at every level,
and the people making them are what Vercellis calls *knowledge workers*. Ask which row
of the table they'd most trust to gut feel (the counter staff, usually) and which
least (the founder).

"Gut feel has limits": intuition is experience plus domain knowledge plus whatever
information is to hand. It works in stable conditions. Click: conditions aren't
stable, and decisions become too complex and too fast for intuition alone (Vercellis
§1.1).

"A decision too big for gut feel" adapts Vercellis's Example 1.1 (churn at a mobile
phone company). Ask the room how they would choose the 2,000. Typical answers: the
biggest spenders, or those who haven't visited lately. Both are reasonable hunches.
Then step through "How BI answers": estimate each member's probability of leaving,
restrict to valuable members, take the 2,000 most at risk. Tell them that estimating
that probability is classification, which they'll meet in Module 5.

=== 17–23 · What BI is
Read Vercellis's definition, then go through the four boxes. Stress that "models and
methods" runs from a simple total to an optimisation model: BI is not only advanced
analytics (§1.3, which L2 takes up).

"Where the term came from" (Grossmann §1.1): Luhn used the term in 1958 for a system
that routes information to the people who act on it; Dresner revived it in 1989 as an
umbrella term for fact-based decision support. The labels changed (decision support
systems, data warehouses, business analytics), but the aim stayed the same.

"Four features" (Grossmann §1.1): task, foundation, realisation, delivery. Ask a
student to read the Kettle & Kulhad column. Delivery is the one students forget: the
right information at the right time, to the right person, in the right form.

=== 23–27 · Effective and timely
Vercellis's two words. *Effective*: rigorous methods give more dependable information,
and they force you to make your criteria and assumptions explicit. *Timely*: markets
move fast, and reaction speed can decide survival. The diagram redraws his Figure 1.1:
with BI, more options get compared and conclusions are more accurate, so the decision
is both effective and timely.

#say[BI doesn't make the decision. It widens and sharpens what the decision maker chooses from.]

=== 27–31 · Concept check: "Why not just trust the manager?"
Answer *C*. Run it as peer instruction (see "How the lectures work").

- *A* ("experience stops counting") contradicts the definition of knowledge they're
  about to meet: information *plus* the decision maker's experience.
- *B* ("BI makes the decision") is the most common wrong answer. BI supports the
  decision; a person still decides.
- *D* ("cheaper") confuses cost with value. BI systems cost money; their case is
  better decisions.

=== 31–39 · Data, information, knowledge
Draw the chain on the board (see "Board work"), then go through the three slides. Use
Vercellis's wording (§1.2):

- *Data:* a structured codification of primary entities (customers, cafés, items) and
  of transactions between two or more of them (bills). Point at the bill row: alone, it
  means little.
- *Information:* the outcome of extracting and processing data, meaningful to the
  person who receives it in a specific domain. Click to "meaningful to whom?": the
  same figure is information to one person and noise to another.
- *Knowledge:* information put to work in making a decision and acting on it, enriched
  by the decision maker's experience. Vercellis's own example is a retailer whose
  customers near a new competitor's store cut their spending, answered with free home
  delivery; the Thane food-court story mirrors it.
- Click: knowledge can be extracted *passively*, when analysts choose the questions
  (queries, reports), or *actively*, when models find patterns through learning or
  optimisation.

=== 39–43 · Worked example: the Thane question
Before each click, ask: "What would you look at next?" The point is that each step
narrows the question: total sales, then the average bill, then breakfast versus lunch,
then when the drop started and who dropped. Step 4 is where information becomes
knowledge, because it explains the drop in a way someone can act on.

The numbers agree if a student checks them: 420 bills a day at ₹155 in February and
391 a day at ₹146 in March is a 12% fall in sales. Lunch is about 40% of Thane's sales,
so lunch sales down 31% with breakfast flat gives the same 12%. Fewer lunch bills, the
biggest ones of the day, is also why the average bill falls.

If someone asks "how do we know it's the food court?", that's a good question to praise:
the timing and the location are evidence, not proof. Tracking lunch bills for four
weeks after the thali launches (step 5) is how they'd find out.

=== 43–45 · Concept check: "Data, information or knowledge?"
Answer *B, information*. Students who choose C have usually confused "a meaningful
number" with knowledge. Ask them: "What would you *do* about it?" If they can't say
without more analysis, it's not knowledge yet.

=== 45–52 · Activity: Sort the statements
Click on to the material slide and leave it up; if you use a class WhatsApp group,
send the "Sort the statements" message too. Pairs write D, I or K against each number
in a notebook.
Six minutes. For the debrief, read out each number and have the class call its letter;
stop on statements 3 and 7, which pairs disagree on most. Answers are below.

=== 52–56 · Data for BI, and knowledge management
"Where BI's data comes from": internal and external sources, structured and
unstructured. Vercellis stresses that the data is heterogeneous in origin, content and
format, and can't be used for decisions directly. That bridges to L2, where it is
extracted, transformed and loaded into a data warehouse.

"BI and knowledge management" (Vercellis §1.2): both serve knowledge workers. KM deals
mostly with unstructured, often implicit knowledge (documents, conversations,
experience); BI mostly with structured, quantitative data in databases. The line is
blurring as text mining lets BI read text.

Myth: ask for hands up from those who agree, then click.

=== 56–60 · Recap, doubts and the closing question
Read the three lines, then take doubts. Click to show the closing question, give the
class thirty seconds to think, and ask two students for their one-sentence answer.
Their answers tell you whether the data-information-knowledge chain landed; if they
mix up information and knowledge, open L2's warm-up with it.

== Answers

=== Activity: Sort the statements

#table(
  columns: (8mm, 1fr, 26mm),
  table.header[][Statement][Answer],
  [1], [`T-0412 · Thane · 08:12 · vada pav · ₹30 · UPI`], [Data],
  [2], [Member M-58213, Andheri, joined 2023], [Data],
  [3], [Cold-coffee sales rise by about 6% for every 1 °C above 30 °C], [Information #super[\*]],
  [4], [Pune cafés sold 18% more chai in July than in June], [Information],
  [5], [Andheri runs out of puffs before 5 pm on three days in five], [Information],
  [6], [Send Andheri 20% more puffs on weekdays and move its van to 3 pm], [Knowledge],
  [7], [Rain doubles pakora orders, so stock extra besan when heavy rain is forecast], [Knowledge #super[\*]],
  [8], [2★ review: "Chai was cold and the queue was long"], [Data],
)

#super[\*] The statements pairs argue about. Statement 3 is a pattern found by
processing data, but nobody has decided anything with it yet, so it's information.
Statement 7 contains a pattern _and_ the action taken because of it, so it's knowledge.
The test for both: is the information being used to decide or act? Statement 8 is
data even though it's text:
one record, unprocessed, and unstructured.

=== Closing question
"In one sentence: what turns information into knowledge?" It's asked aloud, but
answered as a 2-mark exam question would be marked:

#aside(title: [Model answer])[
  Information becomes knowledge when a decision maker uses it, together with their
  experience of the domain, to make a decision and act on it.
]

- 1 mark: it is *used* to make a decision or take action.
- 1 mark: it is combined with the decision maker's *experience or domain context*.
- No marks for "when it is processed" or "when it is analysed": that turns data into
  information.

== Misconceptions to watch for

#table(
  columns: (1fr, 1fr),
  table.header[What students say][How to answer],
  ["Information and knowledge are the same thing."], [Knowledge is information _in use_. Ask: what would you do about it? If the answer needs more analysis, it's still information.],
  ["BI means dashboards," or "BI is Power BI."], [Tools and dashboards are how BI is delivered. BI is the models and methods behind them (the myth slide).],
  ["With BI, the system decides."], [BI supports a decision maker; the Vercellis definition is about _helping_ people decide.],
  ["More data means better decisions."], [Only if it is turned into relevant information and used. The Thane analysis needed the right cut of the data, not all of it.],
  ["Data means numbers."], [A review, a WhatsApp complaint and an email are data too: unstructured data.],
)

== If time runs short or long

*Short:* drop "Where the term came from" and "Four features of any BI system" (about
4 minutes), and shorten the hook's discussion to two answers. Don't drop the worked
example or the activity: they are where students practise the lecture's core idea.

*Long:* after the worked example, ask: "What else could explain the Thane drop?"
(roadworks outside the café, a staff change, a price rise) and "What data would rule
each one out?" That sets up L2's question of where data comes from.

== Reading for students

The same list is on the lecture's last slide.

- *Vercellis (2009)*, §1.1–1.2, pp. 3–7: What BI is for; data, information and knowledge
- *Grossmann & Rinderle-Ma (2015)*, §1.1, pp. 1–3: How the definition of BI changed; its four features
- *Sharda, Delen & Turban (2014)*, ch. 1: Optional: the syllabus textbook's overview of BI and decision support
