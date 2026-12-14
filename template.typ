#import "utils/defines.typ": *
#import "@preview/hydra:0.6.3": hydra

#let Bachelorarbeit(
  body,
) = {  
  set page(
    margin: (inside: 2.6cm, outside: 1.9cm),
    numbering: "1",
    header: context {
      let page = counter(page).get().first()
      if page > 2 + int(print) * 2 {
        if calc.odd(page) {
          align(right)[
            #hydra(skip-starting: false, 1)
          ]
        }
      }
    },
  )
  set par(
    justify: true,
    first-line-indent: 1.5em,
    linebreaks: "optimized"
  )
  set text(
    /* font: "Libertinus Serif", */
    size: 11pt,
    lang: "EN",
  )
  set cite(style: "alphanumeric")
  
  set enum(numbering: "1.")
  /* set list(marker: [--]) */
  set underline(offset: 2pt)

  show heading: it => {
    counter(figure.where(kind: "Aussage")).update(0)
    if it.level == 1 {counter(math.equation).update(0)}
    set block(above: 1.4em, below: 1em)
    it
  }
  set heading(
    numbering: "1.1.",
    supplement: it => it.body,
  )

  show ref: it => {
    let el = it.element
    let eq = math.equation
    if el != none {
      link(el.location(), {
        if el.func() == eq {
          // Override equation references.
          [eq. ]
          numbering(
            el.numbering,
            ..counter(eq).at(el.location()),
          )
        } else if el.func() == heading {
          // Override heading references
          if el.level == 1 {
            [Kapitel #counter(heading).at(el.location()).at(0)]
          } else {
            [Abschnitt #counter(heading).at(el.location()).at(0).#counter(heading).at(el.location()).at(1)]}
        } else if el.kind == "Aussage" {
          // Custom references for Lemma/Definition/Satz/Theorem
          [#el.supplement ]
          for i in counter(heading).at(el.location()) {
            [#i.]
          }
          [#(counter(figure.where(kind: "Aussage")).at(el.location()).at(0))]
        } else if el.func() == figure {
          // ordinary figures (images, plots): "Figure 1"
          [#el.supplement #el.counter.at(el.location()).at(0)]
        }
      })
    } else { it }
  }

  // Inhaltsverzeichnis
  show outline.entry.where(level: 1): it => {
    set text(weight: "bold") // level: 1 Überschriften fett
    set block(above: 1.2em) // Platz nach level: 1 Überschriften größer
    it
  }
  show outline.entry.where(level: 1): set outline.entry(fill: [])

  // Das hier habe ich von irgendwoher geklaut und es macht einfach nur, 
  // dass die Punkte im Inhaltsverzeichnis gleichmäßig sind. Keine Ahnung wie.
  // Einfach ignorieren.
  let align-fill() = it => {
    let max-width = state("thesis-outline-max-width", 0pt)
  
    let page = it.page()
    page = context {
      let this-width = measure(page).width
      max-width.update(calc.max.with(this-width))
      box(width: max-width.final(), align(right, page))
    }
  
    let fill = it.fill
    fill = box(width: 1fr, align(right, fill))
    
    let body = if it.body() == [Der Fall $bold("Spin")^CC (r,s)$] {[Der Fall $SpinC(r,s)$]} else {it.body()}
    
    link(
      it.element.location(),
      it.indented(it.prefix(), [#body #fill#h(0.1cm) #sym.wj#page]),
    )
  }
  show outline.entry.where(level: 2): it => {
    show: align-fill()
    it
  }

  // Damit die Gleichungen in der Form (1.2) nummeriert werden, wobei 1. das Kapitel und 2 die 2te Gleichung ist
  set math.equation(
    numbering: it => {
      let count = counter(heading.where(level: 1)).at(here()).first() 
      numbering("(1.1)", count, it)
    }
  )
  // Damit nur Formeln, die auch actually referenziert werden, ein numbering bekommen.
  show math.equation: it => {
    if it.block and not it.has("label") [
      #counter(math.equation).update(v => v - 1)
      #math.equation(it.body, block: true, numbering: none)#label(" ")
    ] else {
      it
    }  
  }
  show math.equation: it => {
    set block(breakable: true) // Damit Gleichungen über mehrere Seiten gehen können, i.e. du schreibst auf einer Seite etwas und auf der nächsten soll die Gleichung weiter gehen.
    /* set text(font: "Libertinus Math") */
    it
  }
  // fix for https://forum.typst.app/t/how-to-make-centralized-formulae-in-enums/3363
  show math.equation.where(block: true): block.with(width: 100%)

  // setup für Definitionen/Lemmata/Sätze etc.
  show figure.where(kind: "Aussage"): it => {
    set align(left)
    set block(breakable: true, width: 100%)
    show math.equation: set block(width: auto)
    block(width: 100%, it)
  }

  // kleiner Fix, damit Sachen wie d.h. oder e.g. oder B.Sc. einen klitze-kleinen Abstand zwischen d. und h. bekommen
  show "M.Sc.": [M.#sym.space.nobreak.narrow;Sc.]
  show "e.g.": [e.#sym.space.nobreak.narrow;g.]
  show "i.e.": [i.#sym.space.nobreak.narrow;e.]
  show "d.h.": [d.#sym.space.nobreak.narrow;h.]
  show "z.B.": [z.#sym.space.nobreak.narrow;B.]
  
  body
}
