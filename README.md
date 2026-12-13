---
title: FinSc-Physics-Wiki README
---

# FinSc-Physics-Wiki

**Layer 4 Sterling definitions, `QTT 0` compile-time checks, and algebraic physics verification suite for [`FinSc-Physics`](../FinSc-Physics).**

---

## First Five Ticks of the Universe (`App1` Trace)

Live linear `App1` (`ClosedBox`, `QTT 1`, `NoThrow`) evolution from the **Pre-Time empty multiset `[]`** through the **`t = 0` vacuum split (`[] = +10 - 10`)** and the first five checkerboard sweeps (`t = 1..5`, `ModeLinear`, Pythagorean triple `(48, 14, 50)` for `m_0 = 7`), verified identically across **Model A** (`Space 1`) and **Model B** (`Configuration = RecBox BoxInt`) in [`FirstFiveTicksSpec.md`](Library/Wiki/FirstFiveTicksSpec.md).

Time advances **horizontally across the top** (`Pre-Time -> t = 0 -> ... -> t = 5`); the **multiset state and observables evolve vertically** down each column (`·` denotes an unallocated/zero-pruned entry).

| Multiset Row / Observable | [Pre-Time (`[]`)](Library/Wiki/Ticks/PreTime.md) | [`t = 0`](Library/Wiki/Ticks/Tick0.md) | [`t = 1`](Library/Wiki/Ticks/Tick1.md) | [`t = 2`](Library/Wiki/Ticks/Tick2.md) | [`t = 3`](Library/Wiki/Ticks/Tick3.md) | [`t = 4`](Library/Wiki/Ticks/Tick4.md) | [`t = 5`](Library/Wiki/Ticks/Tick5.md) |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| **`App1` Action** | Boot `[]` | Split `+10 / -10` | Sweep 1 | Sweep 2 | Sweep 3 | Sweep 4 | Sweep 5 + Close |
| **Site `[-2]`** | `·` | `·` | `·` | `·` | `+1` | `+1` | `+1` |
| **Site `[-1]`** | `·` | `·` | `+1` | `+2` | `+1` | `+1` | `+1` |
| **Site `[0]`** | `·` | `+10` | `+8` | `+5` | `+3` | `+1` | `-1` |
| **Site `[1]`** | `·` | `-10` | `-8` | `-5` | `-3` | `-1` | `+1` |
| **Site `[2]`** | `·` | `·` | `-1` | `-2` | `-1` | `-1` | `-1` |
| **Site `[3]`** | `·` | `·` | `·` | `·` | `-1` | `-1` | `-1` |
| **Flux `[-1] -> [0]`** *(mirror `-u`)* | `·` | `·` | `-2` *(+2)* | `-3` *(+3)* | `-3` *(+3)* | `-3` *(+3)* | `-2` *(+2)* |
| **Flux `[0] -> [1]`** *(mirror `-u`)* | `·` | `·` | `+6` *(-6)* | `+10` *(-10)* | `+12` *(-12)* | `+13` *(-13)* | `+13` *(-13)* |
| **Flux `[1] -> [2]`** *(mirror `-u`)* | `·` | `·` | `-2` *(+2)* | `-3` *(+3)* | `-3` *(+3)* | `-3` *(+3)* | `-2` *(+2)* |
| **`Load` / `Thr` Channels** | `[]` / `[]` | `[]` / `[]` | `[]` / `[]` | `[]` / `[]` | `[]` / `[]` | `[]` / `[]` | `[]` / `[]` |
| **Active `Pol` Entries** | `0` | `2` | `10` | `10` | `12` | `12` | `12` |
| **Active Peel Work** | `0` | `40` | `196` | `284` | `308` | `314` | `278` |
| **Total Quadrance `Q`** | `0` | `400` | `304` | `234` | `206` | `199` | `189` |
| **Global Net Sum** | `0` | `0` | `0` | `0` | `0` | `0` | `0` |
| **Pacing (`Yield` / `Skip`)** | `0` / `0` | `0` / `0` | `3` / `0` | `5` / `0` | `5` / `0` | `5` / `0` | `5` / `0` |
| **Model A == Model B** | `True` | `True` | `True` | `True` | `True` | `True` | `True` |
| **Tick Page** | [PreTime](Library/Wiki/Ticks/PreTime.md) | [Tick0](Library/Wiki/Ticks/Tick0.md) | [Tick1](Library/Wiki/Ticks/Tick1.md) | [Tick2](Library/Wiki/Ticks/Tick2.md) | [Tick3](Library/Wiki/Ticks/Tick3.md) | [Tick4](Library/Wiki/Ticks/Tick4.md) | [Tick5](Library/Wiki/Ticks/Tick5.md) |

```mermaid
flowchart LR
  pre["Pre-Time\nMultiset: []\nQ = 0, net = 0"]
  t0["t = 0 (Split)\nSites: [0]:+10, [1]:-10\nEdges: none\nQ = 400, net = 0"]
  t1["t = 1 (Sweep 1)\nSites: [-1]:+1, [0]:+8, [1]:-8, [2]:-1\nEdges: -2, +6, -2\nQ = 304, net = 0"]
  t2["t = 2 (Sweep 2)\nSites: [-1]:+2, [0]:+5, [1]:-5, [2]:-2\nEdges: -3, +10, -3\nQ = 234, net = 0"]
  t3["t = 3 (Sweep 3)\nSites: [-2]:+1, [-1]:+1, [0]:+3, [1]:-3, [2]:-1, [3]:-1\nEdges: -3, +12, -3\nQ = 206, net = 0"]
  t4["t = 4 (Sweep 4)\nSites: [-2]:+1, [-1]:+1, [0]:+1, [1]:-1, [2]:-1, [3]:-1\nEdges: -3, +13, -3\nQ = 199, net = 0"]
  t5["t = 5 (Sweep 5)\nSites: [-2]:+1, [-1]:+1, [0]:-1, [1]:+1, [2]:-1, [3]:-1\nEdges: -2, +13, -2\nQ = 189, net = 0"]
  pre --> t0 --> t1 --> t2 --> t3 --> t4 --> t5
```

