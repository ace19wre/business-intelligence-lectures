#import "style.typ": *

= L9 · Logical structures: ontologies and frames

#at-a-glance(
  ([Syllabus], [2.1: modelling using logical structures: ontology and frame]),
  ([Outcome], [CO2]),
  ([Sources], [Grossmann & Rinderle-Ma (2015) §2.2 "Logical and algebraic structures": §2.2.1 "Logical structures", §2.2.2 "Modeling using logical structures" and §2.2.3 summary (pp. 46–51)]),
  ([Students will], [write simple facts and rules in propositional and predicate logic; build a small ontology and say why BI uses ontologies; describe a frame and the closed-world assumption]),
  ([Before class], [The activity's material is on the slide after its red slide. Optionally, keep the "Write a frame" message ready to send to a class WhatsApp group (WhatsApp messages, end of this manual). Nothing to print]),
  ([Not from the books], [The three "active member" figures and the Kettle & Kulhad ontology. Frames' *defaults* and *inheritance* come from Minsky (1974); Grossmann describes frames only as slots that hold values, rules or procedures, under the closed-world assumption. Gruber's definition is quoted by Grossmann]),
)

== The plan

#table(
  columns: (17mm, 1fr, 30mm),
  table.header[Minutes][Slides][Device],
  [0–4], [What do you remember from L6 to L8?], [Warm-up],
  [4–8], [How many active members? · By the end of this lecture], [Case hook, objectives],
  [8–20], [Propositional logic · Predicate logic · When is a logical model true?], [Teaching],
  [20–23], [Which formula says it?], [Concept check],
  [23–36], [Ontology · An ontology for Kettle & Kulhad · The ontology, drawn · Ontologies in practice], [Teaching, worked example, diagram],
  [36–40], [Frames], [Teaching],
  [40–45], [Default or value? · Closed world or open world?], [Concept check, reveal],
  [45–55], [Write a frame, then its material slide], [Activity (pairs)],
  [55–56], [Myth or reality?], [Myth],
  [56–60], [L9 in three lines · Read before the next lecture], [Recap, doubts, closing question, reading],
)

== Board work

At minute 4, write the three "active member" figures on the board with their
definitions: *1.4 lakh (app, 90 days) · 1.1 lakh (visit, 60 days) · 96,000 (paid, 30
days)*. During the worked example, write the agreed rule underneath: *active member =
a Member who placed an Order in the last 60 days*.

At minute 36, draw an empty frame (a box titled Loyalty Member with slot lines) for
the activity debrief.

== Talking points

=== 0–8 · Warm-up and hook
The hook is the lecture in one line: three departments each count "active members"
correctly by their own definition, so the founder gets three numbers. What's missing
is a shared, written definition of the concept, which is what logical structures and
ontologies provide.

=== 8–23 · Logic
Grossmann §2.2.1. *Propositional logic:* statements that are true or false, joined by
and, or, not, if-then and if-and-only-if. The pakora rule is easy to read; ask what
$p and not q$ means for the rule.

*Predicate logic* adds constants, variables, functions, predicates and the
quantifiers $forall$ and $exists$. Read the example formula aloud: "there is a member
such that, for every café, the member visits it".

"When is a logical model true?": an interpretation that makes every statement true is
a *model*, and the generic question it answers is whether a statement holds for the
data, which is what a database query does. Students know SQL; make that link.

Concept check: answer *B*. The common slip is *A*, mixing up "some" and "every".

=== 23–36 · Ontologies
Gruber's definition, quoted in Grossmann §2.2.2: "a specification of a
conceptualization". In practice: a shared vocabulary of classes and relations, with
instances and rules, that fixes meaning independent of storage. Grossmann's three
reasons: communication, inference, organisation and reuse.

Worked example: before each click, ask what comes next (classes, then hierarchy, then
relations, then instances, then a rule). Step 5 answers the hook. "The ontology,
drawn" shows the hierarchy and the relations side by side.

