#import "../utils/defines.typ": *
#import "@preview/fletcher:0.5.8" as fletcher: diagram, edge, node

= Chapter 2 <NameKapitel2>
Let $(M,m,d)$ be a compact metric measure space with $M$, such that $"Ent"_m:cal(P)_2 (M)->RR union {oo}$ is $K$-convex.

With the definition of the metric derivative, we can now state the Kuwada-Lemma.

#Aussage("Kuwada-Lemma")[
  Let $f_0 in L^2(m)$ be a function s.t. $f_0>=0$ and $integral f_0 dd(m)=1$ and whose heat flow is given by $f_t in L^2(m)$ for any $t>=0$. Then $mu_t:=f_t m$ is an absolutely continuous curve in $cal(P)_2 (M)$ and
  $
    abs(dot(mu)_t)^2<=I(f_t)=integral_M abs(nabla f_t)_*^2/f_t dd(m) wide "for a.e." t>0
  $
]

#proof[

]

#def[
  We say that an absolutely continuous curve $mu:[0,oo)->cal(P)_2 (M)$ is the _gradient flow_ of $"Ent"_m$ if $mu$ satisfies the _Energy Dissipation Inequality_
  $
    "Ent"_m (mu_t)<="Ent"_m (mu_0)-1/2 integral_0^t abs(dot(mu)_r)^2 dd(r)-1/2 integral_0^t abs(D^- "Ent"_m)^2 (mu_r) dd(r) wide forall t>0.
  $ <EDI>
]

#cor[
  From each $mu_0 in D("Ent"_m)$ there is at most one gradient flow of $"Ent"_m$.
]

#proof[
  Let $mu_t^1,mu_t^2$ be two gradient flows, i.e. they satisfy @EDI. Averaging the EDI @EDI for $mu_t^1$ and $mu_t^2$ yields
  $
    1/2 "Ent"_m (mu_t^1)+1/2 "Ent"_m (mu_t^2)
    &<="Ent"_m (mu_0)-1/2 integral_0^t (abs(dot(mu)_r^1)^2+abs(dot(mu)_r^2)^2)/2 dd(r) \ 
    & wide -1/2 integral_0^t (abs(D^- "Ent"_m)^2(mu_r^1)+abs(D^- "Ent"_m)^2(mu_r^2))/2 dd(r).
  $
  The curve $overline(mu)_t:=(mu_t^1+mu_t^2)\/2$ is also absolutely continuous and should therefore satisfy the upper-gradient property (@Upper-gradient). But using @convex-metric-derivative, @properties_Ent and ? we get
  $
    "Ent"_m (overline(mu)_t)<"Ent"_m (mu_0)-1/2 integral_0^t abs(dot(overline(mu))_r)^2 dd(r)-1/2 integral_0^t abs(D^- "Ent"_m)^2(overline(mu)_r) dd(r)
  $
  which shows that $overline(mu)_t$ does not satisfy the upper-gradient property.
]

#theorem[
  Let $f_0 in L^2(m)$ be a function with $f_0>=0$ and $integral f_0 dd(m)=1$ and let $f_t$ be its heat flow. Then $mu_t:=f_t m$ is the unique gradient flow of $"Ent"_m$ starting at $mu_0=f_0m$.
]

#proof[
  It holds that
  $
    "Ent"_m (mu_t)&="Ent"_m (mu_0)-integral_0^t I(f_r) dd(r)<="Ent"_m (mu_0)-1/2integral_0^t abs(dot(mu)_r)^2 dd(r)-1/2integral_0^t abs(D^-"Ent"_m)^2(mu_r) dd(r)
  $
]
