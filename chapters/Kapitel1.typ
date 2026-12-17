#import "../utils/defines.typ": *

#import "@preview/cetz:0.5.3": canvas, draw

= From previous talks

#theorem[
  For $f in D("Ch")$ there is a unique $abs(nabla f)_* in L^2 (m)$, the relaxed gradient, s.t.
  - $"Ch"(f)=1/2 integral abs(nabla f)_*^2 dd(m)$

  - there are lipschitz $f_n->f$ in $L^2(m)$ with $"lip" f_n->abs(nabla f)_*$ in $L^2(m)$.
] <RelaxedGradient>

#def[
  If $(M,d,m)$ is a compact metric measure space with a _finite_ measure $m$, we define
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
  
  - For $f>=0$ we define the _Fisher information_
    $
      I(f):=integral_{f>0} abs(nabla f)_*^2/f dd(m)=4 integral abs(nabla sqrt(f))_*^2 dd(m)=8"Ch"(sqrt(f)) in [0,oo],
    $
    with $I(f):=oo$ if $sqrt(f) in.not D("Ch")$.
] <EntropyAndFisherInformation>



#lem[
  Let $f_0 in L^2(m)$ with $f_0>=0$ and $integral f_0 dd(m)=1$, and let $(f_t)_(t>=0)$ be its heat flow. Then $f_t>=0$ and $integral f_t dd(m)=1$ for all $t>=0$, $t|->"Ent"_m (f_t m)$ is continuous on $[0,oo)$, locally absolutely continuous on $(0,oo)$, and
  $
    dv(, t) "Ent"_m (f_t m)=-I(f_t) wide "for a.e." t>0.
  $
  In particular,
  $
    "Ent"_m (f_0 m)-"Ent"_m (f_t m)=integral_0^t I(f_r) dd(r) wide forall t>=0.
  $
] <EntropyDissipation>

#proof[
  See @ambrosio_calculus_2014[§ 4]. Formally, using $dv(, t) f_t=Delta f_t$ and integration by parts,
  $
    dv(, t) integral f_t log f_t dd(m)=integral (log f_t+1) Delta f_t dd(m)=-integral nabla log f_t dot nabla f_t dd(m)=-integral abs(nabla f_t)^2/f_t dd(m)=-I(f_t).
  $
]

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
  For $a in RR$ let $(a)^+:=max{a,0}$. Then for a function $E:X->RR union {oo}$ we define
  $
    abs(D^- E)(x):=limsup_(y->x) (E(x)-E(y))^+/d(x,y) wide forall x in X.
  $
]

