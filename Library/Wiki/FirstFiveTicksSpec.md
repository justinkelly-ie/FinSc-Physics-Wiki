---
title: First Five Ticks of the Universe (App1 Trace Spec)
---

# First Five Ticks of the Universe (`App1` Trace Specification)

Executable literate Idris 2 specification tracing Layer 2's closed linear `App1` (`FinScSpaceTime.Dynamics.Universe`: `Universe = ClosedBox EvolutionState`, `QTT 1`, `NoThrow`) universe from **Pre-Time (`BoxLeaf` / `[]`)** through **Tick 0 (`t = 0`)** to **Tick 6 (`t = 6`)** under the **One Universal Parameter-Free Dynamics Law**, bridging `0D -> 3+1D` spacetime emergence into `FinSc-Physics` with passive read-only inspection via `observeClosedPure` (`0 same : uOut = uIn`).

```idris
module Wiki.FirstFiveTicksSpec

import Control.App
import Data.List
import FinScPhysics

%default total
```

---

## 1. Vacuum Split Seed & Compile-Time `QTT 0` Proof

```idris
public export
0 prfPreTimeAndTick0 :
  (let rPre = the Configuration emptyRecBox
       s0   = seedBoundDipole [0] [1] 10
   in (renderRecBox rPre == "[]") &&
      (totalMassRecBox rPre == 0) &&
      (stateQuadrance s0 == 400) &&
      (stateNetSum s0 == 0)) = True
prfPreTimeAndTick0 = Refl
```

---

## 2. Linear `App1` `Universe` Driver

The driver enforces strict `QTT 1` consumption of the closed `Universe` handle, passively inspects each tick via `observeClosedPure id`, and consumes the handle once via `closeClosed0D` after `steps`.

```idris
driveUniverse :
  Nat ->
  (1 u : Universe) ->
  List EvolutionState ->
  App1 {u = Any} e (List EvolutionState)
driveUniverse Z u acc = App1.do
  _ <- closeClosed0D u
  App1.pure (reverse acc)
driveUniverse (S rem) u acc = App1.do
  u1 <- stepUniverse0D u
  obs <- observeClosedPure id u1
  let MkPureObs u2 r _ = obs
  driveUniverse rem u2 (r :: acc)

export
runUniverseTrace :
  (amp : BoxInt) ->
  (steps : Nat) ->
  App1 {u = Any} e (List EvolutionState)
runUniverseTrace amp steps = App1.do
  uPre <- bootUniverse
  obsPre <- observeClosedPure id uPre
  let MkPureObs uPre' rPre _ = obsPre
  u0 <- splitVacuum0D amp uPre'
  obs0 <- observeClosedPure id u0
  let MkPureObs u0' r0 _ = obs0
  driveUniverse steps u0' [r0, rPre]
```

---

## 3. Verification & Live Trace Formatting

