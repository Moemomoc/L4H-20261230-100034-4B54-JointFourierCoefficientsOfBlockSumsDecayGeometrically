# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Decay of the joint Fourier coefficients of block sums in a random ordering of a finite abelian group

## Original statement

    Let $G$ be a finite abelian group of order $n$ and let $x_1,\dots,x_n$ be a uniformly random ordering of its elements. Split the positions $1,\dots,n$ into $r+1$ nonempty blocks $B_0,\dots,B_r$ of sizes $b_0,\dots,b_r$, put $U_i=\sum_{j\in B_i}x_j$ and let $R$ be a block of largest size. Suppose $n\ge 8$ and let $m=\min\left(\min_i b_i,\lfloor n/8\rfloor\right)$. Let $\chi_i$, for $i\ne R$, be characters of $G$ that are not all trivial. Then $$\left|\mathbb{E}\prod_{i\ne R}\chi_i(U_i)\right|\le\left(\frac34\right)^{m}.$$

## Source or original work

    Weiming Kong states this bound inside the proof of Lemma 1 in a 2026 arXiv preprint on Lev's conjecture and obtains it by pairing positions of one block with positions of the largest block and iterating a one pair estimate.

## Definitions and assumptions

    The blocks are arbitrary nonempty sets of positions that together contain every position exactly once. A character is a homomorphism from $G$ to the nonzero complex numbers. The reservoir block carries no character, and at least one other block carries a nontrivial one. No restriction is placed on the orders of the characters.
