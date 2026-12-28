import Target
import Greedy

theorem wishpool_solution : wishpool_target_prop := by
  have h : Quet.run [2,1] (quetData.drop 2) = true := by decide +kernel
  refine ⟨rfl,?_⟩
  rintro (_|(_|i)) k hk
  · change some 1 = some k at hk
    exact Option.some.inj hk
  · change some 2 = some k at hk
    exact Option.some.inj hk
  · have e := Quet.correct _ 0 [2,1] rfl h i k
    rw [List.getElem?_drop,show 2+i = i+2 by omega] at e
    simpa [Nat.add_comm 2 i] using e hk
