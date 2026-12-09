# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Triangle inequality for the order-one coupling-based quantum Wasserstein distance with trace ground metric

## Original statement

    Let $n\ge1$ and write $P_u=uu^*$ for the rank-one projector of a unit vector $u\in\mathbb C^n$. Equip the pure states with the trace distance
    
    $$d_{\mathrm{tr}}(P_u,P_v)=\tfrac12\|P_u-P_v\|_1=\sqrt{1-|\langle u,v\rangle|^2}.$$
    
    For density matrices $\rho,\sigma$, a plan comprises finitely or countably many triples $(q_j,u_j,v_j)$ with positive weights summing to one, unit vectors, and marginals
    
    $$\sum_jq_jP_{u_j}=\rho,\qquad\sum_jq_jP_{v_j}=\sigma.$$
    
    Define $W_1^{d_{\mathrm{tr}}}(\rho,\sigma)=\inf_Q\sum_j q_j d_{\mathrm{tr}}(P_{u_j},P_{v_j})$, with the infimum over all such plans. Does
    
    $$W_1^{d_{\mathrm{tr}}}(\rho,\sigma)\le
    W_1^{d_{\mathrm{tr}}}(\rho,\tau)+W_1^{d_{\mathrm{tr}}}(\tau,\sigma)$$
    
    hold for every finite dimension and every triple of density matrices?
    
    Beatty and Stilck França ask for the triangle inequality on separable Hilbert spaces for $W_p^d$ with general pure-state ground metric $d$ and orders $1\le p\le\infty$. This target takes $p=1$ and the trace ground metric of Eq. (81). A counterexample to this instance also refutes the general assertion.

## Source or original work

    Emily Beatty and Daniel Stilck França, Order p quantum Wasserstein distances from couplings, arXiv:2402.16477v2 (11 March 2025). §III, p. 7, paragraph after Eq. (22) on the open triangle inequality. Definitions 8–9 and Eqs. (11)–(16), p. 6. The trace ground is §V B, Eq. (81), p. 17. See also Appendix C, p. 38. Journal DOI 10.1007/s00023-025-01557-z (Annales Henri Poincaré).

## Definitions and assumptions

    The states act on one common finite-dimensional complex Hilbert space. A density matrix is positive semidefinite with trace one, and $\|\cdot\|_1$ is the trace norm. The two marginal sums use the same weights. Lean represents countable plans using natural-number indices with nonnegative weights and permits zero padding for finite plans.
