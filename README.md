# FinSc-Physics-Wiki

**Layer 4 Sterling definitions, `QTT 0` compile-time checks, and algebraic physics verification suite for [`FinSc-Physics`](../FinSc-Physics).**

## Pages

- [`PhysicsSterlingSpec.md`](Library/Wiki/PhysicsSterlingSpec.md) — Zero-ontology audit and `QTT 0` Sterling/cross-layer composition checks (`FinScBox`, `FinScSpace`, `FinScLens`, `FinScPhysics`).
- [`PhysicsAuditSpec.md`](Library/Wiki/PhysicsAuditSpec.md) — Runtime algebraic verification across `Variational`, `GaugeSpin`, `Conservation`, and cross-layer `Space 2` / `PureMultiset` facade parity.

## Building & Running

```bash
cd FinSc-Physics-Wiki
idris2 --build FinSc-Physics-Wiki.ipkg
./build/exec/finsc-physics-wiki
```

## License

Released under the MIT License.
