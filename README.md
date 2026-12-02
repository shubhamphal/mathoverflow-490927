# Non-Compact Exponentials of Compact De Morgan Cubical Sets (MathOverflow 490927)

Unconditional, formally verified Lean 4 disproof of the De Morgan cubical-set conjecture of
[MathOverflow question 490927](https://mathoverflow.net/questions/490927) (*"When is an exponential
of finite presheaves (over shape categories) finite?"*, asked by Trebor Huang, April 2025), together
with non-compactness of representable equalizers (non-coherence of the De Morgan cubical-set
presheaf topos) and a standalone AMS LaTeX paper.

## Main Results

Let $\Box_{\mathrm{dM}}$ (`Cube`) denote the De Morgan cube category (opposite to finitely generated
free bounded De Morgan algebras, foundationally underlying Cohen–Coquand–Huber–Mörtberg cubical type
theory), represented via finite Cornish–Fowler duality on $V_n = (\{0, 1\} \times \{0, 1\})^n$ with
order-reversing involution $\mathrm{rev}(p, q) = (\neg q, \neg p)$, and let
$\widehat{\Box}_{\mathrm{dM}} = [\Box_{\mathrm{dM}}^{\mathrm{op}}, \mathbf{Set}]$ (`CubicalSet`) be
the presheaf topos of De Morgan cubical sets. We prove:

1. **`Mathoverflow490927.mathoverflow_490927`**: Finitely presentable (compact) De Morgan cubical
   sets are **not** closed under presheaf exponentiation: taking the cubical circle
   $X = \mathrm{coeq}(d_0, d_1 : y\langle 0 \rangle \rightrightarrows y\langle 1 \rangle)$ and the
   finite cylinder-gluing $Y = \mathrm{coeq}(y\langle 2 \rangle \sqcup y\langle 2 \rangle
   \rightrightarrows y\langle 4 \rangle \sqcup y\langle 3 \rangle)$ along two explicit morphisms
   $f, g : \langle 2 \rangle \to \langle 2 \rangle$ cutting out a $5$-element De Morgan pentagon
   $P_5 \subset V_2$, both $X$ and $Y$ are finitely presentable whereas $Y^X = (\mathrm{ihom}\,X)(Y)$
   is not finitely presentable.
2. **`Mathoverflow490927.exists_not_isFinitelyPresentable_equalizer`**: The representable equalizer
   $\mathrm{eq}(yf, yg : y\langle 2 \rangle \rightrightarrows y\langle 2 \rangle)$ in
   $\widehat{\Box}_{\mathrm{dM}}$ is not finitely presentable (directly refuting the equalizer step
   of MathOverflow 490927 and showing $\widehat{\Box}_{\mathrm{dM}}$ is not coherent).

The dimension-unboundedness obstruction is discharged completely combinatorially (with zero topology
or analysis imports) via an explicit antipodal partial-sum labeling of mixed De Morgan cubes into
$\{\pm 1, \dots, \pm(k - 1)\}$ and a self-contained Kuhn-triangulation / Ky Fan alternating-simplex
parity theorem on $\partial[-1, 1]^{k+1}$. All theorems depend strictly on
`[propext, Classical.choice, Quot.sound]` (`0` `sorry`, `0` custom axioms, `0` `decide` tactic or
`native_decide`, `0` `maxHeartbeats` overrides).

## Repository Layout

- `Challenge.lean` — concise human-auditable statement module (62 lines, Mathlib imports only).
- `Solution.lean` — re-exports `Mathoverflow490927` for mechanical verification by `lake comparator`.
- `Mathoverflow490927.lean` — complete self-contained Lean 4 proof (3,244 lines).
- `paper/mathoverflow_490927.tex`, `paper/mathoverflow_490927.pdf` — standalone AMS LaTeX paper and compiled PDF.
- `comparator.json` — `lake comparator` verification specification.
- `formalization.yaml` — structured provenance, source alignment, and AI-assistance metadata.
- `LICENSE` — Apache License 2.0.

## Verification

```bash
python3 scripts/check-lean-sources.py
ruby scripts/validate-formalization.rb
lake exe cache get
lake build
./scripts/verify-comparator.sh
```

Structured according to [PalomarTemplate](https://github.com/PalomarRegistry/PalomarTemplate)
for registration at [https://submit.palomar-registry.org/](https://submit.palomar-registry.org/).
