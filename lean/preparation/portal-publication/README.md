# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Exact white-noise threshold for the four-outcome even-sign qubit POVM family

## Original statement

    Let $a_1,a_2,a_3>0$ with $\sum_{i=1}^3 a_i^2=1$, and let $\mathcal S=\{(+,+,+),(+,-,-),(-,+,-),(-,-,+)\}$, with entries interpreted as $\pm 1$. Write $S=a_1+a_2+a_3$. At both sites use the same qubit POVM with effects
    $$M_s=\frac14\left(I_2+\sum_{i=1}^3 a_i s_i\sigma_i\right),\qquad s\in\mathcal S,$$
    where $\sigma_i$ are the Pauli matrices. On the two-qubit singlet mixed with white noise of fraction $\eta=1-v$, where $0\le v\le1$, this gives the joint law
    $$P_v(s,t)=\frac{1-v\sum_{i=1}^3 a_i^2s_it_i}{16},\qquad s,t\in\mathcal S.$$
    
    Prove that $P_v$ can be reproduced using a shared two-qubit state and two independently projective-simulable local measurements if and only if $v\le v_*$, where
    $$
    v_*=\begin{cases}
    \displaystyle\frac{2}{S^2},& 2a_i\le S\text{ for every }i,\\[6pt]
    \displaystyle\frac{1}{a_k^2+(S-a_k)^2},& S\le 2a_k\text{ for some }k.
    \end{cases}
    $$
    The formulas agree when $S=2a_k$. The claimed critical white-noise fraction is $1-v_*$, with simulation possible at equality.

## Source or original work

    Sumit Rout, Pawel Horodecki and Some Sankar Bhattacharya. Robust Certification of Non-projective Qubit Measurements without Inputs. arXiv:2611.33559v1 (25 November 2026). §V, p. 9, paragraph beginning “While our covariance witness provides exact simulation thresholds,” restricted here to the family in §IV.C, p. 8, Eq. (35), and Appendix A.3, p. 13, Eq. (A30).

## Definitions and assumptions

    The simulator may choose any density operator $\rho$ on $\mathbb C^2\otimes\mathbb C^2$. At each site a projective-simulable measurement is a finite mixture of qubit projective measurements (PVMs). The four-label stochastic readout may depend on both the selected PVM and its outcome. The devices' random choices are independent of each other and jointly independent of the state. For local effects $A_s$ and $B_t$, reproduction means $\operatorname{Tr}[\rho(A_s\otimes B_t)]=P_v(s,t)$ for every pair of labels.
