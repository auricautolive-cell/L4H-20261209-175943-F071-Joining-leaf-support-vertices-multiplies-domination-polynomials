import Mathlib

-- Source (Section 1): $S$ dominates $G$ iff $N_G[S]=V(G)$, i.e. every vertex
-- is in $S$ or adjacent to a vertex of $S$.
def IsDominatingSet {V : Type*} (G : SimpleGraph V) (S : Finset V) : Prop :=
  ∀ v : V, v ∈ S ∨ ∃ u ∈ S, G.Adj u v

-- Source (Section 1): $D(G,x)=\sum_{S\in\mathcal D(G)} x^{|S|}$, in $\mathbb Z[x]$.
noncomputable def domPoly {V : Type*} [Fintype V] (G : SimpleGraph V) : Polynomial ℤ := by
  classical
  exact ∑ S ∈ (Finset.univ : Finset (Finset V)).filter (fun S => IsDominatingSet G S),
    (Polynomial.X : Polynomial ℤ) ^ S.card

-- Source (Lemma 1): $J_F$ = disjoint union of the $H_i$ plus the edges $v_iv_j$, $ij\in E(F)$.
-- Vertices of the disjoint union are encoded as the sigma type `Σ i, V i`.
def supportJoin {r : ℕ} {V : Fin r → Type*} (H : ∀ i, SimpleGraph (V i))
    (v : ∀ i, V i) (F : SimpleGraph (Fin r)) : SimpleGraph (Σ i, V i) :=
  SimpleGraph.fromRel (fun x y =>
    (∃ (i : Fin r) (a b : V i), x = ⟨i, a⟩ ∧ y = ⟨i, b⟩ ∧ (H i).Adj a b) ∨
    (F.Adj x.1 y.1 ∧ x = ⟨x.1, v x.1⟩ ∧ y = ⟨y.1, v y.1⟩))

def wishpool_target_prop : Prop :=
  ∀ (r : ℕ) (V : Fin r → Type) [∀ i, Fintype (V i)] [∀ i, DecidableEq (V i)]
    (H : ∀ i, SimpleGraph (V i)) (v w : ∀ i, V i) (F : SimpleGraph (Fin r)),
    (∀ i, ∀ u : V i, (H i).Adj (w i) u ↔ u = v i) →
      (∀ S : Finset (Σ i, V i),
          IsDominatingSet (supportJoin H v F) S ↔
            ∃ T : ∀ i, Finset (V i),
              (∀ i, IsDominatingSet (H i) (T i)) ∧ S = Finset.univ.sigma T) ∧
      domPoly (supportJoin H v F) = ∏ i, domPoly (H i) ∧
      ((∀ i, (H i).Connected) → F.Connected → (supportJoin H v F).Connected)
