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

## Source attribution

Authors: William Zhao

Location: Section 5, Table 4, first pair in the A006318 row and the conjecture sentence immediately below the table, printed and PDF page 21.

William Zhao posed the vincular enumeration and identified A006318. Jean-Luc Baril, Giulio Cerbai, Carine Khalil, and Vincent Vajnovszki established the classical enumeration in Section 3, Corollary 2 of arXiv:2004.01812v2. Every classical peak contains a consecutive peak in its spanning interval, so the specified vincular pair has the same stack output. Knuth’s classical output criterion then identifies the same sortable inputs.

Previous manuscript commit: `a7a685728d0e2c3b8866ed4ee49deed1b9bbf24b`

## 中文题名

Zhao 同时规避邻接模式 1-32 与 2-31 的栈排序类的施罗德数计数

## 中文题面

证明或否证，对每个正整数 $n$，均有
$$
\bigl|\operatorname{Sort}_n(\mathrm{SC}_{1\underline{32},\,2\underline{31}})\bigr|=R_{n-1},
$$
其中 $R_m$ 是 OEIS A006318 中下标为 $m$ 的大施罗德数，且 $R_0=1$、$R_1=2$、$R_2=6$。等价地，
$$
R_m=\sum_{k=0}^{m}\binom{m+k}{2k}\frac{1}{k+1}\binom{2k}{k}.
$$
表 4 印作 $S_n$，并链接到 A006318。这里把正整数长度 $n$ 的计数写成 $R_{n-1}$，长度为 $1$ 的唯一输入对应 $R_0$。这一约定与独立的猜想 3.30 中从零开始的施罗德数下标一致。

## 中文假设

设 $n$ 为正整数，输入为 $1,\ldots,n$ 的一个排列。输入从左至右读取，栈从顶到底读取。模式 $1\underline{32}$ 与 $2\underline{31}$ 的下划线要求一次出现中的后两项在栈内相邻。对按顺序出现的三项 $a,b,c$，当 $b,c$ 相邻时，两个模式分别对应 $a<c<b$ 与 $c<a<b$。

右贪心栈排序映射 $\mathrm{SC}_{1\underline{32},\,2\underline{31}}$ 在压入下一项后仍同时规避两个模式时执行压栈。否则将栈顶弹到输出，并重试同一输入项。输入耗尽后依次弹出栈内剩余各项。该映射的排序类 $\operatorname{Sort}_n$ 由输出规避经典模式 $231$ 的输入组成。也就是说，输出中不存在依次出现的三项 $a,b,c$ 满足 $c<a<b$，此处无相邻要求。

## 中文来源说明

William Zhao，《Stack-Sorting with Stacks Avoiding Vincular Patterns》，arXiv:2410.17057v1（2024），印刷页和 PDF 第 21 页，第 5 节表 4 的 A006318 行第一对及表后的猜想句。

## Mathematical value

A proof would give an exact count at every positive length for the sorting class of the right-greedy stack with these two vincular restrictions.

## 中文价值说明

本题形式化经典双禁型栈结果所导出的每个正整数长度上的精确计数。
