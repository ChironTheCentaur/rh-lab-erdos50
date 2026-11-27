# The distribution of φ(n)/n is purely singular, in Lean 4 (Erdős 1939, formal-conjectures' statement)

Author: Sky ([@ChironTheCentaur](https://github.com/ChironTheCentaur)). Standalone package, 2026-11-27.

> **AI disclosure.** The Lean proofs and this package were written with AI assistance (Claude, by Anthropic), under
> the author's direction. The result is listed only because the Lean kernel checks it here and `#print axioms`
> shows nothing beyond Lean's three standard axioms (`propext`, `Classical.choice`, `Quot.sound`).

> **Erdős Problem #50 itself is NOT solved here.** formal-conjectures' `erdos_50` (category research open, the $250
> problem: no x in [0,1] where f has a finite positive derivative) is left open. `PlantedSorry.lean` states it with
> `sorry` precisely so that the axiom audit is shown to flag it. What is proved is the known, already-solved
> statement `erdos_50_singular` and three partial results toward the open one, listed below.

## The theorem

Erdős (1939): the distribution function f of φ(n)/n is continuous and purely singular on [0,1].

```lean
namespace Erdos50

theorem Sing.erdos_50_singular (f : ℝ → ℝ) (hf : IsDistributionOfPhiRatio f) :
    IsPurelySingularOn f (Set.Icc 0 1)
```

`IsDistributionOfPhiRatio` and `IsPurelySingularOn` are formal-conjectures' definitions, copied verbatim
(`FormalConjectures/ErdosProblems/50.lean`, commit `ea8e3e19`, where `erdos_50_singular` is category research solved,
proof `sorry`), together with the density definitions they use. formal-conjectures is on another Lean toolchain and
cannot be imported, so the copied text is checked by `controls/erdos50_fc_fidelity.py` against a pinned checkout.
No hypothesis beyond formal-conjectures' own `hf`: no RH, no GRH.

Like formal-conjectures' statement, the theorem is about every `f` satisfying `hf`. That such an f exists
(Schoenberg 1928, formal-conjectures' `erdos_50_schoenberg`) is not proved in this package.

Also proved, from `hf` alone, standard axioms:

| name | statement |
|---|---|
| `Erdos50.Cont.continuousOn` | f is continuous on [0,1] |
| `Erdos50.Sing.ae_derivWithin_eq_zero` | f′ = 0 almost everywhere on [0,1] |
| `Erdos50.AtE.erdos_50_on_E` | the open `erdos_50` holds at every x = φ(m)/m (no derivative of any value there) |
| `Erdos50.Residual.erdos_50_residual` | the open `erdos_50` holds on a comeagre subset of [0,1] |

The last two do not touch the open problem's real content: the points they cover form a Lebesgue-null set, while the
open problem asks about a meagre set of full measure.

## The proof

1. `AtE`, `Main` (R1): at x = φ(m)/m the left difference quotient is ≫ 1/(ε log(1/ε)) → ∞ (Mertens' third theorem).
2. `Residual` (R3): φ(m)/m is dense in [0,1], so the infinite spikes give a dense G_δ of points with upper right Dini
   derivative +∞.
3. `Continuous` (R4a): a Lévy-type no-atom argument through the self-similarity of {n : φ(n) < cn} under the small
   prime factors of n; also reduces `IsPurelySingularOn` to its almost-everywhere part.
4. `SingularAnalysis`, `Singular` (R4b): every copy of the self-similar decomposition carries the same share of the
   absolutely continuous mass, and the good copies fit inside sets of length O(1/y) carrying a fixed fraction of it,
   so ∫₀¹ f′ = 0 (Mertens' first and third theorems).

The mathematics is Schoenberg's, Erdős's and Toulmonde's; the formal proof is ours.

## Other Lean work we know of (searched 2026-11-27)

| where | what it has |
|---|---|
| google-deepmind/formal-conjectures `ErdosProblems/50.lean` | `erdos_50_schoenberg`, `erdos_50_singular` (solved), `erdos_50` (open): statements, proofs `sorry` |
| GuillaumeBAUD-coder/open-math-agents `proofs/` | `erdos_50_schoenberg` (existence) proved; no singularity or continuity proof |
| benchmark copies (FormalConjectures-Bench, mathdb-lean) | the statements, no proof |
| erdosproblemaday.com/report/50 (2026-07-27) | a dense continuum-sized set with upper right Dini derivative +∞; AI web report, not Lean, unrefereed |
| this package | `erdos_50_singular` in formal-conjectures' exact wording, proved; `erdos_50` open |

Searched by GitHub code search (default branches only) for `erdos_50_singular` and `IsPurelySingularOn`. "None found"
is a search result with those limits, not proof that nothing exists.

## What is in the package

The import closure of the result, 21 modules (6976 lines of Lean) under their original module names.
Mertens' first and third theorems come from `LeanClassics/`, unedited. `Zeta23/` is a subset of Anthropic's
zeta-23-lean (Apache-2.0, `LICENSE.zeta23`, `NOTICE.zeta23`), ported to Lean v4.35.0, used by `LeanClassics/`
for Mertens' second theorem. Only Mathlib (pinned at `56a005855ea17e0b0958f73ec801ae140b0a1679`) is
fetched at build time. Source commit: `0bcafd627b9d7c8e06a05105f27bd0918f3ed526`.

## Verify it

```
python3 check.py
```

It runs `lake exe cache get` and `lake build` (every module), then:

* `AxiomAudit.lean`: 106 `#print axioms` lines. PASS needs every one to report only standard axioms, and the
  set of reported names to equal the set listed.
* `PlantedSorry.lean`: formal-conjectures' open `erdos_50`, left as `sorry`, which the audit must report as `sorryAx`,
  so the audit is shown able to fail.
* `controls/Erdos50FCPlant.lean`, `Erdos50R3Plant.lean`, `Erdos50R4aPlant.lean`, `Erdos50R4bPlant.lean`: 40 false
  variants (wrong interval, missing hypothesis, wrong constant, the open problem claimed) that must fail at exactly
  the expected lines, beside true restatements, which must be accepted.
* `MANIFEST.sha256`: every checked file hashes to the shipped bytes.

It writes `CHECK_RESULT.json` and exits 0 only on PASS.

Statement fidelity:

```
git clone https://github.com/google-deepmind/formal-conjectures FC
git -C FC checkout ea8e3e198ded6fc73efb7f5653b74b28ac4ae1a8
python3 -I controls/erdos50_fc_fidelity.py FC --self-test
```
