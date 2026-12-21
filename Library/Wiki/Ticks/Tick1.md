# Tick 1 (`t = 1`): First `1D` Exchange & Retarded Load Seeding

Under the **One Universal Parameter-Free Dynamics Law** (`stepUniverse0D`), `loadBox` at `t = 0` is empty, so `retLoad = BoxLeaf` and every active link propagates unthrottled (`0` skips) at `gohBaseGenerator = 8`, `gohSubTicks = 4`.

- **Initial State:** [`Tick 0`](Tick0.md) (`1D`, `Q_act = 400`, `load = 0`)
- **Dimension:** `1D` (`X:[-1..2]`)
- **Active Quadrance `Q_act`:** `389` (`97.2%`)
- **Matter Quadrance `Q_res`:** `0`
- **Channel Nodes `(pol, load, thr)`:** `(10, 2, 0)`
- **Net Sum / Balanced:** `0` / `True`

## Actions on Tick 1
- **Universe Step:** `stepUniverse0D` (`stepDynamicsWithHook` with `gohSubTicks = 4`, `gohBaseGenerator = 8`).
- **Even/Odd Checkerboard Sweep (`X`):** Propagates polarity outward to `[-1]` (`+1`) and `[2]` (`-1`) while generating antisymmetric link fluxes `[-4, 17, -4]`.
- **Load Update:** Seeds `loadBox` (`2` nodes) from `activeQuadranceSource pol0` for retarded pacing at `t = 2`.

## Output State
- **Sites:** `[-1]: +1`, `[]: +4`, `[1]: -4`, `[2]: -1`
- **Edges:** `[-1] -> []: -4`, `[] -> [1]: +17`, `[1] -> [2]: -4`
- **Bound-Matter Residue:** `(none)`

Previous: [`Tick 0`](Tick0.md) | Next: [`Tick 2`](Tick2.md)
