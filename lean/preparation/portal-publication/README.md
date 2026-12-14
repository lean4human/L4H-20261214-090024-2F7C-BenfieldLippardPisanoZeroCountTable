# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Benfield–Lippard Conjecture 5.2 on the Pisano Zero-Count Table

## Original statement

    Fix an integer $a$ and define the $(a,-1)$-Fibonacci sequence by
    $$U_0=0,\qquad U_1=1,\qquad U_{j+2}=aU_{j+1}-U_j\quad(j\ge 0).$$
    For each integer modulus $d>1$, the Pisano period $\pi_a(d)$ is the least positive index at which the pair of consecutive residues returns to $(0,1)$ modulo $d$. Define the zero count
    $$\omega_a(d)=\#\{\,j:0\le j<\pi_a(d),\ d\mid U_j\,\}.$$
    For integer moduli $m,n>1$, set $\ell=\operatorname{lcm}(m,n)$. Benfield and Lippard conjecture the following four cases for $\omega_a(\ell)$.
    $$
    \begin{array}{c|cc}
     & \omega_a(m)=1 & \omega_a(m)=2\\
    \hline
    \omega_a(n)=1 & 1 & 2\\
    \omega_a(n)=2 & 2 & 2
    \end{array}
    $$

## Source or original work

    Brennan Benfield and Oliver Lippard, Connecting Zeros in Pisano Periods to Prime Factors of K-Fibonacci Numbers, arXiv:2407.20048v2, 30 January 2025. Section Five, printed pages fourteen and fifteen, Conjecture Five dot Two and Table Eight.

## Definitions and assumptions

    The same integer $a$ is used at both moduli and their least common multiple. The second recurrence coefficient is $-1$, so the map on consecutive residues is invertible for every modulus. The cycle starts at index zero. Table Eight states no parity condition on $a$, $m$, or $n$.
