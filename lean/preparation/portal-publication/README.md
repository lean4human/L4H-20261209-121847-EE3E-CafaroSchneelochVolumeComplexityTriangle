# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Triangle inequality for Cafaro–Schneeloch qubit volume complexity in the regular Bloch chart

## Original statement

    Consider a single pure-qubit Schrödinger evolution satisfying the assumptions below. For each segment $[u,v]$, the instantaneous accessed area at $t$ is the Fubini–Study area of the coordinate rectangle with opposite corners $(\theta(u),\phi(u))$ and $(\theta(t),\phi(t))$. The area density is $\sqrt{\sin^2\theta/16}$ in these coordinates. Let
    
    $$
    \overline V(u,v)=\frac{1}{v-u}\int_u^v V_u(t)\,dt,\qquad
    C(u,v)=\frac{V_{\max}(u,v)-\overline V(u,v)}{V_{\max}(u,v)},
    $$
    
    where $V_u(t)$ is that instantaneous area and $V_{\max}(u,v)$ is the area of the rectangle given by the separate ranges of $\theta$ and $\phi$ over $[u,v]$. The Lean target uses the infimum and supremum of each range for the bounds, which give the paper's minima and maxima when attained.
    
    For every such evolution and every admissible triple $a<b<c$, does
    
    $$
    C(a,c)\le C(a,b)+C(b,c)
    $$
    
    hold, with each of the three complexities evaluated using its own start time and normalization rectangle?

## Source or original work

    Carlo Cafaro and James Schneeloch, Invariance Properties of an Information Geometry-Based Complexity Measure in Qubit Dynamics, arXiv:2612.02111v1 (2026). §V.B.2, PDF p. 23, equation (115) and the paragraph immediately after it. Definition of the measure in §II, PDF pp. 2–4, equations (1), (3), and (6)–(13).

## Definitions and assumptions

    The state $\psi\colon\mathbb R\to\mathbb C^2$ is $C^1$ and normalized at every time. One continuous, pointwise Hermitian Hamiltonian $H\colon\mathbb R\to M_2(\mathbb C)$ satisfies $i\psi'(t)=H(t)\psi(t)$ for all $t$, in units $\hbar=1$. In the fixed computational basis, use $\theta(t)=2\arctan(|\psi_1(t)|/|\psi_0(t)|)$ and $\phi(t)=\arg\psi_1(t)-\arg\psi_0(t)$ from equation (3), with $0<\theta(t)<\pi$ and $0\le\phi(t)<2\pi$ for all $t$.
    
    The rays at $a,b,c$ are pairwise distinct, where two normalized vectors represent the same ray if they differ by a scalar of modulus $1$. Both coordinates vary on each of $[a,b]$, $[b,c]$, and $[a,c]$, and $V_{\max}$ is positive on each of those segments.
