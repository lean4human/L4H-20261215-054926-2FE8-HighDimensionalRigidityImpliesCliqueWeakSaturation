# Weak saturation of minimally rigid graphs in higher dimensions

## Original statement

Suppose the rigidity matrix also has rank $m$ for every realization in general position, meaning every set of at most $d+1$ vertices has affinely independent images. Must it be possible to add all missing edges one at a time so that each new edge completes a new copy of $K_{d+2}$?

## Source or original work

Oren Dubin and Yuval Peled, on the structure of minimally weakly saturated graphs for cliques, arXiv 2612.01128, version one.

## Definitions and assumptions

Let $d\ge 3$ and $n\ge d+1$ be integers. For a simple graph $G$ on $n$ vertices put $m=dn-\binom{d+1}{2}$. The rigidity matrix of a realization $p$ in $\mathbb R^d$ has one row per edge $vw$, with blocks $p(v)-p(w)$ at $v$ and $p(w)-p(v)$ at $w$, and zeros elsewhere. Assume $G$ has $m$ edges and this matrix has rank $m$ whenever all coordinates of $p$ are algebraically independent over $\mathbb Q$.

[Portal preparation and Lean input](lean/preparation/portal-publication/README.md)

## Original paper

On the structure of minimally weakly saturated graphs for cliques

https://arxiv.org/pdf/2612.01128v1

File SHA-256: 51c21ee4707a66bd6eb135613aa00a86d2664fbfb0854def745dc75ebb2b794b

Introduction, page four, conjecture immediately after Theorem 1.5

We conjecture that for every d ≥ 3, a minimally d-rigid graph on at least d + 1
vertices is Kd+2-weakly saturated whenever every general-position realization in Rd is
infinitesimally rigid.
