module Wiki.Main

import Control.App
import Data.List
import System
import Wiki.PhysicsSterlingSpec
import Wiki.PhysicsAuditSpec
import Wiki.PlanarAndSpinAlgebraSpec
import Wiki.FirstFiveTicksSpec

%default total

covering
main : IO ()
main = do
  args <- getArgs
  when (elem "--trace-ticks" args) $ do
    traceLines <- run formatFirstFiveTicksReport
    traverse_ putStrLn traceLines
  putStrLn "========================================================"
  putStrLn "  FINSC-PHYSICS ALGEBRAIC KERNEL VERIFICATION SUITE     "
  putStrLn "========================================================"
  putStrLn "  [PhysicsSterlingSpec] Zero-ontology & QTT 0 Sterling checks verified."
  ticksOk <- run runFirstFiveTicksCheck
  let vOk = checkVariationalAndWave
      gOk = checkGaugeAndSpin
      dOk = checkPlanarAndSpinAlgebra
      cOk = checkConservationAndThermal
      fOk = checkCrossLayerFacade
  putStrLn $ "  [VariationalAndWave]    " ++ show vOk
  putStrLn $ "  [GaugeAndSpin]          " ++ show gOk
  putStrLn $ "  [PlanarAndSpinBridge]   " ++ show dOk
  putStrLn $ "  [ConservationAndThermal]" ++ show cOk
  putStrLn $ "  [CrossLayerFacade]      " ++ show fOk
  putStrLn $ "  [FirstFiveTicksApp1]    " ++ show ticksOk
  if vOk && gOk && dOk && cOk && fOk && ticksOk
    then do
      putStrLn "  [PhysicsAuditSpec]      Variational, GaugeSpin, Conservation & Cross-Layer checks verified."
      putStrLn "  [PlanarAndSpinSpec]     General Ord k / RecBox -> Fin 2 planar & spinor bridge verified."
      putStrLn "  [FirstFiveTicksSpec]    Live App1 Pre-Time -> t=5 trace & parity verified."
      putStrLn "ALL FINSC-PHYSICS CHECKS PASSED"
    else do
      putStrLn "FINSC-PHYSICS WIKI SUITE FAILED"
      exitFailure
