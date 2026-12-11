# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Bosma–Dekking–Steiner’s conjecture on rounding continued fraction tails

## Original statement

    For each positive integer $k$, let $\alpha_k=(k+\sqrt{k^2+4})/2$ be the positive root of $\alpha_k^2=k\alpha_k+1$. Choose the unique positive real starting value $s_1$ for which the recurrence
    $$
    s_{n+1}=\frac{n^2}{s_n-kn+1}
    $$
    is defined and produces positive real terms for every $n\ge1$. Does the following identity hold for every $k\ge1$ and every $n\ge1$?
    $$
    \lfloor s_n\rfloor=\left\lfloor \alpha_k n-\frac{1+\alpha_k}{2\alpha_k-k}\right\rfloor
    $$

## Source or original work

    Bosma, Dekking, and Steiner’s conjecture as restated by Robbert Fokkink and Gandhar Joshi in On Cloitre’s hiccup sequences, Section Four, page eighteen, Conjecture Twenty following Equation Thirteen.

## Definitions and assumptions

    The parameter $k$ and the index $n$ range over the positive integers. Every $s_n$ is positive. The recurrence then forces $s_n-kn+1>0$ for every $n\ge1$. Equivalently, the same sequence is specified by positivity and the tail recurrence $s_n=kn-1+n^2/s_{n+1}$.
