# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Egge’s Conjecture 10.5 on Fibonacci counts for Fishburn permutations avoiding pairs of patterns

## Original statement

    Write a permutation of $\{1,\ldots,n\}$ in one-line notation as $\pi=\pi_1\cdots\pi_n$. It is Fishburn if there are no indices $j,k$ with $1\le j<j+1<k\le n$, $\pi_j=\pi_k+1$ and $\pi_{j+1}>\pi_j$. A classical pattern occurs when some subsequence has the same relative order as that pattern. Let $F_n(\sigma_1,\ldots,\sigma_r)$ be the set of Fishburn permutations of length $n$ avoiding each of the listed classical patterns. Write $F_0=F_1=1$ and $F_m=F_{m-1}+F_{m-2}$ for $m\ge2$ for the Fibonacci numbers.
    
    Prove or disprove that for every integer $n\ge1$,
    $$
    |F_n(1324,1423)|=|F_n(1324,3124)|=F_{2n-2}.
    $$

## Source or original work

    Eric S. Egge, Pattern-Avoiding Fishburn Permutations and Ascent Sequences (2022), arXiv:2208.01484v1, Conjecture 10.5. The preceding paragraph reports checks through length 17. Propositions 7.12(vi) and 8.15(iv) enumerate the related classes using 321 in the place occupied by 1324 in this conjecture.

## Definitions and assumptions

    $n$ ranges over positive integers. The underlying permutations are exactly those of $1,ldots,n$. The Fishburn condition and classical avoidance are as defined above.
