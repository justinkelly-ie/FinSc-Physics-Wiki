---
title: First Five Ticks of the Universe (App1 Trace Spec)
---
	
# First Five Ticks of the Universe (`App1` Trace Specification)

Executable literate Idris 2 specification tracing a closed linear `App1` (`ClosedBox`, `QTT 1`, `NoThrow`) universe from **Pre-Time (`[]`)** through **Tick 0 (`t = 0`)** to **Tick 5 (`t = 5`)** across both **Model A** (`ClosedBox (AxisBasis (Space 1)) (EvolutionState (Space 1))`) and **Model B** (`ClosedBox () Configuration`), with passive read-only inspection via `observeClosedPure` (`0 same : uOut = uIn`).

```idris
module Wiki.FirstFiveTicksSpec

import Control.App
import Data.List
import FinScPhysics

%default total
```

---

## 1. Canonical Basis, Vacuum Split Seed & Compile-Time `QTT 0` Proof

```idris
public export
firstFiveBasisA : AxisBasis (Space 1)
firstFiveBasisA = spaceBasis {n = 1}

public export
firstFiveBasisB : AxisBasis Configuration
firstFiveBasisB = recBoxBasis 1

public export
firstFiveSeedA : EvolutionState (Space 1)
firstFiveSeedA = seedBoundDipole firstFiveBasisA [0] [1] 10

public export
firstFiveSeedB : EvolutionState Configuration
firstFiveSeedB = seedBoundDipole firstFiveBasisB [0] [1] 10

public export
firstFiveParams : DynamicsParams
firstFiveParams = canonDynamicsParams ModeLinear

public export
0 prfPreTimeAndTick0 :
  (let rPre = the Configuration emptyRecBox
       r0   = packEvolutionStateToRoot emptyRecBox (seedBoundDipole (recBoxBasis 1) [0] [1] 10)
       s0   = seedBoundDipole (spaceBasis {n = 1}) [0] [1] 10
   in (renderRecBox rPre == "[]") &&
      (totalMassRecBox rPre == 0) &&
      (stateQuadrance s0 == 400) &&
      (stateNetSum s0 == 0) &&
      (totalMassRecBox r0 == 0) &&
      (verifyRootBalancedDipoles r0)) = True
prfPreTimeAndTick0 = Refl
```

---

## 2. Linear `App1` Drivers (Model A & Model B)

Both drivers enforce strict `QTT 1` consumption of the closed universe handle (`ClosedBox`), passively inspect each tick via `observeClosedPure id`, and consume the handle once via `closeClosed0D` after `t = 5`.

```idris
driveA :
  Nat ->
  DynamicsParams ->
  (1 u : ClosedBox (AxisBasis (Space 1)) (EvolutionState (Space 1))) ->
  List (EvolutionState (Space 1)) ->
  App1 {u = Any} e (List (EvolutionState (Space 1)))
driveA Z _ u acc = App1.do
  _ <- closeClosed0D u
  App1.pure (reverse acc)
driveA (S rem) params u acc = App1.do
  u1 <- stepFlatStepsWith 1 params u
  obs <- observeClosedPure id u1
  let MkPureObs u2 st _ = obs
  driveA rem params u2 (st :: acc)

export
runFirstFiveTicksModelA :
  (amp : BoxInt) ->
  DynamicsParams ->
  App1 {u = Any} e (List (EvolutionState (Space 1)))
runFirstFiveTicksModelA amp params = App1.do
  uPre <- bootFlatWith firstFiveBasisA
  obsPre <- observeClosedPure id uPre
  let MkPureObs uPre' sPre _ = obsPre
  u0 <- splitFlatFromVacuum [0] [1] amp uPre'
  obs0 <- observeClosedPure id u0
  let MkPureObs u0' s0 _ = obs0
  driveA 5 params u0' [s0, sPre]

driveB :
  Nat ->
  DynamicsParams ->
  (1 u : ClosedBox () Configuration) ->
  List Configuration ->
  App1 {u = Any} e (List Configuration)
driveB Z _ u acc = App1.do
  _ <- closeClosed0D u
  App1.pure (reverse acc)
driveB (S rem) params u acc = App1.do
  u1 <- stepHereditaryWith 1 params u
  obs <- observeClosedPure id u1
  let MkPureObs u2 r _ = obs
  driveB rem params u2 (r :: acc)

export
runFirstFiveTicksModelB :
  (amp : BoxInt) ->
  DynamicsParams ->
  App1 {u = Any} e (List Configuration)
runFirstFiveTicksModelB amp params = App1.do
  uPre <- bootHereditary0D
  obsPre <- observeClosedPure id uPre
  let MkPureObs uPre' rPre _ = obsPre
  u0 <- injectHereditaryState (seedBoundDipole firstFiveBasisB [0] [1] amp) uPre'
  obs0 <- observeClosedPure id u0
  let MkPureObs u0' r0 _ = obs0
  driveB 5 params u0' [r0, rPre]
```

