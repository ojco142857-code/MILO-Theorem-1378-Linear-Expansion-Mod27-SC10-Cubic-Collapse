import Teorema1378Expansion

namespace Teorema1378ExpansionVerificado

open MILO.SC10Mod27

/-- Teorema #1378 (`MILO.SC10Mod27.expansion`): para todo `a : ℤ` y `n : ℕ`,
    `∃ t : ℤ, (1 + 9 * a) ^ n = 1 + 9 * (n * a) + 27 * t`. -/
theorem teorema_1378_expansion (a : ℤ) (n : ℕ) :
    ∃ t : ℤ, (1 + 9 * a) ^ n = 1 + 9 * ((n : ℤ) * a) + 27 * t :=
  expansion a n

/-- Motor 1: proyección exacta en `ZMod 27`: `((1 + 9*a)^n : ZMod 27) = 1 + 9 * n * a`. -/
theorem motor1_proyeccion_mod27 (a : ℤ) (n : ℕ) :
    (((1 + 9 * a) ^ n : ℤ) : ZMod 27) = 1 + 9 * ((n : ℤ) : ZMod 27) * (a : ZMod 27) := by
  obtain ⟨t, ht⟩ := teorema_1378_expansion a n
  rw [ht]
  push_cast
  have h27 : (27 : ZMod 27) = 0 := by decide
  rw [h27]
  ring

/-- Motor 2: colapso cúbico exacto mod `27`: `(1 + 9*a)^3 ≡ 1 (mod 27)` para todo `a : ℤ`. -/
theorem motor2_colapso_cubico_mod27 (a : ℤ) :
    (((1 + 9 * a) ^ 3 : ℤ) : ZMod 27) = 1 := by
  rw [motor1_proyeccion_mod27 a 3]
  have h27 : (9 : ZMod 27) * (3 : ZMod 27) = 0 := by decide
  have h3 : ((3 : ℕ) : ZMod 27) = (3 : ZMod 27) := by norm_num
  calc
    1 + 9 * ((3 : ℤ) : ZMod 27) * (a : ZMod 27)
        = 1 + ((9 : ZMod 27) * (3 : ZMod 27)) * (a : ZMod 27) := by push_cast; ring
    _ = 1 := by rw [h27]; ring

/-- Motor 3: testigos explícitos del cociente `t` en `n = 2` y `n = 3` (`a = 1, 2, -1`). -/
theorem motor3_testigos_cociente_t :
    (1 + 9 * (1 : ℤ)) ^ 2 = 1 + 9 * (2 * 1) + 27 * 3 ∧
    (1 + 9 * (1 : ℤ)) ^ 3 = 1 + 9 * (3 * 1) + 27 * 36 ∧
    (1 + 9 * (2 : ℤ)) ^ 2 = 1 + 9 * (2 * 2) + 27 * 12 ∧
    (1 + 9 * (-1 : ℤ)) ^ 3 = 1 + 9 * (3 * (-1)) + 27 * (-18) := by
  decide

/-- Motor 4: fórmula cerrada del coeficiente cuadrático en `n = 2`: `(1 + 9a)^2 = 1 + 18a + 27*(3a^2)`. -/
theorem motor4_formula_cerrada_n2_n3 (a : ℤ) :
    (1 + 9 * a) ^ 2 = 1 + 9 * (2 * a) + 27 * (3 * a ^ 2) ∧
    (1 + 9 * a) ^ 3 = 1 + 9 * (3 * a) + 27 * (9 * a ^ 2 + 27 * a ^ 3) := by
  constructor <;> ring

/-- Teorema Maestro #1378. -/
theorem teorema_maestro_1378 :
    (∀ (a : ℤ) (n : ℕ), ∃ t : ℤ, (1 + 9 * a) ^ n = 1 + 9 * ((n : ℤ) * a) + 27 * t) ∧
    (∀ (a : ℤ) (n : ℕ), (((1 + 9 * a) ^ n : ℤ) : ZMod 27) = 1 + 9 * ((n : ℤ) : ZMod 27) * (a : ZMod 27)) ∧
    (∀ a : ℤ, (((1 + 9 * a) ^ 3 : ℤ) : ZMod 27) = 1) ∧
    ((1 + 9 * (1 : ℤ)) ^ 3 = 1 + 9 * (3 * 1) + 27 * 36) :=
  ⟨teorema_1378_expansion, motor1_proyeccion_mod27, motor2_colapso_cubico_mod27, motor3_testigos_cociente_t.2.1⟩

#print axioms teorema_1378_expansion
#print axioms motor1_proyeccion_mod27
#print axioms motor2_colapso_cubico_mod27
#print axioms motor3_testigos_cociente_t
#print axioms motor4_formula_cerrada_n2_n3
#print axioms teorema_maestro_1378

end Teorema1378ExpansionVerificado
