# Layer 4 Algebraic Law Audit Suite (`FinSc-Physics`)

`FinSc-Physics-Wiki` verifies the distilled Layer 4 physics laws alongside the cross-layer `Space 2` / `PureMultiset` integration check, keeping lower-layer (`FinSc-Box`, `FinSc-Space`, `FinSc-Lens`) test ownership cleanly separated in their respective `*-Wiki` suites.

```idris
module Wiki.PhysicsAuditSpec

import FinScPhysics

%default total
```

---

## 1. Variational Mechanics, Symplectic Verlet & Sparse Wave Stencils

```idris
public export
checkVariationalAndWave : Bool
checkVariationalAndWave = geoOk && verletOk && transOk && freezeOk && waveOk
  where
    geoOk : Bool
    geoOk =
      let g2 = blueMetric {n = 2}
          q0 = vec2Box 0 0
          q1 = vec2Box 2 3
          q2 = vec2Box 4 6
      in eulerLagrangeResidual g2 emptyHMSet q0 q1 q2 == BoxLeaf &&
         canonicalMomentum g2 q0 q1 == canonicalMomentum g2 q1 q2 &&
         trajectoryAction g2 emptyHMSet [q0, q1, q2] == 26

    verletOk : Bool
    verletOk =
      let quarticV = polyX * polyX * polyX * polyX
          st0      = (singletonBox (the (Fin 1) FZ) 2, singletonBox (the (Fin 1) FZ) (-5))
          st6      = symplecticVerletSteps 6 quarticV st0
          stBack   = flipPhaseMomentum (symplecticVerletSteps 6 quarticV (flipPhaseMomentum st6))
      in stBack == st0

    trans1DOFOk : Bool
    trans1DOFOk = detPow == 1 && vBack == vInit
      where
        dom1 : Box BoxInt (Fin 1)
        dom1 = singletonBox FZ (MkBoxInt 1)
        id1 : Maxel BoxInt (Fin 1) (Fin 1) GeneralForm
        id1 = toGeneralMaxel (idMaxelOn dom1)
        id21 : Maxel BoxInt (Fin 2, Fin 1) (Fin 2, Fin 1) GeneralForm
        id21 = kroneckerMaxel (toGeneralMaxel (blueMetric {n = 2})) id1
        k1 : Maxel BoxInt (Fin 1) (Fin 1) SymForm
        k1 = singletonMaxelEdge FZ FZ (MkBoxInt 1)
        mPow : Maxel BoxInt (Fin 2, Fin 1) (Fin 2, Fin 1) GeneralForm
        mPow = powWith id21 composeMaxel (symplecticTransferMaxel dom1 2 k1) 12
        invM : Maxel BoxInt (Fin 2, Fin 1) (Fin 2, Fin 1) GeneralForm
        invM =
          kroneckerMaxel (singletonMaxelEdge {a = Fin 2, b = Fin 2, form = GeneralForm} FZ FZ (MkBoxInt (-3))) id1 <+>
          kroneckerMaxel (fromListMaxel {a = Fin 2, b = Fin 2, form = GeneralForm}
                            [(FZ, FS FZ, MkBoxInt (-2)), (FS FZ, FZ, MkBoxInt 2), (FS FZ, FS FZ, MkBoxInt 1)])
                         id1
        vInit : Box BoxInt (Fin 2, Fin 1)
        vInit = fromListBox [((FZ, FZ), MkBoxInt 3), ((FS FZ, FZ), MkBoxInt (-2))]
        vBack : Box BoxInt (Fin 2, Fin 1)
        vBack = actMaxelR (powWith id21 composeMaxel invM 12) (evolveSymplecticTransfer 12 dom1 2 k1 vInit)
        detPow : BoxInt
        detPow = lookupMaxel (FZ, FZ) (FZ, FZ) mPow * lookupMaxel (FS FZ, FZ) (FS FZ, FZ) mPow -
                 lookupMaxel (FZ, FZ) (FS FZ, FZ) mPow * lookupMaxel (FS FZ, FZ) (FZ, FZ) mPow

    trans2DOFOk : Bool
    trans2DOFOk = qp2 == fromListBox [((FZ, FZ), MkBoxInt 1), ((FZ, FS FZ), MkBoxInt (-2))]
      where
        dom2 : Box BoxInt (Fin 2)
        dom2 = tabulateFinBox (\_ => 1)
        kCoup : Maxel BoxInt (Fin 2) (Fin 2) SymForm
        kCoup = fromListMaxel [(FZ, FZ, MkBoxInt 2), (FZ, FS FZ, MkBoxInt (-1)), (FS FZ, FS FZ, MkBoxInt 2)]
        qpInit : Box BoxInt (Fin 2, Fin 2)
        qpInit = fromListBox [((FZ, FZ), MkBoxInt 2), ((FZ, FS FZ), MkBoxInt (-1))]
        qp2 : Box BoxInt (Fin 2, Fin 2)
        qp2 = evolveSymplecticTransfer 3 dom2 1 kCoup qpInit

    transOk : Bool
    transOk = trans1DOFOk && trans2DOFOk

    actStream : TimeStream OpenFuture BoxInt
    actStream = MkTimeStream 0 (\t => if t == 2 then StreamSkip else StreamYield 5)

    freezeOk : Bool
    freezeOk =
      let solidAct = freezeTrajectoryAction (MkGohBound {capacity = 4} 4) 10 actStream
      in solidAct.relicState == 20 &&
         solidAct.yieldsConsumed == 4 &&
         solidAct.stepsConsumed == 5 &&
         solidAct.freezeReason == YieldExhausted

    waveOk : Bool
    waveOk =
      let s3       = (spaceBasis {n = 3}).unitAxes
          psi3     = singletonBox (the (Space 3) [0, 0, 0]) 4 <+> singletonBox (the (Space 3) [1, 0, -1]) (-3)
          (a3, b3) = evolveKleinGordon 3 s3 2 (BoxLeaf, psi3)
          (r3, _)  = evolveKleinGordon 3 s3 2 (b3, a3)
          sPure    = (pureMSetBasis 2).unitAxes
          psiP     = singletonBox (mkPureCoord [0, 0]) 5 <+> singletonBox (mkPureCoord [1, 1]) (-2)
          (aP, bP) = evolveKleinGordon 2 sPure 1 (BoxLeaf, psiP)
          (rP, _)  = evolveKleinGordon 2 sPure 1 (bP, aP)
      in r3 == psi3 && rP == psiP
```

