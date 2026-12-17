---
title: First Five Ticks of the Universe (App1 Trace Spec)
---

# First Five Ticks of the Universe (`App1` Trace Specification)

Executable literate Idris 2 specification tracing a closed linear `App1` (`ClosedBox`, `QTT 1`, `NoThrow`) universe from **Pre-Time (`[]`)** through **Tick 0 (`t = 0`)** to **Tick 6 (`t = 6`)** under the **One Universal Parameter-Free Dynamics Law** across both **Model A** (`ClosedBox (AxisBasis (Space 1)) (EvolutionState (Space 1))`) and **Model B** (`ClosedBox () Configuration`), with passive read-only inspection via `observeClosedPure` (`0 same : uOut = uIn`).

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
firstFiveBasisB = emptyAxisBasis

public export
0 prfPreTimeAndTick0 :
  (let rPre = the Configuration emptyRecBox
       s0   = seedBoundDipole (spaceBasis {n = 1}) [0] [1] 10
   in (renderRecBox rPre == "[]") &&
      (totalMassRecBox rPre == 0) &&
      (stateQuadrance s0 == 400) &&
      (stateNetSum s0 == 0)) = True
prfPreTimeAndTick0 = Refl
```

---

## 2. Linear `App1` Drivers (Model A & Model B)

Both drivers enforce strict `QTT 1` consumption of the closed universe handle (`ClosedBox`), passively inspect each tick via `observeClosedPure id`, and consume the handle once via `closeClosed0D` after `steps`.

```idris
driveA :
  Nat ->
  (1 u : ClosedBox (AxisBasis (Space 1)) (EvolutionState (Space 1))) ->
  List (EvolutionState (Space 1)) ->
  App1 {u = Any} e (List (EvolutionState (Space 1)))
driveA Z u acc = App1.do
  _ <- closeClosed0D u
  App1.pure (reverse acc)
driveA (S rem) u acc = App1.do
  u1 <- stepFlatSteps 1 u
  obs <- observeClosedPure id u1
  let MkPureObs u2 st _ = obs
  driveA rem u2 (st :: acc)

export
runUniversalTraceModelA :
  (amp : BoxInt) ->
  (steps : Nat) ->
  App1 {u = Any} e (List (EvolutionState (Space 1)))
runUniversalTraceModelA amp steps = App1.do
  uPre <- bootFlatWith firstFiveBasisA
  obsPre <- observeClosedPure id uPre
  let MkPureObs uPre' sPre _ = obsPre
  u0 <- splitFlatFromVacuum [0] [1] amp uPre'
  obs0 <- observeClosedPure id u0
  let MkPureObs u0' s0 _ = obs0
  driveA steps u0' [s0, sPre]

driveB :
  Nat ->
  (1 u : ClosedBox () Configuration) ->
  List Configuration ->
  App1 {u = Any} e (List Configuration)
driveB Z u acc = App1.do
  _ <- closeClosed0D u
  App1.pure (reverse acc)
driveB (S rem) u acc = App1.do
  u1 <- stepHereditary0D u
  obs <- observeClosedPure id u1
  let MkPureObs u2 r _ = obs
  driveB rem u2 (r :: acc)

export
runUniversalTraceModelB :
  (amp : BoxInt) ->
  (steps : Nat) ->
  App1 {u = Any} e (List Configuration)
runUniversalTraceModelB amp steps = App1.do
  uPre <- bootHereditary0D
  obsPre <- observeClosedPure id uPre
  let MkPureObs uPre' rPre _ = obsPre
  u0 <- splitVacuum0D amp uPre'
  obs0 <- observeClosedPure id u0
  let MkPureObs u0' r0 _ = obs0
  driveB steps u0' [r0, rPre]
```

---

## 3. Verification & Live Trace Formatting

```idris
lastM : List a -> Maybe a
lastM []        = Nothing
lastM [x]       = Just x
lastM (_ :: xs) = lastM xs

emergentDimOf : Configuration -> Nat
emergentDimOf rt = boxNonZeroCount (rootEmergentAxes rt)

monotoneNonNeg : List BoxInt -> Bool
monotoneNonNeg [] = True
monotoneNonNeg (q :: qs) = q >= 0 && go q qs
  where
    go : BoxInt -> List BoxInt -> Bool
    go _ [] = True
    go prev (x :: xs) = x >= 0 && x <= prev && go x xs

universalTraceOk : BoxInt -> List Configuration -> Bool
universalTraceOk amp roots =
  let q0 = 4 * amp * amp
  in (length roots == the Nat 8) &&
     all (\rt =>
            let st = rootEvolutionState rt
            in (totalMassRecBox rt == 0) &&
               (stateNetSum st == 0) &&
               isCanonicalEvolutionState st &&
               verifyRootBalancedDipoles rt &&
               (stateQuadrance st + relicSelfQuadrance rt <= q0))
         roots &&
     (case roots of
        (_ :: evol) =>
          monotoneNonNeg (map (\rt => stateQuadrance (rootEvolutionState rt) + relicSelfQuadrance rt) evol)
        _ => False)

