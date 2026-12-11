-- trureturing-ref: 5f1bb01d92f79c036c93b564d2a7931573620ef4
import Target
import D5.S0.Certificates.Games.EllisThanatipanondaCutFamilyA

private theorem cutFamilyA_value_eq (C : Set ℕ) (n : ℕ) :
    cutFamilyATargetG C n =
      D5.S0.Certificates.Games.EllisThanatipanondaCutFamilyA.G C n := by
  induction n using Nat.strong_induction_on with
  | h n ih =>
    rewrite [cutFamilyATargetG,
      D5.S0.Certificates.Games.EllisThanatipanondaCutFamilyA.G]
    have parts (d : ℕ) (o : Fin (d + 1) → ℕ) :
        (fun i => if o i < n then cutFamilyATargetG C (o i) else 0) =
        (fun i => if o i < n then
          D5.S0.Certificates.Games.EllisThanatipanondaCutFamilyA.G C (o i) else 0) := by
      funext i
      by_cases hi : o i < n
      · simp only [if_pos hi, ih (o i) hi]
      · simp only [if_neg hi]
    unfold cutFamilyATargetMex D5.S0.Certificates.Games.AbukuEnforceNimberDomination.mex
    apply congrArg (fun S : Set ℕ => (sInf Sᶜ : ℕ))
    ext g
    constructor
    · rintro ⟨d, hd, o, hp, hs, hg⟩
      rw [parts d o] at hg
      exact ⟨d, hd, o, hp, hs, hg⟩
    · rintro ⟨d, hd, o, hp, hs, hg⟩
      refine ⟨d, hd, o, hp, hs, ?_⟩
      simpa only [parts d o] using hg

theorem wishpool_solution : wishpool_target_prop := by
  intro X Y hX hEven hY c hMin n hn
  rw [cutFamilyA_value_eq]
  exact D5.S0.Certificates.Games.EllisThanatipanondaCutFamilyA.result
    X Y hX hEven hY c hMin n hn
