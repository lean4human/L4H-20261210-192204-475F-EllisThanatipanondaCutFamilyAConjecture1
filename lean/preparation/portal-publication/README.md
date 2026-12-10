# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Ellis–Thanatipanonda Conjecture 1 on the nim-sequences of Family A cut games

## Original statement

    Let $X$ be a nonempty set of even natural numbers at least $4$, and write $\min X=2c$. Let $Y$ be empty or a nonempty set of odd natural numbers at least $5$. For the Family A cut-set $C=\{1,3\}\cup X\cup Y$, the conjecture asserts that each positive pile size $n$ satisfies
    
    $$G_C(n)=2\left\lfloor\frac{n-1}{2c}\right\rfloor+((n-1)\bmod 2).$$
    
    Starting at $n=1$, this is the sequence $(0,1)^c(+2)$. The pair $(0,1)$ repeats $c$ times in the first block, and each later block adds $2$ to each entry of the preceding block.

## Source or original work

    Paul Ellis and Thotsaporn Aek Thanatipanonda, The Arithmetic-Periodicity of cut for C = {1, 2c}, arXiv:2203.02457v1, Section 7, page 18.

## Definitions and assumptions

    In the partition game **cut**, each move selects a pile of size $n$ and replaces it with $d+1$ nonempty piles of sizes $h_0,\ldots,h_d$ summing to $n$, for some $d$ in the cut-set $C$ of positive integers. Under normal play, the last player to make a legal move wins. The nim-value $G_C(n)$ of a single pile is the least nonnegative integer missing from the set of legal option values $G_C(h_0)\oplus\cdots\oplus G_C(h_d)$, where $\oplus$ is bitwise xor.