---

## 2. Clifford/Dirac `Maxel` Algebra, Chiral `Rotor` Action & Lattice Gauge Holonomy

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
      cliffOk = composeMaxel diracGamma2 diracGamma2 == negM diracId4 &&
                anticommuteMaxel diracGamma0 diracGamma2 == emptyMaxel &&
                anticommuteMaxel diracGamma0 diracGamma5 == emptyMaxel &&
                anticommuteMaxel diracGamma1 diracGamma2 == emptyMaxel &&
                anticommuteMaxel diracGamma1 diracGamma5 == emptyMaxel &&
                anticommuteMaxel diracGamma2 diracGamma5 == emptyMaxel
      gamOk = cliffOk &&
              qSum (actMaxelR diracGamma0 psi) == q0 &&
              qSum (actMaxelR diracGamma1 psi) == q0 &&
              qSum (actMaxelR diracGamma2 psi) == q0 &&
              qSum (actMaxelR diracGamma5 psi) == q0
      -- Non-commuting Wigner-Thomas chiral spinor boost composition
      d1  = dihedron2 3 0 0 (-1)
      d2  = dihedron2 2 0 1 0
      d12 = composeMaxel d2 d1
      d21 = composeMaxel d1 d2
      c1  = chiralPairMaxel adjugateMaxel2 d1
      c2  = chiralPairMaxel adjugateMaxel2 d2
      c12 = chiralPairMaxel adjugateMaxel2 d12
      c21 = chiralPairMaxel adjugateMaxel2 d21
      wignerOk = not (c12 == c21) &&
                 composeMaxel c2 c1 == c12 &&
                 diracScalarPairing (actMaxelR c12 psi) ==
                 detMaxel2 d12 * diracScalarPairing psi
      -- 3-vertex non-Abelian pure-Maxel Wilson-loop gauge invariance
      link3' = \u, v => composeMaxel (gauge3 u) (composeMaxel (link3 u v) (transposeMaxel (gauge3 v)))
      w3Orig = composePathMaxel link3 FZ [FS FZ, FS (FS FZ)] FZ
      w3Gaug = composePathMaxel link3' FZ [FS FZ, FS (FS FZ)] FZ
      wilsonOk = wilsonSignedTraceMaxelProp 4 transposeMaxel w3Orig == wilsonSignedTraceMaxelProp 4 transposeMaxel w3Gaug
  in gamOk && wignerOk && wilsonOk
  where
    link3 : Fin 3 -> Fin 3 -> Maxel BoxInt (Fin 2, Fin 2) (Fin 2, Fin 2) GeneralForm
    link3 FZ (FS FZ)           = quatMaxel 1 1 2 0
    link3 (FS FZ) (FS (FS FZ)) = quatMaxel 2 0 (-1) 1
    link3 _ _                  = quatMaxel 1 1 0 0

    gauge3 : Fin 3 -> Maxel BoxInt (Fin 2, Fin 2) (Fin 2, Fin 2) GeneralForm
    gauge3 FZ           = quatMaxel 2 1 (-1) 2
    gauge3 (FS FZ)      = quatMaxel (-1) 0 2 1
    gauge3 (FS (FS FZ)) = quatMaxel 1 2 1 (-1)
