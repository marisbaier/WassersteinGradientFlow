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

It might seem surprising at first that we change the energy functional, since in the end we want to describe the _same_ evolution, namely the heat flow. But this is exactly what one should expect: a gradient flow is not determined by the functional alone, but by the functional _together with_ the metric. The gradient of a functional is only defined via the metric, since it is the direction of steepest descent measured in that metric. If we change the metric from $L^2(m)$ to $w_2$, we therefore also have to change the functional in order to obtain the same equation.

== Gradient flows without gradients

The classical definition of a gradient flow of a smooth function $E: RR^n -> RR$ is a curve $x: [0,oo) -> RR^n$ with
$
  dot(x)_t = - nabla E(x_t).
$
On $cal(P)_2 (M)$ we cannot write this down: there is no vector $dot(mu)_t$ and no vector $nabla "Ent"_m$. What we _do_ have are two scalar quantities:
- the _metric derivative_ $abs(dot(mu)_t)$, i.e. the speed of the curve,
- the _slope_ $abs(D^- "Ent"_m)(mu_t)$, i.e. the norm of the gradient.

So the plan is: first rewrite the equation $dot(x)_t=-nabla E(x_t)$ on $RR^n$ in a form that only uses $abs(dot(x)_t)$ and $abs(nabla E(x_t))$, and then simply replace these by their metric counterparts.

Let $x_t$ be _any_ smooth curve in $RR^n$. By the chain rule, Cauchy-Schwarz and Young's inequality $a b <= 1/2 a^2 + 1/2 b^2$ we have
$
  dv(, t) E(x_t) = chevron.l nabla E(x_t), dot(x)_t chevron.r >= - abs(nabla E(x_t)) abs(dot(x)_t) >= -1/2 abs(dot(x)_t)^2 - 1/2 abs(nabla E(x_t))^2.
$
Equality in Cauchy-Schwarz means that $dot(x)_t$ points in the direction of $-nabla E(x_t)$, and equality in Young means $abs(dot(x)_t) = abs(nabla E(x_t))$. Together: equality holds if and only if $dot(x)_t = -nabla E(x_t)$. Integrating from $0$ to $t$, we get for every curve
$
  E(x_t) >= E(x_0) - 1/2 integral_0^t abs(dot(x)_r)^2 dd(r) - 1/2 integral_0^t abs(nabla E(x_r))^2 dd(r),
$
with equality for all $t$ if and only if $x$ is a gradient flow. Since "$>=$" is always true, we only need to ask for "$<=$":
$
  x "is a gradient flow of" E quad <==> quad E(x_t) <= E(x_0) - 1/2 integral_0^t abs(dot(x)_r)^2 dd(r) - 1/2 integral_0^t abs(nabla E(x_r))^2 dd(r) quad forall t >= 0.
$
This is the _Energy Dissipation Inequality_ (EDI). It says: _a gradient flow is a curve that loses energy as fast as its speed and the slope allow._ The direction of the gradient is not lost, it is encoded in the equality case.

This inequality only contains $abs(dot(x))$ and $abs(nabla E)$, so it makes sense in any metric space. This is exactly how we will define the gradient flow of $"Ent"_m$ on $cal(P)_2 (M)$ in @EDI. The only thing we lose is the chain rule, which gave us "$>=$" for free. Its role will be taken over by the fact that $abs(D^- "Ent"_m)$ is an upper gradient (@Upper-gradient).
