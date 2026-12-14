#import "template.typ": Bachelorarbeit
#import "utils/defines.typ": print

#show: Bachelorarbeit

#outline(depth: 2)

#for chaptername in (
  "Einleitung",
  "Kapitel1",
  "Kapitel2",
  /* "Kapitel3", */
) {
  include "chapters/" + chaptername + ".typ"
}

#bibliography("zotero.bib", title: "References")