```

---

## 3. Kirchhoff Conservation, Magic Coarse-Graining, Coherence & Gibbs `Proportion`s

```idris
public export
checkConservationAndThermal : Bool
checkConservationAndThermal =
  let -- Arbitrary Space 2 graph Kirchhoff current conservation & Joule dissipation
      nA = the (Space 2) [0, 0]
      nB = the (Space 2) [1, 0]
      nC = the (Space 2) [0, 1]
      nD = the (Space 2) [1, 1]
      gGraph : Maxel BoxInt (Space 2) (Space 2) SymForm
      gGraph = setMaxelEdge nA nB 4 $
               setMaxelEdge nA nC 2 $
               setMaxelEdge nB nD 5 $
               singletonMaxelEdge nC nD 3
      vNode  = setBox nA (MkBoxInt 12) $ setBox nB (MkBoxInt 7) $ singletonBox nD (MkBoxInt (-3))
      cur    = nodalCurrents gGraph vNode
      diss   = networkDissipation gGraph vNode
      kirchOk = totalMassBox cur == 0 && diss > 0
      -- Ensemble chromogeometric coherence deficit & [0, 1] share
      aligned = [vec2Box 3 4, vec2Box 6 8, vec2Box 9 12]
      mixed   = [vec2Box 3 4, vec2Box 4 3]
      cohOk   = ensembleCoherenceDeficit aligned == 0 &&
                ensembleCoherenceShare aligned == MkProportion 1 1 &&
                ensembleCoherenceDeficit mixed > 0 &&
                isUnitShare (ensembleCoherenceShare mixed)
      -- Gibbs partition normalization + thermal monotonicity + ExternalLens
      spec  = 2 + polyX + 3 * polyX * polyX
      qLow  = MkProportion 1 4
      qHigh = MkProportion 3 4
      pSumL = addProportion (gibbsLevelShare spec qLow 0)
                            (addProportion (gibbsLevelShare spec qLow 1) (gibbsLevelShare spec qLow 2))
      thermOk = pSumL == MkProportion 1 1 &&
                propLt (meanEnergyProp spec qLow) (meanEnergyProp spec qHigh)
      lensOk = case observeLinearWith (homogPolyLens 2 100 13) (spreadZHMSet 2) of
                 MkPureObs _ polyVal _ => polyVal == evalHomogPolyHMSet 2 (spreadZHMSet 2) 100 13
  in kirchOk && cohOk && thermOk && lensOk
```

---

## 4. Cross-Layer Integration & Master Audit Entry Point

```idris
public export
checkCrossLayerFacade : Bool
checkCrossLayerFacade =
  let dpA = seedBoundDipole (spaceBasis {n = 2}) [4, 5] [4, 6] 10
      dpB = seedBoundDipole (pureMSetBasis 2)     [4, 5] [4, 6] 10
      eaA = MkEndAudit dpA 400 True True True 0
      (stA1, _) = stepDynamicsWith (spaceBasis {n = 2}) (canonDynamicsParams ModeLinear) dpA
  in isValidEndAudit eaA &&
     isJust (toSubsetBy isValidEndAudit eaA) &&
     (stateQuadrance dpA == 400) &&
     (stateNetSum stA1 == 0) &&
     (sumHMSet (packEvolutionStateToRoot BoxLeaf dpB) == 0) &&
     (fieldCoreQuadranceShare (spaceBasis {n = 2}) [3, 4] [5, 7] dpA == MkProportion 1 1)

public export
checkPhysicsAuditSuite : Bool
checkPhysicsAuditSuite =
  checkVariationalAndWave &&
  checkGaugeAndSpin &&
  checkConservationAndThermal &&
  checkCrossLayerFacade
```
