import Mathlib.Data.Nat.GCD.Basic
import Mathlib.Order.Lattice.Nat

def quetTest (s r : ℕ) : Prop :=
  1 ≤ r ∧ r ≤ s ∧ Nat.Coprime r s

noncomputable def quetNext (xs : List ℕ) : ℕ :=
  let s := xs[0]?.getD 0 + xs[1]?.getD 0
  sInf {k : ℕ | 1 ≤ k ∧ k ∉ xs ∧ ∀ r : ℕ, quetTest s r → Nat.Coprime r k}

noncomputable def quetPrefix : ℕ → List ℕ
  | 0 => []
  | 1 => [1]
  | 2 => [2, 1]
  | n + 3 =>
    let xs := quetPrefix (n + 2)
    quetNext xs :: xs

noncomputable def quetTerm (n : ℕ) : ℕ :=
  (quetPrefix n).headD 0

def quetData : List ℕ :=
  [1, 2, 3, 5, 4, 9, 13, 8, 7, 15, 11, 16, 27, 43, 10, 53, 21, 32, 59, 49, 6, 25, 31, 14, 45, 61, 64, 125, 63, 47, 20, 67, 29, 12, 41, 71, 28, 33, 73, 106, 179, 19, 18, 37, 55, 23, 24, 79, 103, 26, 81, 107, 94, 201, 295, 62, 17, 83, 40, 123, 163, 22, 185, 69, 127, 56, 183, 239]

def wishpool_target_prop : Prop :=
  quetData.length = 68 ∧
    ∀ i k : ℕ, quetData[i]? = some k → quetTerm (i + 1) = k
