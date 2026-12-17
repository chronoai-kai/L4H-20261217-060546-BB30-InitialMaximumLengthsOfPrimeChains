# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Initial maximum lengths of prime chains

## Original statement

    For $b=1,\ldots,13$, prove that the maximum admissible lengths are $4, 57, 57, 421, 421, 1860, 1860, 24661, 24661, 380028, 380028, 2964603, 2964603$, respectively. Each value must be attained and bound every admissible length for its parameter.

## Source or original work

    Esteban Crespi de Valldaura, OEIS A181437, revision thirty five. The starting primes and the bound on successive gap changes follow the entry and its search rule.

## Definitions and assumptions

    For a positive integer $b$, call a finite list $p_0,\ldots,p_{t-1}$ admissible if it consists of strictly increasing primes, begins with $2,3$ and satisfies $|p_{i+2}+p_i-2p_{i+1}|\le b$ for every $0\le i<t-2$. Primes may be skipped. Length counts both starting terms.
