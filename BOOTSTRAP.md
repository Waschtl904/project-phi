# Lean bootstrap (not yet accepted)

The historical Lean v4.24.0 baseline is intentionally pinned, and Mathlib
is pinned to the exact compatible commit shown in lakefile.toml.
The source toolchain is:
https://github.com/leanprover-community/mathlib4/blob/f897ebcf72cd16f89ab4577d0c826cd14afaafc7/lean-toolchain

All modules remain under Drafts until an executed build and theorem-level
axiom audit have been reviewed.

Commands from a clean checkout with elan:
    lake update
    lake exe cache get
    lake build
    lake env lean -DwarningAsError=true Drafts.lean

The generated lake-manifest.json must be committed after successful
dependency resolution; the exact top-level pin alone is not a fully
locked dependency graph. No build success is asserted by this document.
