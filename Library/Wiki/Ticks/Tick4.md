# Tick 4 (`t = 4`): `3+1D` Closure & Exothermic Shape 5 Matter Condensation

With `{X, Y, Z}` active, `nextCommutatorAxis` returns `Nothing` (`0 prfCommutatorClosesAtThree = Refl` — every pairwise commutator lands inside `{±X, ±Y, ±Z}`). No 4th macroscopic spatial axis can open; instead, `condenseClosedBondShape5` condenses skipped interior polarity and edge flux via binary `tdiv2Box` (`dQ_rel <= dQ_act`) into **Shape 5 (`mkLocalizedKey`) bound matter relics** inside the same zero-sum `Configuration` root.

- **Initial State:** [`Tick 3`](Tick3.md) (`3D`, `Q_act = 221`, `Q_rel = 0`)
- **Dimension:** `3D` (closed `3+1D`)
- **Active Quadrance `Q_act`:** `86` (`21.5%`)
- **Matter Quadrance `Q_rel`:** `76` (`19.0%`)
- **Channel Nodes `(pol, load, thr)`:** `(40, 122, 90)`
- **Net Sum / Balanced:** `0` / `True`

## Actions on Tick 4
- **Model B:** `stepHereditary 0`
- **`nextCommutatorAxis == Nothing` -> `condenseClosedBondShape5`:** Peels opposing dipoles and congested edge fluxes via `tdiv2Box` into `8` Shape 5 `mkLocalizedKey` entries (`X: 10`, `Y: 4`, `relL1 = 14`, `Q_rel = 76`).
- **Gravitational Coupling:** `relicQuadranceBox` feeds condensed matter rest-quadrance `2 * w^2` into `newLoad` (`load` rises from `40` to `122`).

## Output State
- **Sites:** `12` active sites across `X:[-1..2]`, `Y:[-1..1]`, `Z:[0..1]`
- **Edges:** `14` directed edges across `X, Y, Z`
- **Shape 5 Relics (`8` entries, `Q_rel = 76`):**
  - `[] [axis=Y]: -1`, `[0,1,0] [axis=Y]: +1`, `[1,0,0] [axis=Y]: +1`, `[1,1,0] [axis=Y]: -1`
  - `[] [axis=X]: +4`, `[0,0,1] [axis=X]: -1`, `[1,0,0] [axis=X]: -4`, `[1,0,1] [axis=X]: +1`

Previous: [`Tick 3`](Tick3.md) | Next: [`Tick 5`](Tick5.md)
