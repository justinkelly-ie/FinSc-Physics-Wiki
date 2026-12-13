---
title: Tick 1 (t = 1) — First Flux & Neighbor Spread
---

# Tick 1 (`t = 1`) — First Flux & Neighbor Spread

[Universe Evolution Chart (README)](../../../README.md) | [Executable App1 Spec](../FirstFiveTicksSpec.md) | [Prev: Tick 0 (`t = 0`)](Tick0.md) | [Next: Tick 2 (`t = 2`)](Tick2.md)

---

## Initial State

Entering Tick 1 from [Tick 0 (`t = 0`)](Tick0.md):

| Site (`Space 1`) | Polarity Weight |
| --- | --- |
| `[0]` | `+10` |
| `[1]` | `-10` |

- **Directed Flux Edges:** *(none)*
- **Active `Pol` Entries:** `2` | **Active Peel Work:** `40` | **Total Quadrance `Q`:** `400` | **Global Net Sum:** `0`

**Canonical `RecBox BoxInt` (`renderRecBox`):**

```text
{[]:[10], {{[]:[1]}:[1]}:[-10]}
```

---

## Actions on This Tick

1. **Blind Linear Evolution Sweep (`App1`):**
   - **Model A:** `stepFlatStepsWith 1 (canonDynamicsParams ModeLinear)`
   - **Model B:** `stepHereditaryWith 1 (canonDynamicsParams ModeLinear)`
   - **Parameters:** `ModeLinear`, Pythagorean generator `m_0 = 7` -> `QuadraticTriple(48, 14, 50)`, `outerPasses = 1`, `innerTicks = 1`, `dpLagDiv = 0`.
2. **Checkerboard Pass 1 (`evenLinks`, ascending `posA`):**

| Link (`posA -> posB`) | Input `(pA, pB, u)` | Output `(pA', pB', u')` | Conserved `pA + pB` | Link Quadrance `q0 -> q1` |
| --- | --- | --- | --- | --- |
| `[0] -> [1]` | `(10, -10, 0)` | `(9, -9, 6)` | `0` | `400 -> 360` |

3. **Checkerboard Pass 2 (`oddLinks`, ascending `posA`):**

| Link (`posA -> posB`) | Input `(pA, pB, u)` | Output `(pA', pB', u')` | Conserved `pA + pB` | Link Quadrance `q0 -> q1` |
| --- | --- | --- | --- | --- |
| `[-1] -> [0]` | `(0, 9, 0)` | `(1, 8, -2)` | `9` | `162 -> 134` |
| `[1] -> [2]` | `(-9, 0, 0)` | `(-8, -1, -2)` | `-9` | `162 -> 134` |

4. **Passive External Observation (`observeClosedPure`):**
   - Observed via `observeClosedPure id` (`0 same : uOut = uIn`); `StreamYield = 3`, `StreamSkip = 0`.

---

## Output State

### Site Polarities (`Pol` Diagonal)

| Site (`Space 1`) | Polarity Weight |
| --- | --- |
| `[-1]` | `+1` |
| `[0]` | `+8` |
| `[1]` | `-8` |
| `[2]` | `-1` |

### Directed Flux Edges (`Pol` Off-Diagonal)

| Directed Edge | Weight `u` | Antisymmetric Mirror | Weight `-u` |
| --- | --- | --- | --- |
| `[-1] -> [0]` | `-2` | `[0] -> [-1]` | `+2` |
| `[0] -> [1]` | `+6` | `[1] -> [0]` | `-6` |
| `[1] -> [2]` | `-2` | `[2] -> [1]` | `+2` |

### State Invariants

| Observable / Channel | Value |
| --- | --- |
| **Causal Load (`Load`) / Throttle (`Thr`)** | `[]` (`0` nodes) / `[]` (`0` nodes) |
| **Active `Pol` Entries** | `10` (`4` sites + `6` directed edge entries) |
| **Active Peel Work (`rootActivePeelWork`)** | `196` |
| **Total Quadrance `Q`** | `304` ($\Delta Q = -96$, monotone $304 \le 400$) |
| **Global Net Sum** | `0` (`(+1 + 8 - 8 - 1) + 0 = 0`) |
| **Pacing (`StreamYield` / `StreamSkip`)** | `3` / `0` |
| **Invariants** | `isCanonicalEvolutionState = True`, `verifyRootBalancedDipoles = True`, `Model A == Model B = True`, `parseRecBox` round-trip `True` |

**Canonical `RecBox BoxInt` (`renderRecBox`):**

```text
{{{{{[]:[1]}:[2]}:[1]}:[-1], {{{[]:[1]}:[1]}:[1]}:[1]}:[-2], {{{{[]:[1]}:[1]}:[1]}:[-1], {[]:[1]}:[1]}:[6], {{[]:[1]}:[-1]}:[1], {{[]:[1]}:[-1], {{{[]:[1]}:[-1]}:[1]}:[1]}:[-2], []:[8], {{[]:[1]}:[1], {{{[]:[1]}:[-1]}:[1]}:[-1]}:[2], {{[]:[1]}:[1]}:[-8], {{[]:[1]}:[2]}:[-1], {{{{[]:[1]}:[1]}:[1]}:[1], {[]:[1]}:[-1]}:[-6], {{{{[]:[1]}:[2]}:[1]}:[1], {{{[]:[1]}:[1]}:[1]}:[-1]}:[2]}
```

---

[Prev: Tick 0 (`t = 0`)](Tick0.md) | [Universe Evolution Chart (README)](../../../README.md) | [Next: Tick 2 (`t = 2`)](Tick2.md)
