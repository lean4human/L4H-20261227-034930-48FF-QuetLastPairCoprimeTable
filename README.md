# The first sixty-eight choices in Quet’s two-term coprimality rule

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

[Portal preparation and Lean input](lean/preparation/portal-publication/README.md)

## Original paper

Leroy Quet on a greedy permutation test using the sum of the last two terms

https://raw.githubusercontent.com/oeis/oeisdata/539e9c691cf8155b3c1aee211f57bd15f6acab75/seq/A124/A124653.seq

Paper 6b3071fde12f3bcc6364032c / 3 / root

SHA-256: 9c1fc8eefafedda0a1036163ff20cc4f384c8cab511abd47da66d258b2a79f9f

Leroy Quet, OEIS A124653, revision eleven, lines two through five, displayed terms and rule using the last two terms, with offset one on line ten.

%S A124653 1,2,3,5,4,9,13,8,7,15,11,16,27,43,10,53,21,32,59,49,6,25,31,14,45,61,
%T A124653 64,125,63,47,20,67,29,12,41,71,28,33,73,106,179,19,18,37,55,23,24,79,
%U A124653 103,26,81,107,94,201,295,62,17,83,40,123,163,22,185,69,127,56,183,239
%N A124653 a(1)=1. a(2)=2. a(n) = smallest positive integer not occurring earlier in the sequence such that every positive integer <= and coprime to (a(n-1)+a(n-2)) is also coprime to a(n).
