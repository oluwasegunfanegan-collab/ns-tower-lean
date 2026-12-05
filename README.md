# ns-tower-lean — the tower-of-exponentials bound, discretized

A tiny, self-contained **Lean 4** formalization of the combinatorial
core of the quantitative-blowup program for Navier–Stokes:

> Any natural-number quantity that **at most squares per step**
> satisfies `X n ≤ (X 0)^(2^n)` — a tower of exponentials of height `n`.
> Blowup requires infinitely many squarings: under at-most-squaring
> growth there is **no finite-step blowup**.

This is a public slice of a larger in-house formal campaign. It is
**kernel-only**: no `sorry`, no `axiom`, no Mathlib, no Std — pure Lean 4
core, pinned to `v4.33.1`.

## The theorems

| theorem | statement |
|---|---|
| `NSTower.tower_step` | `(a^(2^n))² = a^(2^(n+1))` — one squaring extends the tower by one level |
| `NSTower.tower_bound` | `(∀ k, X (k+1) ≤ (X k)²) → ∀ n, X n ≤ (X 0)^(2^n)` |
| `NSTower.tower_bound_two` | `X 0 ≤ 2 → (∀ k, X (k+1) ≤ (X k)²) → ∀ n, X n ≤ 2^(2^n)` |

## Axiom footprint

Every theorem reduces to **`[propext]` only** — the single weakest
standard axiom. The `#print axioms` lines at the end of
[`Tower.lean`](Tower.lean) make this auditable on every build; any
footprint drift is visible immediately in the build log.

## Build & verify

Requires [elan](https://github.com/leanprover/elan) (the Lean toolchain
manager). The pinned toolchain installs automatically on first build.

```bash
lake build
```

Expected: a clean build whose log contains three lines of the form

```
'NSTower.tower_step' depends on axioms: [propext]
'NSTower.tower_bound' depends on axioms: [propext]
'NSTower.tower_bound_two' depends on axioms: [propext]
```

No other output means no warnings, no `sorry`, no hidden axioms.

## Context & honest scope

The quantitative-blowup program (Tao 2019,
[arXiv:1908.04958](https://arxiv.org/abs/1908.04958); Tao 2007,
*A quantitative formulation of the global regularity problem for the
periodic Navier-Stokes equation*) recasts the regularity question as a
quantitative bound: any blowup must be *quantitatively enormous* —
tower-fast. This file proves the **upper-bound half** that discrete
models can carry: growth slower than the tower cannot blow up in
finitely many steps.

**What this repo does NOT claim:** any progress toward a solution of
the Clay millennium problem, or any statement about the continuous
PDE. It is a discrete combinatorial lemma, kernel-checked — nothing
more, nothing less.

## Files

```
Tower.lean      the three theorems + the axiom audit
lakefile.lean   zero-dependency Lake package
lean-toolchain  leanprover/lean4:v4.33.1
```

## License

MIT — see [LICENSE](LICENSE).