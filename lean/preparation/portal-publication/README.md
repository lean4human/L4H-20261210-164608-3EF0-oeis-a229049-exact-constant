# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Le Duy Phuc’s exact leading constant conjecture for OEIS A229049

## Original statement

    For each natural number $n$, define
    $$
    a_n=\sum_{k=0}^{n}\prod_{j=0}^{5}\binom{n+jk}{k}.
    $$
    Let
    $$
    P(d)=(d-1)^6-46656d^5
    $$
    and
    $$
    \begin{aligned}
    Q(r)={}&231928233984r^{12}-43486543872r^{10}-43694161920r^8\\
    &+8414167040r^6+1199808000r^4+521166720r^2-141420761.
    \end{aligned}
    $$
    Prove that $P$ has exactly one real root $d>1$ and that $Q$ has exactly one positive real root $r$. For every pair $d,r$ satisfying these root conditions, prove that
    $$
    \lim_{\substack{n\to\infty\\ n\in\mathbb{N}}}\frac{n^{5/2}a_n}{d^n}=\frac{r}{\pi^{5/2}}.
    $$

## Source or original work

    Le Duy Phuc, OEIS A229049, conjecture dated 27 November 2026. FORMULA, Le Duy Phuc’s entry beginning “Conjecture: in the asymptotic formula above”. The first formula defines the sequence, and the preceding Vaclav Kotesovec entry specifies its growth rate and asymptotic scale.

## Definitions and assumptions

    The summation index is a natural number, and the root conditions are over the reals.
