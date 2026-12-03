# Lean bootstrap and first check

The historical Lean v4.24.0 baseline is intentionally pinned, and Mathlib
is pinned to the exact compatible commit shown in lakefile.toml.
The source toolchain is:
https://github.com/leanprover-community/mathlib4/blob/f897ebcf72cd16f89ab4577d0c826cd14afaafc7/lean-toolchain

All modules remain under Drafts while the project structure is stabilized.
The first actual CI check succeeded on commit `974b9fa1c207d92c0334c221d91afaf23a499b35`.
See [CI run 1](https://github.com/Waschtl904/project-phi/actions/runs/47084356042).
All six reported declarations had only standard Lean axioms (or none); no
sorryAx or custom axioms were reported. This checks the statements as written,
not unformalized complexity properties.

Commands from a clean checkout with elan:
    lake exe cache get
    lake build
    lake env lean -DwarningAsError=true Drafts.lean

The committed lake-manifest.json was extracted from the successful CI run's
Lake-generated lockfile. Normal checks use it without `lake update`.
A new dependency resolution requires a deliberate lockfile update and rerun.
