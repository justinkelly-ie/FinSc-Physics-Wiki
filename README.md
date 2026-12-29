# FinSc-Physics-Wiki

Literate Idris 2 verification and physics walkthroughs for the **`FinSc-Physics` algebraic operator kernel** (`FinSc-Box` -> `FinSc-SpaceTime` -> `FinSc-Physics`, strictly independent of `FinSc-Lens`).

> **Overview Essay:** [Arc I.5 — The First Five Ticks of the Universe](https://justinkelly-ie.github.io/2026/12/21/the-first-five-ticks-parameter-free-3p1d-emergence.html) · [Wiki & Proof Index](https://justinkelly-ie.github.io/wiki/)

## Specifications
- [`PhysicsSterlingSpec.md`](Library/Wiki/PhysicsSterlingSpec.md) — Zero-ontology, observer-independent & `QTT 0` Sterling boundary verification.
- [`PhysicsAuditSpec.md`](Library/Wiki/PhysicsAuditSpec.md) — Variational mechanics, coordinate-free planar/grade-flip nested-`Box` algebra, lattice gauge holonomy, Kirchhoff conservation, and Gibbs proportions.
- [`PlanarAndSpinAlgebraSpec.md`](Library/Wiki/PlanarAndSpinAlgebraSpec.md) — General `Ord k` / `RecBox` `hyperOp` to `Fin 2` `planarBlock` (historically Dihedron) and quaternion/spinor bridge.
- [`FirstFiveTicksSpec.md`](Library/Wiki/FirstFiveTicksSpec.md) — Live linear `App1` (`FinScSpaceTime.Dynamics.Universe`: `Universe = ClosedBox Configuration`, `QTT 1`, `NoThrow`) trace from Pre-Time (`[]`) through `t = 0..6` under the **One Universal Parameter-Free Dynamics Law**.

---

## First Five Ticks of the Universe (`App1` Universal Law, `amp = 10`, `Pre-Time []` -> `t = 5`)

Live `App1` (`Universe = ClosedBox Configuration`) evolution from the **Pre-Time empty multiset `[]`** through the **`t = 0` vacuum split (`[] = +10 - 10`)**, parameter-free **`0D -> 1D -> 2D -> 3D`** two-key commutator emergence (`t = 0..3`), and **automatic exothermic bound-matter condensation** (`t >= 4`) under `gohSubTicks = 4`, `gohBaseGenerator = 8`, simplex `1 / (2D + 1)` retarded load, and mutual interior pacing (see [`FirstFiveTicksSpec.md`](Library/Wiki/FirstFiveTicksSpec.md) and [`DimensionalExpansion.md`](Library/Wiki/Ticks/DimensionalExpansion.md)).

### Universe Evolution Chart (Time Horizontal, Multiset Channels Vertical)

| Multiset Layer / Observable | [`Pre-Time`](Library/Wiki/Ticks/PreTime.md) (`[]`) | [`Tick 0`](Library/Wiki/Ticks/Tick0.md) (`t = 0`) | [`Tick 1`](Library/Wiki/Ticks/Tick1.md) (`t = 1`) | [`Tick 2`](Library/Wiki/Ticks/Tick2.md) (`t = 2`) | [`Tick 3`](Library/Wiki/Ticks/Tick3.md) (`t = 3`) | [`Tick 4`](Library/Wiki/Ticks/Tick4.md) (`t = 4`) | [`Tick 5`](Library/Wiki/Ticks/Tick5.md) (`t = 5`) |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Emergent Dimension** | `0D` | `1D` (`X`) | `1D` (`X`) | `2D` (`X, Y`) | `3D` (`X, Y, Z`) | `3D` (`X, Y, Z`, closed) | `3D` (`X, Y, Z`, closed) |
| **Active Sites (`Pol` diag)** | `(none)` | `[0]: +10`, `[1]: -10` | `[-1]: +1`, `[0]: +4`, `[1]: -4`, `[2]: -1` | `[-1,0]: +1`, `[0,0]: -1`, `[0,1]: -1`, `[1,0]: +1`, `[1,1]: +1`, `[2,0]: -1` | `12` sites across `X:[-1..2]`, `Y:[-1..1]`, `Z:[0..1]` | `12` sites across `X:[-1..2]`, `Y:[-1..1]`, `Z:[0..1]` | `12` sites across `X:[-1..2]`, `Y:[-1..1]`, `Z:[0..1]` |
| **Directed Flux (`Pol` off)** | `(none)` | `(none)` | `3` links (`[-4, 17, -4]`) | `5` links (`X` + `Y`) | `13` links (`X, Y, Z`) | `14` links (`X, Y, Z`) | `14` links (`X, Y, Z`) |
| **Bound-Matter Residue** | `(none)` | `(none)` | `(none)` | `(none)` | `(none)` | `8` residues (`Q_res = 76`, `X:10, Y:4`) | `8` residues (`Q_res = 76`, `X:10, Y:4`) |
| **Channel Nodes `(pol, load, thr)`** | `(0, 0, 0)` | `(2, 0, 0)` | `(10, 2, 0)` | `(16, 10, 6)` | `(38, 40, 32)` | `(40, 122, 90)` | `(40, 250, 94)` |
| **Active Quadrance `Q_act`** | `0` | `400` (`100.0%`) | `389` (`97.2%`) | `341` (`85.2%`) | `221` (`55.2%`) | `86` (`21.5%`) | `77` (`19.2%`) |
| **Matter Quadrance `Q_res`** | `0` | `0` | `0` | `0` | `0` | `76` (`19.0%`) | `76` (`19.0%`) |
| **Net Sum & Dipoles Balanced** | `0`, `True` | `0`, `True` | `0`, `True` | `0`, `True` | `0`, `True` | `0`, `True` | `0`, `True` |

```mermaid
flowchart LR
  Pre["Pre-Time: [] (0D, Q=0)"] -->|"Vacuum Split [] = +10 - 10"| T0["Tick 0: 1D (Q_act=400)"]
  T0 -->|"t=1: X spread (0 skips)"| T1["Tick 1: 1D (Q_act=389, load=2)"]
  T1 -->|"t=2: [J, S] -> Y axis"| T2["Tick 2: 2D (Q_act=341, load=10)"]
  T2 -->|"t=3: [X, Y] -> Z axis"| T3["Tick 3: 3D (Q_act=221, load=40)"]
  T3 -->|"t=4: 3+1D closed -> Bound Matter"| T4["Tick 4: 3D + Matter (Q_act=86, Q_res=76)"]
  T4 -->|"t=5: Equilibrium cooling"| T5["Tick 5: 3D + Matter (Q_act=77, Q_res=76)"]
```

> **Universal Regime Spectrum (`amp = 1..10000`, zero parameters):**
> - **Quantum Floor (`amp = 1`):** Stays `1D` (`0` skips, `0` bound-matter residues — linear single-quantum wave).
> - **Macroscopic Emergence (`amp = 10, 100, 1000, 10000`):** Every amplitude unfolds **`0D -> 1D (t=0,1) -> 2D (t=2) -> 3D (t=3)`** and closes at `3+1D`, then condenses exothermic bound-matter residue across `{X, Y, Z}` at `t >= 4` with asymptotic scale invariance (`t = 5`: `Q_act = 33.0%` vs `32.5%`, `Q_res = 26.3%` vs `29.1%`; `t = 6`: `Q_act = 32.1%` vs `32.0%`). See [`DimensionalExpansion.md`](Library/Wiki/Ticks/DimensionalExpansion.md).
