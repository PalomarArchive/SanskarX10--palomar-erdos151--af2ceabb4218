# Partial progress on the K₄-free case of Erdős Problem 151

Assume every triangle-free graph on 28 vertices has an independent set of size
eight. If a K₄-free graph \(G\) has \(n\) vertices, \(H(n)\le 12\), and
\(n\ne 53\), then its clique transversal number satisfies
\(\tau(G)\le n-H(n)\). The function \(H(n)\) is the largest independent-set
size guaranteed in all triangle-free graphs on \(n\) vertices. A clique
transversal meets every inclusion-maximal clique of size at least two.

The quantified result is `Erdos151.cliqueTransversal_partial` in
[Challenge.lean](Challenge.lean). [Solution.lean](Solution.lean) composes the
reductions and auxiliary proofs. The classical result of
[McKay and Zhang Ke Min](https://doi.org/10.1002/jgt.3190160111)
supplies the numerical Ramsey premise as a mathematical fact. In the Lean
statement it appears explicitly as `8 ≤ Erdos151.H 28`.

The initial reduction handles graphs with a large neighborhood or those
admitting an edge coloring with two colors and no monochromatic triangle.
The remaining graphs are treated by deletion with overlap bounds. The
[three-anchor result](https://github.com/lefttosolve2/open-math-agents/pull/10252)
handles the \(H(n)=11\) case and the
[four-anchor result](https://github.com/lefttosolve2/open-math-agents/pull/19010)
handles the \(H(n)=12\) case for \(n\ge 54\). The former uses an induced
path. The latter uses a star or an induced square in a cubic link.
The proofs of the Ramsey lower bounds check finite graph certificates inside
Lean. The formalization also proves the needed seven-vertex link-extension
lemma and a triangle count for edge-minimal Ramsey graphs.

[formalization.yaml](formalization.yaml) records mathematical sources and the
contributions of SanskarX10, Ply, Gemini and Codex.
[Degeneracy.lean](Proofs/Degeneracy.lean) adapts SanskarX10’s
[merged seven-degeneracy reduction](https://github.com/lefttosolve2/open-math-agents/pull/4497)
and proves the large-neighborhood case directly. The neighborhood reduction
of [@dk8827](https://lefttosolve.com/p/Erdos151.erdos_151.variants.cliqueFree_four)
provided mathematical background. The definitions retain the Formal Conjectures
Apache-2.0 notice.

The local Lean 4.33.1 check accepted the complete Solution and reported
`propext`, `Classical.choice`, and `Quot.sound` as its axioms. Comparator on
the pinned Lean 4.35.0-rc2 toolchain is the next verification step.

## Verify and register

1. Publish this directory as its own public GitHub repository. The
   **Verify Lean proof** workflow runs Comparator with the pinned toolchain,
   Lean's kernel, NanoDa and con-ron. Wait for the workflow to pass.
2. Run `git rev-parse HEAD` in the repository. Use the full pushed SHA in the
   [Palomar submission form](https://submit.palomar-registry.org/). Leave the
   optional paths blank. Choose the accurate relationship to the substantive
   formalization and prove repository write access by signing in to GitHub.
3. Save the status link. After Palomar's mechanical and editorial reviews clear,
   read the review and choose **Register** to make the entry public.

See [Palomar's submission instructions](https://palomar-registry.org/how-to-submit).
