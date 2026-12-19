// Module 2: Modelling in Business Intelligence.
// Seven one-hour lectures, L7-L13, numbered on from Module 1.
// Build with `python build.py`.

#import "deck.typ": *

#show: chart-readability
#show: charcoal-theme.with(
  variant: variant,
  section-numbering: n => [L#(n + 6)],
  config-common(handout: handout),
  course-info(
    module: [Module 2],
    title: [Modelling in Business Intelligence],
    short: [AIDLC7041 · Module 2],
  ),
)

#title-slide()

#agenda-slide(header: [Module 2 – Lectures], duration: [7 hours · CO2])

#include "lectures/l7.typ"
#include "lectures/l8.typ"
#include "lectures/l9.typ"
#include "lectures/l10.typ"
#include "lectures/l11.typ"
#include "lectures/l12.typ"
#include "lectures/l13.typ"

#ending-slide[Next: Module 3, Reporting and Authoring]
