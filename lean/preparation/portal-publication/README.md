# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Mathar’s penultimate-label count conjecture for OEIS A270236

## Original statement

    For a positive integer $n$, let $R_n$ be the set of all restricted-growth functions of length $n$, regarded as sequences of positive integers $(f(1),\ldots,f(n))$ satisfying
    $$
    f(1)=1,\qquad 1\le f(j)\le 1+\max_{1\le i<j} f(i)\quad(2\le j\le n).
    $$
    Let $T(n,p)$ be the total number of occurrences of the label $p$ over all such functions:
    $$
    T(n,p)=\sum_{f\in R_n}\#\{j:1\le j\le n,\ f(j)=p\}.
    $$
    Prove that for every integer $n>1$,
    $$
    T(n,n-1)=2+\frac{n(n-1)}{2}.
    $$

## Source or original work

    R. J. Mathar, OEIS A270236 (13 March 2016), FORMULA, first conjecture. The definition is in NAME and COMMENTS, and the length-two example is in EXAMPLE.

## Definitions and assumptions

    The target ranges over all natural numbers $n\ge 2$. Each position carrying the specified positive label contributes one to the count. The Lean enumeration starts with the empty word and prepends each new label between 1 and the previous maximum plus 1, so its lists store the functions in reverse chronological order.
