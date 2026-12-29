# Sterling Definitions in `FinSc-Physics`

`FinSc-Physics` is the **reusable algebraic physics operator kernel** sitting directly above `FinSc-Box -> FinSc-SpaceTime` with **0 observer dependencies** and **0 new `data` or `record` types**. Every operator—discrete variational mechanics, symplectic Verlet, sparse $N$D wave stencils, coordinate-free planar/quaternion/grade-flip spin algebra, lattice gauge holonomy, reciprocal Kirchhoff conservation, doubly-stochastic coarse-graining, ensemble coherence, and `exp`-free Gibbs partition shares—is expressed purely over Sterling-certified nested `Box`, `RecBox`, `Time`, and `Proportion`.

```idris
module Wiki.PhysicsSterlingSpec

import FinScPhysics

%default total
```

## Sterling Definition Audit Table (`FinSc-Physics`)

| Module | Role | Extra Types | Rationale |
| :--- | :--- | :--- | :--- |
| `FinScPhysics.Variational` | Discrete stationarity, leapfrog & `O(log n)` N-DOF transfer `Box`, sparse wave stencil | **0** | Composes `MultisetAlgebra`, nested `Box`, `kroneckerNested`, `Stream`, `GohBound`, `iterateN`, and `powWith`. |
| `FinScPhysics.GaugeSpin` | Coordinate-free 2-key/coupled grade-flip `kroneckerNested`, chiral `chiralPairBox`, closed-loop `signedTraceShare` | **0** | Composes nested `Box`, `kroneckerNested`, and `Proportion` (over `Fin 2` and emergent `Configuration`). |
| `FinScPhysics.Conservation` | Nodal flow `[D_V, G]`, doubly-stochastic kernels, coherence share & level `Proportion` | **0** | Composes nested `Box`, `PolyNumber`, and `Proportion`. |
| `FinScPhysics` | Public operator-kernel re-export facade | **0** | Re-exports `FinScBox`, `FinScSpaceTime`, and `FinScPhysics.*` with zero observer coupling. |

## Compile-Time `QTT 0` Facade & Sterling Boundary Verification

```idris
public export
0 prfPhysicsFacadeSterling :
  (let pOk   = MkProportion 1 2
       tBnd  = BoundedTime 2
       dom2  = finSupportBox 2
       mId2  = blueMetric {n = 2}
       wTr   = signedTraceShare 2 transposeNested unitMatJ
       spec  = 1 + 2 * polyX
       gSh   = levelWeightShare spec (MkProportion 1 3) 1
       coh   = ensembleCoherenceShare [fromSeqBox {n = 2} [3, 4], fromSeqBox {n = 2} [5, 12]]
   in isValidProportion pOk &&
      (gohSubTicks == 4) &&
      isAxisAtom (axisAtom 0) &&
      isValidTime tBnd &&
      isJust (toSubsetBy isValidTime tBnd) &&
      isPolyNumber (spreadZ 2) &&
      isMagicBoxOn dom2 1 mId2 &&
      isJust (toSubsetBy (isMagicBoxOn dom2 1) mId2) &&
      isValidProportion wTr &&
      isValidProportion gSh &&
      isUnitShare coh) = True
prfPhysicsFacadeSterling = Refl
```
