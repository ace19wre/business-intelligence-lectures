// Module 3: Reporting and Authoring.
// Seven one-hour lectures, L14-L20, numbered on from Module 2.
// Build with `python build.py`.

#import "deck.typ": *

#show: chart-readability
#show: charcoal-theme.with(
  variant: variant,
  section-numbering: n => [L#(n + 13)],
  config-common(handout: handout),
  course-info(
    module: [Module 3],
    title: [Reporting and Authoring],
    short: [AIDLC7041 · Module 3],
  ),
)

#title-slide()

#agenda-slide(header: [Module 3 – Lectures], duration: [7 hours · CO3])

#include "lectures/l14.typ"
#include "lectures/l15.typ"
#include "lectures/l16.typ"
#include "lectures/l17.typ"
#include "lectures/l18.typ"
#include "lectures/l19.typ"
#include "lectures/l20.typ"

#ending-slide[Next: Module 4, Data Preparation]
