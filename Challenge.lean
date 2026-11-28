/-
Copyright 2025 The Formal Conjectures Authors.

Licensed under the Apache License, Version 2.0 (the "License");
you may not use this file except in compliance with the License.
You may obtain a copy of the License at

    https://www.apache.org/licenses/LICENSE-2.0

Unless required by applicable law or agreed to in writing, software
distributed under the License is distributed on an "AS IS" BASIS,
WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
See the License for the specific language governing permissions and
limitations under the License.
-/
module

public import Mathlib

/-!
# Partial progress on the K₄-free case of Erdős Problem 151

Assume every triangle-free graph on 28 vertices has an independent set of size 8.
For a K₄-free graph on n vertices with H(n) ≤ 12 and n ≠ 53, its clique
transversal number is at most n − H(n).

Here H(n) is the largest independent-set size guaranteed in every triangle-free
graph on n vertices. A clique transversal meets every inclusion-maximal clique
of size at least two. The definitions are from the Formal Conjectures project.
-/

@[expose] public section

namespace SimpleGraph

variable {V : Type*}

/-- `s` is a maximal clique of `G` with at least two vertices. -/
def IsBigMaximalClique (G : SimpleGraph V) (s : Finset V) : Prop :=
  Maximal (fun t : Finset V ↦ G.IsClique (t : Set V)) s ∧ 2 ≤ s.card

/-- `T` meets every maximal clique of `G` with at least two vertices. -/
def IsCliqueTransversal (G : SimpleGraph V) (T : Finset V) : Prop :=
  ∀ s, G.IsBigMaximalClique s → ∃ v ∈ s, v ∈ T

/-- The clique transversal number $\tau(G)$: the minimal number of vertices that meet every
maximal clique of `G` with at least two vertices, so isolated vertices are not counted. -/
noncomputable def cliqueTransversalNumber (G : SimpleGraph V) : ℕ :=
  sInf {k | ∃ T : Finset V, G.IsCliqueTransversal T ∧ T.card = k}

end SimpleGraph

namespace Erdos151

open SimpleGraph

/-- $H(n)$: the largest `k` such that every triangle-free graph on `n` vertices contains an
independent set on `k` vertices. -/
noncomputable def H (n : ℕ) : ℕ :=
  sSup {k | ∀ G : SimpleGraph (Fin n), G.CliqueFree 3 → ∃ s, G.IsNIndepSet k s}

end Erdos151

namespace Erdos151

open SimpleGraph

/-- Conditional progress on Erdős #151 for `K₄`-free graphs with `H n ≤ 12`, excluding order 53. -/
theorem cliqueTransversal_partial
    (ramseyBound : 8 ≤ H 28) (n : ℕ) (G : SimpleGraph (Fin n))
    (cliqueFree : G.CliqueFree 4) (orderNe : n ≠ 53) (hBound : H n ≤ 12) :
    cliqueTransversalNumber G ≤ n - H n := by
  sorry

end Erdos151
