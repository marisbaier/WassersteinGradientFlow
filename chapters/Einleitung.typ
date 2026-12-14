#import "../utils/defines.typ": *

= Introduction

In the last talk we have seen how to interpret the heat flow as the gradient flow of the Cheeger-Energy. This was done in an $L^2$ setting. In this talk we will introduce a similar gradient flow, this time for measures. What changes is the following data:
#figure(
  table(
    stroke: none,
    columns: 3,
    [underlying space], $L^2(m)$, $cal(P)_2 (M)$,
    [energy functional], $"Ch"_2$, $"Ent"_m$,
    [(norm) of gradient], $-partial^0 "Ch"_2$, $|D^- "Ent"_m|$
  )
)
