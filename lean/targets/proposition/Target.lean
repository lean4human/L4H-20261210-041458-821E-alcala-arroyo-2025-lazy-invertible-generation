import Mathlib

def AlcalaArroyoLazyGeneration.IsCA {G A : Type} [Group G]
    (T : Function.End (G → A)) : Prop :=
  ∃ (S : Finset G) (μ : (S → A) → A),
    ∀ (x : G → A) (g : G), T x g = μ (fun s => x (s.1 * g))

def AlcalaArroyoLazyGeneration.IsLazy {G A : Type} [Group G]
    (T : Function.End (G → A)) : Prop :=
  ∃ (S : Finset G) (he : (1 : G) ∈ S) (μ : (S → A) → A) (p : S → A),
    (∀ z, μ z = z ⟨1, he⟩ ↔ z ≠ p) ∧
      ∀ (x : G → A) (g : G), T x g = μ (fun s => x (s.1 * g))

def AlcalaArroyoLazyGeneration.IsInvertibleCA {G A : Type} [Group G]
    (T : Function.End (G → A)) : Prop :=
  AlcalaArroyoLazyGeneration.IsCA T ∧
    ∃ T' : Function.End (G → A),
      AlcalaArroyoLazyGeneration.IsCA T' ∧ T' * T = 1 ∧ T * T' = 1

def wishpool_target_prop : Prop :=
  ∀ (G : Type) [Group G] (A : Type) [Nontrivial A] (T : Function.End (G → A)),
    AlcalaArroyoLazyGeneration.IsCA T →
      T ∈ Submonoid.closure
        ({U | AlcalaArroyoLazyGeneration.IsInvertibleCA U} ∪
          {U | AlcalaArroyoLazyGeneration.IsLazy U})
