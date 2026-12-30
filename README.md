# Decay of the joint Fourier coefficients of block sums in a random ordering of a finite abelian group

## Original statement

Let $G$ be a finite abelian group of order $n$ and let $x_1,\dots,x_n$ be a uniformly random ordering of its elements. Split the positions $1,\dots,n$ into $r+1$ nonempty blocks $B_0,\dots,B_r$ of sizes $b_0,\dots,b_r$, put $U_i=\sum_{j\in B_i}x_j$ and let $R$ be a block of largest size. Suppose $n\ge 8$ and let $m=\min\left(\min_i b_i,\lfloor n/8\rfloor\right)$. Let $\chi_i$, for $i\ne R$, be characters of $G$ that are not all trivial. Then $$\left|\mathbb{E}\prod_{i\ne R}\chi_i(U_i)\right|\le\left(\frac34\right)^{m}.$$

## Source or original work

Weiming Kong states this bound inside the proof of Lemma 1 in a 2026 arXiv preprint on Lev's conjecture and obtains it by pairing positions of one block with positions of the largest block and iterating a one pair estimate.

## Definitions and assumptions

The blocks are arbitrary nonempty sets of positions that together contain every position exactly once. A character is a homomorphism from $G$ to the nonzero complex numbers. The reservoir block carries no character, and at least one other block carries a nontrivial one. No restriction is placed on the orders of the characters.

[Portal preparation and Lean input](lean/preparation/portal-publication/README.md)

## Original paper

On Lev's conjecture on random partial sums in finite abelian groups

https://arxiv.org/pdf/2612.33544v1

Paper 6b335e97735b7ec69de28586 / 13 / root

SHA-256: 30f7a7a938ab5f87a97e87a5f21339713e4330844a0919084c99f50be8e5bac9

Section 2 Joint block-sum estimates, page 2, proof of Lemma 1, final paragraph, sentence beginning Iterating the conditional estimate

For (2), use Fourier inversion on $G^r$. In any nontrivial character tuple, some non-reservoir block $j$ carries a nontrivial character $\chi$; the reservoir carries the trivial character. Pick $m$ disjoint pairs of positions in advance, one position in $j$ and one in $R$ in each pair. Conditional on the unordered pair values and all unpaired entries, the orientations of the pairs are independent fair swaps. The absolute value of the Fourier coefficient is at most $$\mathbb{E}\prod_{i=1}^{m}\left|\frac{\chi(a_i) + \chi(b_i)}{2}\right|,$$ where $a_i, b_i$ are the two values in pair $i$. Now expose the pairs alone in sequence, without conditioning on unpaired entries or future pairs. After the preceding pairs have been exposed, the current ordered pair is uniform without replacement from a remaining subset $A$ of $G$ of size $M \ge 3n/4$. Orthogonality of a nontrivial character gives $$\left|\sum_{a \in A} \chi(a)\right| \le n - M \le M/3.$$ Thus $$\mathbb{E}\left[\Re(\chi(a_i)\overline{\chi(b_i)}) \mid \text{earlier pairs}\right] = \frac{|\sum_A \chi|^2 - M}{M(M - 1)} \le \frac{M/9 - 1}{M - 1} \le \frac{1}{9}.$$ The conditional second moment of $|(\chi(a_i) + \chi(b_i))/2|$ is at most $5/9$. Its conditional first moment is therefore at most $\sqrt{5}/3 < 3/4$. Iterating the conditional estimate bounds every nontrivial Fourier coefficient by $(3/4)^m$. Fourier inversion averages these coefficients over $n^r$ characters, so the error is at most $(3/4)^m$; the trivial coefficient contributes $n^{-r}$. The argument uses no restriction on the orders of the characters.