runSelfBoundedEpoch0D : BoxInt -> App1 {u = Any} e Configuration
runSelfBoundedEpoch0D amp = App1.do
  u0 <- bootHereditary0D
  u1 <- splitVacuum0D amp u0
  u2 <- stepHereditaryEpoch0D u1
  closeClosed0D u2

export
runFirstFiveTicksCheck : App e Bool
runFirstFiveTicksCheck = do
  a1 <- app1 (runUniversalTraceModelA 1 6)
  b1 <- app1 (runUniversalTraceModelB 1 6)
  let q1Ok = universalTraceOk 1 b1 &&
             (map emergentDimOf b1 == the (List Nat) [0, 1, 1, 1, 1, 1, 1, 1]) &&
             all (\rt => relicSelfQuadrance rt == 0) b1 &&
             (length a1 == the Nat 8) &&
             all (\st => stateNetSum st == 0) a1
  b10    <- app1 (runUniversalTraceModelB 10    6)
  b100   <- app1 (runUniversalTraceModelB 100   6)
  b1000  <- app1 (runUniversalTraceModelB 1000  6)
  b10000 <- app1 (runUniversalTraceModelB 10000 6)
  let expDims : List Nat
      expDims = [0, 1, 1, 2, 3, 3, 3, 3]
      univOk = all (\(amp, rs) =>
                      universalTraceOk amp rs &&
                      (map emergentDimOf rs == expDims) &&
                      (case rs of
                         (pre :: t0 :: t1 :: t2 :: t3 :: t4 :: rest) =>
                           (relicSelfQuadrance pre == 0) &&
                           (relicSelfQuadrance t0  == 0) &&
                           (relicSelfQuadrance t1  == 0) &&
                           (relicSelfQuadrance t2  == 0) &&
                           (relicSelfQuadrance t3  == 0) &&
                           (relicSelfQuadrance t4  > 0) &&
                           all (\rt => relicSelfQuadrance rt > 0) rest
                         _ => False))
                   [(10, b10), (100, b100), (1000, b1000), (10000, b10000)]
      axes3Ok = case (lastM b100, lastM b1000, lastM b10000) of
                  (Just r100, Just r1000, Just r10000) =>
                    let q0_3 = 4 * 1000  * 1000
                        q0_4 = 4 * 10000 * 10000
                        pA3  = tdivPosBox (1000 * stateQuadrance (rootEvolutionState r1000))  q0_3
                        pA4  = tdivPosBox (1000 * stateQuadrance (rootEvolutionState r10000)) q0_4
                        pR3  = tdivPosBox (1000 * relicSelfQuadrance r1000)  q0_3
                        pR4  = tdivPosBox (1000 * relicSelfQuadrance r10000) q0_4
                    in (boxNonZeroCount (relicL1ByAxis r100)   == 3) &&
                       (boxNonZeroCount (relicL1ByAxis r1000)  == 3) &&
                       (boxNonZeroCount (relicL1ByAxis r10000) == 3) &&
                       (abs (pA3 - pA4) <= 10) &&
                       (abs (pR3 - pR4) <= 40)
                  _ => False
  ep100 <- app1 (runSelfBoundedEpoch0D 100)
  let epOk = (boxNonZeroCount (rootEmergentAxes ep100) == 3) &&
             (relicSelfQuadrance ep100 > 0) &&
             (boxNonZeroCount (relicL1ByAxis ep100) == 3) &&
             (totalMassRecBox ep100 == 0)
  pure (q1Ok && univOk && axes3Ok && epOk)

axisLabel1Based : Nat -> String
axisLabel1Based 1 = "X"
axisLabel1Based 2 = "Y"
axisLabel1Based 3 = "Z"
axisLabel1Based n = "A" ++ show n

joinWithComma : List String -> String
joinWithComma []        = "(none)"
joinWithComma (x :: xs) = foldl (\acc, s => acc ++ "," ++ s) x xs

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

