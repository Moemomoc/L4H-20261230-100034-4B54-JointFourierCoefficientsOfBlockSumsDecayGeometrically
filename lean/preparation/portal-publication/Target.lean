import Mathlib

open scoped BigOperators

def levBlockSize {n r : ℕ} (B : Fin n → Fin (r + 1)) (i : Fin (r + 1)) : ℕ :=
  (Finset.univ.filter fun j => B j = i).card

noncomputable def levFourierCoeff (G : Type) [AddCommGroup G] [Fintype G] [DecidableEq G] {r : ℕ}
    (B : Fin (Fintype.card G) → Fin (r + 1)) (χ : Fin (r + 1) → AddChar G ℂ) : ℂ :=
  (∑ σ : Fin (Fintype.card G) ≃ G,
      ∏ i : Fin (r + 1), χ i (∑ j : Fin (Fintype.card G), if B j = i then σ j else 0)) /
    (Nat.factorial (Fintype.card G) : ℂ)

def wishpool_target_prop : Prop :=
  ∀ (G : Type) [AddCommGroup G] [Fintype G] [DecidableEq G] (r : ℕ)
    (B : Fin (Fintype.card G) → Fin (r + 1)) (R : Fin (r + 1)) (χ : Fin (r + 1) → AddChar G ℂ),
    (∀ i, 0 < levBlockSize B i) →
    (∀ i, levBlockSize B i ≤ levBlockSize B R) →
    8 ≤ Fintype.card G →
    χ R = 1 →
    (∃ i, χ i ≠ 1) →
    ∀ m : ℕ, (∀ i, m ≤ levBlockSize B i) → m ≤ Fintype.card G / 8 →
      ‖levFourierCoeff G B χ‖ ≤ ((3 : ℝ) / 4) ^ m
