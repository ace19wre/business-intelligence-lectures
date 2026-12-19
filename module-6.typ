// Module 6: BI Applications, and the course conclusion.
// Six one-hour lectures, L35-L40, then the one-hour conclusion, L41.
// Build with `python build.py`.

#import "deck.typ": *

#show: chart-readability
#show: charcoal-theme.with(
  variant: variant,
  section-numbering: n => [L#(n + 34)],
  config-common(handout: handout),
  course-info(
    module: [Module 6],
    title: [BI Applications],
    short: [AIDLC7041 · Module 6],
  ),
)

#title-slide()

#agenda-slide(header: [Module 6 – Lectures], duration: [6 hours + 1 · CO5])

#include "lectures/l35.typ"
#include "lectures/l36.typ"
#include "lectures/l37.typ"
#include "lectures/l38.typ"
#include "lectures/l39.typ"
#include "lectures/l40.typ"
#include "lectures/l41.typ"

#ending-slide[Thank you. All the best for the exam.]
