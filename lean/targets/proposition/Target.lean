import Mathlib

def wishpool_target_prop : Prop := by
  classical
  exact
    let matchingNumber := fun (n : ℕ) (G : SimpleGraph (Fin n)) =>
      sSup { i : ℕ | ∃ M : Finset (Sym2 (Fin n)),
        M.card = i ∧
          (∀ e ∈ M, e ∈ G.edgeSet ∧ ¬ e.IsDiag) ∧
          (M : Set (Sym2 (Fin n))).Pairwise (fun e f => Disjoint e.toFinset f.toFinset) }
    let admissibleMatchingNumbers := fun (d : ℕ) =>
      { i : ℕ | ∃ (n : ℕ) (G : SimpleGraph (Fin n)),
        0 < n ∧ G.CliqueFree 3 ∧
          (∀ v : Fin n, ∃ M : (G.induce ({v}ᶜ : Set (Fin n))).Subgraph,
            M.IsPerfectMatching) ∧
          (if Even d then G.IsRegularOfDegree d
           else ∃ w : Fin n, G.degree w = d - 1 ∧ ∀ v : Fin n, v ≠ w → G.degree v = d) ∧
          matchingNumber n G = i }
    let feasibleEdgeCounts := fun (d m : ℕ) =>
      { e : ℕ | ∃ (n : ℕ) (G : SimpleGraph (Fin n)),
        G.CliqueFree 3 ∧ (∀ v : Fin n, G.degree v ≤ d) ∧
          matchingNumber n G ≤ m ∧ G.edgeSet.ncard = e }
    ∀ (d m : ℕ), 2 ≤ d → 1 ≤ m →
      let z := sInf (admissibleMatchingNumbers d)
      let k := m / z
      let r := m % z
      IsGreatest (feasibleEdgeCounts d m)
        (if r < d then d * m + k * (d / 2)
         else d * m + k * (d / 2) + (r - d) + 1)
