# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Enciso–Finkel–González-López–Rodríguez Conjecture 3 on integer-energy eigenspaces of a nearest-neighbor spin chain

## Original statement

    Let $N\ge 2$ with $N\ne 3,4$ and let $n=2M+1$ be a positive integer, where $M$ is the spin. In the chain (5), each nonzero vector $v$ at an integer energy $E$, so that $Hv=Ev$, is of the form $v=\phi_k(s)$ from (42), with $k=E\in\{0,1,2,3\}$ and $s$ an allowed spin vector for that family.

## Source or original work

    A. Enciso, F. Finkel, A. González-López, and M. A. Rodríguez, A novel quasi-exactly solvable spin chain with nearest-neighbors interactions, arXiv:0704.3046v1, 23 April 2007. §3.1 (Example), conjecture 3 after Table 4, printed p. 24. Definitions in (5), (6), (35)–(37), and (42).

## Definitions and assumptions

    The real sites satisfy $\xi_1<\dots<\xi_N$ and the cyclic equations
    $$
    \xi_i=\frac{1}{\xi_i-\xi_{i-1}}+\frac{1}{\xi_i-\xi_{i+1}},
    \qquad
    H=\sum_{i=1}^N\frac{I-S_{i,i+1}}{(\xi_i-\xi_{i+1})^2}.
    $$
    Here indices are cyclic, $S_{ij}$ exchanges the spins at sites $i,j$, and $s,v$ belong to $\Sigma=(\mathbb C^n)^{\otimes N}$. If $T_\sigma$ moves the spin at site $i$ to site $\sigma(i)$, then
    $$
    \phi_k(s)=\frac{1}{N!}\sum_{\sigma\in\mathfrak S_N}
    P_k(\xi_{\sigma(1)},\xi_{\sigma(2)})T_\sigma s,
    $$
    with $P_0(x,y)=1$, $P_1(x,y)=x$, $P_2(x,y)=x^2+(N-1)xy$ and $P_3(x,y)=xy(x-y)+2x$. For $k=0,1$ the spin vector $s$ is arbitrary. For $k=2$, it must satisfy $S_{12}s=s$ and belong to $\Sigma'$. In the notation of (35), let $C_{ij}(s)$ be the coefficient of the unordered monomial $x_ix_j$ in
    $$
    \frac{1}{N!}\sum_{\sigma\in\mathfrak S_N}x_{\sigma(1)}x_{\sigma(2)}T_\sigma s.
    $$
    Membership in $\Sigma'$ means that $\sum_i C_{i,i+1}(s)$ is invariant under every site permutation. For $k=3$, the requirement is $S_{12}s=-s$. Footnote 1 on p. 5 excludes the special lengths $3$ and $4$.
