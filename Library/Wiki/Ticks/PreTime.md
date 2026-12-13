---
title: Pre-Time — Closed 0D Vacuum []
---

# Pre-Time — Closed 0D Vacuum `[]`

[Universe Evolution Chart (README)](../../../README.md) | [Executable App1 Spec](../FirstFiveTicksSpec.md) | [Next: Tick 0 (`t = 0`)](Tick0.md)

---

## Initial State

Before booting the closed `App1` handle, there is no spatial basis instance, no active site, no directed edge, and no elapsed tick: the universe has not yet been instantiated.

- **Pre-boot handle:** None (`ClosedBox` not yet constructed)
- **Multiset support:** Empty (`0` entries)

---

## Actions on This Step

1. **Boot Model A (`ClosedBox (AxisBasis (Space 1)) (EvolutionState (Space 1))`):**
   - Execute `bootFlatWith (spaceBasis {n = 1})`, creating the linear `QTT 1` handle initialized to `neutral` (`BoxLeaf` across `Pol`, `Load`, and `Thr`).
2. **Boot Model B (`ClosedBox () Configuration`):**
   - Execute `bootHereditary0D`, creating the linear `QTT 1` handle initialized to `emptyRecBox` (`[]`).
3. **Passive External Observation (`observeClosedPure`):**
   - Observe the state via `observeClosedPure id` carrying the erased non-interference proof `0 same : uOut = uIn`.
   - Zero checkerboard sweeps, zero `StreamYield`, zero `StreamSkip`.

---

## Output State

| Observable / Channel | Value |
| --- | --- |
| **Active Sites (`Pol` diagonal)** | *(none)* |
| **Directed Flux Edges (`Pol` off-diagonal)** | *(none)* |
| **Causal Load (`Load`)** | `[]` (`0` nodes) |
| **Bresenham Throttle (`Thr`)** | `[]` (`0` nodes) |
| **Active `Pol` Entries** | `0` |
| **Active Peel Work (`rootActivePeelWork`)** | `0` |
| **Total Quadrance `Q`** | `0` |
| **Global Net Sum** | `0` |
| **Pacing (`StreamYield` / `StreamSkip`)** | `0` / `0` |
| **Invariants** | `isCanonicalEvolutionState = True`, `verifyRootBalancedDipoles = True`, `Model A == Model B = True`, `parseRecBox` round-trip `True` |

**Canonical `RecBox BoxInt` (`renderRecBox`):**

```text
[]
```

---

[Universe Evolution Chart (README)](../../../README.md) | [Next: Tick 0 (`t = 0`)](Tick0.md)
