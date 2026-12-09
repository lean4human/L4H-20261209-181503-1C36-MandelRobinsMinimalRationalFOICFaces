# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Minimal faces containing rational points in the fan of interlace certs (Mandel–Robins, Problem 3)

## Original statement

    For each $j\in J_n$, define the interlace functional $I_j$ and the interlace number $L$ by
    $$I_j(x)=-\sum_{k=1}^{m}\cos\!\left(\frac{2\pi jk}{n}\right)x_k,\qquad L(x)=\max_{j\in J_n}I_j(x).$$
    For every nonempty $S\subseteq J_n$, write $F_S=\{x:\forall s\in S,\ I_s(x)=L(x)\}$ for the corresponding closed face of the fan of interlace certs. For each positive divisor $d\mid n$, let
    $$O_d=\{j\in J_n:n/\gcd(n,j)=d\}.$$
    Thus $O_d$ consists of the indices for which $e^{2\pi i j/n}$ has order $d$. A rational polynomial is interlace rational when $L(x)\in\mathbb{Q}$.
    
    Establish the following for every $n\ge 2$.
    
    1. For every nonempty $S\subseteq J_n$, the face $F_S$ contains a nonzero rational point if and only if $S\cap O_d=\varnothing$ for some $d\mid n$.
    2. The faces minimal by inclusion among those containing a nonzero rational point are exactly $F_{J_n\setminus O_d}$, for $d\mid n$. In certificate indices, for each nonempty $S\subseteq J_n$, $F_S$ has a nonzero rational point and no $F_T$ with $S\subsetneq T\subseteq J_n$ has one if and only if $S=J_n\setminus O_d$ for some $d\mid n$.
    3. For every $d\mid n$ and every nonzero rational point $x\in F_{J_n\setminus O_d}$, one has $I_j(x)<L(x)$ for all $j\in O_d$ and $L(x)\in\mathbb{Q}$. In particular, every minimal face contains a nonzero interlace rational polynomial.

## Source or original work

    Arnaldo Mandel and Sinai Robins, Dragging the roots of a polynomial to the unit circle, arXiv:1908.03208v3 (19 September 2019). §10, Problem 3, printed p. 56 (PDF p. 56), both the minimal-face classification and the existence question.

## Definitions and assumptions

    Fix an integer $n\ge 2$ and write $m=\lfloor n/2\rfloor$, $J_n=\{0,\ldots,m\}$. Work in the real trim palindromic space of darga $n$. In the paper’s $\sigma$-basis, $x=(x_1,\ldots,x_m)\in\mathbb{R}^{m}$ represents $p(t)=\sum_{k=1}^{m}x_k(t^k+t^{n-k})$, with $t^{m}+t^{n-m}=2t^m$ if $n=2m$. A rational point has all $x_k\in\mathbb{Q}$. Only nonzero rational points count when testing whether a face contains a rational point, since every closed fan face contains the origin.