#ex[
  Let $E:RR->RR$ be a function.

  - If $E in C^1 (RR)$ then $abs(D^-E)(x)=abs(E'(x))$.

  - For $E(x)=abs(x)$ we get $abs(D^-E)(x)=1$ for $x!=0$, but $abs(D^-E)(0)=0$, since $E(0)-E(y)=-abs(y)<=0$ for all $y$. In particular, $abs(D^-E)$ is only lower semicontinuous, see
    @fig-abs-slope.
      #figure(
        grid(
          columns: 2,
          column-gutter: 2em,
          canvas({
            import draw: *
            // axes
            line((-2.2, 0), (2.2, 0), mark: (end: "stealth"))
            line((0, -0.4), (0, 2.5), mark: (end: "stealth"))
            content((2.2, 0), $x$, anchor: "west", padding: 0.1)
            // ticks
            for t in (-2, -1, 1, 2) {
              line((t, -0.06), (t, 0.06))
              content((t, -0.06), text(size: 8pt, $#t$), anchor: "north", padding: 0.1)
            }
            for t in (1, 2) {
              line((-0.06, t), (0.06, t))
              content((-0.15, t), text(size: 8pt, $#t$), anchor: "east")
            }
            // graph of |x|
            line((-2, 2), (0, 0), (2, 2), stroke: blue + 1.2pt)
            content((1.3, 1.9), text(fill: blue, $abs(x)$))
          }),
          canvas({
            import draw: *
            // axes
            line((-2.2, 0), (2.2, 0), mark: (end: "stealth"))
            line((0, -0.4), (0, 2.5), mark: (end: "stealth"))
            content((2.2, 0), $x$, anchor: "west", padding: 0.1)
            // ticks
            for t in (-2, -1, 1, 2) {
              line((t, -0.06), (t, 0.06))
              content((t, -0.06), text(size: 8pt, $#t$), anchor: "north", padding: 0.1)
            }
            for t in (1, 2) {
              line((-0.06, t), (0.06, t))
              // label sits just above the tick so it does not collide with the graph at height 1
              content((-0.18, t + 0.06), text(size: 8pt, $#t$), anchor: "south-east")
            }
            // graph of |D^- |x||
            line((-2, 1), (-0.06, 1), stroke: red + 1.2pt)
            line((0.06, 1), (2, 1), stroke: red + 1.2pt)
            circle((0, 1), radius: 0.06, stroke: red + 1pt, fill: white)
            circle((0, 0), radius: 0.06, stroke: red, fill: red)
            content((1.3, 1.4), text(fill: red, $abs(D^- abs(dot))(x)$))
          }),
        ),
        caption: [The function $abs(x)$ (left) and its descending slope $abs(D^- abs(dot))$ (right).],
      ) <fig-abs-slope>
  - A minimum always has decending slope zero.
]



= Lemmata needed to show heat flow = entropy flow and uniqueness
In this section, let $(M,d,m)$ be a compact metric measure space and $w_2:cal(P)_2 (M) times cal(P)_2 (M)->[0,oo)$ be the Wasserstein distance. 

#rem[
  In some sense, one can think of the absolutely continuous measures as a submanifold of the signed measures. So, it's possible to define vector fields and it's gradients. In this sense, for any absolutely continuous curve $mu_t$ in $cal(P)_2 (M)$ there are multiple vector fields $v_t in Gamma(T^*M)$ that solve the following continuity equation:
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
  Which is reminiscent of the length functional for geodesics on Riemannian manifolds. Here we see that the $L^2$-inner product w.r.t $mu_t$ could possibly be made into some kind of "metric tensor at $cal(P)_2 (M)_(mu_t)$". /* Thus, it makes sense, that we will later see that */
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
  #set enum(numbering: "(a)")
  Let $"Ent"_m$ be $K$-convex. /*(By @properties_Ent it is lower semicontinuous, and $"Ent"_m equiv.not oo$, since e.g. $"Ent"_m (m\/m(M))<oo$.)*/

  + For all $mu in cal(P)_2 (M)$ we have
    $
      abs(D^- "Ent"_m)(mu)=sup_(nu != mu)[("Ent"_m (mu)-"Ent"_m (nu))/(w_2 (mu, nu))+K/2 w_2 (mu,nu)]^+.
    $ <slope-formula>
    In particular, for all $mu != nu$ with $"Ent"_m (mu),"Ent"_m (nu)<oo$
    $
      "Ent"_m (mu)-"Ent"_m (nu)<=abs(D^- "Ent"_m)(mu) w_2 (mu,nu)-K/2 w_2 (mu,nu)^2.
    $
    Moreover, $abs(D^- "Ent"_m)$ is lower semicontinuous.

  + $abs(D^- "Ent"_m)$ is an upper gradient: for every absolutely continuous curve $(mu_t)_(t>=0)$ in $cal(P)_2 (M)$ we have
    $
      "Ent"_m (mu_t)>="Ent"_m (mu_s)-integral_s^t abs(D^- "Ent"_m)(mu_r) abs(dot(mu)_r) dd(r) wide forall 0<=s<=t.
    $ <upper-gradient-ineq>
    (If the integral is infinite, the inequality is trivially true.)
] <Upper-gradient>

#proof[
  *(a)* If $"Ent"_m (mu)=oo$, both sides of @slope-formula are $+oo$: the left hand side by the convention $abs(D^- "Ent"_m)=+oo$ outside of $D("Ent"_m)$, the right hand side by choosing any $nu in D("Ent"_m)$. So let $mu in D("Ent"_m)$ and $nu in D("Ent"_m)$ with $nu != mu$ (if $"Ent"_m (nu)=oo$, the bracket on the right hand side is $-oo$ and does not contribute to the supremum). Let $(gamma_t)_(t in [0,1])$ be the geodesic from $gamma_0=mu$ to $gamma_1=nu$ given by $K$-convexity and write $w:=w_2 (mu,nu)$. Then for all $t in (0,1]$
  $
    "Ent"_m (gamma_t) - "Ent"_m (mu)<=t ("Ent"_m (nu)-"Ent"_m (mu))-K/2 t(1-t) w^2.
  $
  Now we use $w_2 (mu,gamma_t)=t w$, divide by $t w$ and multiply by $-1$ to get
  $
    ("Ent"_m (mu) - "Ent"_m (gamma_t))^+/(w_2 (mu,gamma_t))>=("Ent"_m (mu) - "Ent"_m (gamma_t))/(w_2 (mu,gamma_t))>=underbrace(("Ent"_m (mu)-"Ent"_m (nu))/w,=:a)+K/2 (1-t) w.
  $
  Since $gamma_t->mu$ as $t->0$, the left hand side is bounded by $abs(D^- "Ent"_m)(mu)$ in the limit, hence
  $
    abs(D^- "Ent"_m)(mu)>=a+K/2 w.
  $
  As also $abs(D^- "Ent"_m)(mu)>=0$, we get $abs(D^- "Ent"_m)(mu)>=[a+K/2 w]^+$. Taking the supremum over $nu$ gives "$>=$" in @slope-formula. Multiplying $abs(D^- "Ent"_m)(mu)>=a+K/2 w$ by $w$ gives the second inequality in (a).

  For "$<=$" note that $a<=a + K/2 w +abs(K)/2 w$, hence
  $
    a^+<=(a + K/2 w)^++abs(K)/2 w<=sup_(nu'!=mu)[("Ent"_m (mu) - "Ent"_m (nu'))/(w_2 (mu,nu')) + K/2 w_2 (mu,nu')]^++abs(K)/2 w_2 (mu,nu).
  $
  Taking $limsup_(nu->mu)$ on both sides yields the inequality, because $w_2 (mu,nu)->0$ and the $limsup$ of the left hand side is $abs(D^- "Ent"_m)(mu)$.

  The lower semicontinuity of $abs(D^- "Ent"_m)$ and part (b) can be found in @ambrosio_gradient_2008[Thm. 2.4.9, Cor. 2.4.10].
]

We can also find a concrete formula for the slope. For this, we first need to prove "$<=$" in the special case where $f$ is Lipschitz:

#theorem[
  Let $f$ be Lipschitz with $0<epsilon<=f<=C$ and $integral f dd(m)=1$. Define $mu:=f m$. Then
  $
    abs(D^-"Ent"_m)^2(mu)<=integral ("lip"f)^2/f dd(m)/* =4 integral ("lip" sqrt(f))^2 dd(m) */
  $
] <WithLipschitzFirst>

#proof[
  Take $mu_n=f_n m->mu$ realizing the slope and optimal couplings $pi_n$ for each $(mu,mu_n)$. Convexity of $r log r$ gives $s log s-r log r>=(1+log r)(s-r)$. Then:
  $
    "Ent"_m (mu)-"Ent"_m (mu_n)&<=integral (1+ log f)(f-f_n)=integral (log f) f dd(m)-integral (log f) f_n dd(m) \
    &=integral (log f) dd(mu)-integral (log f) dd(mu_n) \
    &=integral log f(x) dd(pi_n)(x,y)-integral log f(y) dd(pi_n)(x,y) \
    &=integral (log f(x)-log f(y)) dd(pi_n)(x,y) \
    &<=integral (log f(x)-log f(y))^+/d(x,y) d(x,y) dd(pi_n) (x,y) \
    &<=(integral L^2 dd(pi_n))^(1\/2) dot (integral  d^2 dd(pi_n))^(1\/2) \
    &=(integral L^2 dd(pi_n))^(1\/2) dot w_2 (mu,mu_n). \
  $
  Where $L(x,y):=(log f(x)-log f(y))^+\/d(x,y), L(x,x):=("lip" f(x))\/f(x)$. Thus we have
  $
    abs(D^- "Ent"_m)^2 (mu)<=/* lim_(n->oo)integral L^2 dd(pi_n)= */limsup_(n->oo) integral L^2 dd(pi_n)=limsup_(n->oo)integral integral L^2(x,y) dd(pi_(n,x))(y) dd(mu)(x).
  $
  Since $integral (integral d^2(x,y) dd(pi_(n,x))(y))dd(mu)(x)=w_2^2 (mu,mu_n)->0$ as $n->oo$, after passing to a subsequence (which does not affect the inequality above, as it holds along every subsequence) we can assume
  $
    lim_(n->oo)integral d^2(x,y) dd(pi_(n,x))(y)=0 wide "for" mu"-a.e." x in M.
  $
  Moreover, $L$ is bounded: since $f>=epsilon$ we have $abs(log f(x)-log f(y))<=1/epsilon abs(f(x)-f(y))<="Lip"(f)/epsilon d(x,y)$, so $0<=L<=B:="Lip"(f)\/epsilon$ (also on the diagonal, as $"lip" f<="Lip" f$). Fix such an $x$ and $r>0$. Since $r^2 bb(1)_(M without B_r (x))(y)<=d^2(x,y)$, we get
  $
    integral_(M without B_r (x)) L^2(x,y) dd(pi_(n,x))(y)<=B^2 pi_(n,x)(M without B_r (x))<=B^2/r^2 integral d^2(x,y) dd(pi_(n,x))(y)->0.
  $
  Therefore
  $
    limsup_(n->oo) integral L^2(x,y) dd(pi_(n,x))(y)&<=limsup_(n->oo) integral_(B_r (x)) L^2(x,y) dd(pi_(n,x))(y)+limsup_(n->oo) integral_(M without B_r (x)) L^2(x,y) dd(pi_(n,x))(y) \
    &<=sup_(y in B_r (x)) L^2(x,y).
  $
  Notice that $y|->L(x,y)$ is upper semicontinuous at $y=x$, since
  $
    limsup_(y->x) L(x,y)<="lip"(log f)(x)=("lip" f(x))/f(x)=L(x,x).
  $
  Letting $r arrow.b 0$ we thus get $limsup_(n->oo) integral L^2(x,y) dd(pi_(n,x))(y)<=L^2(x,x)$ for $mu$-a.e. $x in M$. As $0<=integral L^2(x,y) dd(pi_(n,x))(y)<=B^2$ and $mu$ is a probability measure, we may apply the reverse Fatou lemma:
  $
    abs(D^- "Ent"_m)^2 (mu)&<=limsup_(n->oo) integral integral L^2(x,y) dd(pi_(n,x))(y) dd(mu)(x)<=integral limsup_(n->oo) integral L^2(x,y) dd(pi_(n,x))(y) dd(mu)(x) \
    &<=integral L^2(x,x) dd(mu)(x)=integral ("lip" f)^2/f^2 f dd(m)=integral ("lip" f)^2/f dd(m).
  $
]

#Aussage("Kuwada-Lemma")[
  Let $f_0 in L^2(m)$ be a function s.t. $f_0>=0$ and $integral f_0 dd(m)=1$ and whose heat flow is given by $f_t in L^2(m)$ for any $t>=0$. Then $mu_t:=f_t m$ is an absolutely continuous curve in $cal(P)_2 (M)$ and
  $
    abs(dot(mu)_t)^2<=I(f_t)=integral abs(nabla f_t)_*^2/f_t dd(m) wide "for a.e." t>0
  $
] <Kuwada-Lemma>

#proof[
  See @ambrosio_calculus_2014[Lemma 6.1]. The idea goes back to @kuwada_duality_2010.
]

