import Mathlib

def wishpool_target_prop : Prop := by
  classical
  exact
    let IsDesign := fun (n q t : ℕ) (ε : ℝ) (G : SimpleGraph (Fin n)) (s : ℕ) =>
      let SiteBasis := Fin n → Fin q
      let LocalBasis := Fin q × Fin q
      let ReplicaBasis := Fin t → SiteBasis
      let PairBasis := ReplicaBasis × ReplicaBasis
      let Superoperator := Matrix PairBasis PairBasis ℂ
      let LiftGate := fun (a b : Fin n) (u : Matrix LocalBasis LocalBasis ℂ) =>
        Matrix.of (fun (x y : SiteBasis) =>
          if ∀ i : Fin n, i ≠ a → i ≠ b → x i = y i then
            u (x a, x b) (y a, y b)
          else 0)
      let TensorEntry := fun (u : Matrix SiteBasis SiteBasis ℂ) (x y : ReplicaBasis) =>
        Finset.prod (Finset.univ : Finset (Fin t)) (fun r => u (x r) (y r))
      let Conjugation := fun (u : Matrix SiteBasis SiteBasis ℂ) =>
        Matrix.of (fun (i j : PairBasis) =>
          star (TensorEntry u j.1 i.1) * TensorEntry u j.2 i.2)
      let GlobalFixed := fun (x : PairBasis → ℂ) =>
        ∀ u : Matrix SiteBasis SiteBasis ℂ, u.conjTranspose * u = 1 →
          (Conjugation u).mulVec x = x
      let EdgeFixed := fun (a b : Fin n) (x : PairBasis → ℂ) =>
        ∀ u : Matrix LocalBasis LocalBasis ℂ, u.conjTranspose * u = 1 →
          (Conjugation (LiftGate a b u)).mulVec x = x
      let IsOrthogonalProjection := fun (fixed : (PairBasis → ℂ) → Prop) (P : Superoperator) =>
        ∀ x : PairBasis → ℂ,
          fixed (P.mulVec x) ∧
          ∀ y : PairBasis → ℂ, fixed y →
            Finset.sum (Finset.univ : Finset PairBasis)
              (fun i => star (y i) * (x i - (P.mulVec x) i)) = 0
      let IsCompletelyPositive := fun (S : Superoperator) =>
        let choi : Superoperator := Matrix.of (fun i j => S (i.2, j.2) (i.1, j.1))
        (∀ i j : PairBasis, choi i j = star (choi j i)) ∧
        ∀ x : PairBasis → ℂ,
          0 ≤ Complex.re (Finset.sum (Finset.univ : Finset PairBasis)
            (fun i => star (x i) * (choi.mulVec x) i))
      let edges := (Finset.univ : Finset (Fin n × Fin n)).filter
        (fun e => e.1 < e.2 ∧ G.Adj e.1 e.2)
      ∃ (H : Superoperator) (P : Fin n → Fin n → Superoperator),
        IsOrthogonalProjection GlobalFixed H ∧
        (∀ a b : Fin n, a < b → IsOrthogonalProjection (EdgeFixed a b) (P a b)) ∧
        let oneGate : Superoperator :=
          (edges.card : ℂ)⁻¹ • Finset.sum edges (fun e => P e.1 e.2)
        let moment : Superoperator := oneGate ^ s
        IsCompletelyPositive (((1 : ℂ) + (ε : ℂ)) • H - moment) ∧
        IsCompletelyPositive (moment - ((1 : ℂ) - (ε : ℂ)) • H)
    (∀ (n q t : ℕ) (ε : ℝ), 2 ≤ n → 2 ≤ q → 1 ≤ t → 0 < ε →
      ∀ G : SimpleGraph (Fin n), (∃ a b : Fin n, G.Adj a b) →
        ∀ s : ℕ, IsDesign n q t ε G s →
          ∃ r : ℕ, r ≤ s ∧ IsDesign n q t ε (⊤ : SimpleGraph (Fin n)) r) ∧
    (∀ (q t : ℕ) (ε : ℝ), 2 ≤ q → 1 ≤ t → 0 < ε →
      ∃ (c C : ℝ) (N : ℕ), 0 < c ∧ 0 < C ∧ 2 ≤ N ∧
        ∀ n : ℕ, N ≤ n →
          (∃ s : ℕ, IsDesign n q t ε (⊤ : SimpleGraph (Fin n)) s ∧
            (s : ℝ) ≤ C * (n : ℝ) * Real.log (n : ℝ)) ∧
          (∀ s : ℕ, IsDesign n q t ε (⊤ : SimpleGraph (Fin n)) s →
            c * (n : ℝ) * Real.log (n : ℝ) ≤ (s : ℝ)))
