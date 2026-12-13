---
title: Dimensional Expansion, Shape 5 Relicing & Scale Invariance
---

# Dimensional Expansion, Shape 5 Relicing & Scale Invariance

[Universe Evolution Chart (README)](../../../README.md) | [Executable App1 Spec](../FirstFiveTicksSpec.md) | [Tick 0](Tick0.md) | [Tick 5](Tick5.md)

---

## Two-Stage Local Mechanism (Zero `maxDim` Cap)

1. **Stage 1 — `2D`-Normalized `stepCausalLoadBox` + `ModeNucleate 1 4`:**
   - In [`Evolution.idr`](../../../../FinSc-SpaceTime/src/FinScSpaceTime/Dynamics/Evolution.idr), retarded load retention is normalized by active stencil coordination `nbrs = boxNonZeroCount unitSt` (`effNum = 4 * decayNum`, `effDen = nbrs * decayDen`).
   - This leaves `2D` (`nbrs = 4`) bit-for-bit identical (`7/32`) while keeping total neighbor load retention strictly subcritical ($7/8 < 1$) across all dimensions $D \ge 1$.
   - Whenever an emergent-axis link (`ax.allowEmergentAxes == True`) hits a full in-plane bottleneck (`yCnt == 0 && sCnt > 0`), `firstMissingAxis` + `applyOrthoRedirect` redirects its `sCnt` skipped sub-ticks onto the smallest locally absent orthogonal `axisAtom` via `exchangeQuadraticTriple`.
2. **Stage 2 — Local Shape 5 Flow Relicing (`stepHereditaryRelicWith 1 4`):**
   - In [`HereditaryUniverse.idr`](../../../../FinSc-SpaceTime/src/FinScSpaceTime/Dynamics/HereditaryUniverse.idr), `relicCooledBonds` peels a zero-sum fraction `1 / relicDiv` (`relicDiv = 4`) of opposing dipole weight (`pA * pB < 0`) on congested links (`linkLoadSum >= dpLagDiv`) out of active `Pol` into inert **Shape 5** `mkLocalizedKey` relics stamped with the axis `axKey`, preserving `totalMassRecBox == 0`, `verifyRootBalancedDipoles == True`, and monotone quadrance.

---

## Stage 1 Live `App1` Results (Normalized `Load`, No Relicing)

| Run (`ModeNucleate 1 4`) | `Pre` | `t = 0` | `t = 1` | `t = 2` | `t = 3` | `t = 4` | `t = 5` | Final `Q` |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| **`amp = 4096`** (`Q_0 = 67.1M`) | `0D` | `1D` | `1D` | `1D` | `1D` | `1D` | `1D` | `66,939,171` |
| **`amp = 6600`** (`Q_0 = 174.2M`) | `0D` | `1D` | `2D` | `2D` | `2D` | `3D` | `3D` | `173,753,809` |
| **`amp = 8192`** (`Q_0 = 268.4M`) | `0D` | `1D` | `2D` | `3D` | `4D` | `5D` | `6D` | `267,550,063` |
| **`amp = 11000`** (`Q_0 = 484.0M`) | `0D` | `1D` | `2D` | `3D` | `4D` | `5D` | `6D` | `482,911,834` |
| **`amp = 13500`** (`Q_0 = 729.0M`) | `0D` | `1D` | `2D` | `3D` | `4D` | `5D` | `6D` | `727,558,368` |

*Compare `amp = 6600` before vs. after `2D`-normalization: without `2D`-normalization it climbed `2D -> 3D -> 4D` on `t = 4..5`; with `2D`-normalization it **stabilized at `3D` across `t = 4..5`** (`dim = 3 -> 3`).*

---

## Stage 2 Live `App1` Results (`2D`-Normalized `Load` + Shape 5 Relicing, `relicDiv = 4`)

### 1. Sub-Saturation (`amp = 4096`, `Q_0 = 67,108,864`) — Stays `1D`

