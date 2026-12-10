# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Czerwińska–Franco–Merino Conjecture 4.10 on Frobenius radial convexity and matrix monotonicity

## Original statement

    Let $n\ge 1$ be an integer and let $f:(0,\infty)\to\mathbb{R}$. Write $\mathcal P_n$ for the cone of complex Hermitian positive-definite $n\times n$ matrices, ordered by $A\preceq B$ when $B-A$ is positive semidefinite. Define $f(A)$ by applying $f$ to the eigenvalues of $A$ in a unitary diagonalization. Let $d_f(A,B)=\|f(A)-f(B)\|_F$, where $\|\cdot\|_F$ is the Frobenius norm.
    
    The function $f$ is **radially convex of order $n$** if every $A,C,B\in\mathcal P_n$ with $A\preceq C\preceq B$ satisfies
    $$
    d_f(A,C)\le d_f(A,B)
    \qquad\text{and}\qquad
    d_f(C,B)\le d_f(A,B).
    $$
    
    The function $f$ is **matrix monotone of degree $n$** if either $f(A)\preceq f(B)$ for every $A,B\in\mathcal P_n$ with $A\preceq B$, or $f(B)\preceq f(A)$ for every such pair.
    
    The conjecture asserts that for every $n$ and $f$ as above, radial convexity of order $n$ is equivalent to matrix monotonicity of degree $n$.

## Source or original work

    Malgorzata M. Czerwińska, Jose A. Franco, and Allan Merino, Towards a Characterization of Matrix Monotonicity via Radial Convexity, arXiv:2610.17393v1, 12 October 2026. DOI 10.48550/arXiv.2610.17393. §4, Conjecture 4.10, p. 17.

## Definitions and assumptions

    The Frobenius norm is $\|M\|_F=(\sum_{i,j}|M_{ij}|^2)^{1/2}$. Conjecture 4.10 quantifies over real-valued functions on $(0,\infty)$ without a differentiability assumption. The Lean representation uses $f:\mathbb{R}\to\mathbb{R}$ and evaluates $f$ on the positive spectra of the specified matrices.
