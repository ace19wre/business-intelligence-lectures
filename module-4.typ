// Module 4: Data Preparation.
// Seven one-hour lectures, L21-L27, numbered on from Module 3.
// Build with `python build.py`.

#import "deck.typ": *

#show: chart-readability
#show: charcoal-theme.with(
  variant: variant,
  section-numbering: n => [L#(n + 20)],
  config-common(handout: handout),
  course-info(
    module: [Module 4],
    title: [Data Preparation],
    short: [AIDLC7041 · Module 4],
  ),
)

#title-slide()

#agenda-slide(header: [Module 4 – Lectures], duration: [7 hours · CO4])

#include "lectures/l21.typ"
#include "lectures/l22.typ"
#include "lectures/l23.typ"
#include "lectures/l24.typ"
#include "lectures/l25.typ"
#include "lectures/l26.typ"
#include "lectures/l27.typ"

#ending-slide[Next: Module 5, Machine Learning in the BI Process]
