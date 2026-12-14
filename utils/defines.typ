#import "@preview/physica:0.9.7": *

#let name_of_thesis = [
  Der Schnurtz in der Schnurtz-Theorie mit einer \
  Einführung in die extrem unnötige Zigzagtheorie
]

#let print = true

// Hier kann man Abkürzungen definieren, die man öfter braucht
#let dd = dd.with(p: $and$)
#let (
  Ad,ad,GL,pr,const,Spin,Pin,SpinC,SU,SL,SO
) = (
  [Ad],[ad],[GL],[pr],[const.],[Spin],[Pin],$#math.upright("Spin")^CC$,[SU],[SL],[SO]
)
#let TM = $italic("TM")$
#let Cl = $"Cl"$

#let Aussage(title, body, diamond: true) = figure(
  kind: "Aussage",
  supplement: title,
  {
    block(context {
      set align(left)
      // figures (plots, images) inside a statement should still be centered;
      // the template sets `block(width: 100%)` for statements, which would
      // stretch grids/stacks inside the figure and push their content to the left
      show figure: it => if it.kind == "Aussage" { it } else {
        set block(width: auto)
        align(center, it)
      }
      box(strong({
        [#title ]
        counter(heading).display()
        [#counter(figure.where(kind: "Aussage")).display() ]
      }))
      body
      if diamond {place(bottom+right,$lozenge$)}
    })
  }
)

#let proof(body) = block({
  let a = body
  [
    _Proof:_ #body #h(1fr) $square$
  ]
})

#let def(Beweis: none, diamond: true, body) = Aussage("Definition", body, diamond: diamond)
#let rem(Beweis: none, diamond: true, body) = Aussage("Remark", body, diamond: diamond)
#let lem(Beweis: none, diamond: true, body) = Aussage("Lemma", body, diamond: diamond)
#let cor(Beweis: none, diamond: true, body) = Aussage("Corollary", body, diamond: diamond)
#let prop(Beweis: none, diamond: true, body) = Aussage("Proposition", body, diamond: diamond)
#let ex(Beweis: none, diamond: true, body) = Aussage("Example", body, diamond: diamond)
#let theorem(Beweis: none, diamond: true, body) = Aussage("Theorem", body, diamond: diamond)
