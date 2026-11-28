module

public import Proofs.RamseyBounds35And39
public import Proofs.RamseyBound46
public import Proofs.RamseyBound52
public import Proofs.BikovAndSeymour

public section

namespace Erdos151

open SimpleGraph

/-- Conditional progress on Erdős #151 for `K₄`-free graphs with `H n ≤ 12`, excluding order 53. -/
theorem cliqueTransversal_partial
    (ramseyBound : 8 ≤ H 28) (n : ℕ) (G : SimpleGraph (Fin n))
    (cliqueFree : G.CliqueFree 4) (orderNe : n ≠ 53) (hBound : H n ≤ 12) :
    cliqueTransversalNumber G ≤ n - H n := by
  have bikov := OMA.bikovAndSeymour.1
  have throughTwelve := OMA.R_Erdos151_erdos_151_variants_cliqueFree_four_R1_H1_R1_H1_R1_H1_R1_H1_R1.main
    ramseyBound OMA.ramseyBound52 OMA.bikovAndSeymour
  have throughEleven := OMA.R_Erdos151_erdos_151_variants_cliqueFree_four_R1_H1_R1_H1_R1_H1_R1.main
    throughTwelve ramseyBound OMA.ramseyBound46 bikov
  have throughTen := OMA.R_Erdos151_erdos_151_variants_cliqueFree_four_R1_H1_R1_H1_R1.main
    throughEleven ramseyBound OMA.ramseyBounds35And39 bikov
  exact OMA.R_Erdos151_erdos_151_variants_cliqueFree_four_R1_H1_R1.main
    throughTen bikov n G cliqueFree orderNe hBound

#print axioms cliqueTransversal_partial

end Erdos151
