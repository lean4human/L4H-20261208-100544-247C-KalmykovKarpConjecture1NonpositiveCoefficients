# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Kalmykov–Karp Conjecture 1 on nonpositive Turánian coefficients (p ≥ q)

## Original statement

    Let $p,q$ be nonnegative integers with $p\ge q$, and let $\mathbf a=(a_1,\ldots,a_p)$ and $\mathbf b=(b_1,\ldots,b_q)$ be positive real parameter vectors. Write $e_r$ for the elementary symmetric polynomial of degree $r$ in the entries of a vector, with $e_0=1$. Assume the consecutive inequalities of equation (12):
    
    $$\frac{e_{p-j}(\mathbf a)}{e_{q-j}(\mathbf b)}\le\frac{e_{p-j-1}(\mathbf a)}{e_{q-j-1}(\mathbf b)}\qquad(0\le j<q).$$
    
    Define the Gamma product ratio and the formal series from equation (10) by
    
    $$c(t)=\frac{\prod_{i=1}^{p}\Gamma(a_i+t)}{\prod_{j=1}^{q}\Gamma(b_j+t)},\qquad f(t;x)=\sum_{n=0}^{\infty}c(t+n)\frac{x^n}{n!}.$$
    
    For real shifts $\mu,\alpha,\beta$ the generalized Turánian of equation (9) is
    
    $$\Delta_f(\alpha,\beta;x)=f(\mu+\alpha;x)f(\mu+\beta;x)-f(\mu;x)f(\mu+\alpha+\beta;x)=\sum_{m=0}^{\infty}\delta_m x^m.$$
    
    In particular its finite coefficient is
    
    $$\delta_m=\sum_{k=0}^{m}\frac{c(\mu+\alpha+k)c(\mu+\beta+m-k)-c(\mu+k)c(\mu+\alpha+\beta+m-k)}{k!(m-k)!}.$$
    
    The nonpositive coefficient assertion of Conjecture 1 asks whether, for every real $\mu\ge1$, $\alpha,\beta\ge0$ with $\alpha\le\beta+1$, one has
    
    $$\delta_m\le0\qquad(m=0,1,2,\ldots).$$

## Source or original work

    S. I. Kalmykov and D. B. Karp, Log-concavity and Turán-type inequalities for the generalized hypergeometric function, arXiv:1611.06724v1 (21 November 2016). §3, Conjecture 1 (p. 6), extending Theorem 3, second paragraph (p. 5), with equations (9), (10), (12). Published in Analysis Mathematica 43 (2017), 567–580, DOI 10.1007/s10476-017-0503-z.

## Definitions and assumptions

    All parameter entries are strictly positive. Empty products equal $1$, so when $q=0$ condition (12) imposes no inequalities. All Gamma arguments in the displayed finite sum are positive. The coefficient is interpreted by the finite Cauchy sum, which is defined for every $p\ge q$, including when the series (10) diverges for nonzero $x$. The printed coefficient clause of Theorem 3 includes $\alpha\le\beta+1$ and integer $\alpha$. Conjecture 1 replaces the integer restriction with real nonnegative shifts at $\mu\ge1$. The displayed target retains $\alpha\le\beta+1$. Because the coefficient is symmetric in $\alpha,\beta$ (reindex the first Cauchy product by $k\mapsto m-k$), the universal assertion is equivalent to allowing every pair of nonnegative real shifts.
