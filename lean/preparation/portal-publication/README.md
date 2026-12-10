# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Laneve–Wolf Conjecture 8 on dimension collapse in multivariate quantum signal processing

## Original statement

    Consider any finite segment $T(a,b)=A_m\widetilde W\cdots A_1\widetilde W$ of Protocol C and any input polynomial state $g_0$. Suppose that the input $g_0$ and output $g_m=Tg_0$ have effective dimension at most $2$, and that each intermediate state $g_j$ with $0<j<m$ has effective dimension greater than $2$.
    
    Must there exist fixed complex subspaces $H,H^\prime\subseteq\mathbb{C}^3$ of the same dimension $d\ge 2$, a fixed surjective linear isometry $U\colon H\to H^\prime$ that has a matrix in $SU(d)$ in some orthonormal bases of $H$ and $H^\prime$, and integers $k,h\ge 0$ satisfying the following identity?
    $$ T(a,b)x=a^k b^h Ux \qquad\text{for all } (a,b)\in\mathbb{T}^2,\ x\in H. $$

## Source or original work

    Lorenzo Laneve and Stefan Wolf, “On multivariate polynomials achievable with quantum signal processing”, Quantum 9, 1641 (2025), doi:10.22331/q-2025-02-20-1641, arXiv:2407.20823v2. §4.1, p. 8, Conjecture 8. Its proposed role in Conjecture 7 is discussed on pp. 8–9.

## Definitions and assumptions

    Let $\mathbb{T}=\{z\in\mathbb{C}:|z|=1\}$. A polynomial state is a vector $g(a,b)=\sum_{p,q\ge 0}v_{p,q}a^p b^q$ with finitely many nonzero $v_{p,q}\in\mathbb{C}^3$ and $\|g(a,b)\|_2=1$ on $\mathbb{T}^2$. Its effective dimension is $\dim_{\mathbb{C}}\operatorname{span}\{v_{p,q}:p,q\ge 0\}$.
    
    Protocol C uses $\widetilde W(a,b)=\operatorname{diag}(1,a,b)$ and signal-independent processing matrices $A_i\in SU(3)$. The state after $j$ steps is $g_j=A_j\widetilde W\cdots A_1\widetilde Wg_0$. Each step preserves the norm on $\mathbb{T}^2$. The empty product is the identity.
