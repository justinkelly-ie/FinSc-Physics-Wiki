# Sterling Definitions in `FinSc-Physics`

`FinSc-Physics` sits at **Layer 4** above `FinSc-Box -> FinSc-Space -> FinSc-Lens` and introduces **0 new `data` or `record` types**. Every physical law—discrete variational mechanics, symplectic Verlet, sparse $N$D Klein–Gordon wave propagation, Clifford/Dirac `Maxel` algebra, chiral `Rotor` double-cover boosts, non-Abelian lattice gauge holonomy, reciprocal Kirchhoff conservation, doubly-stochastic coarse-graining, ensemble coherence, and `exp`-free Gibbs partition shares—is expressed purely over Sterling-certified `Box`, `Maxel`, `HereditaryMSet`, `Proportion`, `Rotor`, `HorizonSpec`, and `ExternalLens`.

```idris
module Wiki.PhysicsSterlingSpec

import FinScPhysics

%default total
```

## Sterling Definition Audit Table (`FinSc-Physics`)

| Module | Role | Extra Types | Rationale |
| :--- | :--- | :--- | :--- |
| `FinScPhysics.Variational` | Discrete Euler–Lagrange, symplectic Verlet & `O(log n)` N-DOF transfer `Maxel`, sparse Klein–Gordon | **0** | Composes `MultisetAlgebra`, `Maxel`, `kroneckerMaxel`, `TimeStream`, `GohBound`, `iterateN`, and `powWith`. |
| `FinScPhysics.GaugeSpin` | Sparse Clifford/Dirac `kroneckerMaxel`, chiral `chiralPairMaxel`, lattice Wilson loops | **0** | Composes `Maxel`, `kroneckerMaxel`, and `Proportion`. |
| `FinScPhysics.Conservation` | Kirchhoff `[D_V, G]`, doubly-stochastic `Maxel`, coherence share & Gibbs `Proportion` | **0** | Composes `SymForm`/`AntisymForm` `Maxel`, `Proportion`, and `ExternalLens`. |
| `FinScPhysics` | Public Layer 4 re-export facade | **0** | Re-exports Layers 1–3 alongside `FinScPhysics.*`. |

## Compile-Time `QTT 0` Facade & Sterling Boundary Verification

```idris
public export
0 prfPhysicsFacadeSterling :
  (let pOk   = MkProportion 1 2
       hSpec = MkHorizonSpec (BoundedTime 2) 0 2
       tel   = MkStepTel 400 4 True
       dom2  = tabulateFinBox {c = MultisetBit, n = 2} (\_ => OneBit)
       mId2  = toGeneralMaxel (blueMetric {n = 2})
       wTr   = wilsonSignedTraceMaxelProp 2 transposeMaxel unitMatJ
       spec  = 1 + 2 * polyX
       gSh   = gibbsLevelShare spec (MkProportion 1 3) 1
       coh   = ensembleCoherenceShare [vec2Box 3 4, vec2Box 5 12]
   in isValidProportion pOk &&
      isValidDynamicsParams (canonDynamicsParams ModeLinear) &&
      isValidHorizonSpec hSpec &&
      isValidStepTel tel &&
      isJust (toSubsetBy isValidHorizonSpec hSpec) &&
      isMagicMaxelOn dom2 1 mId2 &&
      isJust (toSubsetBy (isMagicMaxelOn dom2 1) mId2) &&
      isValidProportion wTr &&
      isValidProportion gSh &&
      isUnitShare coh) = True
prfPhysicsFacadeSterling = Refl
```
