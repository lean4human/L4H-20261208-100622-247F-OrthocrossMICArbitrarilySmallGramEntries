-- trureturing-ref: 319003fd4fb142c40fd66dcc33ac1295944461b1
import Target
import D5.S3.Quantum.Measurement.OrthocrossNonorthogonality

theorem wishpool_solution : wishpool_target_prop := by
  intro ε hε D
  obtain ⟨d₀, hdecay⟩ :=
    D5.S3.Quantum.Measurement.OrthocrossNonorthogonality.result.2 ε hε
  let d := max d₀ (max (D + 1) 2)
  have hthreshold : d₀ ≤ d := le_max_left _ _
  have hD : D < d :=
    (Nat.lt_succ_self D).trans_le ((le_max_left _ _).trans (le_max_right _ _))
  have hd : 2 ≤ d := (le_max_right _ _).trans (le_max_right _ _)
  let U : Matrix.unitaryGroup (Fin d) ℂ := 1
  let α : OrthocrossSmall.Idx d := .inl ⟨0, lt_of_lt_of_le (by decide) hd⟩
  let β : OrthocrossSmall.Idx d := .inl ⟨1, lt_of_lt_of_le (by decide) hd⟩
  refine ⟨d, hD, U, α, β, ?_⟩
  change ‖D5.S3.Quantum.Measurement.OrthocrossGramHalfInteger.gram
    (U : Matrix (Fin d) (Fin d) ℂ) α β‖ < ε
  exact hdecay d hthreshold U α β