Thus, we can even show the following.

#lem[
  Let $"Ent"_m$ be $K$-convex. Then, for every $mu=f m in D("Ent"_m)$ with $f in L^2(m)$ we have
  $
    abs(D^- "Ent"_m)^2(mu)=I(f).
  $
] <SlopeIsFisher>

#proof[
  "$gt.eq$": Let $f_t$ be the heat flow from $f_0:=f$ and let $mu_t:=f_t m$. Then (because of @EntropyAndFisherInformation and @Kuwada-Lemma)
  $
    "Ent"_m (mu_0)-"Ent"_m (mu_t)=integral_0^t I(f_r) dd(r)>=1/2 integral_0^t I(f_r) dd(r)+1/2 integral_0^t abs(dot(mu)_r)^2 dd(r).
  $
  Using Cauchy-Schwarz:
  $
    >= 1/(2t)(integral_0^t sqrt(I(f_r)) dd(r))^2+1/(2 t)(integral_0^t abs(dot(mu)_r)dd(r))^2.
  $ 
  Then Young:
  $
    >=1/t (integral_0^t sqrt(I(f_r))dd(r))(integral_0^t abs(dot(mu)_r)dd(r))>=1/t (integral_0^t sqrt(I(f_r))dd(r)) w_2 (mu_0,mu_t)
  $
  Divide by $w_2 (mu_0,mu_t)$ and let $t->0$. The Fisher information $I$ is lower semicontinuous since $I(f)=8"Ch"(sqrt(f))$ and $"Ch"$ is. 

  "$<=$": In accordance to @RelaxedGradient choose Lipschitz $g_n->sqrt(f)$ in $L^2(m)$ with $"lip" g_n->abs(nabla sqrt(f))_*$ in $L^2(m)$. Make them bounded below by $epsilon_n>0$ and normalize them. Call the result $sqrt(f_n)$. @WithLipschitzFirst gives $abs(D^- "Ent"_m)^2(f_n m)<=4 integral ("lip"sqrt(f_n))^2 dd(m)->I(f)$. Since $f_n m->f m$ weakly (hence also in $w_2$ because $M$ is compact), lower semicontinuity of $abs(D^- "Ent"_m)$ gives the result.
]

