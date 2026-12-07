# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Egge’s Conjecture 10.9 on Fishburn permutations avoiding 2143 and 3124

## Original statement

    A permutation of length $n$ lists the integers $1,\ldots,n$ once each. It contains a classical pattern $\sigma$ if some subsequence has the same relative order as $\sigma$, and avoids $\sigma$ if it contains no such subsequence. A permutation $\pi$ is Fishburn if there are no indices $i,j$ with $1\le i$, $i+1<j\le n$, and $\pi_i=\pi_j+1<\pi_{i+1}$.
    
    Write $F_n(2143,3124)$ for the Fishburn permutations of length $n$ avoiding both $2143$ and $3124$. Write $S_n(231,4123)$ for the permutations of length $n$ avoiding both $231$ and $4123$.
    
    Egge's conjecture asserts that for every integer $n\ge1$,
    $$
    |F_n(2143,3124)|=|S_n(231,4123)|.
    $$

## Source or original work

    Eric S. Egge. Pattern-Avoiding Fishburn Permutations and Ascent Sequences. arXiv:2208.01484v1 (2022). DOI 10.48550/arXiv.2208.01484. §10, Conjecture 10.9 (p. 36). Fishburn permutations and classical avoidance are defined in §1 (pp. 1–3).

## Definitions and assumptions

    $n$ is a positive integer. Both classes consist of permutations of $1,ldots,n$. Each avoidance condition uses classical subsequences, and the first class also satisfies the Fishburn condition.
