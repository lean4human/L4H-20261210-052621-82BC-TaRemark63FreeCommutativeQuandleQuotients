# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Ta’s Remark 6.3 on Quotients of Free Commutative Quandles

## Original statement

    For every finite set $X$ with $|X|\ge 4$, let $F(X)$ be the free commutative quandle on $X$. Do there exist surjective quandle homomorphisms
    $$
    F(X)\twoheadrightarrow D(1)
    \qquad\text{and}\qquad
    F(X)\twoheadrightarrow D(3),
    $$
    where $D(1)$ and $D(3)$ are the two non-medial commutative quandles of order $81$ identified in §3.1.1 of Ta’s paper?

## Source or original work

    Lực Ta, On medial Latin quandles and affine modules, arXiv:2602.08875v2 (13 July 2026). DOI 10.48550/arXiv.2602.08875. §6.2, Remark 6.3, printed and PDF p. 12. The two quotients are conjectured for finite n ≥ 4. Corollary 6.2 on the same page supplies the preceding finite-rank context. The named quandles are identified in §3.1.1, p. 5.

## Definitions and assumptions

    A commutative quandle has a symmetric binary operation. Freeness means that every map from $X$ to any commutative quandle extends uniquely to a quandle homomorphism from $F(X)$.
    
    In the coordinate model of $D(1)$, for $x=(a,b,c,d)$ and $y=(a^{\prime},b^{\prime},c^{\prime},d^{\prime})$ in $(\mathbb{Z}/3\mathbb{Z})^4$, use the formula
    $$
    L_1(x,y)=\bigl(a+a'+(bc'-cb')(d-d'),\,b+b',\,c+c',\,d+d'\bigr).
    $$
    The quandle operation is $x *_1 y=L_1(-x,-y)$.
    
    For $D(3)$, take $x=(a,b,c)$ and $y=(a^{\prime},b^{\prime},c^{\prime})$ in $(\mathbb{Z}/3\mathbb{Z})^2\times\mathbb{Z}/9\mathbb{Z}$ and use
    $$
    L_3(x,y)=\bigl(a+a',\,b+b',\,c+c'+3(\bar a\bar b'-\bar b\bar a')(c-c')\bigr).
    $$
    Here the bar lifts a residue modulo $3$ to its representative in $\{0,1,2\}$, viewed modulo $9$. The quandle operation is $x *_3 y=L_3(5x,5y)$, with multiplication by $5$ taken coordinatewise.
