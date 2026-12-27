import Target
import Mathlib

namespace Quet

def total (xs : List ℕ) : ℕ := xs[0]?.getD 0 + xs[1]?.getD 0

def passes (xs : List ℕ) (k : ℕ) : Bool :=
  decide (1 ≤ k) && decide (k ∉ xs) &&
    (List.range (total xs + 1)).all fun r =>
      decide (r = 0) || !decide (Nat.Coprime r (total xs)) || decide (Nat.Coprime r k)

theorem passes_iff (xs : List ℕ) (k : ℕ) :
    passes xs k = true ↔ 1 ≤ k ∧ k ∉ xs ∧ ∀ r, quetTest (total xs) r → Nat.Coprime r k := by
  simp only [passes,Bool.and_eq_true,decide_eq_true_eq,Bool.not_eq_true',
    List.all_eq_true,List.mem_range,Bool.or_eq_true,decide_eq_false_iff_not]
  constructor
  · rintro ⟨⟨p,q⟩,h⟩
    refine ⟨p,q,?_⟩
    rintro r ⟨a,b,c⟩
    rcases h r (by omega) with (e|e)|e
    · omega
    · exact (e c).elim
    · exact e
  · rintro ⟨p,q,h⟩
    refine ⟨⟨p,q⟩,?_⟩
    intro r hr
    by_cases e : r = 0
    · exact .inl (.inl e)
    by_cases a : Nat.Coprime r (total xs)
    · exact .inr (h r ⟨by omega,by omega,a⟩)
    · exact .inl (.inr a)

def valid (xs : List ℕ) (k : ℕ) : Bool :=
  passes xs k && (List.range k).all fun j => !(passes xs j)

theorem first {xs : List ℕ} {k : ℕ} (h : valid xs k = true) : quetNext xs = k := by
  simp only [valid,Bool.and_eq_true,List.all_eq_true,List.mem_range,
    Bool.not_eq_true'] at h
  apply IsLeast.csInf_eq
  refine ⟨(passes_iff xs k).mp h.1,?_⟩
  intro j hj
  by_contra! e
  have a := (passes_iff xs j).mpr hj
  rw [h.2 j e] at a
  contradiction

def run : List ℕ → List ℕ → Bool
  | _, [] => true
  | xs, k::ks => valid xs k && run (k::xs) ks

theorem correct (ks : List ℕ) (n : ℕ) (xs : List ℕ)
    (e : quetPrefix (n+2) = xs) (h : run xs ks = true) :
    ∀ i k, ks[i]? = some k → quetTerm (n+2+i+1) = k := by
  induction ks generalizing xs n with
  | nil => simp
  | cons a ks ih =>
    rw [run,Bool.and_eq_true] at h
    have step : quetPrefix (n+3) = a::xs := by
      rw [quetPrefix]
      simp only [e,first h.1]
    rintro (_|i) k hk
    · simp only [List.getElem?_cons_zero,Option.some.injEq] at hk
      subst k
      change (quetPrefix (n+3)).headD 0 = a
      rw [step]
      rfl
    · rw [show n+2+(i+1)+1 = (n+1)+2+i+1 by omega]
      exact ih (n+1) (a::xs) step h.2 i k hk
end Quet
