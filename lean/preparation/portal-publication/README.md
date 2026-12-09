# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Abbott et al.’s −1/8 conjecture for the mean product of sequential weak-measurement pointer positions

## Original statement

    Let $d,n\ge 1$ be integers. Let $P_1,\ldots,P_n$ be orthogonal projections on $\mathbb C^d$ and let $\psi\in\mathbb C^d$ be a unit vector. In measurement order, define the right-nested anticommutator by
    $$
    T_n=P_n,\qquad T_j=P_jT_{j+1}+T_{j+1}P_j\quad (1\le j<n),
    $$
    so that in the weak-measurement limit without post-selection the mean product of the pointer positions is
    $$
    M_n=2^{-(n-1)}\operatorname{Re}\langle\psi,T_1\psi\rangle.
    $$
    
    Is $M_n\ge -\tfrac18$ for every such dimension, sequence length, sequence of projections and initial state? For a density matrix $\rho$, Eq. (A42) gives $2^{-(n-1)}\operatorname{Tr}(T_1\rho)$. Linearity in $\rho$ and decomposition into pure states make the universal bounds for unit vectors and for density matrices equivalent.

## Source or original work

    Alastair A. Abbott, Ralph Silva, Julian Wechs, Nicolas Brunner, and Cyril Branciard, “Anomalous Weak Values Without Post-Selection”, arXiv:1805.09364v3 (12 September 2019). Journal citation: Quantum 3 (2019), 194, DOI 10.22331/q-2019-10-14-194. §4 “More measurements”, printed and PDF p. 5, right column, the paragraph beginning “Interestingly, by numerically minimising” immediately after Eq. (26). The general pointer formula is Appendix B, Eq. (A42), p. 14.

## Definitions and assumptions

    The system is finite-dimensional. Each projection satisfies $P_j^2=P_j=P_j^*$ and may have any rank. The initial pure state satisfies $\langle\psi,\psi\rangle=1$. Measurements are taken sequentially in the displayed order, in the weak regime and without post-selection.
