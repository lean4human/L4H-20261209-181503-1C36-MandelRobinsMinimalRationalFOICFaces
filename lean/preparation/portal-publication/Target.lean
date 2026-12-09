import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.NumberTheory.Divisors
import Mathlib.Data.Finset.Max

open Finset

/-- The interlace functional I_j of eq. (12). -/
noncomputable def MandelRobinsFOIC.I (n j : ℕ) (x : Fin (n / 2) → ℝ) : ℝ :=
  ∑ k : Fin (n / 2), -Real.cos (2 * Real.pi * j * ((k : ℕ) + 1) / n) * x k

/-- Cert indices j = 0, …, ⌊n/2⌋. -/
def MandelRobinsFOIC.certIdx (n : ℕ) : Finset ℕ := range (n / 2 + 1)

/-- Interlace number (Interlace Formula): max_j I_j. -/
noncomputable def MandelRobinsFOIC.interlaceNumber (n : ℕ) (x : Fin (n / 2) → ℝ) : ℝ :=
  (MandelRobinsFOIC.certIdx n).sup' (by simp [MandelRobinsFOIC.certIdx]) (fun j => MandelRobinsFOIC.I n j x)

/-- Closed face of the FOIC whose cert set contains S (Proposition 5.5, eq. (15)). -/
def MandelRobinsFOIC.face (n : ℕ) (S : Finset ℕ) : Set (Fin (n / 2) → ℝ) :=
  {x | ∀ s ∈ S, ∀ j ∈ MandelRobinsFOIC.certIdx n, MandelRobinsFOIC.I n j x ≤ MandelRobinsFOIC.I n s x}

def MandelRobinsFOIC.IsRationalPt {m : ℕ} (x : Fin m → ℝ) : Prop := ∀ k, ∃ q : ℚ, x k = q

def MandelRobinsFOIC.HasRatPt (n : ℕ) (S : Finset ℕ) : Prop :=
  ∃ x ∈ MandelRobinsFOIC.face n S, x ≠ 0 ∧ MandelRobinsFOIC.IsRationalPt x

/-- Cert indices whose root of unity e^{2πij/n} has multiplicative order d. -/
def MandelRobinsFOIC.orderClass (n d : ℕ) : Finset ℕ :=
  (MandelRobinsFOIC.certIdx n).filter (fun j => n / Nat.gcd n j = d)

def wishpool_target_prop : Prop :=
  ∀ n : ℕ, 2 ≤ n →
    (∀ S ⊆ MandelRobinsFOIC.certIdx n, S.Nonempty →
      (MandelRobinsFOIC.HasRatPt n S ↔ ∃ d ∈ n.divisors, Disjoint S (MandelRobinsFOIC.orderClass n d))) ∧
    (∀ S ⊆ MandelRobinsFOIC.certIdx n, S.Nonempty →
      ((MandelRobinsFOIC.HasRatPt n S ∧ ∀ T ⊆ MandelRobinsFOIC.certIdx n, S ⊂ T → ¬ MandelRobinsFOIC.HasRatPt n T) ↔
        ∃ d ∈ n.divisors, S = MandelRobinsFOIC.certIdx n \ MandelRobinsFOIC.orderClass n d)) ∧
    (∀ d ∈ n.divisors, ∀ x ∈ MandelRobinsFOIC.face n (MandelRobinsFOIC.certIdx n \ MandelRobinsFOIC.orderClass n d),
      x ≠ 0 → MandelRobinsFOIC.IsRationalPt x →
      (∀ j ∈ MandelRobinsFOIC.orderClass n d, MandelRobinsFOIC.I n j x < MandelRobinsFOIC.interlaceNumber n x) ∧
        ∃ q : ℚ, MandelRobinsFOIC.interlaceNumber n x = q)
