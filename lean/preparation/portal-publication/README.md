# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Does the complete graph minimize the gate count for approximate unitary designs?

## Original statement

    For each graph $G$ in the sampling model below, write $m_G(q,t,\epsilon)$ for the least nonnegative gate count at which the ensemble is a multiplicative-error $\epsilon$-approximate unitary $t$-design. Set $m_G(q,t,\epsilon)=+\infty$ if no such count exists.
    
    Belkin, Allen, and Clark conjecture both of the following.
    
    1. For every $n\ge 2$, $q\ge 2$, $t\ge 1$, and $\epsilon>0$, and every simple graph $G$ on $n$ vertices with at least one edge, the complete graph $K_n$ obeys
       $$m_{K_n}(q,t,\epsilon)\le m_G(q,t,\epsilon).$$
    2. For every fixed $q\ge 2$, $t\ge 1$, and $\epsilon>0$, the complete graph obeys
       $$m_{K_n}(q,t,\epsilon)=\Theta(n\log n)\qquad (n\to\infty).$$
       Explicitly, there are constants $c,C>0$ and an integer $N\ge 2$, which may depend on $q,t,\epsilon$, such that for every $n\ge N$,
       $$c n\log n\le m_{K_n}(q,t,\epsilon)\le C n\log n.$$
    

## Source or original work

    Daniel Belkin, James Allen, and Bryan K. Clark, Apparent Universal Behavior in Second Moments of Random Quantum Circuits. arXiv version two, July twenty-fourth, twenty twenty-six. Section Three, subsection Five, page Nine, Conjecture Three.

## Definitions and assumptions

    The integers $n,q,t$ are the number of sites, the local Hilbert-space dimension, and the design order. Put $\mathcal H=(\mathbb C^q)^{\otimes n}$. At each gate, sample an edge of $G$ uniformly and, independently, draw a two-site unitary from normalized Haar measure on $\mathrm U(q^2)$. Apply this unitary to the two endpoints and the identity to the other sites. Draw all gate choices independently, with replacement, and compose them sequentially. With zero gates the circuit is the identity.
    
    Let $\mathcal T_{G,s}^{(t)}$ be the moment channel on operators on $\mathcal H^{\otimes t}$, taking the expectation of $\rho\mapsto (U^\dagger)^{\otimes t}\rho U^{\otimes t}$ over the product $U$ of $s$ gates. Define $\mathcal T_{\rm Haar}^{(t)}$ by the same formula with $U$ drawn from normalized Haar measure on $\mathrm U(q^n)$. The design condition is that both maps
    $$
    (1+\epsilon)\mathcal T_{\rm Haar}^{(t)}-\mathcal T_{G,s}^{(t)}
    \qquad\text{and}\qquad
    \mathcal T_{G,s}^{(t)}-(1-\epsilon)\mathcal T_{\rm Haar}^{(t)}
    $$
    are completely positive.
    
