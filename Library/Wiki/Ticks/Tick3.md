---
title: Tick 3 (t = 3) — Outer Site Expansion ([-2] and [+3])
---

# Tick 3 (`t = 3`) — Outer Site Expansion (`[-2]` and `[3]`)

[Universe Evolution Chart (README)](../../../README.md) | [Executable App1 Spec](../FirstFiveTicksSpec.md) | [Prev: Tick 2 (`t = 2`)](Tick2.md) | [Next: Tick 4 (`t = 4`)](Tick4.md)

---

## Initial State

Entering Tick 3 from [Tick 2 (`t = 2`)](Tick2.md):

| Site (`Space 1`) | Polarity Weight | Directed Edge | Weight `u` (Mirror `-u`) |
| --- | --- | --- | --- |
| `[-1]` | `+2` | `[-1] -> [0]` | `-3` (`+3`) |
| `[0]` | `+5` | `[0] -> [1]` | `+10` (`-10`) |
| `[1]` | `-5` | `[1] -> [2]` | `-3` (`+3`) |
| `[2]` | `-2` | | |

- **Active `Pol` Entries:** `10` | **Active Peel Work:** `284` | **Total Quadrance `Q`:** `234` | **Global Net Sum:** `0`

**Canonical `RecBox BoxInt` (`renderRecBox`):**

```text
{{{{{[]:[1]}:[2]}:[1]}:[-1], {{{[]:[1]}:[1]}:[1]}:[1]}:[-3], {{{{[]:[1]}:[1]}:[1]}:[-1], {[]:[1]}:[1]}:[10], {{[]:[1]}:[-1]}:[2], {{[]:[1]}:[-1], {{{[]:[1]}:[-1]}:[1]}:[1]}:[-3], []:[5], {{[]:[1]}:[1], {{{[]:[1]}:[-1]}:[1]}:[-1]}:[3], {{[]:[1]}:[1]}:[-5], {{[]:[1]}:[2]}:[-2], {{{{[]:[1]}:[1]}:[1]}:[1], {[]:[1]}:[-1]}:[-10], {{{{[]:[1]}:[2]}:[1]}:[1], {{{[]:[1]}:[1]}:[1]}:[-1]}:[3]}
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
| `[-2] -> [-1]` | `(0, 2, 0)` | `(1, 1, 0)` | `2` | `8 -> 4` |
| `[0] -> [1]` | `(5, -5, 10)` | `(3, -3, 12)` | `0` | `200 -> 180` |
| `[2] -> [3]` | `(-2, 0, 0)` | `(-1, -1, 0)` | `-2` | `8 -> 4` |

3. **Checkerboard Pass 2 (`oddLinks`, ascending `posA`):**

| Link (`posA -> posB`) | Input `(pA, pB, u)` | Output `(pA', pB', u')` | Conserved `pA + pB` | Link Quadrance `q0 -> q1` |
| --- | --- | --- | --- | --- |
| `[-1] -> [0]` | `(1, 3, -3)` | `(1, 3, -3)` | `4` | `29 -> 29` |
| `[1] -> [2]` | `(-3, -1, -3)` | `(-3, -1, -3)` | `-4` | `29 -> 29` |

4. **Passive External Observation (`observeClosedPure`):**
   - Observed via `observeClosedPure id` (`0 same : uOut = uIn`); `StreamYield = 5`, `StreamSkip = 0`.

---

## Output State

### Site Polarities (`Pol` Diagonal)

| Site (`Space 1`) | Polarity Weight |
| --- | --- |
| `[-2]` | `+1` |
| `[-1]` | `+1` |
| `[0]` | `+3` |
| `[1]` | `-3` |
| `[2]` | `-1` |
| `[3]` | `-1` |

### Directed Flux Edges (`Pol` Off-Diagonal)

| Directed Edge | Weight `u` | Antisymmetric Mirror | Weight `-u` |
| --- | --- | --- | --- |
| `[-1] -> [0]` | `-3` | `[0] -> [-1]` | `+3` |
| `[0] -> [1]` | `+12` | `[1] -> [0]` | `-12` |
| `[1] -> [2]` | `-3` | `[2] -> [1]` | `+3` |

### State Invariants

| Observable / Channel | Value |
| --- | --- |
| **Causal Load (`Load`) / Throttle (`Thr`)** | `[]` (`0` nodes) / `[]` (`0` nodes) |
| **Active `Pol` Entries** | `12` (`6` sites + `6` directed edge entries) |
| **Active Peel Work (`rootActivePeelWork`)** | `308` |
| **Total Quadrance `Q`** | `206` ($\Delta Q = -28$, monotone $206 \le 234$) |
| **Global Net Sum** | `0` |
| **Pacing (`StreamYield` / `StreamSkip`)** | `5` / `0` |
| **Invariants** | `isCanonicalEvolutionState = True`, `verifyRootBalancedDipoles = True`, `Model A == Model B = True`, `parseRecBox` round-trip `True` |

**Canonical `RecBox BoxInt` (`renderRecBox`):**

```text
{{{{{[]:[1]}:[2]}:[1]}:[-1], {{{[]:[1]}:[1]}:[1]}:[1]}:[-3], {{{{[]:[1]}:[1]}:[1]}:[-1], {[]:[1]}:[1]}:[12], {{[]:[1]}:[-2]}:[1], {{[]:[1]}:[-1]}:[1], {{[]:[1]}:[-1], {{{[]:[1]}:[-1]}:[1]}:[1]}:[-3], []:[3], {{[]:[1]}:[1], {{{[]:[1]}:[-1]}:[1]}:[-1]}:[3], {{[]:[1]}:[1]}:[-3], {{[]:[1]}:[2]}:[-1], {{[]:[1]}:[3]}:[-1], {{{{[]:[1]}:[1]}:[1]}:[1], {[]:[1]}:[-1]}:[-12], {{{{[]:[1]}:[2]}:[1]}:[1], {{{[]:[1]}:[1]}:[1]}:[-1]}:[3]}
```

---

[Prev: Tick 2 (`t = 2`)](Tick2.md) | [Universe Evolution Chart (README)](../../../README.md) | [Next: Tick 4 (`t = 4`)](Tick4.md)
