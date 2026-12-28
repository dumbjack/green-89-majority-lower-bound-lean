# Ben Green Open Problem 89 (Majority Lower Bound)

## Overview & Original Problem
Ben Green's Open Problem 89 asks for the optimal codimension bound $B(\varepsilon)$ such that for every subset $A \subseteq \mathbb{F}_2^n$ (with $n > B(\varepsilon)$), there exists a positive-dimensional linear subspace $V \le \mathbb{F}_2^n$ of codimension at most $B(\varepsilon)$ whose density on every hyperplane $W \le V$ differs from its density on $V$ by at most $\varepsilon$.

This repository formalizes the linear lower bound variant (`Green89.green_89.variants.majority_lower_bound`): there exists an absolute constant $c > 0$ (explicitly $c = 1/192$ in `Solution.lean`) such that for arbitrarily small $\varepsilon > 0$ and suitable odd ambient dimension $n$, the strict majority set
$$A = \left\{x \in \mathbb{F}_2^n : n < 2 |\{i \in \mathrm{Fin}\, n : x_i = 1\}|\right\}$$
forces every $\varepsilon$-codimension-one-stable linear subspace $V \le \mathbb{F}_2^n$ to have codimension at least $c / \varepsilon$.

## Formalized Statement(s)
Target declaration(s) adapted verbatim from [`google-deepmind/formal-conjectures`](https://github.com/google-deepmind/formal-conjectures/blob/017f9f77ee753c7a00de0171c9f73a19832b4e89/FormalConjectures/GreensOpenProblems/89.lean) (commit `017f9f77ee753c7a00de0171c9f73a19832b4e89`):
- `Green89.green_89.variants.majority_lower_bound`

Shared definitions:
- `𝔽`, `𝔽₂`, `Green89.subspaceDensity`, `Green89.IsCodimOneStable`

- **Scope**: Full proof of the target solved variant `Green89.green_89.variants.majority_lower_bound`.
- **Conditionality**: Unconditional (depends only on Lean's standard axioms `[propext, Classical.choice, Quot.sound]`).

## Mathematical Sources & Existing Formalizations
- **Original Proof**: Siddharth Iyer and Michael Whitmeyer, *Searching for Regularity in Bounded Functions*, arXiv:2207.13312 (2023), Lemma 4.11; reported in Ben Green, *100 Open Problems*, Problem 89.
- **Upstream Statement**: `google-deepmind/formal-conjectures`, `FormalConjectures/GreensOpenProblems/89.lean` (commit `017f9f77ee753c7a00de0171c9f73a19832b4e89`).
- **Existing Lean Formalizations**: None known for `Green89.green_89.variants.majority_lower_bound` at upstream commit `017f9f77ee753c7a00de0171c9f73a19832b4e89`.

## Proof Strategy
`Solution.lean` proves `Green89.green_89.variants.majority_lower_bound` with explicit constant $c = 1/192$ via an elementary linear-algebraic and combinatorial argument:
1. **Coordinate-hyperplane stability bound (`stability_weight_bound`)**: For every coordinate $i \in I_1$ not identically zero on $V$, the kernel $W_i = \{x \in V : x_i = 0\}$ is a codimension-one subspace of $V$ with $|V| = 2|W_i|$. Summing $\mu_V(A) - \mu_{W_i}(A) \le \varepsilon$ over all $i \in I_1$ and swapping summation yields
   $$\frac{1}{|V|} \sum_{x \in V} \max(2\,\mathrm{wt}(x) - n, 0) \le n\varepsilon.$$
2. **Projection onto independent coordinates (`exists_coord_equiv`, `sum_max_weight_over_cube`)**: Extracting a basis of $V^*$ from the coordinate projections yields a subset $P \subseteq \mathrm{Fin}\,n$ of size $d = \dim(V)$ such that $V \to \mathbb{F}_2^P$ is bijective. Since $\mathrm{wt}_P(x) \le \mathrm{wt}(x)$ for all $x \in V$, the expectation over $V$ is bounded below by the exact binomial sum over $\mathbb{F}_2^d$.
3. **Telescoping tail identity & central binomial lower bound (`choose_tail_sum`, `central_binom_sq_bound`, `choose_tail_lower`, `codim_lower_from_stability`)**: Shifting $\max(2j - n, 0) \ge \max(2j - d, 0) - (n - d)$, evaluating $\sum_{j > d/2} (2j - d)\binom{d}{j} = d\binom{d-1}{\lfloor d/2 \rfloor}$ by telescoping, and applying the inductive inequality $16^r \le (4r + 1)\binom{2r}{r}^2$ gives $\sqrt{d}/4 \le n\varepsilon + (n - d)$.
4. **Parameter choice**: Taking $\varepsilon = 1/(24M) < \delta$ and odd $n = 2M^2 + 1$ forces $n - d \ge M/8 = (1/192)/\varepsilon$.

## Reproduction
- **Lean toolchain**: `leanprover/lean4:v4.36.0`
- **Mathlib revision**: `fc4f59e577feb1a4956671bc04ac18aaaf8cd842`

```bash
lake build Challenge Solution
```

## Attribution & AI Disclosure
Hong Haomiao (@dumbjack) directed the project, established the research selection criteria and maintains the repository. Gemini Neon generated and refined the Lean formalization. The proof was mechanically checked using Lean 4 and Mathlib. No independent human review of the mathematical proof is claimed.

## License
Apache-2.0 (see `LICENSE`).
