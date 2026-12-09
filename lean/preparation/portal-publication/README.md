# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Karp–Sitnik Conjecture 1 on the Luke Lower Bound under a Positive Sum of Parameter Gaps

## Original statement

    Let $q$ be a positive integer, let $a_1,\ldots,a_q,b_1,\ldots,b_q$ be positive real numbers with $\sum_{i=1}^q(b_i-a_i)>0$, and let $\sigma>0$. Is the following inequality valid for every real $x$ with $-1<x<1$ and $1+x\prod_{i=1}^q(a_i/b_i)>0$?
    $$
    \frac{1}{\left(1+x\prod_{i=1}^q(a_i/b_i)\right)^\sigma}
    <
    {}_{q+1}F_q(\sigma,a_1,\ldots,a_q;\,b_1,\ldots,b_q;\,-x).
    $$
    
    Theorem 3 states (23) for $x>-1$. This question takes the restriction of Conjecture 1 to the interval where the defining series converges and to a positive base for the real power.

## Source or original work

    D. Karp and S. M. Sitnik, Inequalities and monotonicity of ratios for generalized hypergeometric function, arXiv:math/0703084v2 (11 November 2008), Journal of Approximation Theory 161 (2009), 337–352. DOI 10.1016/j.jat.2008.10.002. §5, Conjecture 1 (PDF and printed p. 14). It refers to Theorem 3, equation (23), on p. 6. The defining series is equation (1) on p. 1.

## Definitions and assumptions

    Use the rising factorial $(u)_n=\prod_{j=0}^{n-1}(u+j)$, with $(u)_0=1$. The hypergeometric value is the sum of the convergent real series
    $$
    {}_{q+1}F_q(\sigma,a_1,\ldots,a_q;\,b_1,\ldots,b_q;\,-x)
    =\sum_{n=0}^{\infty}
    \frac{(\sigma)_n\prod_{i=1}^q(a_i)_n}{n!\prod_{i=1}^q(b_i)_n}(-x)^n.
    $$
    The Lean target explicitly assumes summability. It quantifies over natural $q$, with $q=0$ excluded by the positive-sum condition.
