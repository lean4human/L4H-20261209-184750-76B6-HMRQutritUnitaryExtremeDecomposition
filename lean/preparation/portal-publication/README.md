# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Haagerup–Musat–Ruskai conjecture on decomposing equal-modulus qutrit channels

## Original statement

    Let $\alpha,\beta\in\mathbb C$ satisfy $|\alpha|=|\beta|=1/\sqrt2$, and let $\Phi_{\alpha,\beta}$ be the qutrit channel defined below. Does every such pair admit a unitary $U\in M_3(\mathbb C)$, a real $\lambda\in[0,1]$, and a complex-linear, unital, completely positive, trace-preserving map $\Psi\colon M_3(\mathbb C)\to M_3(\mathbb C)$ of Choi rank $3$ such that
    $$
    \Phi_{\alpha,\beta}(\rho)=\lambda U^*\rho U+(1-\lambda)\Psi(\rho)
    \qquad\text{for every }\rho\in M_3(\mathbb C),
    $$
    and $\Psi$ is an extreme point of the UCP set and also an extreme point of the CPT set?

## Source or original work

    Uffe Haagerup, Magdalena Musat and Mary Beth Ruskai, Extreme Points and Factorizability for New Classes of Unital Quantum Channels, arXiv:2006.03414v4 (2021). Annales Henri Poincaré 22 (2021), 3455–3496. DOI 10.1007/s00023-021-01071-y. §2.3.1, “Non-extreme cases,” final paragraph, arXiv pp. 7–8. Theorem 2.1 and Eq. (4), p. 5, define the channel.

## Definitions and assumptions

    Write $E_{ij}$ for the standard matrix units in $M_3(\mathbb C)$ and $A^*$ for conjugate transpose. The matrices and channel of Theorem 2.1 are
    $$
    \begin{aligned}
    A_1&=\alpha E_{11}+E_{23}, & A_2&=\beta E_{13}+E_{32},\\
    A_3&=-E_{12}-\overline\beta E_{31}, & A_4&=E_{21}+\overline\alpha E_{33},\\
    \Phi_{\alpha,\beta}(\rho)&=\tfrac12\sum_{k=1}^4 A_k^*\rho A_k.
    \end{aligned}
    $$
    UCP is the set of unital completely positive maps on $M_3(\mathbb C)$, and CPT is the set of completely positive trace-preserving maps on the same algebra. Extremality is taken with respect to real convex combinations in each set. The Choi rank is the rank of the Choi matrix. The Lean target expresses complete positivity by positive semidefiniteness of the unnormalized Choi matrix $C_\Psi$, with entries $(C_\Psi)_{(i,j),(k,l)}=(\Psi(E_{jl}))_{ik}$.