> **Companion High-Density Regime (`amp = 4096`, `ModeFactor 1 4`):** [`FirstFiveTicksSpec.md`](Library/Wiki/FirstFiveTicksSpec.md) also verifies `App1` Model A == Model B parity, `net = 0`, monotone `Q` (`67108864 -> 67082326 -> 67047408 -> 67025913 -> 66981185 -> 66939171`), non-zero causal `Load` (`0 -> 2 -> 4 -> 12 -> 18 -> 20` nodes), Bresenham `Thr` (`0 -> 6 -> 10 -> 14 -> 14 -> 14` nodes), and active `StreamSkip` pacing across `t = 0..5`.

### Uncapped `Load / StreamSkip` Dimensional Expansion & Shape 5 Relicing

With no `maxDim` ceiling and `2D`-normalized `stepCausalLoadBox`, [`DimensionalExpansion.md`](Library/Wiki/Ticks/DimensionalExpansion.md) tracks Stage 1 (pure dilution), Stage 2 (Shape 5 flow relicing, `relicDiv = 4`), and cosmic scale-invariance ($\lambda = 1, 2, 4$ at fixed $\rho_0 = 121/42$):

| Seed / Regime (`t = 0` `1D` Dipole) | `D(t)` (`Pre`, `t=0..5`) | `t = 5` `Q_act / Q_0` | `t = 5` `Q_rel / Q_0` | `t = 5` `Q_def / Q_0` | Outcome |
| :--- | :---: | :---: | :---: | :---: | :--- |
| **Stage 1: `amp = 6600`** *(no relicing)* | `0, 1, 2, 2, 2, 3, 3` | `99.7%` | `0.0%` | `0.2%` | Stabilizes at `3D` (`t=4..5`) |
| **Stage 2: `amp = 4096`** *(`relicDiv=4`)* | `0, 1, 1, 1, 1, 1, 1` | `18.5%` | `44.9%` | `36.5%` | Sub-saturation; stays `1D` |
| **Stage 2: `amp = 6600`** *(`relicDiv=4`)* | `0, 1, 2, 2, 2, 2, 2` | `18.9%` | `44.8%` | `36.2%` | **Stabilizes at `2D`** |
| **Stage 2: `amp = 8192`** *(`relicDiv=4`)* | `0, 1, 2, 2, 2, 2, 2` | `16.2%` | `48.4%` | `35.2%` | **Stabilizes at `2D`** |
| **Stage 2: `amp = 11000`** *($\lambda = 1$)* | `0, 1, 2, 3, 4, 5, 6` | `45.5%` | `22.3%` | `32.1%` | Scale-invariant `1D -> 6D` |
| **Stage 2: `amp = 22000`** *($\lambda = 2$)* | `0, 1, 2, 3, 4, 5, 6` | `45.5%` | `22.3%` | `32.0%` | Exact match to $\lambda = 1$ |
| **Stage 2: `amp = 44000`** *($\lambda = 4$)* | `0, 1, 2, 3, 4, 5, 6` | `45.5%` | `22.4%` | `32.0%` | Exact match to $\lambda = 1$ |

---

## Pages

- [`FirstFiveTicksSpec.md`](Library/Wiki/FirstFiveTicksSpec.md) — Live linear `App1` trace specification (`Pre-Time` through `t = 5`) with per-tick walkthroughs: [`PreTime`](Library/Wiki/Ticks/PreTime.md), [`Tick0`](Library/Wiki/Ticks/Tick0.md), [`Tick1`](Library/Wiki/Ticks/Tick1.md), [`Tick2`](Library/Wiki/Ticks/Tick2.md), [`Tick3`](Library/Wiki/Ticks/Tick3.md), [`Tick4`](Library/Wiki/Ticks/Tick4.md), [`Tick5`](Library/Wiki/Ticks/Tick5.md), and uncapped nucleation trace [`DimensionalExpansion`](Library/Wiki/Ticks/DimensionalExpansion.md).
- [`PhysicsSterlingSpec.md`](Library/Wiki/PhysicsSterlingSpec.md) — Zero-ontology audit and `QTT 0` Sterling/cross-layer composition checks (`FinScBox`, `FinScSpace`, `FinScLens`, `FinScPhysics`).
- [`PhysicsAuditSpec.md`](Library/Wiki/PhysicsAuditSpec.md) — Runtime algebraic verification across `Variational`, `GaugeSpin`, `Conservation`, and cross-layer `Space 2` / `(RecBox BoxInt)` facade parity.
- [`DihedronGeneralAlgebraSpec.md`](Library/Wiki/DihedronGeneralAlgebraSpec.md) — Literate explanation and `QTT 0 Refl` bridge showing how `Fin 2` Dihedrons, `D (x) D` quaternions, and Dirac spinors specialize general `Ord k` nested-`Box` (`BoxNat`-style keys, `filterNestedBox` $\mathbb{Z}_2$ parity grading) and `RecBox` (`hyperOp`) algebra.

## Building & Running

```bash
cd FinSc-Physics-Wiki
idris2 --build finsc-physics-wiki.ipkg
./build/exec/finsc-physics-wiki
./build/exec/finsc-physics-wiki --trace-ticks
```

## License

Released under the MIT License.
