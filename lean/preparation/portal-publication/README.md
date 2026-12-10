# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Manabe’s restricted amalgamation Nim conjecture (Conjecture 1)

## Original statement

    Consider the normal-play game of restricted amalgamation Nim on three piles of sizes $x,y,z\in\mathbb{Z}_{\ge 0}$. A move either strictly reduces one pile or amalgamates two piles that each contain at least two stones. An amalgamation puts their sum in either of the two selected coordinates, sets the other selected coordinate to zero, and leaves the third coordinate unchanged.
    
    Let $g(x,y,z)$ be the Grundy number of this game position, defined as the least nonnegative integer missing from the set of Grundy numbers of its legal options. Write $\oplus$ for bitwise XOR. Prove both implications for every $x,y,z,n\in\mathbb{Z}_{\ge 0}$.
    
    $$
    \begin{aligned}
    \text{(i)}\quad g(x,y,z)=2n
    &\ \Longrightarrow\ x\oplus y\oplus z\in\{2n,2n+1\},\\
    \text{(ii)}\quad g(x,y,z)=2n+1
    &\ \Longrightarrow\ x\oplus y\oplus z\in\{2n,2n+1\}.
    \end{aligned}
    $$

## Source or original work

    Hikaru Manabe, An Amalgamation Nim with Restriction, arXiv:2411.14488v1, 20 November 2024. §3, Conjecture 1(i)–(ii), p. 14 of arXiv:2411.14488v1. §2, Definitions 4–5, pp. 2–3. The six sets of options appear in (1)–(6) on p. 3.

## Definitions and assumptions

    The pile sizes $x,y,z$ and the index $n$ are nonnegative integers. Either selected pile may receive the sum in a legal amalgamation.