formatUniversalRows : BoxInt -> Nat -> List Configuration -> List String
formatUniversalRows _ _ [] = []
formatUniversalRows amp idx (rt :: rts) =
  let lbl   = if idx == 0 then "Pre" else "t=" ++ show (minus idx 1)
      st    = rootEvolutionState rt
      dims  = emergentDimOf rt
      q0    = 4 * amp * amp
      qAct  = stateQuadrance st
      qRel  = relicSelfQuadrance rt
      qDef  = if idx == 0 then MkBoxInt 0 else q0 - qAct - qRel
      rBox  = relicL1ByAxis rt
      rL1   = totalMassBox rBox
      line  = "  " ++ lbl ++
              " | dim=" ++ show dims ++ "D" ++
              " | spans=" ++ formatAxisSpans st ++
              " | Qact=" ++ show qAct ++ " (" ++ formatPermille qAct q0 ++ ")" ++
              " | Qrel=" ++ show qRel ++ " (" ++ formatPermille qRel q0 ++ ")" ++
              " | Qdef=" ++ formatPermille qDef q0 ++
              " | relL1=" ++ show rL1 ++ " | axes=[" ++ formatRelicAxes rBox ++ "]" ++
              " | pol=" ++ show (nestedNodeCount (polarityBox st)) ++
              " | load=" ++ show (nestedNodeCount (loadBox st)) ++
              " | thr=" ++ show (nestedNodeCount (throttleBox st)) ++
              " | net=" ++ show (totalMassRecBox rt) ++
              " | bal=" ++ show (verifyRootBalancedDipoles rt)
  in line :: formatUniversalRows amp (S idx) rts

formatDetailedRoot : Nat -> Configuration -> List String
formatDetailedRoot idx rt =
  let lbl   = if idx == 0 then "PRE-TIME (vacuum [])" else "TICK " ++ show (minus idx 1)
      st    = rootEvolutionState rt
      pol   = polarityBox st
      sites = reverse $ foldNestedBox
                (\a, b, w, acc => if a == b then ("    Site " ++ renderRecBox a ++ ": " ++ show w) :: acc else acc)
                []
                pol
      edges = reverse $ foldNestedBox
                (\a, b, w, acc => if a < b then ("    Edge " ++ renderRecBox a ++ " -> " ++ renderRecBox b ++ ": " ++ show w) :: acc else acc)
                []
                pol
      rels  = reverse $ foldRecBox
                (\entry, w, acc =>
                   case unpackLocalizedKey entry of
                     Just (pos, axK) => ("    Relic " ++ renderRecBox pos ++ " [axis=" ++ renderRecBox axK ++ "]: " ++ show w) :: acc
                     Nothing         => acc)
                []
                rt
  in [ "----------------------------------------------------------------"
     , lbl ++ " | dim=" ++ show (emergentDimOf rt) ++ "D" ++
       " | Qact=" ++ show (stateQuadrance st) ++
       " | Qrel=" ++ show (relicSelfQuadrance rt) ++
       " | net=" ++ show (totalMassRecBox rt) ++
       " | bal=" ++ show (verifyRootBalancedDipoles rt)
     , "  Sites:"
     ] ++ (if isNil sites then ["    (none)"] else sites) ++
     ["  Edges:"] ++ (if isNil edges then ["    (none)"] else edges) ++
     ["  Shape 5 Relics:"] ++ (if isNil rels then ["    (none)"] else rels)

export
formatFirstFiveTicksReport : App e (List String)
formatFirstFiveTicksReport = do
  b1     <- app1 (runUniversalTraceModelB 1     6)
  b10    <- app1 (runUniversalTraceModelB 10    6)
  b100   <- app1 (runUniversalTraceModelB 100   6)
  b1000  <- app1 (runUniversalTraceModelB 1000  6)
  b10000 <- app1 (runUniversalTraceModelB 10000 6)
  let detail10 = concat (zipWith formatDetailedRoot [0..7] b10)
  pure $
    [ "================================================================"
    , "  UNIVERSAL LAW: QUANTUM FLOOR (amp=1, Model B, 0 skips)"
    , "================================================================"
    ] ++ formatUniversalRows 1 0 b1 ++
    [ "================================================================"
    , "  UNIVERSAL LAW: 0D -> 3+1D & SHAPE 5 (amp=10)"
    , "================================================================"
    ] ++ formatUniversalRows 10 0 b10 ++
    [ "================================================================"
    , "  UNIVERSAL LAW: 0D -> 3+1D & SHAPE 5 (amp=100)"
    , "================================================================"
    ] ++ formatUniversalRows 100 0 b100 ++
    [ "================================================================"
    , "  UNIVERSAL LAW: 0D -> 3+1D & SHAPE 5 (amp=1000)"
    , "================================================================"
    ] ++ formatUniversalRows 1000 0 b1000 ++
    [ "================================================================"
    , "  UNIVERSAL LAW: 0D -> 3+1D & SHAPE 5 (amp=10000)"
    , "================================================================"
    ] ++ formatUniversalRows 10000 0 b10000 ++
    [ "================================================================"
    , "  DETAILED PER-TICK STATE BREAKDOWN (amp=10, Pre..t=6)"
    , "================================================================"
    ] ++ detail10
```
