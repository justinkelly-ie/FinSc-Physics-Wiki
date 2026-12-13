---
title: Uncapped Dimensional Expansion (ModeNucleate 1 4)
---

# Uncapped Dimensional Expansion (`ModeNucleate 1 4`)

[Universe Evolution Chart (README)](../../../README.md) | [Executable App1 Spec](../FirstFiveTicksSpec.md) | [Tick 0](Tick0.md) | [Tick 5](Tick5.md)

---

## Local Orthogonal Nucleation Rule (Zero `maxDim` Cap)

In [`Evolution.idr`](../../../../FinSc-SpaceTime/src/FinScSpaceTime/Dynamics/Evolution.idr), `ModeNucleate outerPasses innerTicks` connects causal `Load` and Bresenham `StreamSkip` directly to local orthogonal multiset expansion (`[] = +M - M`) inside `ClosedBox` (`App1`), with **no imposed dimensional ceiling (`maxDim`)** and **zero `GohBound` observer leakage**:

1. Every active link `(posA, posB)` runs `paceStreamSteps innerTicks paceBudget cost bal`.
2. When an emergent-axis link (`ax.allowEmergentAxes == True`) hits a full in-plane bottleneck (`yCnt == 0 && sCnt > 0`), it inspects **only** the 1-hop incident axis atoms of `posA` and `posB` at the start of the tick (`incidentAxisAtoms`).
3. `firstMissingAxis` selects the smallest locally absent `axisAtom d` (`X -> Y -> Z -> A4 -> A5 -> A6 -> ...`), and `applyOrthoRedirect` applies `exchangeQuadraticTriple` (`powQuadraticTriple sCnt baseTriple`) to `(posA, posA + stepOrtho)` and `(posB, posB + stepOrtho)`.
4. Conservation (`globalNetSum == 0`), balanced dipoles (`verifyRootBalancedDipoles == True`), and monotone quadrance ($Q_{t+1} \le Q_t$) hold identically at every tick.

---

## Live `App1` Expansion Traces (`Pre-Time` through `t = 5`)

All tables below are recorded verbatim from `./build/exec/finsc-physics-wiki --trace-ticks` (`Model B`, `ClosedBox () Configuration`, `seedBoundDipole (recBoxBasis 1) [0] [1] amp`, `canonDynamicsParams (ModeNucleate 1 4)` with `paceBudget = 42,000,000`, `4 * paceBudget = 168,000,000`).

### 1. Sub-Saturation Control (`amp = 4096`, `Q_0 = 67,108,864`)

| Observable | `Pre-Time` | `t = 0` | `t = 1` | `t = 2` | `t = 3` | `t = 4` | `t = 5` |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| **Emergent Dim `D`** | `0` | `1` | `1` | `1` | `1` | `1` | `1` |
| **Axis Spans** | `(none)` | `X:[0..1]` | `X:[-1..2]` | `X:[-2..3]` | `X:[-3..4]` | `X:[-3..4]` | `X:[-4..5]` |
| **Total Quadrance `Q`** | `0` | `67108864` | `67082326` | `67066083` | `67037424` | `67004826` | `66974533` |
| **`Pol` / `Load` / `Thr`** | `0/0/0` | `2/0/0` | `10/2/6` | `16/4/10` | `18/12/10` | `22/12/10` | `24/18/10` |
| **Active Peel Work** | `0` | `16384` | `45520` | `81954` | `109600` | `127732` | `153738` |
| **Step `(Yield, Skip)`** | `(0,0)` | `(0,0)` | `(5,7)` | `(14,6)` | `(19,9)` | `(25,11)` | `(27,9)` |
| **Net Sum / Balanced** | `0` / `True` | `0` / `True` | `0` / `True` | `0` / `True` | `0` / `True` | `0` / `True` | `0` / `True` |

### 2. Near-Threshold Delayed Expansion (`amp = 6600`, `Q_0 = 174,240,000`)

| Observable | `Pre-Time` | `t = 0` | `t = 1` | `t = 2` | `t = 3` | `t = 4` | `t = 5` |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| **Emergent Dim `D`** | `0` | `1` | `2` | `2` | `2` | `3` | `4` |
| **Axis Spans** | `(none)` | `X:[0..1]` | `X:[-1..2], Y:[0..1]` | `X:[-2..3], Y:[-1..2]` | `X:[-3..4], Y:[-2..3]` | `X:[-3..4], Y:[-3..3], Z:[0..1]` | `X:[-3..4], Y:[-3..4], Z:[-1..2], A4:[0..1]` |
| **Total Quadrance `Q`** | `0` | `174240000` | `174180348` | `174054363` | `174035868` | `173867299` | `173759222` |
| **`Pol` / `Load` / `Thr`** | `0/0/0` | `2/0/0` | `14/2/6` | `54/12/36` | `72/40/64` | `124/54/86` | `288/178/220` |
| **Active Peel Work** | `0` | `26400` | `118200` | `190306` | `261198` | `533178` | `753770` |
| **Step `(Yield, Skip)`** | `(0,0)` | `(0,0)` | `(2,10)` | `(63,33)` | `(147,53)` | `(202,70)` | `(675,165)` |
| **Net Sum / Balanced** | `0` / `True` | `0` / `True` | `0` / `True` | `0` / `True` | `0` / `True` | `0` / `True` | `0` / `True` |

### 3. Supercritical Cascade (`amp = 8192`, `Q_0 = 268,435,456`)