"Ontologies in practice": OWL, Protégé, and the open-world assumption. Grossmann also
lists six dimensions for judging an ontology; mention them only if asked
(expressiveness, size of the community, how fast the domain changes, number of
concepts, how subjective the concepts are, and how many attributes each needs).

=== 36–45 · Frames, defaults and the closed world
A frame describes an object by slots; a slot holds a value, a default, or a procedure
that works the value out. Point out the "Offers consent: default no" slot: it is L3's
DPDP consent rule written into a model.

Concept check: answer *B*: a given value overrides a default.

"Closed world or open world?": take a show of hands for each before clicking. Frames
reason in a closed world (what can't be proved is false); OWL in an open world (what
isn't stated is unknown). Grossmann's example is "all birds can fly", true in a
closed world that holds no penguins.

=== 45–56 · Activity and myth
Pairs, eight minutes, then two minutes of debrief. Leave the material slide up while
pairs work (and send the message if you use a class WhatsApp group). Fill in the board
frame from one pair's answer. Then the myth: an ontology isn't a schema.

=== 56–60 · Recap, doubts, closing question and reading
Read the three lines, take doubts, click for the closing question, then the reading
slide. Gruber's and Minsky's papers are optional and freely available online.

== Answers

=== Activity: Write a frame

#table(
  columns: (34mm, 1fr),
  table.header[Slot][Value, default or procedure],
  [Is a], [Person: inherits Name, Phone, Home café],
  [Member ID], [Value, e.g. M-58213],
  [Points], [_Procedure:_ amount spent ÷ 10],
  [Tier], [_Default:_ Silver; _procedure:_ Gold once points reach 2,000],
  [Offers consent], [_Default:_ no, until the member says yes],
)

*For M-58213* (₹24,000 spent, no tier or consent recorded):

- *Points:* 2,400, from the procedure.
- *Tier:* Gold. The procedure computes it from the points, and a computed value
  overrides the Silver default. Pairs who answer "Silver, by default" have missed that
  the rule applies.
- *Offers consent:* no. Nothing is recorded, so the default applies, and in a closed
  world what isn't recorded is treated as false. No offers are sent, which is also what
  the DPDP Act requires (L3).

=== Concept checks
- *Which formula says it?* B, $forall c space "Sells"(c, "masala chai")$.
- *Default or value?* B: the given value, Gold, overrides the default.

=== Closing question
"In one line, how would an ontology have settled the three 'active member' numbers?"
Answered as a 2-mark question:

#aside(title: [Model answer])[
  It would define "active member" once (for example, a Member who placed an Order in
  the last 60 days) and every department would count with that definition, giving one
  number.
]

- 1 mark: one shared definition of the concept.
- 1 mark: used by every department or system.

== Misconceptions to watch for

#table(
  columns: (1fr, 1fr),
  table.header[What students say][How to answer],
  ["An ontology is a database schema."], [A schema is how one system stores data; an ontology is what the terms mean, for every system (the myth).],
  ["$exists$ and $forall$ are interchangeable."], ["Some café" and "every café" are different claims (the first check).],
  ["A default always applies."], [Only when the slot has no value or computed result.],
  ["No record means no."], [Only under the closed-world assumption. In an open world, it means unknown.],
  ["Logic is only for maths."], [Every database query asks whether a logical statement holds for the data.],
)

== If time runs short or long

*Short:* cut "When is a logical model true?" (3 minutes), mentioning the SQL link while
showing predicate logic, and shorten "Ontologies in practice" to the open-world box.
Keep the worked example and the activity.

*Long:* ask pairs to write the rule for "active member" in predicate logic, using a
predicate such as $"PlacedOrder"(m, d)$ and the condition that the date $d$ falls in the
last 60 days.

== Reading for students

The same list is on the lecture's last slide.

- *Grossmann & Rinderle-Ma (2015)*, §2.2–2.2.3, pp. 46–51: logical structures;
  ontologies; frames
- *Gruber (1993)*, "A translation approach to portable ontology specifications":
  optional, the paper behind the definition of ontology
- *Minsky (1974)*, "A framework for representing knowledge", MIT AI Memo 306:
  optional, where frames, slots and defaults come from
