# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    The first sixty-eight choices in Quet’s two-term coprimality rule

## Original statement

    For Quet’s sequence testing coprimality against the reduced residues of the last two terms’ sum, the ordered values $a(1),\ldots,a(68)$ are
    $$\begin{gathered}
    1, 2, 3, 5, 4, 9, 13, 8, 7, \\
    15, 11, 16, 27, 43, 10, 53, 21, 32, \\
    59, 49, 6, 25, 31, 14, 45, 61, 64, \\
    125, 63, 47, 20, 67, 29, 12, 41, 71, \\
    28, 33, 73, 106, 179, 19, 18, 37, 55, \\
    23, 24, 79, 103, 26, 81, 107, 94, 201, \\
    295, 62, 17, 83, 40, 123, 163, 22, 185, \\
    69, 127, 56, 183, 239
    \end{gathered}$$

## Source or original work

    Leroy Quet introduced the sequence in December 2006. Ray Chandler extended the table and gave the Mathematica program. The second calculation uses Michael De Vlieger’s factor test for Quet’s companion rule.

## Definitions and assumptions

    Set $a(1)=1$ and $a(2)=2$. For each integer $n\ge3$ put
    $$s=a(n-1)+a(n-2),\qquad R(s)=\{r\in\mathbb Z:1\le r\le s,\ \gcd(r,s)=1\}.$$
    Choose $a(n)$ to be the least positive integer $k$ absent from $a(1),\ldots,a(n-1)$ such that $\gcd(r,k)=1$ for every $r\in R(s)$. The bound $s$ applies only to $r$. An unused prime larger than $s$ always qualifies.
