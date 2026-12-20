# Layer 4 Algebraic Law Audit Suite (`FinSc-Physics`)

`FinSc-Physics-Wiki` verifies the distilled Layer 4 physics laws alongside the cross-layer `Space 2` / `(RecBox BoxInt)` integration check, keeping lower-layer (`FinSc-Box`, `FinSc-SpaceTime`, `FinSc-Lens`) test ownership cleanly separated in their respective `*-Wiki` suites.

```idris
module Wiki.PhysicsAuditSpec

import FinScPhysics

%default total
```

---

Most eponyms turn transparent arithmetic into a wall of proper nouns. When a simple rule about nested boxes gets named after a physicist, it hides the fact that the underlying operation is just basic accounting.
Stripping away the names from Physics AuditSpec.md reveals how simple the actual rules are:
- "Closed Wilson loop" (wilsonOk) = Round-trip path invariance. If you step around a closed triangle of three sites (A → B → C → A), multiplying the link values along the way, the resulting total does not change even if you twist your local coordinate frame at each corner.
- "Gauge transformation" (gauge3) = Local coordinate relabeling. You are allowed to rotate your internal reference frame independently at every site, provided you adjust the connecting links between sites to match.
- "Kirchhoff nodal current" (kirchOk) = Inflow equals outflow. At any site in a network, the sum of weighted differences flowing in from neighbors must equal what flows out (totalMassBox cur == 0). Nothing vanishes or piles up at a junction.
- "Klein-Gordon evolution" (waveOk) = Reversible neighbor-averaging. A site’s next value is determined strictly by comparing it to its immediate neighbors, stepped forward in a way that can be played backward to recover the exact starting state.
- "Clifford/Dirac algebra" (cliffOk) = Order-sensitive flips. A set of grid operations where doing A then B gives the exact opposite sign of doing B then A (\(AB = -BA\)).
- "Symplectic Verlet" (verletOk) = Exact leapfrog stepping. Updating position and rate-of-change in alternating half-steps so rounding errors never accumulate and time reversal is exact.
In this framework, photons are simply what happens when a step-by-step neighbor-difference ripple (t = 1) gains enough dimensions (t = 2) to form closed round-trip loops whose total value stays invariant under local relabeling. No proper nouns required.

## 1. Variational Mechanics, Symplectic Leapfrog Integrator & Sparse Wave Stencils