| Observable | `Pre-Time` | `t = 0` | `t = 1` | `t = 2` | `t = 3` | `t = 4` | `t = 5` |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| **Emergent Dim `D`** | `0` | `1` | `2` | `3` | `4` | `5` | `6` |
| **Axis Spans** | `(none)` | `X:[0..1]` | `X:[-1..2], Y:[0..1]` | `X:[-2..3], Y:[-1..2], Z:[0..1]` | `X:[-3..4], Y:[-2..2], Z:[-1..2], A4:[0..1]` | `..., A4:[-1..2], A5:[0..1]` | `..., A5:[-1..2], A6:[0..1]` |
| **Total Quadrance `Q`** | `0` | `268435456` | `268379704` | `268282750` | `268066589` | `267833969` | `267489147` |
| **`Pol` / `Load` / `Thr`** | `0/0/0` | `2/0/0` | `14/2/6` | `76/12/36` | `214/64/204` | `544/258/558` | `1294/902/1870` |
| **Active Peel Work** | `0` | `32768` | `146724` | `487416` | `917948` | `1426868` | `2425540` |
| **Step `(Yield, Skip)`** | `(0,0)` | `(0,0)` | `(2,10)` | `(78,50)` | `(460,132)` | `(1800,420)` | `(5931,1193)` |
| **Net Sum / Balanced** | `0` / `True` | `0` / `True` | `0` / `True` | `0` / `True` | `0` / `True` | `0` / `True` | `0` / `True` |

### 4. Higher-Amplitude Supercritical Runs (`amp = 11000` and `amp = 13500`)

| Run | `Pre-Time` | `t = 0` | `t = 1` | `t = 2` | `t = 3` | `t = 4` | `t = 5` |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| **`amp = 11000` (`D`)** | `0` | `1` | `2` | `3` | `4` | `5` | `6` |
| **`amp = 11000` (`Q`)** | `0` | `484000000` | `483932626` | `483688805` | `483475281` | `483222174` | `482878902` |
| **`amp = 11000` (`Pol/Load/Thr`)** | `0/0/0` | `2/0/0` | `8/2/6` | `62/12/32` | `216/68/188` | `613/334/642` | `1464/1520/2134` |
| **`amp = 13500` (`D`)** | `0` | `1` | `2` | `3` | `4` | `5` | `6` |
| **`amp = 13500` (`Q`)** | `0` | `729000000` | `728819050` | `728579783` | `728309280` | `727937148` | `727569950` |
| **`amp = 13500` (`Pol/Load/Thr`)** | `0/0/0` | `2/0/0` | `8/2/6` | `54/12/28` | `213/66/150` | `764/336/644` | `1973/1736/2262` |

```mermaid
flowchart LR
  pre["Pre-Time: 0D\n[]"]
  t0["t = 0: 1D (X)\nSplit +amp / -amp"]
  low["amp = 4096\nStays 1D (t=1..5)\nQ < 168M"]
  mid["amp = 6600\n2D (t=1..3) -> 3D (t=4)\n-> 4D (t=5)"]
  high["amp >= 8192\n2D (t=1) -> 3D (t=2) -> 4D (t=3)\n-> 5D (t=4) -> 6D (t=5)"]
  pre --> t0
  t0 --> low
  t0 --> mid
  t0 --> high
```

---

## Empirical Diagnosis: Why Uncapped Scalar `Load` Does Not Self-Limit at `3+1D`

1. **Sub-saturation stays strictly `1D` (`amp = 4096`):** Core `Load` stays below `4 * paceBudget = 168,000,000`, so `yCnt > 0` on all active links; time slows down without nucleating extra spatial axes.
2. **Delayed plateau then supercritical cascade (`amp = 6600`):** `Q_0 = 174.24M` crosses `168M` on `t = 1` (`1D -> 2D`), then **pauses at `2D` for three ticks (`t = 1, 2, 3`)** while `Load` spreads in the `XY` plane, before retarded `Load` crosses threshold again on `t = 4` (`2D -> 3D`) and `t = 5` (`3D -> 4D`).
3. **Why `3D+` becomes supercritical instead of self-limiting:**
   - In `stepCausalLoadBox`, the retarded load retention `7/32` is applied **per neighbor** in `unitSt` (`2D` nearest neighbors). Total neighbor gain per tick is $2D \cdot \frac{7}{32}$:
     - `1D`: $14/32 < 1$ (subcritical decay)
     - `2D`: $28/32 < 1$ (subcritical decay — explaining the `t = 1..3` plateau at `amp = 6600`)
     - `3D`: $42/32 > 1$ (**supercritical amplification**)
     - `4D+`: $56/32 > 1, 70/32 > 1, \dots$
   - Because `Load` amplifies rather than dilutes once `D >= 3`, and freshly opened orthogonal bonds start at `bal = 0` while sharing the hot core site's `Load`, every tick above `D = 3` nucleates one new axis (`3D -> 4D -> 5D -> 6D`).
4. **Natural next physics test:** Normalizing `stepCausalLoadBox` neighbor retention by the local coordination `2D` (so total retarded load retention stays `< 1` across all dimensions) will test whether genuine **dimensional dilution** self-limits, and at what dimension $D(Q_0)$ it stabilizes.

---

[Universe Evolution Chart (README)](../../../README.md) | [Executable App1 Spec](../FirstFiveTicksSpec.md)
