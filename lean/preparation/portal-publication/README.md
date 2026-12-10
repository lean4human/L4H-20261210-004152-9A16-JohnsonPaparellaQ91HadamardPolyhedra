# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Johnson–Paparella Question 9.1 on Hadamard-closed cones and polytopes

## Original statement

    For an invertible complex $n\times n$ matrix $S$ and $x\in\mathbb C^n$, write $M_x=SD_xS^{-1}$, where $D_x=\operatorname{diag}(x_1,\ldots,x_n)$. The Perron spectracone and spectratope of $S$ are
    $$
    \mathcal C(S)=\{x\in\mathbb C^n:M_x\ge0\},\qquad
    \mathcal P(S)=\{x\in\mathcal C(S):M_x e=e\},
    $$
    where $e$ is the all-ones vector and $M_x\ge0$ means that every entry is real and nonnegative.
    
    Let $n$ be any positive integer and $K\subseteq\mathbb C^n$ be closed under the Hadamard product $x\circ y=(x_i y_i)_{i=1}^n$. Do both assertions hold?
    
    1. If $K$ is a polyhedral cone, there exists an invertible complex $n\times n$ matrix $S$ with $K=\mathcal C(S)$.
    2. If $K$ is a polytope, there exists an invertible complex $n\times n$ matrix $S$ with $K=\mathcal P(S)$.

## Source or original work

    Charles R. Johnson and Pietro Paparella, Perron similarities and the nonnegative inverse eigenvalue problem, arXiv:2409.07682v4 (31 July 2025). §9, p. 27, Question 9.1, immediately after the lead-in citing Theorems 4.4 and 4.6.

## Definitions and assumptions

    For $a\in\mathbb C^n$ with $a\ne0$ and $b\in\mathbb R$, let
    $$
    H(a,b)=\left\{x\in\mathbb C^n:\operatorname{Re}\Bigl(\sum_{i=1}^n\overline{a_i}\,x_i\Bigr)\ge b\right\}.
    $$
    A polyhedron is an intersection of $m\ge1$ such half-spaces, a polytope is a bounded polyhedron, and a polyhedral cone is such an intersection with every $b=0$. Closure means $x\circ y\in K$ for all $x,y\in K$.
