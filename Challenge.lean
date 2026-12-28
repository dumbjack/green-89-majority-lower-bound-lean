module

public import Mathlib

@[expose] public section

abbrev 𝔽 (p n : ℕ) := Fin n → ZMod p

abbrev 𝔽₂ (n : ℕ) := 𝔽 2 n

namespace Green89

variable {n : ℕ}

/-- The proportion of the points of the linear subspace $V$ that lie in $A$. -/
noncomputable def subspaceDensity (A : Set (𝔽₂ n)) (V : Submodule (ZMod 2) (𝔽₂ n)) : ℝ :=
  ((V : Set (𝔽₂ n)) ∩ A).ncard / ((V : Set (𝔽₂ n)).ncard : ℝ)

/-- Restricting to any hyperplane of $V$ changes the density by at most $\varepsilon$. -/
def IsCodimOneStable (A : Set (𝔽₂ n)) (V : Submodule (ZMod 2) (𝔽₂ n)) (ε : ℝ) : Prop :=
  ∀ W ≤ V, Module.finrank (ZMod 2) W + 1 = Module.finrank (ZMod 2) V →
    |subspaceDensity A V - subspaceDensity A W| ≤ ε

/-- For arbitrarily small $\varepsilon$, the strict majority set in an odd-dimensional
binary cube forces every stable linear subspace to have codimension at least $c/\varepsilon$.
This follows from [IW23, Lemma 4.11] for affine restrictions of the majority function. -/
theorem green_89.variants.majority_lower_bound :
    ∃ c > (0 : ℝ), ∀ δ > (0 : ℝ), ∃ ε ∈ Set.Ioo (0 : ℝ) δ, ∃ n : ℕ, Odd n ∧
      ∀ V : Submodule (ZMod 2) (𝔽₂ n),
        IsCodimOneStable {x | n < 2 * (Finset.univ.filter fun i ↦ x i = 1).card} V ε →
          c / ε ≤ ((n - Module.finrank (ZMod 2) V : ℕ) : ℝ) := by
  sorry

end Green89
