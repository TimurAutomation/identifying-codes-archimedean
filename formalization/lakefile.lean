import Lake
open Lake DSL

package rhombFormalization

require mathlib from git
  "https://github.com/leanprover-community/mathlib4.git" @ "fc4f59e577feb1a4956671bc04ac18aaaf8cd842"

@[default_target]
lean_lib RhombFormalization where
  roots := #[`R048Geometry, `R048NamedCertificate, `R049AllFacts,
    `RhombBoxR040, `RhombRectangleR050, `RhombRegionR050, `RhombPathsR051,
    `RhombGrowthR050, `RhombBallRegionR051, `RhombAsymptoticR051]