```idris
public export
checkVariationalAndWave : Bool
checkVariationalAndWave = geoOk && verletOk && transOk && freezeOk && waveOk
  where
    geoOk : Bool
    geoOk =
      let g2 = blueMetric {n = 2}
          q0 = fromSeqBox [0, 0]
          q1 = fromSeqBox [2, 3]
          q2 = fromSeqBox [4, 6]
      in stationarityResidual g2 emptyRecBox q0 q1 q2 == BoxLeaf &&
         canonicalMomentum g2 q0 q1 == canonicalMomentum g2 q1 q2 &&
         trajectoryAction g2 emptyRecBox (fromSeqBox {n = 3} [q0, q1, q2]) == 26

    verletOk : Bool
    verletOk =
      let quarticV = polyX * polyX * polyX * polyX
          st0      = (singletonBox (the (Fin 1) FZ) 2, singletonBox (the (Fin 1) FZ) (-5))
          st6      = leapfrogSteps 6 quarticV st0
          stBack   = flipPhaseMomentum (leapfrogSteps 6 quarticV (flipPhaseMomentum st6))
      in stBack == st0

    trans1DOFOk : Bool
    trans1DOFOk = detPow == 1 && vBack == vInit
      where
        dom1 : Box BoxInt (Fin 1)
        dom1 = singletonBox FZ (MkBoxInt 1)
        id1 : Box (Box BoxInt (Fin 1)) (Fin 1)
        id1 = idNestedOn dom1
        id21 : Box (Box BoxInt (Fin 2, Fin 1)) (Fin 2, Fin 1)
        id21 = kroneckerNested (blueMetric {n = 2}) id1
        k1 : Box (Box BoxInt (Fin 1)) (Fin 1)
        k1 = singletonNestedBox FZ FZ (MkBoxInt 1)
        mPow : Box (Box BoxInt (Fin 2, Fin 1)) (Fin 2, Fin 1)
        mPow = powWith id21 composeNested (phaseTransferBox dom1 2 k1) 12
        invM : Box (Box BoxInt (Fin 2, Fin 1)) (Fin 2, Fin 1)
        invM =
          kroneckerNested (singletonNestedBox (the (Fin 2) FZ) FZ (MkBoxInt (-3))) id1 <+>
          kroneckerNested (fromListNestedBox
                             [(the (Fin 2) FZ, FS FZ, MkBoxInt (-2)), (FS FZ, FZ, MkBoxInt 2), (FS FZ, FS FZ, MkBoxInt 1)])
                          id1
        vInit : Box BoxInt (Fin 2, Fin 1)
        vInit = fromListBox [((FZ, FZ), MkBoxInt 3), ((FS FZ, FZ), MkBoxInt (-2))]
        vBack : Box BoxInt (Fin 2, Fin 1)
        vBack = actNestedR (powWith id21 composeNested invM 12) (evolvePhaseTransfer 12 dom1 2 k1 vInit)
        detPow : BoxInt
        detPow = detOn (setBox (FZ, FZ) OneBit (singletonBox (FS FZ, FZ) OneBit)) mPow

    trans2DOFOk : Bool
    trans2DOFOk = qp2 == fromListBox [((FZ, FZ), MkBoxInt 1), ((FZ, FS FZ), MkBoxInt (-2))]
      where
        dom2 : Box BoxInt (Fin 2)
        dom2 = tabulateFinBox (\_ => 1)
        kCoup : Box (Box BoxInt (Fin 2)) (Fin 2)
        kCoup = fromListMirroredNested id [(FZ, FZ, MkBoxInt 2), (FZ, FS FZ, MkBoxInt (-1)), (FS FZ, FS FZ, MkBoxInt 2)]
        qpInit : Box BoxInt (Fin 2, Fin 2)
        qpInit = fromListBox [((FZ, FZ), MkBoxInt 2), ((FZ, FS FZ), MkBoxInt (-1))]
        qp2 : Box BoxInt (Fin 2, Fin 2)
        qp2 = evolvePhaseTransfer 3 dom2 1 kCoup qpInit

    transOk : Bool
    transOk = trans1DOFOk && trans2DOFOk

    actStream : Stream OpenFuture BoxInt
    actStream = MkStream 0 (\t => if t == 2 then StreamSkip else StreamYield 5)

    freezeOk : Bool
    freezeOk =
      let solidAct = freezeTrajectoryAction (MkGohBound 4) 10 actStream
      in solidAct.relicState == 20 &&
         ssYieldsUsed solidAct == 4 &&
         ssStepsUsed solidAct == 5 &&
         solidAct.freezeReason == YieldExhausted

    waveOk : Bool
    waveOk =
      let s3       = (spaceBasis {n = 3}).unitAxes
          psi3     = singletonBox (the (Space 3) [0, 0, 0]) 4 <+> singletonBox (the (Space 3) [1, 0, -1]) (-3)
          (a3, b3) = evolveWaveStencil 3 s3 2 (BoxLeaf, psi3)
          (r3, _)  = evolveWaveStencil 3 s3 2 (b3, a3)
          sPure    = (recBoxBasis 2).unitAxes
          psiP     = singletonBox (mkRecBoxCoord [0, 0]) 5 <+> singletonBox (mkRecBoxCoord [1, 1]) (-2)
          (aP, bP) = evolveWaveStencil 2 sPure 1 (BoxLeaf, psiP)
          (rP, _)  = evolveWaveStencil 2 sPure 1 (bP, aP)
      in r3 == psi3 && rP == psiP
```

