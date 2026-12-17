# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Erdős’s single-jump conjecture for two-color hypergraph Ramsey thresholds

## Original statement

    Erdős conjectured that the only change in the asymptotic order of the threshold occurs at zero density. Is it true that for every $t\ge 3$, the following two conditions hold?
    
    - For each fixed $0<\alpha<1/2$, there are positive constants $c,C$ depending on $t,\alpha$ such that for all sufficiently large $n$,
      $$c(\log n)^{1/(t-1)}\le F^{(t)}(n,\alpha)\le C(\log n)^{1/(t-1)}.$$
    - At $\alpha=0$, there is no such two-sided bound by positive constant multiples of $(\log n)^{1/(t-1)}$ for all sufficiently large $n$.
    
    The limit variable is the vertex count $n\to\infty$. Each comparison fixes the density before taking this limit.

## Source or original work

    Paul Erdős, Problems and Results on Graphs and Hypergraphs: Similarities and Differences, in Mathematics of Ramsey Theory, Springer, 1990, printed pp. 21–22.

## Definitions and assumptions

    Fix an integer uniformity $t\ge 3$. For $n\ge 1$ and $0\le\alpha<1/2$, let $F^{(t)}(n,\alpha)$ be the least positive integer $m$ for which the edges of the complete $t$-uniform hypergraph on $[n]$ admit a red-blue coloring such that every $X\subseteq[n]$ with $|X|\ge m$ contains strictly more than $\alpha\binom{|X|}{t}$ edges of each color. Taking $m=n+1$ makes the condition vacuous.
    
    At $\alpha=0$, each such $X$ must contain both colors. Equivalently, $F^{(t)}(n,0)$ is the least $m$ for which some coloring avoids a monochromatic set of size $m$.
