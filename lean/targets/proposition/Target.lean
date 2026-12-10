import Mathlib

open Filter Finset
open scoped Topology

private def a229049Term (n : ℕ) : ℕ :=
  ∑ k ∈ range (n + 1), ∏ j ∈ range 6, (n + j * k).choose k

private def a229049GrowthPoly (d : ℝ) : ℝ :=
  (d - 1)^6 - 46656 * d^5

private def a229049SquaredPoly (z : ℝ) : ℝ :=
  231928233984*z^6 - 43486543872*z^5 - 43694161920*z^4 + 8414167040*z^3 +
    1199808000*z^2 + 521166720*z - 141420761

private def a229049LimitPoly (r : ℝ) : ℝ :=
  a229049SquaredPoly (r^2)

def wishpool_target_prop : Prop :=
  (∃! d : ℝ, 1 < d ∧ a229049GrowthPoly d = 0) ∧
  (∃! r : ℝ, 0 < r ∧ a229049LimitPoly r = 0) ∧
  ∀ d r : ℝ, 1 < d → a229049GrowthPoly d = 0 → 0 < r → a229049LimitPoly r = 0 →
    Tendsto (fun n : ℕ => (n : ℝ) ^ (5 / 2 : ℝ) * (a229049Term n : ℝ) / d ^ n)
      atTop (𝓝 (r / Real.pi ^ (5 / 2 : ℝ)))