```idris
lastM : List a -> Maybe a
lastM []        = Nothing
lastM [x]       = Just x
lastM (_ :: xs) = lastM xs

emergentDimOf : EvolutionState -> Nat
emergentDimOf = boxNonZeroCount . stateEmergentAxes

monotoneNonNeg : List BoxInt -> Bool
monotoneNonNeg [] = True
monotoneNonNeg (q :: qs) = q >= 0 && go q qs
  where
    go : BoxInt -> List BoxInt -> Bool
    go _ [] = True
    go prev (x :: xs) = x >= 0 && x <= prev && go x xs

universalTraceOk : BoxInt -> List EvolutionState -> Bool
universalTraceOk amp states =
  let q0 = 4 * amp * amp
  in (length states == the Nat 8) &&
     all (\st =>
            let rt = packStateToRoot st
            in (totalMassRecBox rt == 0) &&
               (stateNetSum st == 0) &&
               isCanonicalEvolutionState st &&
               verifyRootBalancedDipoles rt &&
               (stateTotalQuadrance st <= q0))
         states &&
     (case states of
        (_ :: evol) => monotoneNonNeg (map stateTotalQuadrance evol)
        _ => False)

runSelfBoundedEpoch0D : BoxInt -> App1 {u = Any} e EvolutionState
runSelfBoundedEpoch0D amp = App1.do
  u0 <- bootUniverse
  u1 <- splitVacuum0D amp u0
  u2 <- stepUniverseEpoch0D u1
  closeClosed0D u2

export
runFirstFiveTicksCheck : App e Bool
runFirstFiveTicksCheck = do
  b1 <- app1 (runUniverseTrace 1 6)
  let q1Ok = universalTraceOk 1 b1 &&
             (map emergentDimOf b1 == the (List Nat) [0, 1, 1, 1, 1, 1, 1, 1]) &&
             all (\st => stateMatterQuadrance st == 0) b1
  b10    <- app1 (runUniverseTrace 10    6)
  b100   <- app1 (runUniverseTrace 100   6)
  b1000  <- app1 (runUniverseTrace 1000  6)
  b10000 <- app1 (runUniverseTrace 10000 6)
  let expDims : List Nat
      expDims = [0, 1, 1, 2, 3, 3, 3, 3]
      univOk = all (\(amp, rs) =>
                      universalTraceOk amp rs &&
                      (map emergentDimOf rs == expDims) &&
                      (case rs of
                         (pre :: t0 :: t1 :: t2 :: t3 :: t4 :: rest) =>
                           (stateMatterQuadrance pre == 0) &&
                           (stateMatterQuadrance t0  == 0) &&
                           (stateMatterQuadrance t1  == 0) &&
                           (stateMatterQuadrance t2  == 0) &&
                           (stateMatterQuadrance t3  == 0) &&
                           (stateMatterQuadrance t4  > 0) &&
                           all (\st => stateMatterQuadrance st > 0) rest
                         _ => False))
                   [(10, b10), (100, b100), (1000, b1000), (10000, b10000)]
      axes3Ok = case (lastM b100, lastM b1000, lastM b10000) of
                  (Just r100, Just r1000, Just r10000) =>
                    let q0_3 = 4 * 1000  * 1000
                        q0_4 = 4 * 10000 * 10000
                        pA3  = tdivPosBox (1000 * stateQuadrance r1000)       q0_3
                        pA4  = tdivPosBox (1000 * stateQuadrance r10000)      q0_4
                        pR3  = tdivPosBox (1000 * stateMatterQuadrance r1000)  q0_3
                        pR4  = tdivPosBox (1000 * stateMatterQuadrance r10000) q0_4
                    in (boxNonZeroCount (stateMatterByAxis r100)   == 3) &&
                       (boxNonZeroCount (stateMatterByAxis r1000)  == 3) &&
                       (boxNonZeroCount (stateMatterByAxis r10000) == 3) &&
                       (abs (pA3 - pA4) <= 10) &&
                       (abs (pR3 - pR4) <= 40)
                  _ => False
  ep100 <- app1 (runSelfBoundedEpoch0D 100)
  let epOk = (boxNonZeroCount (stateEmergentAxes ep100) == 3) &&
             (stateMatterQuadrance ep100 > 0) &&
             (boxNonZeroCount (stateMatterByAxis ep100) == 3) &&
             (totalMassRecBox (packStateToRoot ep100) == 0)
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

formatResidueAxes : Box BoxInt Configuration -> String
formatResidueAxes axBox =
  let items = reverse $ foldBox
                (\axKey, w, acc =>
                   let lbl = maybe "?" axisLabel1Based (axisAtomIndex axKey)
                   in (lbl ++ ":" ++ show w) :: acc)
                []
                axBox
  in joinWithComma items

formatAxisSpans : EvolutionState -> String
formatAxisSpans st =
  let pol   = polarityBox st
      axes  = activeAxisAtomsOf 0 pol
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

formatUniversalRows : BoxInt -> Nat -> List EvolutionState -> List String
formatUniversalRows _ _ [] = []
formatUniversalRows amp idx (st :: sts) =
  let lbl   = if idx == 0 then "Pre" else "t=" ++ show (minus idx 1)
      rt    = packStateToRoot st
      dims  = emergentDimOf st
      q0    = 4 * amp * amp
      qAct  = stateQuadrance st
      qRes  = stateMatterQuadrance st
      qDef  = if idx == 0 then MkBoxInt 0 else q0 - qAct - qRes
      rBox  = stateMatterByAxis st
      rL1   = totalMassBox rBox
      line  = "  " ++ lbl ++
              " | dim=" ++ show dims ++ "D" ++
              " | spans=" ++ formatAxisSpans st ++
              " | Qact=" ++ show qAct ++ " (" ++ formatPermille qAct q0 ++ ")" ++
              " | Qres=" ++ show qRes ++ " (" ++ formatPermille qRes q0 ++ ")" ++
              " | Qdef=" ++ formatPermille qDef q0 ++
              " | resL1=" ++ show rL1 ++ " | axes=[" ++ formatResidueAxes rBox ++ "]" ++
              " | pol=" ++ show (nestedNodeCount (polarityBox st)) ++
              " | load=" ++ show (nestedNodeCount (loadBox st)) ++
              " | thr=" ++ show (nestedNodeCount (throttleBox st)) ++
              " | net=" ++ show (totalMassRecBox rt) ++
              " | bal=" ++ show (verifyRootBalancedDipoles rt)
  in line :: formatUniversalRows amp (S idx) sts

formatDetailedRoot : Nat -> EvolutionState -> List String
formatDetailedRoot idx st =
  let lbl   = if idx == 0 then "PRE-TIME (vacuum [])" else "TICK " ++ show (minus idx 1)
      rt    = packStateToRoot st
      pol   = polarityBox st
      sites = reverse $ foldNestedBox
                (\a, b, w, acc => if a == b then ("    Site " ++ renderRecBox a ++ ": " ++ show w) :: acc else acc)
                []
                pol
      edges = reverse $ foldNestedBox
                (\a, b, w, acc => if a < b then ("    Edge " ++ renderRecBox a ++ " -> " ++ renderRecBox b ++ ": " ++ show w) :: acc else acc)
                []
                pol
      rels  = reverse $ foldNestedBox
                (\pos, axK, w, acc => ("    Residue " ++ renderRecBox pos ++ " [axis=" ++ renderRecBox axK ++ "]: " ++ show w) :: acc)
                []
                (matterBox st)
  in [ "----------------------------------------------------------------"
     , lbl ++ " | dim=" ++ show (emergentDimOf st) ++ "D" ++
       " | Qact=" ++ show (stateQuadrance st) ++
       " | Qres=" ++ show (stateMatterQuadrance st) ++
       " | net=" ++ show (totalMassRecBox rt) ++
       " | bal=" ++ show (verifyRootBalancedDipoles rt)
     , "  Sites:"
     ] ++ (if isNil sites then ["    (none)"] else sites) ++
     ["  Edges:"] ++ (if isNil edges then ["    (none)"] else edges) ++
     ["  Bound-Matter Residue:"] ++ (if isNil rels then ["    (none)"] else rels)

export
formatFirstFiveTicksReport : App e (List String)
formatFirstFiveTicksReport = do
  b1     <- app1 (runUniverseTrace 1     6)
  b10    <- app1 (runUniverseTrace 10    6)
  b100   <- app1 (runUniverseTrace 100   6)
  b1000  <- app1 (runUniverseTrace 1000  6)
  b10000 <- app1 (runUniverseTrace 10000 6)
  let detail10 = concat (zipWith formatDetailedRoot [0..7] b10)
  pure $
    [ "================================================================"
    , "  UNIVERSAL LAW: QUANTUM FLOOR (amp=1, 0 skips)"
    , "================================================================"
    ] ++ formatUniversalRows 1 0 b1 ++
    [ "================================================================"
    , "  UNIVERSAL LAW: 0D -> 3+1D & BOUND MATTER (amp=10)"
    , "================================================================"
    ] ++ formatUniversalRows 10 0 b10 ++
    [ "================================================================"
    , "  UNIVERSAL LAW: 0D -> 3+1D & BOUND MATTER (amp=100)"
    , "================================================================"
    ] ++ formatUniversalRows 100 0 b100 ++
    [ "================================================================"
    , "  UNIVERSAL LAW: 0D -> 3+1D & BOUND MATTER (amp=1000)"
    , "================================================================"
    ] ++ formatUniversalRows 1000 0 b1000 ++
    [ "================================================================"
    , "  UNIVERSAL LAW: 0D -> 3+1D & BOUND MATTER (amp=10000)"
    , "================================================================"
    ] ++ formatUniversalRows 10000 0 b10000 ++
    [ "================================================================"
    , "  DETAILED PER-TICK STATE BREAKDOWN (amp=10, Pre..t=6)"
    , "================================================================"
    ] ++ detail10
```
