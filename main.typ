#import "kent-template.typ": *
#import "kent-cover.typ": cover

#let meta = (
  project: "<proj name here>",
  subject: "<proj name here> Technical Note",
  author: "Kent",
  project-no: "<proj num here>",
  kent-no: "<doc num here>",
  client-no: "<client doc num here>",
  distribution: ("<name1>", "<name2>"),
  representing: ("<co1>", "<co2>"),
  client: "<client co>",
  history: (
    ("A", "Issued for review", "<originator>", "<checker>", "<reviewer>", "<approver>", "<date>"),
    ("0", "Issued for use", "<originator>", "<checker>", "<reviewer>", "<approver>", "<date>"),
  ),
)

#show: kent.with(..meta)
#cover(..meta)

#pagebreak(weak: true)

= Summary

tba

// Contents of toc.typ
#include "toc.typ"

// begin numbering sections
#set heading(numbering: "1.1")

= Introduction

tba

// // references
// #bibliography("/inc/refs.yml", title: "References")

#pagebreak(weak: true)
// appendix
#let appendix(body) = {
  set heading(numbering: "A.1", supplement: [Appendix])
  counter(heading).update(0)
  body
}

#show: appendix
// appendices hereon

= Drawings

tba