# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Ahanjideh–Ekim–Yıldız Conjecture 6.4 on the maximum size of triangle-free graphs

## Original statement

    For every pair of integers $d\ge 2$ and $m\ge 1$, let $f_{\mathcal M}(d,m)$ be the maximum number of edges of a finite triangle-free simple undirected graph with maximum degree at most $d$ and matching number at most $m$. Write $m=kZ(d)+r$, where $k,r$ are nonnegative integers and $0\le r<Z(d)$. The conjecture asserts that
    
    $$
    f_{\mathcal M}(d,m)=
    \begin{cases}
    dm+k\lfloor d/2\rfloor, & r<d,\\
    dm+k\lfloor d/2\rfloor+r-d+1, & r\ge d.
    \end{cases}
    $$

## Source or original work

    Milad Ahanjideh, Tınaz Ekim, and Mehmet Akif Yıldız. Maximum size of a triangle-free graph with bounded maximum degree and matching number. arXiv:2207.02271v1, 2022. Conjecture 6.4 is stated on page 20.

## Definitions and assumptions

    A matching is a set of edges with pairwise disjoint endpoints. The matching number is the largest number of edges in a matching. A perfect matching covers every vertex. A nonempty graph is factor-critical if deleting any one vertex leaves a graph with a perfect matching.
    
    For each $d\ge 2$, $Z(d)$ is the least matching number of a finite triangle-free factor-critical simple graph that is $d$-regular when $d$ is even and almost $d$-regular when $d$ is odd. In the almost $d$-regular case, exactly one vertex has degree $d-1$ and every other vertex has degree $d$.
