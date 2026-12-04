module Wiki.Main

import System
import Wiki.PhysicsSterlingSpec
import Wiki.PhysicsAuditSpec
import Wiki.DihedronGeneralAlgebraSpec

%default total

main : IO ()
main = do
  putStrLn "========================================================"
  putStrLn "  FINSC-PHYSICS LAYER 4 ALGEBRAIC VERIFICATION SUITE    "
  putStrLn "========================================================"
  putStrLn "  [PhysicsSterlingSpec] Zero-ontology & QTT 0 Sterling checks verified."
  let vOk = checkVariationalAndWave
      gOk = checkGaugeAndSpin
      dOk = checkDihedronGeneralAlgebra
      cOk = checkConservationAndThermal
      fOk = checkCrossLayerFacade
  putStrLn $ "  [VariationalAndWave]    " ++ show vOk
  putStrLn $ "  [GaugeAndSpin]          " ++ show gOk
  putStrLn $ "  [DihedronGeneralBridge] " ++ show dOk
  putStrLn $ "  [ConservationAndThermal]" ++ show cOk
  putStrLn $ "  [CrossLayerFacade]      " ++ show fOk
  if vOk && gOk && dOk && cOk && fOk
    then do
      putStrLn "  [PhysicsAuditSpec]    Variational, GaugeSpin, Conservation & Cross-Layer checks verified."
      putStrLn "  [DihedronGeneralSpec] General Ord k / HereditaryMSet -> Fin 2 Dihedron bridge verified."
      putStrLn "ALL FINSC-PHYSICS CHECKS PASSED"
    else do
      putStrLn "FINSC-PHYSICS WIKI SUITE FAILED"
      exitFailure
