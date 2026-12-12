-- trureturing-ref: 60e05b8f00446405fcf3d4251896a4c004852ef7
import Target
import D5.S3.FiniteGroups.Quandles.TaFreeQuandleQuotients

theorem wishpool_solution : wishpool_target_prop := by
  intro X instX hX
  obtain ⟨hfree, _, _, ⟨f₁, hf₁⟩, ⟨f₃, hf₃⟩⟩ :=
    D5.S3.FiniteGroups.Quandles.TaFreeQuandleQuotients.result X hX
  refine ⟨D5.S3.FiniteGroups.Quandles.TaFreeQuandleQuotients.Free X, inferInstance,
    D5.S3.FiniteGroups.Quandles.TaFreeQuandleQuotients.generator, hfree, ?_, ?_⟩
  · refine ⟨f₁, hf₁, ?_⟩
    intro x y
    rw [f₁.map_act] <;> rfl
  · refine ⟨f₃, hf₃, ?_⟩
    intro x y
    rw [f₃.map_act] <;> rfl
