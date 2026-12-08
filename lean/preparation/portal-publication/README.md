# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    DeBrota, Fuchs and Stacey’s Conjecture 2 (first clause) on arbitrarily small orthocross MIC Gram entries

## Original statement

    For every $\varepsilon>0$ and every nonnegative integer $D$, is there a dimension $d>D$, an ordered orthonormal basis of $\mathbb{C}^d$ and two orthocross MIC indices $\alpha,\beta$ satisfying the following inequality?
    
    $$
    \lvert G_{\alpha\beta}\rvert<\varepsilon.
    $$

## Source or original work

    John B. DeBrota, Christopher A. Fuchs and Blake C. Stacey, The Varieties of Minimal Tomographically Complete Measurements, arXiv:1812.08762v5 (2020). DOI 10.1142/S0219749920400055. Section 3.2, p. 9, Conjecture 2, first clause.

## Definitions and assumptions

    Let $d$ be a positive integer and let $(u_j)_{j=1}^d$ be an ordered orthonormal basis of $\mathbb{C}^d$. Use the $d^2$ rank-one projectors $\Pi_\alpha$ onto $u_j$, $(u_j+u_k)/\sqrt{2}$ and $(u_j+i u_k)/\sqrt{2}$, with $1\le j<k\le d$ for the two cross families. The orthocross minimal informationally complete measurement (MIC) and its Gram matrix are defined by
    
    $$
    \Omega=\sum_{\gamma=1}^{d^2}\Pi_\gamma,\qquad
    E_\alpha=\Omega^{-1/2}\Pi_\alpha\Omega^{-1/2},\qquad
    G_{\alpha\beta}=\operatorname{tr}(E_\alpha E_\beta).
    $$
