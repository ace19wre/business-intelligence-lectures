// Shared set-up for the BIDV lecture decks: imports, course details and the
// build switches. Each module file and each lecture file imports this.
//
// Build switches (pass with `typst compile --input key=value`):
//   variant=dark|light   dark for the softcopy, light for the printout
//   handout=true         collapse reveals to one page per slide

#import "kjsit/lib.typ": *
#import kjsit.charcoal: *
#import kjsit.teaching: *
#import "@preview/fletcher:0.5.8" as fletcher: diagram, node, edge
#import "@preview/typart:0.2.1": pyramid
#import "@preview/lilaq:0.6.0" as lq

// Readable charts on a projector: no grid, whose lines in the dark variant are
// as bright as the data, and no minor ticks, which blur into dotted edges at
// slide size. A chart that needs a grid can still pass its own `grid:`.
#let chart-readability(body) = {
  show: lq.set-grid(stroke: none, stroke-sub: none)
  show: lq.set-tick(shorten-sub: 100%)
  body
}

#let variant = sys.inputs.at("variant", default: "dark")
#let handout = sys.inputs.at("handout", default: "false") == "true"

// The course details every module deck shares; `module` and `title` vary.
#let course-info(module: none, title: none, short: none) = config-info(
  programme: [B.Tech. · Final Year · Sem VII],
  course: [Business Intelligence],
  course-code: [AIDLC7041],
  module: module,
  title: title,
  author: "Arpit Balmiki",
  designation: [Student],
  institution: [K. J. Somaiya Institute of Technology, Sion, Mumbai-22],
  short-title: short,
  case: [Kettle & Kulhad],
  logo: image("assets/kjsit-print.svg"),
  logo-light: image("assets/kjsit-print-white.svg"),
  trust-logo: image("assets/Trust.svg"),
  seal: image("assets/favicon.svg"),
  seal-light: image("assets/favicon-white.svg"),
  cover-seal: image("assets/favicon-ghost.svg"),
  cover-seal-dark: image("assets/favicon-ghost-dark.svg"),
)

// Figure colours (`fig-colors`), `note` and `boxed` come from the theme's
// kjsit/brand.typ.
