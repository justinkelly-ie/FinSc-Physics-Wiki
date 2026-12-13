---
title: Tick 4 (t = 4) — Central Flux Peak (+13)
---

# Tick 4 (`t = 4`) — Central Flux Peak (`+13`)

[Universe Evolution Chart (README)](../../../README.md) | [Executable App1 Spec](../FirstFiveTicksSpec.md) | [Prev: Tick 3 (`t = 3`)](Tick3.md) | [Next: Tick 5 (`t = 5`)](Tick5.md)

---

## Initial State

Entering Tick 4 from [Tick 3 (`t = 3`)](Tick3.md):

| Site (`Space 1`) | Polarity Weight | Directed Edge | Weight `u` (Mirror `-u`) |
| --- | --- | --- | --- |
| `[-2]` | `+1` | `[-1] -> [0]` | `-3` (`+3`) |
| `[-1]` | `+1` | `[0] -> [1]` | `+12` (`-12`) |
| `[0]` | `+3` | `[1] -> [2]` | `-3` (`+3`) |
| `[1]` | `-3` | | |
| `[2]` | `-1` | | |
| `[3]` | `-1` | | |

- **Active `Pol` Entries:** `12` | **Active Peel Work:** `308` | **Total Quadrance `Q`:** `206` | **Global Net Sum:** `0`

**Canonical `RecBox BoxInt` (`renderRecBox`):**

```text
{{{{{[]:[1]}:[2]}:[1]}:[-1], {{{[]:[1]}:[1]}:[1]}:[1]}:[-3], {{{{[]:[1]}:[1]}:[1]}:[-1], {[]:[1]}:[1]}:[12], {{[]:[1]}:[-2]}:[1], {{[]:[1]}:[-1]}:[1], {{[]:[1]}:[-1], {{{[]:[1]}:[-1]}:[1]}:[1]}:[-3], []:[3], {{[]:[1]}:[1], {{{[]:[1]}:[-1]}:[1]}:[-1]}:[3], {{[]:[1]}:[1]}:[-3], {{[]:[1]}:[2]}:[-1], {{[]:[1]}:[3]}:[-1], {{{{[]:[1]}:[1]}:[1]}:[1], {[]:[1]}:[-1]}:[-12], {{{{[]:[1]}:[2]}:[1]}:[1], {{{[]:[1]}:[1]}:[1]}:[-1]}:[3]}
```

---

## Actions on This Tick

1. **Blind Linear Evolution Sweep (`App1`):**
   - **Model A:** `stepFlatStepsWith 1 (canonDynamicsParams ModeLinear)`
   - **Model B:** `stepHereditaryWith 1 (canonDynamicsParams ModeLinear)`
   - **Parameters:** `ModeLinear`, `m_0 = 7` -> `QuadraticTriple(48, 14, 50)`.
2. **Checkerboard Pass 1 (`evenLinks`, ascending `posA`):**

| Link (`posA -> posB`) | Input `(pA, pB, u)` | Output `(pA', pB', u')` | Conserved `pA + pB` | Link Quadrance `q0 -> q1` |
| --- | --- | --- | --- | --- |
| `[0] -> [1]` | `(3, -3, 12)` | `(1, -1, 13)` | `0` | `180 -> 173` |

*(Note: `[-2] -> [-1]` with `(1, 1, 0)` and `[2] -> [3]` with `(-1, -1, 0)` satisfy `pA == pB && u == 0` and are skipped by `sweepAxisPass`.)*

3. **Checkerboard Pass 2 (`oddLinks`, ascending `posA`):**

| Link (`posA -> posB`) | Input `(pA, pB, u)` | Output `(pA', pB', u')` | Conserved `pA + pB` | Link Quadrance `q0 -> q1` |
| --- | --- | --- | --- | --- |
| `[-3] -> [-2]` | `(0, 1, 0)` | `(0, 1, 0)` | `1` | `2 -> 2` |
| `[-1] -> [0]` | `(1, 1, -3)` | `(1, 1, -3)` | `2` | `13 -> 13` |
| `[1] -> [2]` | `(-1, -1, -3)` | `(-1, -1, -3)` | `-2` | `13 -> 13` |
| `[3] -> [4]` | `(-1, 0, 0)` | `(-1, 0, 0)` | `-1` | `2 -> 2` |

4. **Passive External Observation (`observeClosedPure`):**
   - Observed via `observeClosedPure id` (`0 same : uOut = uIn`); `StreamYield = 5`, `StreamSkip = 0`.

---

## Output State

### Site Polarities (`Pol` Diagonal)

| Site (`Space 1`) | Polarity Weight |
| --- | --- |
| `[-2]` | `+1` |
| `[-1]` | `+1` |
| `[0]` | `+1` |
| `[1]` | `-1` |
| `[2]` | `-1` |
| `[3]` | `-1` |

### Directed Flux Edges (`Pol` Off-Diagonal)

| Directed Edge | Weight `u` | Antisymmetric Mirror | Weight `-u` |
| --- | --- | --- | --- |
| `[-1] -> [0]` | `-3` | `[0] -> [-1]` | `+3` |
| `[0] -> [1]` | `+13` | `[1] -> [0]` | `-13` |
| `[1] -> [2]` | `-3` | `[2] -> [1]` | `+3` |

### State Invariants

| Observable / Channel | Value |
| --- | --- |
| **Causal Load (`Load`) / Throttle (`Thr`)** | `[]` (`0` nodes) / `[]` (`0` nodes) |
| **Active `Pol` Entries** | `12` |
| **Active Peel Work (`rootActivePeelWork`)** | `314` |
| **Total Quadrance `Q`** | `199` ($\Delta Q = -7$, monotone $199 \le 206$) |
| **Global Net Sum** | `0` |
| **Pacing (`StreamYield` / `StreamSkip`)** | `5` / `0` |
| **Invariants** | `isCanonicalEvolutionState = True`, `verifyRootBalancedDipoles = True`, `Model A == Model B = True`, `parseRecBox` round-trip `True` |

**Canonical `RecBox BoxInt` (`renderRecBox`):**

```text
{{{{{[]:[1]}:[2]}:[1]}:[-1], {{{[]:[1]}:[1]}:[1]}:[1]}:[-3], {{{{[]:[1]}:[1]}:[1]}:[-1], {[]:[1]}:[1]}:[13], {{[]:[1]}:[-2]}:[1], {{[]:[1]}:[-1]}:[1], {{[]:[1]}:[-1], {{{[]:[1]}:[-1]}:[1]}:[1]}:[-3], []:[1], {{[]:[1]}:[1], {{{[]:[1]}:[-1]}:[1]}:[-1]}:[3], {{[]:[1]}:[1]}:[-1], {{[]:[1]}:[2]}:[-1], {{[]:[1]}:[3]}:[-1], {{{{[]:[1]}:[1]}:[1]}:[1], {[]:[1]}:[-1]}:[-13], {{{{[]:[1]}:[2]}:[1]}:[1], {{{[]:[1]}:[1]}:[1]}:[-1]}:[3]}
```

---

[Prev: Tick 3 (`t = 3`)](Tick3.md) | [Universe Evolution Chart (README)](../../../README.md) | [Next: Tick 5 (`t = 5`)](Tick5.md)
