# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Guo’s conjecture on subadditivity of the reduced function of partial negativity (Eq. (24))

## Original statement

    For any finite-dimensional bipartite density matrix $\rho_{AB}$, let $\rho_A=\operatorname{Tr}_B\rho_{AB}$ and $\rho_B=\operatorname{Tr}_A\rho_{AB}$ be its reduced density matrices. For a density matrix $\rho$, write $\delta_1(\rho)\ge\delta_2(\rho)$ for its two largest eigenvalues, counted with multiplicity, and define $\hat h(\rho)=\sqrt{\delta_1(\rho)\delta_2(\rho)}$. Is $\hat h$ subadditive, that is, does $$\hat h(\rho_{AB})\le\hat h(\rho_A)+\hat h(\rho_B)$$ hold for every such $\rho_{AB}$?

## Source or original work

    Yu Guo, Complete genuine multipartite entanglement monotone, Results in Physics 57 (2024), 107430. DOI: 10.1016/j.rinp.2024.107430. arXiv:2301.00334v3 (19 August 2025). arXiv:2301.00334v3, §III.B, equation (24), printed and PDF p. 5. The definition of the reduced function is in §III.A, pp. 4–5, and Table I, p. 5.

## Definitions and assumptions

    The local systems are finite-dimensional complex Hilbert spaces of arbitrary dimensions $d_A,d_B$. The joint state $\rho_{AB}$ is positive semidefinite and has trace one. The two reduced matrices are obtained by partial trace over the other factor. In dimension one, the convention for the missing second eigenvalue is $\delta_2=0$. The Lean target ranges over all natural dimensions, with the trace-one hypothesis excluding empty joint systems.
