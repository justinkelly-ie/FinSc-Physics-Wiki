---
title: Tick 2 (t = 2) — Central Flux Amplification
---

# Tick 2 (`t = 2`) — Central Flux Amplification

[Universe Evolution Chart (README)](../../../README.md) | [Executable App1 Spec](../FirstFiveTicksSpec.md) | [Prev: Tick 1 (`t = 1`)](Tick1.md) | [Next: Tick 3 (`t = 3`)](Tick3.md)

---

## Initial State

Entering Tick 2 from [Tick 1 (`t = 1`)](Tick1.md):

| Site (`Space 1`) | Polarity Weight | Directed Edge | Weight `u` (Mirror `-u`) |
| --- | --- | --- | --- |
| `[-1]` | `+1` | `[-1] -> [0]` | `-2` (`+2`) |
| `[0]` | `+8` | `[0] -> [1]` | `+6` (`-6`) |
| `[1]` | `-8` | `[1] -> [2]` | `-2` (`+2`) |
| `[2]` | `-1` | | |

- **Active `Pol` Entries:** `10` | **Active Peel Work:** `196` | **Total Quadrance `Q`:** `304` | **Global Net Sum:** `0`

**Canonical `RecBox BoxInt` (`renderRecBox`):**

```text
{{{{{[]:[1]}:[2]}:[1]}:[-1], {{{[]:[1]}:[1]}:[1]}:[1]}:[-2], {{{{[]:[1]}:[1]}:[1]}:[-1], {[]:[1]}:[1]}:[6], {{[]:[1]}:[-1]}:[1], {{[]:[1]}:[-1], {{{[]:[1]}:[-1]}:[1]}:[1]}:[-2], []:[8], {{[]:[1]}:[1], {{{[]:[1]}:[-1]}:[1]}:[-1]}:[2], {{[]:[1]}:[1]}:[-8], {{[]:[1]}:[2]}:[-1], {{{{[]:[1]}:[1]}:[1]}:[1], {[]:[1]}:[-1]}:[-6], {{{{[]:[1]}:[2]}:[1]}:[1], {{{[]:[1]}:[1]}:[1]}:[-1]}:[2]}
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
| `[-2] -> [-1]` | `(0, 1, 0)` | `(0, 1, 0)` | `1` | `2 -> 2` |
| `[0] -> [1]` | `(8, -8, 6)` | `(6, -6, 10)` | `0` | `292 -> 244` |
| `[2] -> [3]` | `(-1, 0, 0)` | `(-1, 0, 0)` | `-1` | `2 -> 2` |

3. **Checkerboard Pass 2 (`oddLinks`, ascending `posA`):**

| Link (`posA -> posB`) | Input `(pA, pB, u)` | Output `(pA', pB', u')` | Conserved `pA + pB` | Link Quadrance `q0 -> q1` |
| --- | --- | --- | --- | --- |
| `[-1] -> [0]` | `(1, 6, -2)` | `(2, 5, -3)` | `7` | `78 -> 67` |
| `[1] -> [2]` | `(-6, -1, -2)` | `(-5, -2, -3)` | `-7` | `78 -> 67` |

4. **Passive External Observation (`observeClosedPure`):**
   - Observed via `observeClosedPure id` (`0 same : uOut = uIn`); `StreamYield = 5`, `StreamSkip = 0`.

---

## Output State

### Site Polarities (`Pol` Diagonal)

| Site (`Space 1`) | Polarity Weight |
| --- | --- |
| `[-1]` | `+2` |
| `[0]` | `+5` |
| `[1]` | `-5` |
| `[2]` | `-2` |

### Directed Flux Edges (`Pol` Off-Diagonal)

| Directed Edge | Weight `u` | Antisymmetric Mirror | Weight `-u` |
| --- | --- | --- | --- |
| `[-1] -> [0]` | `-3` | `[0] -> [-1]` | `+3` |
| `[0] -> [1]` | `+10` | `[1] -> [0]` | `-10` |
| `[1] -> [2]` | `-3` | `[2] -> [1]` | `+3` |

### State Invariants

| Observable / Channel | Value |
| --- | --- |
| **Causal Load (`Load`) / Throttle (`Thr`)** | `[]` (`0` nodes) / `[]` (`0` nodes) |
| **Active `Pol` Entries** | `10` |
| **Active Peel Work (`rootActivePeelWork`)** | `284` |
| **Total Quadrance `Q`** | `234` ($\Delta Q = -70$, monotone $234 \le 304$) |
| **Global Net Sum** | `0` |
| **Pacing (`StreamYield` / `StreamSkip`)** | `5` / `0` |
| **Invariants** | `isCanonicalEvolutionState = True`, `verifyRootBalancedDipoles = True`, `Model A == Model B = True`, `parseRecBox` round-trip `True` |

**Canonical `RecBox BoxInt` (`renderRecBox`):**

```text
{{{{{[]:[1]}:[2]}:[1]}:[-1], {{{[]:[1]}:[1]}:[1]}:[1]}:[-3], {{{{[]:[1]}:[1]}:[1]}:[-1], {[]:[1]}:[1]}:[10], {{[]:[1]}:[-1]}:[2], {{[]:[1]}:[-1], {{{[]:[1]}:[-1]}:[1]}:[1]}:[-3], []:[5], {{[]:[1]}:[1], {{{[]:[1]}:[-1]}:[1]}:[-1]}:[3], {{[]:[1]}:[1]}:[-5], {{[]:[1]}:[2]}:[-2], {{{{[]:[1]}:[1]}:[1]}:[1], {[]:[1]}:[-1]}:[-10], {{{{[]:[1]}:[2]}:[1]}:[1], {{{[]:[1]}:[1]}:[1]}:[-1]}:[3]}
```

---

[Prev: Tick 1 (`t = 1`)](Tick1.md) | [Universe Evolution Chart (README)](../../../README.md) | [Next: Tick 3 (`t = 3`)](Tick3.md)