| Observable | `Pre` | `t = 0` | `t = 1` | `t = 2` | `t = 3` | `t = 4` | `t = 5` |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| **Emergent Dim `D`** | `0` | `1` | `1` | `1` | `1` | `1` | `1` |
| **Active `Q_act` (`Q_act/Q_0`)** | `0` (`0.0%`) | `67108864` (`100.0%`) | `38179158` (`56.8%`) | `23265584` (`34.6%`) | `16377404` (`24.4%`) | `13346778` (`19.8%`) | `12462209` (`18.5%`) |
| **Relic `Q_rel` (`Q_rel/Q_0`)** | `0` (`0.0%`) | `0` (`0.0%`) | `4129024` (`6.1%`) | `12180100` (`18.1%`) | `20070400` (`29.9%`) | `26378496` (`39.3%`) | `30140100` (`44.9%`) |
| **Defect `Q_def/Q_0`** | `0.0%` | `0.0%` | `36.9%` | `47.1%` | `45.6%` | `40.8%` | `36.5%` |
| **Relic L1 (`relL1/(2*amp)`)** | `0` (`0.0%`) | `0` (`0.0%`) | `2032` (`24.8%`) | `3490` (`42.6%`) | `4480` (`54.6%`) | `5136` (`62.6%`) | `5490` (`67.0%`) |
| **`Net Sum` / `Balanced`** | `0` / `True` | `0` / `True` | `0` / `True` | `0` / `True` | `0` / `True` | `0` / `True` | `0` / `True` |

### 2. Stabilized `2+1D` Regimes (`amp = 6600` and `amp = 8192`)

| Run | `Pre` | `t = 0` | `t = 1` | `t = 2` | `t = 3` | `t = 4` | `t = 5` |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| **`amp = 6600` (`D`)** | `0D` | `1D` | `2D` | `2D` | `2D` | `2D` | `2D` |
| **`amp = 6600` (`Q_act / Q_rel / Q_def`)** | `0 / 0 / 0` | `100% / 0% / 0%` | `58.0% / 5.9% / 35.9%` | `35.5% / 17.9% / 46.4%` | `24.7% / 29.9% / 45.2%` | `20.4% / 39.1% / 40.4%` | `18.9% / 44.8% / 36.2%` |
| **`amp = 6600` (`relL1`)** | `0` (`0.0%`) | `0` (`0.0%`) | `3228` (`24.4%`) | `5692` (`43.1%`) | `7456` (`56.4%`) | `8682` (`65.7%`) | `9520` (`72.1%`) |
| **`amp = 8192` (`D`)** | `0D` | `1D` | `2D` | `2D` | `2D` | `2D` | `2D` |
| **`amp = 8192` (`Q_act / Q_rel / Q_def`)** | `0 / 0 / 0` | `100% / 0% / 0%` | `58.1% / 5.9% / 35.9%` | `35.5% / 17.9% / 46.4%` | `24.0% / 30.4% / 45.5%` | `18.4% / 40.9% / 40.5%` | `16.2% / 48.4% / 35.2%` |
| **`amp = 8192` (`relL1`)** | `0` (`0.0%`) | `0` (`0.0%`) | `4006` (`24.4%`) | `7070` (`43.1%`) | `9320` (`56.8%`) | `10944` (`66.7%`) | `12052` (`73.5%`) |

### 3. Supercritical `6D` Regimes (`amp = 11000` and `amp = 13500`)