---

## 3. Exact Per-Link Checkerboard Action Tracer (`ModeLinear`)

Mirrors `stepDynamicsCore` (`collectAxisLinks`, `partitionBox isOddFn`, sweeping `evenLinks` first then `oddLinks` second in ascending `Ord (Space 1)` order via `foldBox` using `pythGeneratorTriple 7`). The verification suite asserts `tracedNext == actualNext` at every tick `t = 1..5`.

```idris
stepDir1D : Space 1
stepDir1D = [1]

isOdd1D : Space 1 -> Bool
isOdd1D pos = isOddSigned (indexSpace FZ pos)

collectLinks1D : Box (Box BoxInt (Space 1)) (Space 1) -> Box BoxInt (Space 1)
collectLinks1D pol =
  supportBox $
    foldMapNestedBox
      (\a, b, _ =>
         if a == b
           then singletonBox a (MkBoxInt 1) <+> singletonBox (coordSub a stepDir1D) (MkBoxInt 1)
           else if b == combine a stepDir1D
                  then singletonBox a (MkBoxInt 1)
                  else if a == combine b stepDir1D
                         then singletonBox b (MkBoxInt 1)
                         else BoxLeaf)
      pol

applyTriple1D :
  QuadraticTriple ->
  (posA, posB : Space 1) ->
  (pA, pB, uOld : BoxInt) ->
  Box (Box BoxInt (Space 1)) (Space 1) ->
  Box (Box BoxInt (Space 1)) (Space 1)
applyTriple1D qt posA posB pA pB uOld pol =
  let res = exchangeQuadraticTriple qt pA pB uOld
      w1  = if res.valA /= pA then setNestedBox posA posA res.valA pol else pol
      w2  = if res.valB /= pB then setNestedBox posB posB res.valB w1  else w1
  in if res.valU /= uOld then setMirroredEdge negWeight posA posB res.valU w2 else w2

linkQuad : BoxInt -> BoxInt -> BoxInt -> BoxInt
linkQuad pA pB u = 2 * (pA * pA + pB * pB) + u * u

sweepLinks1D :
  QuadraticTriple ->
  Box BoxInt (Space 1) ->
  (Box (Box BoxInt (Space 1)) (Space 1), List String) ->
  (Box (Box BoxInt (Space 1)) (Space 1), List String)
sweepLinks1D qt linksBox initAcc =
  let (polF, revLines) =
        foldBox
          (\posA, _, (pol, lines) =>
             let posB = combine posA stepDir1D
                 pA   = lookupNestedBox posA posA pol
                 pB   = lookupNestedBox posB posB pol
                 uOld = lookupNestedBox posA posB pol
             in if pA == pB && boxIsZero uOld
                  then (pol, lines)
                  else let res  = exchangeQuadraticTriple qt pA pB uOld
                           pol1 = applyTriple1D qt posA posB pA pB uOld pol
                           q0   = linkQuad pA pB uOld
                           q1   = linkQuad res.valA res.valB res.valU
                           line = show posA ++ " -> " ++ show posB ++
                                  " | (" ++ show pA ++ ", " ++ show pB ++ ", " ++ show uOld ++ ") -> (" ++
                                  show res.valA ++ ", " ++ show res.valB ++ ", " ++ show res.valU ++ ")" ++
                                  " | sum=" ++ show (pA + pB) ++
                                  " | q: " ++ show q0 ++ " -> " ++ show q1
                       in (pol1, line :: lines))
          initAcc
          linksBox
  in (polF, reverse revLines)

export
traceTick1DLinear : EvolutionState (Space 1) -> (List String, List String, EvolutionState (Space 1))
traceTick1DLinear st =
  if isZero st
    then ([], [], st)
    else
      let pol0                  = polarityBox st
          qt                    = pythGeneratorTriple 7
          links                 = collectLinks1D pol0
          (oddLinks, evenLinks) = partitionBox isOdd1D links
          (polE, evenLines)     = sweepLinks1D qt evenLinks (pol0, [])
          (polO, oddLines)      = sweepLinks1D qt oddLinks (polE, [])
      in (evenLines, oddLines, mkEvolutionState polO (loadBox st) (throttleBox st))
```

