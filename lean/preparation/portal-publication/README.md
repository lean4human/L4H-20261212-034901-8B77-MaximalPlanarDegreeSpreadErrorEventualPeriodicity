# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Eventual periodicity of the degree spread error in maximal planar graphs

## Original statement

    For each $\delta\in\{3,4,5\}$ and each $k\ge 0$, is the error $E_{\delta,k}(n)=\mathrm{MP}(n,\delta,k)-c_{\delta,k}n$ eventually periodic in the graph order $n$? Does each pair $(\delta,k)$ admit a natural number $N$ and a positive integer period $p$ such that both values are defined and the following equality holds for every $n\ge N$?
    $$
    E_{\delta,k}(n+p)=E_{\delta,k}(n).
    $$
    
    Theorem 1 gives $E_{\delta,k}(n)=O(\sqrt{n})$ for all admissible pairs. For $\delta=3$ and $k\ge 8$, Proposition 49 gives $\mathrm{MP}(n,3,k)=n$ on $4\le n\le k+4$ and $\mathrm{MP}(n,3,k)=n-2$ on $k+5\le n\le\left\lceil(3k+10)/2\right\rceil-1$.

## Source or original work

    Yair Caro, Riste Škrekovski and Christina Zarb, Spreads of degrees in maximal planar graphs – an exposition, arXiv:2610.11395v1 (2026). Problem 51, second question.

## Definitions and assumptions

    All graphs are finite and simple. A graph is maximal planar if it is planar and every addition of a missing edge destroys planarity. The order $n$ and window parameter $k$ are natural numbers, and $\delta\in\{3,4,5\}$ is the required minimum degree. Write $n_j(G)$ for the number of vertices of degree $j$ in $G$. Set
    $$
    \mathrm{sp}(G,k)=\max_{a\ge 0}\sum_{j=0}^{k} n_{a+j}(G),
    $$
    where $a$ ranges over the natural numbers. For each order $n$ admitting a maximal planar graph of minimum degree exactly $\delta$, let $\mathrm{MP}(n,\delta,k)$ be the minimum of $\mathrm{sp}(G,k)$ over all such graphs on $n$ vertices. The coefficients $c_{\delta,k}$ are those of Theorem 1 and Table 4.
    
    $$
    c_{3,k}=
    \begin{cases}
    \frac17 & k=0,\\
    \frac14 & k=1,\\
    \frac13 & k=2,\\
    \frac5{12} & k=3,\\
    \frac7{15} & k=4,\\
    \frac{k-2}{k+1} & 5\le k\le 8,\\
    \frac{k-4}{k-2} & k\ge 9.
    \end{cases}
    $$
    
    $$
    c_{4,k}=
    \begin{cases}
    \frac15 & k=0,\\
    \frac13 & k=1,\\
    \frac49 & k=2,\\
    \frac{k-1}{k+1} & k\ge 3,
    \end{cases}
    \qquad
    c_{5,k}=
    \begin{cases}
    \frac13 & k=0,\\
    \frac{k}{k+1} & k\ge 1.
    \end{cases}
    $$
