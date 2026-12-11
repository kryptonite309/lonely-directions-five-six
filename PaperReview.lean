import Bounds
open SmallNorm LonelyVectors.Indexed
namespace PaperReview
theorem main {n : Nat} (cases : n = 5 ∨ n = 6) (v : Fin n → ℚ × ℚ)
    (nz : ∀ i, v i ≠ (0,0)) (di : ∀ i j, i ≠ j → v i ≠ v j)
    (anti : ∀ i j, i ≠ j → v i ≠ -(v j)) (sp : Span v) :
    ∃ t : Label n, ∀ u, u ≠ t → ¬Parallel v t u := by
  rcases cases with rfl|rfl
  · exact SmallSweep.five_has_lonely v nz di anti sp
  · exact Six.six_has_lonely v nz di anti sp
theorem bound : ∃ m : Nat, IsLeast {k | Cardinality.Counter k} m ∧ 7 ≤ m ∧ m ≤ 12 :=
  Cardinality.least_in_interval
#print axioms main
#print axioms bound
end PaperReview
