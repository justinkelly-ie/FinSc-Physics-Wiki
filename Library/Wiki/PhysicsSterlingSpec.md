# Sterling Definitions in `FinSc-Physics`

`FinSc-Physics` sits at **Layer 4** above `FinSc-Box -> FinSc-Space -> FinSc-Lens` and introduces **0 new `data` or `record` types**. Every physical law—discrete variational mechanics, symplectic Verlet, sparse $N$D Klein–Gordon wave propagation, Clifford/Dirac nested-`Box` algebra, chiral double-cover boosts, non-Abelian lattice gauge holonomy, reciprocal Kirchhoff conservation, doubly-stochastic coarse-graining, ensemble coherence, and `exp`-free Gibbs partition shares—is expressed purely over Sterling-certified nested `Box`, `HereditaryMSet`, `Proportion`, `HorizonSpec`, and `ExternalLens`.

```idris
module Wiki.PhysicsSterlingSpec

import FinScPhysics

%default total
```

## Sterling Definition Audit Table (`FinSc-Physics`)

| Module | Role | Extra Types | Rationale |
| :--- | :--- | :--- | :--- |
| `FinScPhysics.Variational` | Discrete Euler–Lagrange, symplectic Verlet & `O(log n)` N-DOF transfer `Box`, sparse Klein–Gordon | **0** | Composes `MultisetAlgebra`, nested `Box`, `kroneckerNested`, `TimeStream`, `GohBound`, `iterateN`, and `powWith`. |
| `FinScPhysics.GaugeSpin` | Sparse Clifford/Dirac `kroneckerNested`, chiral `chiralPairBox`, lattice Wilson loops | **0** | Composes nested `Box`, `kroneckerNested`, and `Proportion`. |
| `FinScPhysics.Conservation` | Kirchhoff `[D_V, G]`, doubly-stochastic kernels, coherence share & Gibbs `Proportion` | **0** | Composes nested `Box`, `Proportion`, and `ExternalLens`. |
| `FinScPhysics` | Public Layer 4 re-export facade | **0** | Re-exports Layers 1–3 alongside `FinScPhysics.*`. |

## Compile-Time `QTT 0` Facade & Sterling Boundary Verification

```idris
public export
0 prfPhysicsFacadeSterling :
  (let pOk   = MkProportion 1 2
       hSpec = MkHorizonSpec (BoundedTime 2) 0 2
       tel   = MkStepTel 400 4 True
       dom2  = tabulateFinBox {v = MultisetBit, n = 2} (\_ => OneBit)
       mId2  = blueMetric {n = 2}
       wTr   = wilsonSignedTraceBoxProp 2 transposeNested unitMatJ
       spec  = 1 + 2 * polyX
       gSh   = gibbsLevelShare spec (MkProportion 1 3) 1
       coh   = ensembleCoherenceShare [fromSeqBox {n = 2} [3, 4], fromSeqBox {n = 2} [5, 12]]
   in isValidProportion pOk &&
      isValidDynamicsParams (canonDynamicsParams ModeLinear) &&
      isValidHorizonSpec hSpec &&
      isValidStepTel tel &&
      isJust (toSubsetBy isValidHorizonSpec hSpec) &&
      isMagicBoxOn dom2 1 mId2 &&
      isJust (toSubsetBy (isMagicBoxOn dom2 1) mId2) &&
      isValidProportion wTr &&
      isValidProportion gSh &&
      isUnitShare coh) = True
prfPhysicsFacadeSterling = Refl
```
