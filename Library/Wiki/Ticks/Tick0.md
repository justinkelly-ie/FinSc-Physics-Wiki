---
title: Tick 0 (t = 0) — Vacuum Split [] = +M - M
---

# Tick 0 (`t = 0`) — Vacuum Split `[] = +M - M`

[Universe Evolution Chart (README)](../../../README.md) | [Executable App1 Spec](../FirstFiveTicksSpec.md) | [Prev: Pre-Time (`[]`)](PreTime.md) | [Next: Tick 1 (`t = 1`)](Tick1.md)

---

## Initial State

Entering Tick 0 from [Pre-Time (`[]`)](PreTime.md):

| Observable / Channel | Value |
| --- | --- |
| **Active Sites (`Pol` diagonal)** | *(none)* |
| **Directed Flux Edges (`Pol` off-diagonal)** | *(none)* |
| **Causal Load (`Load`) / Throttle (`Thr`)** | `[]` / `[]` |
| **Active `Pol` Entries** | `0` |
| **Active Peel Work** | `0` |
| **Total Quadrance `Q`** | `0` |
| **Global Net Sum** | `0` |

**Canonical `RecBox BoxInt` (`renderRecBox`):**

```text
[]
```

---

## Actions on This Tick

1. **Zero-Sum Vacuum Split (`[] = +10 - 10`):**
   - **Model A:** Execute `splitFlatFromVacuum [0] [1] 10 uPre'` on the linear `ClosedBox`, adding `+10` at `[0]` and `-10` at `[1]`.
   - **Model B:** Execute `injectHereditaryState (seedBoundDipole (recBoxBasis 1) [0] [1] 10) uPre'`, packing the identical zero-sum dipole into `Configuration` (`[] : +10` and `{{[]:[1]}:[1]} : -10` along emergent axis atom `axisAtom 0 = {[]:[1]}`).
2. **Passive External Observation (`observeClosedPure`):**
   - Observe the split state via `observeClosedPure id` (`0 same : uOut = uIn`).
   - No local quadratic exchange sweep runs on `t = 0` (`StreamYield = 0`, `StreamSkip = 0`).

---

## Output State

### Site Polarities (`Pol` Diagonal)

| Site (`Space 1`) | Hereditary Key (`RecBox BoxInt`) | Polarity Weight |
| --- | --- | --- |
| `[0]` | `[]` | `+10` |
| `[1]` | `{{[]:[1]}:[1]}` | `-10` |

### Directed Flux Edges (`Pol` Off-Diagonal)

*(none — all off-diagonal flux weights are `0` and zero-pruned)*

### State Invariants

| Observable / Channel | Value |
| --- | --- |
| **Causal Load (`Load`) / Throttle (`Thr`)** | `[]` (`0` nodes) / `[]` (`0` nodes) |
| **Active `Pol` Entries** | `2` |
| **Active Peel Work (`rootActivePeelWork`)** | `40` |
| **Total Quadrance `Q`** | `400` ($\Delta Q = +400$ from vacuum split) |
| **Global Net Sum** | `0` (`+10 + (-10) = 0`) |
| **Pacing (`StreamYield` / `StreamSkip`)** | `0` / `0` |
| **Invariants** | `isCanonicalEvolutionState = True`, `verifyRootBalancedDipoles = True`, `Model A == Model B = True`, `parseRecBox` round-trip `True` |

**Canonical `RecBox BoxInt` (`renderRecBox`):**

```text
{[]:[10], {{[]:[1]}:[1]}:[-10]}
```

---

[Prev: Pre-Time (`[]`)](PreTime.md) | [Universe Evolution Chart (README)](../../../README.md) | [Next: Tick 1 (`t = 1`)](Tick1.md)