With this, we can show the following.

#lem[
  If $"Ent"_m$ is $K$-convex, $abs(D^- "Ent"_m)^2$ is convex along linear interpolations $(1-t)mu_0+t mu_1$ in $cal(P)_2 (M)$.
] <SlopeIsConvex>

#proof[
  Let $mu_0,mu_1 in cal(P)_2 (M)$, $t in [0,1]$ and $mu_t:=(1-t)mu_0+t mu_1$. We have to show
  $
    abs(D^- "Ent"_m)^2 (mu_t)<=(1-t)abs(D^- "Ent"_m)^2 (mu_0)+t abs(D^- "Ent"_m)^2 (mu_1).
  $
  If the right hand side is $+oo$ there is nothing to show. Otherwise $abs(D^- "Ent"_m)(mu_i)<oo$, so in particular $mu_i=f_i m$ for $i=0,1$, and then $mu_t=f_t m$ with $f_t:=(1-t)f_0+t f_1$. Using @SlopeIsFisher it therefore suffices to show
  $
    I(f_t)<=(1-t)I(f_0)+t I(f_1).
  $

  *Step 1: The integrand is jointly convex.* Define $Phi:[0,oo) times [0,oo)->[0,oo]$ by
  $
    Phi(a,b):=cases(
      a^2\/b quad & "if" b>0,
      0 & "if" a=b=0,
      +oo & "if" a>0"," b=0.
    )
  $
  We claim that $Phi$ is convex and increasing in $a$. Monotonicity is clear. For convexity let $(a_0,b_0),(a_1,b_1)$ with $b_0,b_1>0$ (if $b_i=0$, then either $Phi(a_i,b_i)=oo$ and there is nothing to show, or $a_i=b_i=0$ and the claim reduces to the homogeneity $Phi(s a,s b)=s Phi(a,b)$). By Cauchy-Schwarz
  $
    ((1-t)a_0+t a_1)^2&=(sqrt((1-t)b_0) dot sqrt(1-t) a_0/sqrt(b_0)+sqrt(t b_1) dot sqrt(t) a_1/sqrt(b_1))^2 \
    &<=((1-t)b_0+t b_1)((1-t)a_0^2/b_0+t a_1^2/b_1).
  $
  Dividing by $(1-t)b_0+t b_1>0$ gives $Phi((1-t)a_0+t a_1,(1-t)b_0+t b_1)<=(1-t)Phi(a_0,b_0)+t Phi(a_1,b_1)$.

  *Step 2: Pointwise estimate.* We use two properties of the relaxed gradient from the last talk:
  - it is sublinear: $abs(nabla((1-t)f_0+t f_1))_*<=(1-t)abs(nabla f_0)_*+t abs(nabla f_1)_*$ $m$-a.e.,
  - it is local: $abs(nabla f)_*=0$ $m$-a.e. on ${f=0}$.
  By locality, $I(f)=integral Phi(abs(nabla f)_*,f) dd(m)$, where the set ${f=0}$ does not contribute. Using first that $Phi$ is increasing in $a$ and then Step 1, we get $m$-a.e.
  $
    Phi(abs(nabla f_t)_*,f_t)&<=Phi((1-t)abs(nabla f_0)_*+t abs(nabla f_1)_*,(1-t)f_0+t f_1) \
    &<=(1-t)Phi(abs(nabla f_0)_*,f_0)+t Phi(abs(nabla f_1)_*,f_1).
  $

  *Step 3: Integrate.* Integrating over $M$ yields $I(f_t)<=(1-t)I(f_0)+t I(f_1)$, which by @SlopeIsFisher is the claim.
]
