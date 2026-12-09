# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Cyclic permutations avoiding a decreasing pattern in one-line notation and 1432 in every cycle rotation

## Original statement

    Let $a^\circ_{n,k}(1432)$ count permutations $\pi$ of $\{1,\ldots,n\}$ that consist of a single $n$-cycle, avoid $\delta_k=k(k-1)\cdots 21$ in the one-line word $\pi(1)\cdots\pi(n)$, and avoid $1432$ in every cyclic rotation of their cycle word. The cycle word is $(1,\pi(1),\ldots,\pi^{n-1}(1))$.
    
    Determine $a^\circ_{n,k}(1432)$ for all positive integers $n$ and $k$. The Lean target asks for the following candidate closed form for the enumeration, with $m=\max\{0,n-2\}$.
    
    $$
    a^\circ_{n,k}(1432)=
    \begin{cases}
    0 & k=1,\\
    \mathbf{1}_{\{n=1\}} & k=2,\\
    1+\left\lceil m^2/2\right\rceil & k=3,\\
    1 & k=4,\ n\le 2,\\
    2^{n-1}-\left\lceil 3m/2\right\rceil & k=4,\ n\ge 3,\\
    2^n+1-2n-\binom{n}{3} & k\ge 5.
    \end{cases}
    $$

## Source or original work

    Kassie Archer, Ethan Borsh, Jensen Bridges, Christina Graves and Millie Jeske, Pattern-restricted cyclic permutations with a pattern-restricted cycle form, arXiv:2408.15000v1 (2024). Section 4, Open Questions, p. 15, second question in the first paragraph, ending “with the exception of τ = 1432, which also remains open.” Section 3, p. 13, defines the counts and gives the equivalent representative τ = 1234.

## Definitions and assumptions

    Patterns are classical. An occurrence uses strictly increasing positions, with arbitrary gaps, and the selected values have the specified relative order. For $1432$ the four selected values $(a,b,c,d)$ satisfy $a<d<c<b$. All $n$ starting points of the directed cycle are tested, and each eligible permutation contributes once. The pattern of length one occurs in every nonempty word, and $\mathbf{1}_{\{n=1\}}$ equals one exactly when $n=1$. Take $\binom{n}{3}=0$ for $n<3$.
