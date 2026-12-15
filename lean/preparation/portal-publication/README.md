# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Schröder enumeration for Zhao’s stack avoiding the vincular patterns 1-32 and 2-31

## Original statement

    Prove or disprove that for every positive integer $n$,
    $$
    \bigl|\operatorname{Sort}_n(\mathrm{SC}_{1\underline{32},\,2\underline{31}})\bigr|=R_{n-1},
    $$
    where $R_m$ is the large Schröder number at index $m$ in OEIS A006318, with $R_0=1$, $R_1=2$ and $R_2=6$. Equivalently,
    $$
    R_m=\sum_{k=0}^{m}\binom{m+k}{2k}\frac{1}{k+1}\binom{2k}{k}.
    $$
    Table 4 prints $S_n$ and links A006318. The displayed conjecture spells out the alignment of the sequence with positive input lengths. The unique input of length $1$ contributes $R_0$. The table's $S_n$ is off by one under the zero-based Schröder indexing used in the paper's Conjecture 3.30.

## Source or original work

    William Zhao, Stack-Sorting with Stacks Avoiding Vincular Patterns, arXiv:2410.17057v1 (2024), Section 5, Table 4, page 21.

## Definitions and assumptions

    Let $n$ be a positive integer and let the input be a permutation of $1,\ldots,n$. Read the input left to right and the stack top to bottom. The underlines in $1\underline{32}$ and $2\underline{31}$ require the last two entries of an occurrence to be adjacent in the stack. For a triple of stack entries $a,b,c$ in order with $b,c$ adjacent, the patterns occur when $a<c<b$ and $c<a<b$, respectively.
    
    The right-greedy stack-sorting map $\mathrm{SC}_{1\underline{32},\,2\underline{31}}$ pushes the next input entry whenever the resulting stack avoids both patterns. Otherwise it pops the top to the output and retries the same input entry. When the input is exhausted, it pops the remaining entries to the output. Its sorting class $\operatorname{Sort}_n$ consists of inputs whose output avoids classical $231$, so it has no triple in output order with values $a,b,c$ satisfying $c<a<b$. The output condition has no adjacency requirement.
