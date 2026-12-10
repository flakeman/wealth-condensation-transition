# Wealth Condensation Phase Transition

[![DOI](https://zenodo.org/badge/DOI/10.5281/zenodo.24957506.svg)](https://doi.org/10.5281/zenodo.24957506)

A machine-checked formalization in **Lean 4** (`v4.36.0`) of an original cross-domain macroeconomic stability law by **Vladimir Kulanov**, mapping Bose–Einstein condensation and Thermodynamic Uncertainty Relations (TUR) onto Pareto wealth inequality.

## Verification Standard
- **Zero `sorry` policy:** Complete machine-checked proof without unproven steps.
- **Minimal axiom footprint:** Depends on zero external axioms, verified via `#print axioms` in `Challenge.lean`.

## Mathematical Statement
Given total wealth $W$, agent count $N$, accumulation intensity $\kappa$, and redistribution/exchange rate $\tau$:
- **Subcritical (stable) regime:** $\kappa W \le \tau N$
- **Supercritical (condensation) regime:** $\kappa W > \tau N$

In `WealthCondensation/Proof.lean`, we prove the phase dichotomy (`condensation_phase_dichotomy`) and monotonicity of stability under redistribution (`redistribution_preserves_stability`).

## How to Verify
```bash
lake build
```
