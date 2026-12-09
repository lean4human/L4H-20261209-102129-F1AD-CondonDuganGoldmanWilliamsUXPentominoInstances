# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Condon–Dugan–Goldman–Williams conjecture on the U and X pentomino instance sequences

## Original statement

    The U and X pentominoes have the same instance sequence. For every integer $N\ge 1$,
    
    $$
    a_{U,N}=a_{X,N}.
    $$

## Source or original work

    D. M. Condon, Eli B. Dugan, Laney M. Goldman and Emily R. Williams, Polyomino Density, arXiv:2608.29231v1 (29 August 2026). §10, first paragraph (p. 34), final sentence displaying the U and X shapes. The definitions of density and instances are in §1 (p. 3) and §2.1 (p. 4).

## Definitions and assumptions

    Identify unit square cells with points of $\mathbb Z^2$. A polyomino is a nonempty finite set of cells connected by shared edges. Fix the two shapes shown below.
    
    $$
    U=\{(0,0),(-1,0),(1,0),(-1,1),(1,1)\},\qquad X=\{(0,0),(-1,0),(1,0),(0,-1),(0,1)\}.
    $$
    
    For $p\in\{U,X\}$ and a board $P$, an instance is a translate $p+v\subseteq P$ with $v\in\mathbb Z^2$. Count distinct translation vectors in the stated orientation. Instances may overlap. For $N\ge 1$, let $a_{p,N}$ be the least number of cells in a polyomino $P$ containing at least $N$ such instances.