---

## 2. Alternating-Spinor Nested-`Box` Algebra, Chiral Double-Cover Action & Lattice Gauge Holonomy

(See [`DihedronGeneralAlgebraSpec.md`](DihedronGeneralAlgebraSpec.md) for why these `Fin 2` `dihedron`, `unitMatJ`, `adjugate`, and `quatUnitI/J/K` blocks arise as concrete two-key specializations of Layers 1–2 general `Ord k` nested-`Box` and `RecBox` `hyperOp` algebra.)

```idris
public export
checkGaugeAndSpin : Bool
checkGaugeAndSpin =
  let psi = setBox (FZ, FZ) 2 $
            setBox (FZ, FS FZ) (-1) $
            setBox (FS FZ, FZ) 3 $
            singletonBox (the (Fin 2, Fin 2) (FS FZ, FS FZ)) (-4)
      qSum = the (Box BoxInt (Fin 2, Fin 2) -> BoxInt) (\v => v <.> v)
      q0   = qSum psi
      cliffOk = composeNested gradeFlip2 gradeFlip2 == negM spinorId4 &&
                anticommuteNested gradeFlip0 gradeFlip2 == BoxLeaf &&
                anticommuteNested gradeFlip0 gradeFlip5 == BoxLeaf &&
                anticommuteNested gradeFlip1 gradeFlip2 == BoxLeaf &&
                anticommuteNested gradeFlip1 gradeFlip5 == BoxLeaf &&
                anticommuteNested gradeFlip2 gradeFlip5 == BoxLeaf
      gamOk = cliffOk &&
              qSum (actNestedR gradeFlip0 psi) == q0 &&
              qSum (actNestedR gradeFlip1 psi) == q0 &&
              qSum (actNestedR gradeFlip2 psi) == q0 &&
              qSum (actNestedR gradeFlip5 psi) == q0
      -- Non-commuting boost order-dependent chiral spinor precession
      d1  = dihedron 3 0 0 (-1)
      d2  = dihedron 2 0 1 0
      d12 = composeNested d2 d1
      d21 = composeNested d1 d2
      c1  = chiralPairBox adjugate d1
      c2  = chiralPairBox adjugate d2
      c12 = chiralPairBox adjugate d12
      c21 = chiralPairBox adjugate d21
      wignerOk = not (c12 == c21) &&
                 composeNested c2 c1 == c12 &&
                 indefiniteSpinPairing (actNestedR c12 psi) ==
                 det d12 * indefiniteSpinPairing psi
      -- 3-vertex closed-loop local frame relabeling invariance (Fin 2 & emergent P(b_1))
      link3' = \u, v => composeNested (gauge3 u) (composeNested (link3 u v) (transposeNested (gauge3 v)))
      loop3  = the (Fin 4 -> Fin 3) (\case FZ => FZ; FS FZ => FS FZ; FS (FS FZ) => FS (FS FZ); FS (FS (FS _)) => FZ)
      w3Orig = composePathNested {m = 2} link3  loop3
      w3Gaug = composePathNested {m = 2} link3' loop3
      wilsonOk = signedTraceShare 4 transposeNested w3Orig == signedTraceShare 4 transposeNested w3Gaug
  in gamOk && wignerOk && wilsonOk && checkEmergentSpinHolonomy
  where
    link3 : Fin 3 -> Fin 3 -> Box (Box BoxInt (Fin 2, Fin 2)) (Fin 2, Fin 2)
    link3 FZ (FS FZ)           = quatBox 1 1 2 0
    link3 (FS FZ) (FS (FS FZ)) = quatBox 2 0 (-1) 1
    link3 _ _                  = quatBox 1 1 0 0

    gauge3 : Fin 3 -> Box (Box BoxInt (Fin 2, Fin 2)) (Fin 2, Fin 2)
    gauge3 FZ           = quatBox 2 1 (-1) 2
    gauge3 (FS FZ)      = quatBox (-1) 0 2 1
    gauge3 (FS (FS FZ)) = quatBox 1 2 1 (-1)
```

