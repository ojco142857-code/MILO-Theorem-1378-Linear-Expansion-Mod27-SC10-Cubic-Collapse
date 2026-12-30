import Lake
open Lake DSL

package teorema_1378_expansion where
  leanOptions := #[]

require mathlib from git
  "https://github.com/leanprover-community/mathlib4.git" @ "v4.36.0"

@[default_target]
lean_lib Teorema1378Expansion where
  roots := #[`Teorema1378Expansion]

lean_lib Teorema1378ExpansionVerificado where
  roots := #[`Teorema1378ExpansionVerificado]
