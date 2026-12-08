import Mathlib.Analysis.Matrix.Order
import Mathlib.Analysis.Complex.Basic

open Matrix
open scoped MatrixOrder

/-- The pairs of basis indices used for the two kinds of cross projectors. -/
abbrev OrthocrossSmall.Pair (d : ℕ) := {p : Fin d × Fin d // p.1 < p.2}

/-- Basis indices, real cross indices and imaginary cross indices. -/
abbrev OrthocrossSmall.Idx (d : ℕ) := Fin d ⊕ OrthocrossSmall.Pair d ⊕ OrthocrossSmall.Pair d

/-- The unnormalized vectors in equations (31)–(33) of arXiv:1812.08762v5. -/
noncomputable def OrthocrossSmall.vec {d : ℕ} : OrthocrossSmall.Idx d → Fin d → ℂ
  | .inl j => Pi.single j 1
  | .inr (.inl p) => Pi.single p.1.1 1 + Pi.single p.1.2 1
  | .inr (.inr p) => Pi.single p.1.1 1 + Pi.single p.1.2 Complex.I

/-- The reciprocal of the squared norm of the unnormalized vector. -/
noncomputable def OrthocrossSmall.weight {d : ℕ} : OrthocrossSmall.Idx d → ℂ
  | .inl _ => 1
  | .inr _ => 1 / 2

/-- The projector onto the corresponding vector in the basis of columns of `U`. -/
noncomputable def OrthocrossSmall.proj {d : ℕ} (U : Matrix (Fin d) (Fin d) ℂ)
    (α : OrthocrossSmall.Idx d) : Matrix (Fin d) (Fin d) ℂ :=
  OrthocrossSmall.weight α • vecMulVec (U *ᵥ OrthocrossSmall.vec α)
    (star (U *ᵥ OrthocrossSmall.vec α))

/-- The frame operator Ω in equation (34). -/
noncomputable def OrthocrossSmall.frame {d : ℕ} (U : Matrix (Fin d) (Fin d) ℂ) :
    Matrix (Fin d) (Fin d) ℂ :=
  ∑ α, OrthocrossSmall.proj U α

/-- The normalized effect in equation (35). -/
noncomputable def OrthocrossSmall.effect {d : ℕ} (U : Matrix (Fin d) (Fin d) ℂ)
    (α : OrthocrossSmall.Idx d) : Matrix (Fin d) (Fin d) ℂ :=
  let inverseSqrt := CFC.sqrt ((OrthocrossSmall.frame U)⁻¹)
  inverseSqrt * OrthocrossSmall.proj U α * inverseSqrt

/-- The Gram entry in equation (2). -/
noncomputable def OrthocrossSmall.gram {d : ℕ} (U : Matrix (Fin d) (Fin d) ℂ)
    (α β : OrthocrossSmall.Idx d) : ℂ :=
  (OrthocrossSmall.effect U α * OrthocrossSmall.effect U β).trace

/-- Conjecture 2, first clause: there are arbitrarily small entries in arbitrarily large dimensions. -/
def wishpool_target_prop : Prop :=
  ∀ (ε : ℝ), 0 < ε → ∀ D : ℕ, ∃ d : ℕ, D < d ∧
    ∃ (U : Matrix.unitaryGroup (Fin d) ℂ) (α β : OrthocrossSmall.Idx d),
      ‖OrthocrossSmall.gram (U : Matrix (Fin d) (Fin d) ℂ) α β‖ < ε
