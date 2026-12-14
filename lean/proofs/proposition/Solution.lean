import Target

private theorem period_two : benfieldLippardLeastPeriod 4 2 2 := by
  refine ⟨by decide, ?_, ?_⟩
  · change (4 : ZMod 2) = 0 ∧ (15 : ZMod 2) = 1
    decide
  intro other hpos hret
  by_contra h
  have hsmall : other < 2 := by omega
  interval_cases other
  all_goals norm_num [benfieldLippardReturns, benfieldLippardMinusOneFib] at *

private theorem period_six_mod_three : benfieldLippardLeastPeriod 4 3 6 := by
  refine ⟨by decide, ?_, ?_⟩
  · change (780 : ZMod 3) = 0 ∧ (2911 : ZMod 3) = 1
    decide
  intro other hpos hret
  by_contra h
  have hsmall : other < 6 := by omega
  interval_cases other
  all_goals norm_num [benfieldLippardReturns, benfieldLippardMinusOneFib] at *
  all_goals exact (show ¬ _ from by decide) hret

private theorem period_six_mod_six : benfieldLippardLeastPeriod 4 6 6 := by
  refine ⟨by decide, ?_, ?_⟩
  · change (780 : ZMod 6) = 0 ∧ (2911 : ZMod 6) = 1
    decide
  intro other hpos hret
  by_contra h
  have hsmall : other < 6 := by omega
  interval_cases other
  all_goals norm_num [benfieldLippardReturns, benfieldLippardMinusOneFib] at *
  all_goals exact (show ¬ _ from by decide) hret

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  intro h
  have hlcm : Nat.lcm 2 3 = 6 := by decide
  have hcell := (h 4 2 3 2 6 6 (by decide) (by decide)
    period_two period_six_mod_three (by rw [hlcm]; exact period_six_mod_six)).2.1
  have hcountM : benfieldLippardZeroCount 4 2 2 = 1 := by
    simp [benfieldLippardZeroCount, Finset.range_add_one, Finset.filter_insert,
      Finset.filter_singleton, benfieldLippardMinusOneFib]
  have hcountN : benfieldLippardZeroCount 4 3 6 = 2 := by
    simp [benfieldLippardZeroCount, Finset.range_add_one, Finset.filter_insert,
      Finset.filter_singleton, benfieldLippardMinusOneFib]
    decide
  have hcountL : benfieldLippardZeroCount 4 6 6 = 1 := by
    simp [benfieldLippardZeroCount, Finset.range_add_one, Finset.filter_insert,
      Finset.filter_singleton, benfieldLippardMinusOneFib]
    decide
  have hwrong : benfieldLippardZeroCount 4 (Nat.lcm 2 3) 6 = 2 := by
    exact hcell ⟨hcountM, hcountN⟩
  rw [hlcm] at hwrong
  omega
