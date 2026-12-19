#import "style.typ": *

= L10 · Graph structures: BPMN

#at-a-glance(
  ([Syllabus], [2.1: modelling using graph structures: business process model and notation]),
  ([Outcome], [CO2]),
  ([Sources], [Grossmann & Rinderle-Ma (2015) §2.3 "Graph structures": §2.3.1 "Model structure", §2.3.2 "Modeling with graph structures" and §2.3.3 summary (pp. 51–58)]),
  ([Students will], [describe a graph and the generic questions graphs answer; read and draw a simple BPMN process; tell an exclusive gateway from a parallel one and follow a process instance through a model]),
  ([Before class], [The activity's material is on the slide after its red slide, and the partly drawn process on the one after that. Optionally, keep the "Complete the delivery process" message ready to send to a class WhatsApp group (WhatsApp messages, end of this manual). Nothing to print]),
  ([Not from the books], [The van network, the order-ahead and delivery processes, and "follow the token" as a teaching device for BPMN (Grossmann uses tokens for Petri nets). The BPMN shapes are drawn with fletcher: there is no Typst BPMN package, and the LaTeX one, tikz-bpmn, needs a TeX installation]),
)

== The plan

#table(
  columns: (17mm, 1fr, 30mm),
  table.header[Minutes][Slides][Device],
  [0–4], [What do you remember from L7 to L9?], [Warm-up],
  [4–8], [Ready, but not collected · By the end of this lecture], [Case hook, objectives],
  [8–17], [Graphs · Special graphs, and the questions they answer], [Teaching, diagram],
  [17–29], [Business Process Model and Notation · Drawing the order-ahead process · The order-ahead process], [Teaching, worked example, diagram],
  [29–36], [Follow the token · Which gateway waits?], [Reveal, concept check],
  [36–39], [Petri nets, briefly], [Teaching],
  [39–49], [Complete the delivery process, then its material slide · The delivery process, partly drawn], [Activity (pairs), partly filled example],
  [49–54], [One answer: the delivery process · Myth or reality?], [Debrief, myth],
  [54–60], [L10 in three lines · Read before the next lecture], [Recap, doubts, closing question, reading],
)

== Board work

At minute 17, draw the BPMN legend in a corner of the board: a thin circle (start),
a thick circle (end), a rounded box (task), a diamond with × (exclusive) and a diamond
with + (parallel). Leave it up; students copy from it in the activity.

At minute 29, use a coin or a marker cap as a "token" on the projected order-ahead
diagram, if the screen allows, or on a quick sketch of it.

== Talking points

=== 0–8 · Warm-up and hook
The hook: order-ahead chai is going cold, and nobody can say where in the process the
time goes, because nobody has drawn the process. The lecture ends by finding it.

=== 8–17 · Graphs
Grossmann §2.3.1: nodes and edges, directed or not, with labels such as costs or
times; paths; and two ways to store a graph: a picture for people, an adjacency matrix
for computers. Ask the class for the fastest van route from the kitchen to Andheri
before the next slide; the answer is in its note (65 minutes, via Vashi and Dadar).

Special graphs: trees, series-parallel graphs (the basis of BPMN) and bipartite
graphs (the basis of Petri nets), and the generic questions they answer: shortest
path, connectivity, spanning tree, maximum flow, matching.

=== 17–36 · BPMN, the worked example and the token
§2.3.2: BPMN 2.0, maintained by the Object Management Group, is the de facto standard.
A BPMN model is a directed series-parallel graph. Go through the legend, then lanes
and data objects.

Worked example: before each click, ask what element comes next. Then the full diagram.
Point out the payment loop: Grossmann notes that exclusive gateways can create
cycles, an extension of the series-parallel structure.

"Follow the token": one click per gateway type. The last box answers the hook: the
parallel join holds the chai until the snack is ready, and the chai cools.

Concept check: answer *B*. Students who pick *C* haven't yet absorbed that a parallel
join waits.

=== 36–39 · Petri nets
A short slide: Grossmann covers Petri nets alongside BPMN. Transitions and places
alternate, tokens move when transitions fire, and the gateways are implied by the net's
shape. Don't spend long; BPMN is the syllabus item.

=== 39–54 · Activity, debrief and myth
Pairs, eight minutes. Show the material slide, then move on to "The delivery process,
partly drawn" and leave it up while pairs work (and send the message if you use a
class WhatsApp group). For the debrief, take a show of hands for each gateway, then
show "One answer". Then the myth: a diagram is the _intended_ process; comparing it
with what actually happens is how the cold chai would be found in practice.

=== 54–60 · Recap, doubts, closing question and reading
Read the three lines, take doubts, click for the closing question, then the reading
slide.

== Answers

=== Activity: Complete the delivery process

#table(
  columns: (34mm, 26mm, 1fr),
  table.header[Gateway][Type][Why],
  [After "Check milk temperature"], [Exclusive], [A delivery is either rejected (above 4 °C) or accepted (4 °C or below), never both],
  [Before "Update stock" and "Approve invoice"], [Parallel split], [Both must happen, in any order],
  [After them], [Parallel join], [The process ends only when both are done],
)

Conditions belong on the exclusive gateway's two branches: "above 4 °C" and "4 °C or
below". Parallel branches carry no conditions. Pairs who put an exclusive gateway on
the right have the process approving the invoice _or_ updating stock, not both.

=== Concept checks
- *Which gateway waits?* B: 8:09, at a parallel join.

=== Closing question
"Name one thing about the order-ahead process that BPMN can't show well." Not a
right-or-wrong question; it's answered as a 2-mark question would be:

#aside(title: [Good answers])[
  How long each step takes (where the four minutes go); how often payment fails; why
  members choose order-ahead, or how they feel waiting. BPMN shows the order of steps
  and who does them, from the business's side; time, chance and customer behaviour need
  other models (L11, L12).
]

- 1 mark: something real that the diagram omits.
- 1 mark: why it matters, or which other kind of model would show it.

== Misconceptions to watch for

#table(
  columns: (1fr, 1fr),
  table.header[What students say][How to answer],
  ["An exclusive and a parallel gateway are the same diamond."], [The mark inside matters: × sends the token one way; + sends it every way, and its join waits.],
  ["Conditions go on every branch."], [Only on an exclusive gateway's branches. Parallel branches all run.],
  ["A BPMN diagram is a flowchart of the software."], [It models the business process: people, roles and handovers, not code.],
  ["The diagram is how the process runs."], [It's how it should run (the myth).],
  ["Graphs are just pictures."], [They're also matrices that algorithms work on: shortest path, flows, matchings.],
)

== If time runs short or long

*Short:* cut "Petri nets, briefly" (3 minutes), and shorten "Special graphs" to the
generic questions. Keep the token slide and the activity.

*Long:* ask pairs to add a message flow to the delivery process, from "Tell the
supplier" to a separate Supplier pool, and to say what the supplier's process would do
with it.

== Reading for students

The same list is on the lecture's last slide.

- *Grossmann & Rinderle-Ma (2015)*, §2.3, pp. 51–58: graph structures; BPMN; Petri nets
- *Object Management Group*, BPMN 2.0.2 specification, bpmn.org: optional, the full
  notation
