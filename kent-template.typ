// Kent technical note: page, headings, tables and figures.
#let navy = rgb("#241855")
#let teal = rgb("#69c3c6")
// link colours
#let c-ref  = rgb("#031d63")  // internal refs: sections, figures, tables
#let c-cite = rgb("#9a2b5e")  // citations
#let c-link = rgb("#1a4fd6")  // external URLs

#let kent(kent-no: none, project: none, ref: auto, ..meta, body) = {
  let ref = if ref == auto and kent-no != none { kent-no + " Technical Note - " + project } else if ref == auto { none } else { ref }
  set document(title: ref)
  set page(
    paper: "a4",
    margin: (top: 3.5cm),
    header: align(right, image("/inc/kentlogo.png", width: 3.5cm)),
    footer: context {
      set text(size: 8pt)
      line(length: 100%, stroke: 0.5pt + teal)
      text(teal)[Kent] + [ | #ref]
      h(1fr)
      [Page #counter(page).display() of #counter(page).final().first()]
    },
  )
  set text(
    font: "Tahoma", // e.g. "STIX Two Text" or "erewhon",
    top-edge: "cap-height", 
    bottom-edge: "baseline",
    number-type: "old-style",
    size: 10pt,
  )
  // small caps
  let sc(content) = text(features: ("c2sc",))[#content]
  show regex("[A-Z]{2,}|[A-Z]{1}[0-9]{1,}|[0-9]{1,}[A-Z]{1,}"): match => {
    sc(match)
  }
  set par(justify: true)

  show heading: set text(fill: navy, weight: "regular")

  // tables and figures (as lib.typ)
  set table(stroke: none, )

  set table(
    stroke: none,
    /*
    stroke: (x, y) => (
      left: if x > 0 { 0.5pt + rgb("#69c3c6") },
      top: if y > 0 { 0.5pt + rgb("#69c3c6") },
    ),
    */
    row-gutter: -0.5em,
    inset: 8pt,
    align: left,
  )
  show table.cell.where(y: 0): set text(style: "italic")
  show figure.where(kind: table): set figure.caption(position: top)
  show figure.caption: emph

  // link colours
  show std.ref: set text(fill: c-ref)
  show cite: set text(fill: c-cite)
  show link: it => if type(it.dest) == str {
    set text(fill: c-link)
    underline(it)
  } else { it }

  //
  body
}
