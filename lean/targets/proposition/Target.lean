import Mathlib.Data.Nat.Prime.Basic
import Mathlib.Data.List.Basic

def chain181437 (b : ℕ) (xs : List ℕ) : Prop :=
  (∃ tail, xs = 2 :: 3 :: tail) ∧
  (∀ p ∈ xs, Nat.Prime p) ∧
  (∀ i : ℕ, i+1 < xs.length → xs.getD i 0 < xs.getD (i+1) 0) ∧
  ∀ i : ℕ, i+2 < xs.length →
    xs.getD (i+2) 0 + xs.getD i 0 ≤ 2 * xs.getD (i+1) 0 + b ∧
    2 * xs.getD (i+1) 0 ≤ xs.getD (i+2) 0 + xs.getD i 0 + b

def length181437 (b t : ℕ) : Prop :=
  ∃ xs, chain181437 b xs ∧ xs.length = t

def maxima181437 : List ℕ := [4, 57, 57, 421, 421, 1860, 1860, 24661, 24661, 380028, 380028, 2964603, 2964603]

def wishpool_target_prop : Prop :=
  ∀ i : ℕ, i < 13 →
    length181437 (i+1) (maxima181437.getD i 0) ∧
    ∀ xs, chain181437 (i+1) xs → xs.length ≤ maxima181437.getD i 0
