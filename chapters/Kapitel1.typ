#import "../utils/defines.typ": *

= Preliminaries <NameKapitel1>

In this section, let $(X,d)$ be a metric space.

#def[
  Let $gamma:[a,b]->X$ be a curve.

  - We call $gamma$ _2-absolutely continuous_, written $gamma in "AC"^2([a,b];X)$,
    if there exists $g in L^2([a,b])$ such that
    $
      d(gamma_s,gamma_t)<=integral_s^t g(r) dd(r) wide forall a<=s<=t<=b.
    $
  - In this case, the _metric derivative_
    $
      abs(dot(gamma)_t):=lim_(h->0) d(gamma_(t+h),gamma_t)/abs(h)
    $
    exists for a.e. $t in [a,b]$, lies in $L^2([a,b])$, and satisfies
    $abs(dot(gamma)_t)<=g(t)$ for a.e. $t$ and every such $g$
    @ambrosio_gradient_2008[Thm. 1.1.2].
]

/* Let $(M,m,d)$ be a lete and separable metric measure space with $m(M)<oo$ (i.e. the measure $m$ is finite). Let $w_2:cal(P)_2 (M) times cal(P)_2 (M)->RR$ be the Wasserstein distance. 

#def[
  Let $gamma:[a,b]->M$ be a curve in $M$.
  
  - We call $gamma$ _absolutely continuous_/* #footnote[In @ambrosio_gradient_2008 this would be called ] */ if there exists $g in L^2([a,b])$ such that
    $
      d(gamma_s,gamma_t)<=integral_s^t g(r) dd(r) wide forall s,t in [a,b], s<=t.
    $

  - In this case, the limit
    $
      abs(dot(gamma)_t):=lim_(s->0)(d(gamma_(t+s),gamma_t))/abs(s)
    $
    exists for almost every $t in [a,b]$ and we call $abs(dot(gamma)_t)$ the _metric derivative_ of $gamma$.
]*/

#def[
  For a function $E:X->RR union {oo}$ we define
  $
    abs(D^- E)(x):=limsup_(y->x) max{E(x)-E(y),0}/d(x,y) wide forall x in X.
  $
]

= Idk?
In this section, let $(M,d,m)$ be a compact metric measure space and $w_2:cal(P)_2 (M) times cal(P)_2 (M)->[0,oo)$ be the Wasserstein distance. 

#rem[
  In some sense, one can think of the probability measures $cal(P)(M)$ as a submanifold of the signed measures (by the regular value theorem). So, it's possible to define vector fields and it's gradients. In this sense, for any absolutely continuous curve $mu_t$ in $cal(P)_2 (M)$ there are multiple vector fields $v_t in Gamma(T cal(P)_2 (M))$ that solve the following continuity equation:
  $
    partial_t mu_t+nabla (v_t mu_t)=0.
  $
  It can be shown that the one with the minimal $L^2(mu_t)$-norm satisfies
  $
    abs(dot(mu)_t)=min norm(v_t)_(L^2(mu_t)).
  $
  Integrating gives
  $
    w_2 (mu_0,mu_1)=inf{integral_0^1 norm(v_t)_(L^2(mu_t))dd(t) | partial_t mu_t+nabla (v_t mu_t)=0}.
  $
  Which is reminiscent of the length functional for geodesics on Riemannian manifolds. Here we see that the $L^2$-inner product w.r.t $mu_t$ could possibly be made into some kind of "metric tensor at $P_2 (M)_(mu_t)$".
]

We will use the following lemma to prove uniqueness for the Wasserstein-Gradient flow.

#lem[
  If $mu^1_t,mu^2_t:RR->cal(P)_2 (M)$ are two absolutely continuous curves in $(cal(P)_2 (M),w_2)$ then the curve $overline(mu)_t:=(mu^1_t+mu^2_t)\/2$ is also absolutely continuous and
  $
    abs(dot(overline(mu))_t)^2<=(abs(dot(mu)_t^1)^2+abs(dot(mu)_t^2)^2)/2 wide "for a.e." t in RR.
  $
] <convex-metric-derivative>

#proof[
  Let $mu^1,mu^2,nu^1,nu^2 in cal(P)_2 (M)$ and $gamma^i$ be optimal couplings for $(mu^i,nu^i)$. Then $(gamma^1+gamma^2)\/2$ is a coupling for
  $
    ((mu^1+mu^2)/2,(nu^1+nu^2)/2)
  $
  (as taking the marginals is linear). Thus we have
  $
    w^2_2 ((mu^1+mu^2)/2,(nu^1+nu^2)/2)<=1/2 w^2_2 (mu^1,nu^1)+1/2 w^2_2 (mu^2,nu^2).
  $
  Setting $mu^i=mu^i_(t+h)$ and $nu^i=mu^i_t$ we arrive at the result.
]

Let's recall some definitions from the previous talks:

#def[
  For _finite_ $m$ we define
  - the _entropy_
    $
      "Ent"_m: cal(P)_2 (M)&->RR union {oo} \
      mu&|->cases(
        display(integral_M rho log(rho) dd(m)) quad& "if" mu=rho m,
        +oo & "else"
      )
    $
    
  - and we say that the entropy is _$K$-convex_ if for any two $mu_0,mu_1 in D("Ent"_m)$ there exists a constant speed geodesic $mu_t:[0,1]->cal(P)_2 (M)$ s.t.
    $
      "Ent"_m (mu_t)<=(1-t) "Ent"_m (mu_0)+t"Ent"_m (mu_1)-K/2 t(1-t) w^2_2 (mu_0,mu_1) wide forall t in [0,1].
    $
]

#lem[
  - $"Ent"_m$ is lower semicontinuous under weak convergence (for finite $m$), hence also under $w_2$-convergence.

  - $"Ent"_m$ is _strictly_ convex along linear interpolations $(1-t)mu+t nu$. In particular
    $
      "Ent"_m ((mu+nu)/2)<1/2 "Ent"_m (mu)+1/2 "Ent"_m (nu) wide forall mu!=nu "with" "Ent"_m (mu), "Ent"_m (nu)<oo.
    $
] <properties_Ent>

#proof[
  See @ambrosio_gradient_2008[§ 7.1]. For the second bullet point notice that $r|->r log(r)$ is strictly convex.
]

#lem[
  If $"Ent"_m$ is $K$-convex and lower semicontinuous, we have
  $
    abs(D^- "Ent"_m)(mu)=sup_(nu != mu)(("Ent"_m (mu)-"Ent"_m (nu))/(w_2 (mu, nu))+K/2 w_2 (mu,nu))^+.
  $
  In particular, $abs(D^- "Ent"_m)$ is lower semicontinuous. It is also an upper gradient:
  $
    "Ent"_m (mu_t)>="Ent"_m (mu_0)-integral_0^t abs(D^- "Ent"_m)(mu_r) abs(dot(mu)_r) dd(r).
  $
] <Upper-gradient>

#proof[

]