| Run | `Pre` | `t = 0` | `t = 1` | `t = 2` | `t = 3` | `t = 4` | `t = 5` |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| **`amp = 11000` (`D`)** | `0D` | `1D` | `2D` | `3D` | `4D` | `5D` | `6D` |
| **`amp = 11000` (`Q_act / Q_rel / Q_def`)** | `0 / 0 / 0` | `100% / 0% / 0%` | `62.9% / 5.2% / 31.7%` | `51.9% / 12.0% / 36.0%` | `47.6% / 17.4% / 34.9%` | `45.9% / 20.9% / 33.0%` | `45.5% / 22.3% / 32.1%` |
| **`amp = 13500` (`D`)** | `0D` | `1D` | `2D` | `3D` | `4D` | `5D` | `6D` |
| **`amp = 13500` (`Q_act / Q_rel / Q_def`)** | `0 / 0 / 0` | `100% / 0% / 0%` | `62.9% / 5.2% / 31.7%` | `54.5% / 10.7% / 34.6%` | `51.7% / 14.5% / 33.7%` | `50.6% / 16.1% / 33.2%` | `50.1% / 16.6% / 33.1%` |

---

## Cosmic Scale-Invariance Sweep ($\lambda = 1, 2, 4$ at Fixed $\rho_0 = 121 / 42$)

Scaling $\text{amp} \to \lambda\,\text{amp}$ and $\text{dpLagDiv} \to \lambda^2\,\text{dpLagDiv}$ preserves the dimensionless load ratio $\rho_0 = Q_0 / (4 \cdot \text{paceBudget})$:

| Scale $\lambda$ (`amp`, `lagDiv`, `Q_0`) | `D(t)` (`t=0..5`) | `t = 1` (`Q_act / Q_rel`) | `t = 3` (`Q_act / Q_rel`) | `t = 5` (`Q_act / Q_rel / Q_def`) | `t = 5` `relL1/(2*amp)` |
| :--- | :---: | :---: | :---: | :---: | :---: |
| **$\lambda = 1$** (`11000`, `6M`, `484M`) | `1, 2, 3, 4, 5, 6` | `62.9% / 5.2%` | `47.6% / 17.4%` | `45.5% / 22.3% / 32.1%` | `55.3%` |
| **$\lambda = 2$** (`22000`, `24M`, `1,936M`) | `1, 2, 3, 4, 5, 6` | `62.9% / 5.2%` | `47.6% / 17.4%` | `45.5% / 22.3% / 32.0%` | `55.5%` |
| **$\lambda = 4$** (`44000`, `96M`, `7,744M`) | `1, 2, 3, 4, 5, 6` | `62.9% / 5.2%` | `47.6% / 17.4%` | `45.5% / 22.4% / 32.0%` | `55.6%` |

```mermaid
flowchart LR
  pre["Pre-Time: 0D\n[]"]
  t0["t = 0: 1D (X)\nQ_act = 100%, Q_rel = 0%"]
  s4096["amp = 4096 (Stage 2)\nStays 1D (t=1..5)\nQ_act 18.5%, Q_rel 44.9%"]
  s8192["amp = 6600..8192 (Stage 2)\nStabilizes at 2D (t=1..5)\nQ_act 16.2-18.9%, Q_rel 44.8-48.4%"]
  s11000["amp = 11000 * lambda (Stage 2)\nScale-invariant 1D -> 6D\nQ_act 45.5%, Q_rel 22.3-22.4%"]
  pre --> t0
  t0 --> s4096
  t0 --> s8192
  t0 --> s11000
```

## Key Takeaways
1. **Shape 5 relicing genuinely stabilizes dimensional growth:** `amp = 6600` and `amp = 8192` both nucleated `1D -> 2D` and stabilized cleanly at `2D` (`0 -> 1 -> 2 -> 2 -> 2 -> 2 -> 2`), locking `~45–48%` of initial quadrance into inert Shape 5 relics while active radiation cooled to `~16–19%`.
2. **Exact scale-free proportions:** Across $\lambda = 1, 2, 4$ (`11k -> 44k` amplitude, `16x` energy range), `D(t)` and all radiation/relic/defect `Proportion`s match to **within `0.1–0.3%`** — confirming that the model's sector fractions are genuine dimensionless invariants of $\rho_0$ rather than small-integer artifacts.

---

[Universe Evolution Chart (README)](../../../README.md) | [Executable App1 Spec](../FirstFiveTicksSpec.md)