---

## 4. Verification & Live Trace Formatting

```idris
allPairsOk :
  List (EvolutionState (Space 1)) ->
  List Configuration ->
  List BoxInt ->
  Bool
allPairsOk [] [] [] = True
allPairsOk (st :: sts) (rt :: rts) (qExp :: qs) =
  (packFlatStateToRoot firstFiveBasisA st == rt) &&
  isCanonicalEvolutionState st &&
  verifyRootBalancedDipoles rt &&
  (stateQuadrance st == qExp) &&
  (stateNetSum st == 0) &&
  (totalMassRecBox rt == 0) &&
  (parseRecBox (renderRecBox rt) == Just rt) &&
  allPairsOk sts rts qs
allPairsOk _ _ _ = False

traceMatchesSteps : List (EvolutionState (Space 1)) -> Bool
traceMatchesSteps (s0 :: s1 :: s2 :: s3 :: s4 :: s5 :: []) =
  let (_, _, t1) = traceTick1DLinear s0
      (_, _, t2) = traceTick1DLinear s1
      (_, _, t3) = traceTick1DLinear s2
      (_, _, t4) = traceTick1DLinear s3
      (_, _, t5) = traceTick1DLinear s4
  in t1 == s1 && t2 == s2 && t3 == s3 && t4 == s4 && t5 == s5
traceMatchesSteps _ = False

monotoneNonNeg : List BoxInt -> Bool
monotoneNonNeg [] = True
monotoneNonNeg (q :: qs) = q >= 0 && go q qs
  where
    go : BoxInt -> List BoxInt -> Bool
    go _ [] = True
    go prev (x :: xs) = x >= 0 && x <= prev && go x xs

allHighParity : List (EvolutionState (Space 1)) -> List Configuration -> Bool
allHighParity [] [] = True
allHighParity (st :: sts) (rt :: rts) =
  (packFlatStateToRoot firstFiveBasisA st == rt) &&
  (stateNetSum st == 0) &&
  (totalMassRecBox rt == 0) &&
  allHighParity sts rts
allHighParity _ _ = False

countStepPacing :
  DynamicsParams ->
  List (EvolutionState (Space 1)) ->
  (Nat, Nat)
countStepPacing _ [] = (0, 0)
countStepPacing params (st :: _) = snd (stepDynamicsWith firstFiveBasisA params st)

export
runNucleateRelicTraceModelB :
  (amp, relicDiv : BoxInt) ->
  DynamicsParams ->
  (steps : Nat) ->
  App1 {u = Any} e (List Configuration)
runNucleateRelicTraceModelB amp relicDiv params steps = App1.do
  uPre <- bootHereditary0D
  obsPre <- observeClosedPure id uPre
  let MkPureObs uPre' rPre _ = obsPre
  u0 <- injectHereditaryState (seedBoundDipole firstFiveBasisB [0] [1] amp) uPre'
  obs0 <- observeClosedPure id u0
  let MkPureObs u0' r0 _ = obs0
  go steps u0' [r0, rPre]
  where
    go : Nat -> (1 u : ClosedBox () Configuration) -> List Configuration -> App1 {u = Any} e (List Configuration)
    go Z u acc = App1.do
      _ <- closeClosed0D u
      App1.pure (reverse acc)
    go (S rem) u acc = App1.do
      u1 <- stepHereditaryRelicWith 1 relicDiv params u
      obs <- observeClosedPure id u1
      let MkPureObs u2 r _ = obs
      go rem u2 (r :: acc)

export
runFirstFiveTicksCheck : App e Bool
runFirstFiveTicksCheck = do
  statesA <- app1 (runFirstFiveTicksModelA 10 firstFiveParams)
  rootsB  <- app1 (runFirstFiveTicksModelB 10 firstFiveParams)
  let expQuads : List BoxInt
      expQuads = [0, 400, 304, 234, 206, 199, 189]
      linOk = allPairsOk statesA rootsB expQuads &&
              (case statesA of
                 (_ :: evol) => traceMatchesSteps evol
                 _           => False)
      hiParams = canonDynamicsParams (ModeFactor 1 4)
  hiA <- app1 (runFirstFiveTicksModelA 4096 hiParams)
  hiB <- app1 (runFirstFiveTicksModelB 4096 hiParams)
  let hiOk = (length hiA == the Nat 7) &&
             allHighParity hiA hiB &&
             (case hiA of
                (_ :: t0 :: t1 :: t2 :: t3 :: t4 :: t5 :: []) =>
                  monotoneNonNeg (map stateQuadrance [t0, t1, t2, t3, t4, t5]) &&
                  (nestedNodeCount (loadBox t5) > 0) &&
                  (nestedNodeCount (throttleBox t5) > 0) &&
                  (any (\s => snd (snd (stepDynamicsWith firstFiveBasisA hiParams s)) > 0) [t0, t1, t2, t3, t4])
                _ => False)
  nuc4096  <- app1 (runNucleateExpansionModelB 4096 5)
  nuc6600  <- app1 (runNucleateExpansionModelB 6600 5)
  nuc8192  <- app1 (runNucleateExpansionModelB 8192 5)
  nuc11000 <- app1 (runNucleateExpansionModelB 11000 5)
  let nucOk = nucleateCheckFor 4096 nuc4096 &&
              nucleateCheckFor 6600 nuc6600 &&
              nucleateCheckFor 8192 nuc8192 &&
              nucleateCheckFor 11000 nuc11000 &&
              (case map (emergentDimOf . rootEvolutionState) nuc4096 of
                 [0, 1, 1, 1, 1, 1, 1] => True
                 _                     => False) &&
              (case map (emergentDimOf . rootEvolutionState) nuc6600 of
                 (0 :: 1 :: 2 :: _) => True
                 _                  => False) &&
              (case map (emergentDimOf . rootEvolutionState) nuc8192 of
                 (0 :: 1 :: d8_1 :: _) => d8_1 >= 2
                 _                     => False) &&
              (case map (emergentDimOf . rootEvolutionState) nuc11000 of
                 (0 :: 1 :: d11_1 :: _) => d11_1 >= 2
                 _                      => False)
  rel4096  <- app1 (runNucleateRelicTraceModelB 4096  4 (canonDynamicsParams (ModeNucleate 1 4)) 5)
  rel8192  <- app1 (runNucleateRelicTraceModelB 8192  4 (canonDynamicsParams (ModeNucleate 1 4)) 5)
  rel11000 <- app1 (runNucleateRelicTraceModelB 11000 4 (canonDynamicsParams (ModeNucleate 1 4)) 5)
  rel22000 <- app1 (runNucleateRelicTraceModelB 22000 4 (MkDynamicsParams (ModeNucleate 1 4) 7 24000000 16 7 32 1) 5)
  let relOk = relicCheckFor 4096  rel4096 &&
              relicCheckFor 8192  rel8192 &&
              relicCheckFor 11000 rel11000 &&
              relicCheckFor 22000 rel22000 &&
              (map (emergentDimOf . rootEvolutionState) rel11000 ==
               map (emergentDimOf . rootEvolutionState) rel22000) &&
              (case (lastM rel11000, lastM rel22000) of
                 (Just r1, Just r2) =>
                   let q01 = 4 * 11000 * 11000
                       q02 = 4 * 22000 * 22000
                       pA1 = tdivPosBox (1000 * stateQuadrance (rootEvolutionState r1)) q01
                       pA2 = tdivPosBox (1000 * stateQuadrance (rootEvolutionState r2)) q02
                       pR1 = tdivPosBox (1000 * relicSelfQuadrance r1) q01
                       pR2 = tdivPosBox (1000 * relicSelfQuadrance r2) q02
                   in relicSelfQuadrance r1 > 0 &&
                      abs (pA1 - pA2) <= 10 &&
                      abs (pR1 - pR2) <= 10
                 _ => False)
  pure (linOk && hiOk && nucOk && relOk)
  where
    lastM : List a -> Maybe a
    lastM []        = Nothing
    lastM [x]       = Just x
    lastM (_ :: xs) = lastM xs

    emergentDimOf : EvolutionState Configuration -> Nat
    emergentDimOf st = boxNonZeroCount (activeAxisAtomsOf (recBoxBasis 0) (polarityBox st))

    relicCheckFor : BoxInt -> List Configuration -> Bool
    relicCheckFor amp roots =
      let q0 = 4 * amp * amp
      in (length roots == the Nat 7) &&
         all (\rt =>
                let st = rootEvolutionState rt
                in (totalMassRecBox rt == 0) &&
                   (stateNetSum st == 0) &&
                   isCanonicalEvolutionState st &&
                   verifyRootBalancedDipoles rt &&
                   (stateQuadrance st + relicSelfQuadrance rt <= q0))
             roots &&
         (case roots of
            (rPre :: _) => emergentDimOf (rootEvolutionState rPre) == 0
            _           => False)

    runNucleateExpansionModelB : (amp : BoxInt) -> (steps : Nat) -> App1 {u = Any} e (List Configuration)
    runNucleateExpansionModelB amp steps = App1.do
      uPre <- bootHereditary0D
      obsPre <- observeClosedPure id uPre
      let MkPureObs uPre' rPre _ = obsPre
      u0 <- injectHereditaryState (seedBoundDipole firstFiveBasisB [0] [1] amp) uPre'
      obs0 <- observeClosedPure id u0
      let MkPureObs u0' r0 _ = obs0
      driveNuc steps u0' [r0, rPre]
      where
        driveNuc : Nat -> (1 u : ClosedBox () Configuration) -> List Configuration -> App1 {u = Any} e (List Configuration)
        driveNuc Z u acc = App1.do
          _ <- closeClosed0D u
          App1.pure (reverse acc)
        driveNuc (S rem) u acc = App1.do
          u1 <- stepHereditaryWith 1 (canonDynamicsParams (ModeNucleate 1 4)) u
          obs <- observeClosedPure id u1
          let MkPureObs u2 r _ = obs
          driveNuc rem u2 (r :: acc)

    nucleateCheckFor : BoxInt -> List Configuration -> Bool
    nucleateCheckFor _ roots =
      (length roots == the Nat 7) &&
      all (\rt =>
             let st = rootEvolutionState rt
             in (totalMassRecBox rt == 0) &&
                (stateNetSum st == 0) &&
                isCanonicalEvolutionState st &&
                verifyRootBalancedDipoles rt)
          roots &&
      (case roots of
         (rPre :: evol) =>
           (emergentDimOf (rootEvolutionState rPre) == 0) &&
           monotoneNonNeg (map (stateQuadrance . rootEvolutionState) evol)
         _ => False)

extractSites : Box (Box BoxInt (Space 1)) (Space 1) -> List String
extractSites pol =
  reverse $ foldNestedBox
    (\a, b, w, acc => if a == b then ("  Site " ++ show a ++ ": " ++ show w) :: acc else acc)
    []
    pol

extractEdges : Box (Box BoxInt (Space 1)) (Space 1) -> List String
extractEdges pol =
  reverse $ foldNestedBox
    (\a, b, w, acc =>
       if a < b
         then ("  Edge " ++ show a ++ " -> " ++ show b ++ ": " ++ show w ++
               " (mirror " ++ show b ++ " -> " ++ show a ++ ": " ++ show (negWeight w) ++ ")") :: acc
         else acc)
    []
    pol

formatSnapshot :
  String ->
  Maybe (EvolutionState (Space 1)) ->
  EvolutionState (Space 1) ->
  Configuration ->
  (Nat, Nat) ->
  List String
formatSnapshot label mPrev st root (yCnt, sCnt) =
  let pol       = polarityBox st
      parityOk  = packFlatStateToRoot firstFiveBasisA st == root
      rtOk      = parseRecBox (renderRecBox root) == Just root
      sites     = extractSites pol
      edges     = extractEdges pol
      actLines  = case mPrev of
                    Nothing => []
                    Just prev =>
                      let (evens, odds, _) = traceTick1DLinear prev
                      in ["  Even Pass:"] ++ map ("    " ++) evens ++
                         ["  Odd Pass:"]  ++ map ("    " ++) odds
  in [ "----------------------------------------------------------------"
     , label
     , "  Q=" ++ show (stateQuadrance st) ++
       " netSum=" ++ show (stateNetSum st) ++
       " polNodes=" ++ show (nestedNodeCount pol) ++
       " loadNodes=" ++ show (nestedNodeCount (loadBox st)) ++
       " thrNodes=" ++ show (nestedNodeCount (throttleBox st)) ++
       " peelWork=" ++ show (rootActivePeelWork root) ++
       " yields=" ++ show yCnt ++
       " skips=" ++ show sCnt
     , "  canonical=" ++ show (isCanonicalEvolutionState st) ++
       " balancedDipoles=" ++ show (verifyRootBalancedDipoles root) ++
       " parityA==B=" ++ show parityOk ++
       " parseRoundTrip=" ++ show rtOk
     ] ++
     actLines ++
     ["  Sites:"] ++ (if isNil sites then ["    (none)"] else sites) ++
     ["  Edges:"] ++ (if isNil edges then ["    (none)"] else edges) ++
     ["  renderRecBox: " ++ renderRecBox root]

zipTrace :
  Nat ->
  Maybe (EvolutionState (Space 1)) ->
  List (EvolutionState (Space 1)) ->
  List Configuration ->
  List String
zipTrace _ _ [] [] = []
zipTrace idx mPrev (st :: sts) (rt :: rts) =
  let lbl = if idx == 0 then "PRE-TIME (vacuum [])" else "TICK " ++ show (minus idx 1)
      pacing = case mPrev of
                 Nothing   => the (Nat, Nat) (0, 0)
                 Just prev => snd (stepDynamicsWith firstFiveBasisA firstFiveParams prev)
      mNextPrev = if idx == 0 then Nothing else Just st
  in formatSnapshot lbl mPrev st rt pacing ++ zipTrace (S idx) mNextPrev sts rts
zipTrace _ _ _ _ = ["ERROR: mismatched trace lengths"]

formatHighDensityRows :
  Nat ->
  List (EvolutionState (Space 1)) ->
  List Configuration ->
  List String
formatHighDensityRows _ [] [] = []
formatHighDensityRows idx (st :: sts) (rt :: rts) =
  let lbl = if idx == 0 then "Pre" else "t=" ++ show (minus idx 1)
      (y, s) = the (Nat, Nat) (if idx <= 1 then (0, 0) else snd (stepDynamicsWith firstFiveBasisA (canonDynamicsParams (ModeFactor 1 4)) st))
      line = "  " ++ lbl ++
             " | Q=" ++ show (stateQuadrance st) ++
             " | pol=" ++ show (nestedNodeCount (polarityBox st)) ++
             " | load=" ++ show (nestedNodeCount (loadBox st)) ++
             " | thr=" ++ show (nestedNodeCount (throttleBox st)) ++
             " | net=" ++ show (stateNetSum st) ++
             " | A==B=" ++ show (packFlatStateToRoot firstFiveBasisA st == rt) ++
             " | nextStep=(" ++ show y ++ "," ++ show s ++ ")"
  in line :: formatHighDensityRows (S idx) sts rts
formatHighDensityRows _ _ _ = []

export
runNucleateTraceModelB : (amp : BoxInt) -> (steps : Nat) -> App1 {u = Any} e (List Configuration)
runNucleateTraceModelB amp steps = App1.do
  uPre <- bootHereditary0D
  obsPre <- observeClosedPure id uPre
  let MkPureObs uPre' rPre _ = obsPre
  u0 <- injectHereditaryState (seedBoundDipole firstFiveBasisB [0] [1] amp) uPre'
  obs0 <- observeClosedPure id u0
  let MkPureObs u0' r0 _ = obs0
  go steps u0' [r0, rPre]
  where
    go : Nat -> (1 u : ClosedBox () Configuration) -> List Configuration -> App1 {u = Any} e (List Configuration)
    go Z u acc = App1.do
      _ <- closeClosed0D u
      App1.pure (reverse acc)
    go (S rem) u acc = App1.do
      u1 <- stepHereditaryWith 1 (canonDynamicsParams (ModeNucleate 1 4)) u
      obs <- observeClosedPure id u1
      let MkPureObs u2 r _ = obs
      go rem u2 (r :: acc)

axisLabel1Based : Nat -> String
axisLabel1Based 1 = "X"
axisLabel1Based 2 = "Y"
axisLabel1Based 3 = "Z"
axisLabel1Based n = "A" ++ show n

joinWithComma : List String -> String
joinWithComma []        = "(none)"
joinWithComma (x :: xs) = foldl (\acc, s => acc ++ "," ++ s) x xs

formatAxisSpans : EvolutionState Configuration -> String
formatAxisSpans st =
  let pol   = polarityBox st
      axes  = activeAxisAtomsOf (recBoxBasis 0) pol
      spans = reverse $ foldBox
                (\axKey, _, acc =>
                   let lbl = maybe "?" axisLabel1Based (axisAtomIndex axKey)
                       vals : List BoxInt
                       vals = foldNestedBox
                                (\a, b, _, vs =>
                                   if a == b then lookupRecBox axKey a :: vs else vs)
                                []
                                pol
                   in case vals of
                        []        => acc
                        (v :: vs) =>
                          let mn = foldl (\m, x => if x < m then x else m) v vs
                              mx = foldl (\m, x => if x > m then x else m) v vs
                          in (lbl ++ ":[" ++ show mn ++ ".." ++ show mx ++ "]") :: acc)
                []
                axes
  in joinWithComma spans

formatNucleateRows : Nat -> Maybe (EvolutionState Configuration) -> List Configuration -> List String
formatNucleateRows _ _ [] = []
formatNucleateRows idx mPrev (rt :: rts) =
  let lbl   = if idx == 0 then "Pre" else "t=" ++ show (minus idx 1)
      st    = rootEvolutionState rt
      dims  = boxNonZeroCount (activeAxisAtomsOf (recBoxBasis 0) (polarityBox st))
      (y, s) = the (Nat, Nat)
                 (case mPrev of
                    Nothing   => (0, 0)
                    Just prev => snd (stepDynamicsWith firstFiveBasisB (canonDynamicsParams (ModeNucleate 1 4)) prev))
      mNextPrev = if idx == 0 then Nothing else Just st
      line = "  " ++ lbl ++
             " | dim=" ++ show dims ++
             " | spans=" ++ formatAxisSpans st ++
             " | Q=" ++ show (stateQuadrance st) ++
             " | pol=" ++ show (nestedNodeCount (polarityBox st)) ++
             " | load=" ++ show (nestedNodeCount (loadBox st)) ++
             " | thr=" ++ show (nestedNodeCount (throttleBox st)) ++
             " | peel=" ++ show (rootActivePeelWork rt) ++
             " | step=(" ++ show y ++ "," ++ show s ++ ")" ++
             " | net=" ++ show (totalMassRecBox rt) ++
             " | bal=" ++ show (verifyRootBalancedDipoles rt)
  in line :: formatNucleateRows (S idx) mNextPrev rts

formatPermille : BoxInt -> BoxInt -> String
formatPermille num den =
  if den <= 0
    then "0.0%"
    else let pm = tdivPosBox (1000 * num) den
         in show (tdivPosBox pm 10) ++ "." ++ show (modBox pm 10) ++ "%"

formatRelicAxes : Box BoxInt Configuration -> String
formatRelicAxes axBox =
  let items = reverse $ foldBox
                (\axKey, w, acc =>
                   let lbl = maybe "?" axisLabel1Based (axisAtomIndex axKey)
                   in (lbl ++ ":" ++ show w) :: acc)
                []
                axBox
  in joinWithComma items

formatRelicRows : BoxInt -> Nat -> List Configuration -> List String
formatRelicRows _ _ [] = []
formatRelicRows amp idx (rt :: rts) =
  let lbl   = if idx == 0 then "Pre" else "t=" ++ show (minus idx 1)
      st    = rootEvolutionState rt
      dims  = boxNonZeroCount (activeAxisAtomsOf (recBoxBasis 0) (polarityBox st))
      q0    = 4 * amp * amp
      qAct  = stateQuadrance st
      qRel  = relicSelfQuadrance rt
      qDef  = if idx == 0 then MkBoxInt 0 else q0 - qAct - qRel
      rBox  = relicL1ByAxis rt
      rL1   = totalMassBox rBox
      line  = "  " ++ lbl ++
              " | dim=" ++ show dims ++
              " | Qact=" ++ show qAct ++ " (" ++ formatPermille qAct q0 ++ ")" ++
              " | Qrel=" ++ show qRel ++ " (" ++ formatPermille qRel q0 ++ ")" ++
              " | Qdef=" ++ formatPermille qDef q0 ++
              " | relL1=" ++ show rL1 ++ " (" ++ formatPermille rL1 (2 * amp) ++ ")" ++
              " | axes=[" ++ formatRelicAxes rBox ++ "]" ++
              " | pol=" ++ show (nestedNodeCount (polarityBox st)) ++
              " | load=" ++ show (nestedNodeCount (loadBox st)) ++
              " | net=" ++ show (totalMassRecBox rt) ++
              " | bal=" ++ show (verifyRootBalancedDipoles rt)
  in line :: formatRelicRows amp (S idx) rts

export
formatFirstFiveTicksReport : App e (List String)
formatFirstFiveTicksReport = do
  statesA <- app1 (runFirstFiveTicksModelA 10 firstFiveParams)
  rootsB  <- app1 (runFirstFiveTicksModelB 10 firstFiveParams)
  let hiParams = canonDynamicsParams (ModeFactor 1 4)
      nucP     = canonDynamicsParams (ModeNucleate 1 4)
      nucP2    = MkDynamicsParams (ModeNucleate 1 4) 7 24000000 16 7 32 1
      nucP4    = MkDynamicsParams (ModeNucleate 1 4) 7 96000000 16 7 32 1
  hiA <- app1 (runFirstFiveTicksModelA 4096 hiParams)
  hiB <- app1 (runFirstFiveTicksModelB 4096 hiParams)
  n4096  <- app1 (runNucleateTraceModelB 4096 5)
  n6600  <- app1 (runNucleateTraceModelB 6600 5)
  n8192  <- app1 (runNucleateTraceModelB 8192 5)
  n11000 <- app1 (runNucleateTraceModelB 11000 5)
  n13500 <- app1 (runNucleateTraceModelB 13500 5)
  r4096  <- app1 (runNucleateRelicTraceModelB 4096  4 nucP 5)
  r6600  <- app1 (runNucleateRelicTraceModelB 6600  4 nucP 5)
  r8192  <- app1 (runNucleateRelicTraceModelB 8192  4 nucP 5)
  r11000 <- app1 (runNucleateRelicTraceModelB 11000 4 nucP 5)
  r13500 <- app1 (runNucleateRelicTraceModelB 13500 4 nucP 5)
  s22000 <- app1 (runNucleateRelicTraceModelB 22000 4 nucP2 5)
  s44000 <- app1 (runNucleateRelicTraceModelB 44000 4 nucP4 5)
  pure $
    [ "================================================================"
    , "  LIVE APP1 FIRST FIVE TICKS TRACE (amp=10, ModeLinear, m0=7)"
    , "================================================================"
    ] ++
    zipTrace 0 Nothing statesA rootsB ++
    [ "================================================================"
    , "  COMPANION HIGH-DENSITY TRACE (amp=4096, ModeFactor 1 4)"
    , "================================================================"
    ] ++
    formatHighDensityRows 0 hiA hiB ++
    [ "================================================================"
    , "  STAGE 1: 2D-NORMALIZED NUCLEATION (amp=4096, ModeNucleate 1 4)"
    , "================================================================"
    ] ++
    formatNucleateRows 0 Nothing n4096 ++
    [ "================================================================"
    , "  STAGE 1: 2D-NORMALIZED NUCLEATION (amp=6600, ModeNucleate 1 4)"
    , "================================================================"
    ] ++
    formatNucleateRows 0 Nothing n6600 ++
    [ "================================================================"
    , "  STAGE 1: 2D-NORMALIZED NUCLEATION (amp=8192, ModeNucleate 1 4)"
    , "================================================================"
    ] ++
    formatNucleateRows 0 Nothing n8192 ++
    [ "================================================================"
    , "  STAGE 1: 2D-NORMALIZED NUCLEATION (amp=11000, ModeNucleate 1 4)"
    , "================================================================"
    ] ++
    formatNucleateRows 0 Nothing n11000 ++
    [ "================================================================"
    , "  STAGE 1: 2D-NORMALIZED NUCLEATION (amp=13500, ModeNucleate 1 4)"
    , "================================================================"
    ] ++
    formatNucleateRows 0 Nothing n13500 ++
    [ "================================================================"
    , "  STAGE 2: SHAPE 5 FLOW RELICING (amp=4096, relicDiv=4)"
    , "================================================================"
    ] ++
    formatRelicRows 4096 0 r4096 ++
    [ "================================================================"
    , "  STAGE 2: SHAPE 5 FLOW RELICING (amp=6600, relicDiv=4)"
    , "================================================================"
    ] ++
    formatRelicRows 6600 0 r6600 ++
    [ "================================================================"
    , "  STAGE 2: SHAPE 5 FLOW RELICING (amp=8192, relicDiv=4)"
    , "================================================================"
    ] ++
    formatRelicRows 8192 0 r8192 ++
    [ "================================================================"
    , "  STAGE 2: SHAPE 5 FLOW RELICING (amp=11000, relicDiv=4)"
    , "================================================================"
    ] ++
    formatRelicRows 11000 0 r11000 ++
    [ "================================================================"
    , "  STAGE 2: SHAPE 5 FLOW RELICING (amp=13500, relicDiv=4)"
    , "================================================================"
    ] ++
    formatRelicRows 13500 0 r13500 ++
    [ "================================================================"
    , "  STAGE 2 SCALE INVARIANCE (lambda=2: amp=22000, lagDiv=24M)"
    , "================================================================"
    ] ++
    formatRelicRows 22000 0 s22000 ++
    [ "================================================================"
    , "  STAGE 2 SCALE INVARIANCE (lambda=4: amp=44000, lagDiv=96M)"
    , "================================================================"
    ] ++
    formatRelicRows 44000 0 s44000
```
