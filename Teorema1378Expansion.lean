import Mathlib.Tactic.Ring
import Mathlib.Data.ZMod.Basic
import Lean.Elab.Tactic.Omega


/-!
# Prelogro — Teorema #1378 de MILO (expansion)
Origen: `FORMAL_N3/SC10Mod27_8_105.lean` (L7–L15).
Generado automáticamente sin cuota de IA por `PRUEBAS/preparar_prelogros_milo.py`.
-/

namespace MILO.SC10Mod27

theorem expansion (a : ℤ) (n : ℕ) :
    ∃ t : ℤ, (1+9*a)^n = 1+9*((n:ℤ)*a)+27*t := by
  induction n with
  | zero => exact ⟨0, by simp⟩
  | succ n ih =>
    obtain ⟨t, ht⟩ := ih
    refine ⟨t+3*n*a^2+9*t*a, ?_⟩
    rw [pow_succ, ht, Nat.cast_succ]
    ring

end MILO.SC10Mod27
