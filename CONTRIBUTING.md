# Contributing

## Ground rules

1. **Kernel-only.** No Mathlib, no Std, no Batteries imports. No
   `sorry`, no `admit`, no new `axiom` declarations.
2. **Footprint discipline.** Every theorem must keep the `[propext]`-only
   footprint (or weaker). The `#print axioms` audit lines stay in the
   file; a footprint change is a deliberate, documented act.
3. **Honest scope.** No PDE-level claims from discrete lemmas. README
   scope statements are part of the contract.
4. **Verify before PR:** `lake build` must be clean (zero warnings).

## Toolchain

Pinned: `leanprover/lean4:v4.33.1` (see `lean-toolchain`). With elan
installed, `lake build` selects it automatically.