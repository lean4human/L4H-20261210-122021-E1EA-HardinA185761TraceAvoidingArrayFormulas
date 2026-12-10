import Mathlib.Analysis.Real.Sqrt
import Mathlib.LinearAlgebra.Matrix.Trace
import Mathlib.RingTheory.PowerSeries.Inverse

def HardinA185761Target.block {n : ℕ} (a : (Matrix (Fin (n + 1)) (Fin 2) (Fin 2))) (i : Fin n) (j : Fin 1) :
    Matrix (Fin 2) (Fin 2) ℤ :=
  fun u v => ((a (if u = 0 then i.castSucc else i.succ)
    (if v = 0 then j.castSucc else j.succ)).val : ℤ)

def HardinA185761Target.valid {n : ℕ} (a : (Matrix (Fin (n + 1)) (Fin 2) (Fin 2))) : Prop :=
  (∀ (i i' : Fin n) (j : Fin 1),
    i'.val = i.val + 1 → Matrix.trace (HardinA185761Target.block a i j) ≠ Matrix.trace (HardinA185761Target.block a i' j)) ∧
  (∀ (i : Fin n) (j j' : Fin 1),
    j'.val = j.val + 1 → Matrix.trace (HardinA185761Target.block a i j) ≠ Matrix.trace (HardinA185761Target.block a i j'))

noncomputable def HardinA185761Target.count (n : ℕ) : ℕ := Nat.card {a : (Matrix (Fin (n + 1)) (Fin 2) (Fin 2)) // HardinA185761Target.valid a}

noncomputable def HardinA185761Target.generatingSeries : PowerSeries ℚ :=
  PowerSeries.mk (fun n : ℕ => if n = 0 then 0 else (HardinA185761Target.count n : ℚ))

def wishpool_target_prop : Prop :=
  HardinA185761Target.count 1 = 16 ∧ HardinA185761Target.count 2 = 40 ∧
  (∀ n : ℕ, 3 ≤ n →
    (HardinA185761Target.count n : ℤ) = (HardinA185761Target.count (n - 1) : ℤ) + 4 * (HardinA185761Target.count (n - 2) : ℤ)) ∧
  (let X : PowerSeries ℚ := PowerSeries.X
   HardinA185761Target.generatingSeries = (8 * X * (2 + 3 * X)) *
     (1 - X - 4 * X ^ 2)⁻¹) ∧
  (∀ n : ℕ, 1 ≤ n →
    (HardinA185761Target.count n : ℝ) =
      ((2 : ℝ)⁻¹ ^ n *
        ((1 - Real.sqrt 17) ^ n * (-13 + 3 * Real.sqrt 17) +
         (1 + Real.sqrt 17) ^ n * (13 + 3 * Real.sqrt 17))) / Real.sqrt 17)
