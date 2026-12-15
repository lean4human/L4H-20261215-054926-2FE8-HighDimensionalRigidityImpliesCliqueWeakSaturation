import Mathlib

def rigidityMatrix {n d : ℕ} (G : SimpleGraph (Fin n)) (p : Fin n → Fin d → ℝ) :
    Matrix {e : Fin n × Fin n // e.1 < e.2 ∧ G.Adj e.1 e.2} (Fin n × Fin d) ℝ :=
  fun e z =>
    if z.1 = e.val.1 then p e.val.1 z.2 - p e.val.2 z.2
    else if z.1 = e.val.2 then p e.val.2 z.2 - p e.val.1 z.2
    else 0

def rankRigid {n d : ℕ} (G : SimpleGraph (Fin n)) (p : Fin n → Fin d → ℝ) : Prop :=
  (rigidityMatrix G p).rank = d * n - Nat.choose (d + 1) 2

def completesClique {n : ℕ} (d : ℕ) (G H : SimpleGraph (Fin n)) : Prop :=
  ∃ x y, x ≠ y ∧ ¬ G.Adj x y ∧
    (∀ v w, H.Adj v w ↔ G.Adj v w ∨ (v = x ∧ w = y) ∨ (v = y ∧ w = x)) ∧
    ∃ S : Finset (Fin n), S.card = d + 2 ∧ x ∈ S ∧ y ∈ S ∧
      ∀ v ∈ S, ∀ w ∈ S, v ≠ w → H.Adj v w

def wishpool_target_prop : Prop :=
  ∀ d n : ℕ, 3 ≤ d → d + 1 ≤ n → ∀ G : SimpleGraph (Fin n),
    G.edgeSet.ncard = d * n - Nat.choose (d + 1) 2 →
    (∀ p : Fin n → Fin d → ℝ,
      AlgebraicIndependent ℚ (fun z : Fin n × Fin d => p z.1 z.2) → rankRigid G p) →
    (∀ p : Fin n → Fin d → ℝ,
      (∀ S : Finset (Fin n), S.card ≤ d + 1 →
        AffineIndependent ℝ (fun i : ↥S => p i.val)) → rankRigid G p) →
    Relation.ReflTransGen (completesClique d) G ⊤