---

## 3. Flux-Balance Conservation, Magic Coarse-Graining, Coherence & Equilibrium `Proportion`s

```idris
public export
checkConservationAndThermal : Bool
checkConservationAndThermal =
  let -- Arbitrary Space 2 graph Kirchhoff current conservation & Joule dissipation
      nA = the (Space 2) [0, 0]
      nB = the (Space 2) [1, 0]
      nC = the (Space 2) [0, 1]
      nD = the (Space 2) [1, 1]
      gGraph : Box (Box BoxInt (Space 2)) (Space 2)
      gGraph = fromListMirroredNested id [(nA, nB, MkBoxInt 4), (nA, nC, MkBoxInt 2), (nB, nD, MkBoxInt 5), (nC, nD, MkBoxInt 3)]
      vNode  = setBox nA (MkBoxInt 12) $ setBox nB (MkBoxInt 7) $ singletonBox nD (MkBoxInt (-3))
      cur    = nodalCurrents gGraph vNode
      diss   = networkDissipation gGraph vNode
      kirchOk = totalMassBox cur == 0 && diss > 0
      -- Ensemble chromogeometric coherence deficit & [0, 1] share
      aligned : List (Box BoxInt (Fin 2))
      aligned = [fromSeqBox [3, 4], fromSeqBox [6, 8], fromSeqBox [9, 12]]
      mixed   : List (Box BoxInt (Fin 2))
      mixed   = [fromSeqBox [3, 4], fromSeqBox [4, 3]]
      cohOk   = ensembleCoherenceDeficit aligned == 0 &&
                ensembleCoherenceShare aligned == MkProportion 1 1 &&
                ensembleCoherenceDeficit mixed > 0 &&
                isUnitShare (ensembleCoherenceShare mixed)
      -- Gibbs partition normalization + thermal monotonicity + ExternalLens
      spec  = 2 + polyX + 3 * polyX * polyX
      qLow  = MkProportion 1 4
      qHigh = MkProportion 3 4
      pSumL = addProportion (levelWeightShare spec qLow 0)
                            (addProportion (levelWeightShare spec qLow 1) (levelWeightShare spec qLow 2))
      thermOk = pSumL == MkProportion 1 1 &&
                propLt (meanEnergyProp spec qLow) (meanEnergyProp spec qHigh)
      lensOk = case observeLinearWith (homogPolyLens 2 100 13) (spreadZ 2) of
                 MkPureObs _ polyVal _ => polyVal == evalHomogPoly 2 (spreadZ 2) 100 13
  in kirchOk && cohOk && thermOk && lensOk
```

---

## 4. Cross-Layer Integration & Master Audit Entry Point

```idris
public export
checkCrossLayerFacade : Bool
checkCrossLayerFacade =
  let dpA = seedBoundDipole (spaceBasis {n = 2}) [4, 5] [4, 6] 10
      dpB = seedBoundDipole (recBoxBasis 2)     [4, 5] [4, 6] 10
      eaA = (dpA, True, MkBoxInt 0)
      (stA1, _) = stepDynamics (spaceBasis {n = 2}) dpA
  in isValidEndAudit eaA &&
     isJust (toSubsetBy isValidEndAudit eaA) &&
     checkEmergentOperatorAxes &&
     (stateQuadrance dpA == 400) &&
     (stateNetSum stA1 == 0) &&
     (totalMassRecBox (packEvolutionStateToRoot emptyRecBox dpB) == 0) &&
     (fieldCoreQuadranceShare (spaceBasis {n = 2}) [3, 4] [5, 7] dpA == MkProportion 1 1)
```
