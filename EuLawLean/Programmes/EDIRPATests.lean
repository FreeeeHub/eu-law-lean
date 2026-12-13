import EuLawLean.Programmes.EDIRPA

/-!
# Tests: EDIRPA, Regulation (EU) 2023/2418
-/

namespace EuLaw.Programmes.EDIRPA.Tests

open EuLaw.Time EuLaw.Programmes.EDIRPA

/-! ## Dates (Arts. 1, 6, 14 and 17) -/

#guard entryIntoForce == ⟨2023, 10, 27⟩
#guard inPeriod ⟨2023, 10, 27⟩ && inPeriod ⟨2025, 12, 31⟩
#guard !inPeriod ⟨2023, 10, 26⟩ && !inPeriod ⟨2026, 1, 1⟩
#guard retroactiveOk ⟨2022, 2, 24⟩ ⟨2024, 3, 1⟩ none
#guard !retroactiveOk ⟨2022, 2, 23⟩ ⟨2024, 3, 1⟩ none
#guard retroactiveOk ⟨2023, 1, 1⟩ ⟨2024, 3, 1⟩ (some ⟨2024, 6, 1⟩)
#guard !retroactiveOk ⟨2023, 1, 1⟩ ⟨2024, 3, 1⟩ (some ⟨2024, 2, 29⟩)
#guard evaluationReportDue == ⟨2026, 12, 31⟩

/-! ## Caps (Arts. 4 and 7) -/

#guard capBp {} == 1500
#guard capBp { ukraineOrMoldova := true } == 2000
#guard capBp { smeShareBp := 1500 } == 2000
#guard capBp { smeShareBp := 1499 } == 1500
-- A EUR 100 million contract: 15 % is EUR 15 million, below the EUR 45 million ceiling.
#guard maxContribution {} (100_000_000 * 100) == 15_000_000 * 100
-- A EUR 1 billion contract: the envelope ceiling of EUR 45 million binds.
#guard maxContribution {} (1_000_000_000 * 100) == 45_000_000 * 100
#guard maxContribution { ukraineOrMoldova := true } (1_000_000_000 * 100) == 60_000_000 * 100
#guard contributionOk {} (100_000_000 * 100) (15_000_000 * 100)
#guard !contributionOk {} (100_000_000 * 100) (15_000_000 * 100 + 1)

/-! ## Actions and entities (Arts. 8 and 10) -/

#guard Action.eligible { memberStates := 3 }
#guard !Action.eligible { memberStates := 2, associated := [.norway] }
#guard !Action.eligible { memberStates := 5, newOrExtended := false }
#guard !Action.eligible { memberStates := 5, autonomousWeaponsNoControl := true }
#guard !Action.eligible { memberStates := 5, prohibitedByIntlLaw := true }
#guard Entity.eligible .procurementAgent && !Entity.eligible .other

/-! ## Procurement agent (Art. 9(1) to (3)) -/

#guard agentOk .eda 4 4 && !agentOk .eda 3 4 && !agentOk .other 4 4
#guard additionalQuantitiesAuthorised 3 3 && !additionalQuantitiesAuthorised 2 3

/-! ## Undertakings (Art. 9(5) to (9), (13)) -/

/-- Art. 9(5): an undertaking established and managed in the Union. -/
def inside : Undertaking := { establishedInside := true, managementInside := true }

#guard inside.ok
#guard !Undertaking.ok { inside with managementInside := false }
#guard !Undertaking.ok { inside with foreignControlled := true }
#guard Undertaking.ok { inside with foreignControlled := true, screened := true }
#guard Undertaking.ok { inside with managementInside := false, foreignControlled := true,
                                    verifiedGuarantees := true }
#guard !Undertaking.ok { inside with assetsInside := false }
#guard Undertaking.ok { inside with assetsInside := false, assetsOutsideJustified := true }
#guard subcontractorInvolved true 1500 && !subcontractorInvolved true 1499
#guard !subcontractorInvolved false 4000
#guard subcontractorOk true 1000 { establishedInside := false, managementInside := false }
#guard !subcontractorOk true 2000 { establishedInside := false, managementInside := false }

/-! ## Products (Art. 9(10) to (12)) -/

/-- Art. 9(11): a restricted urgent and critical product with a feasibility commitment, used
    before 24 February 2022 by two of three participating Member States. -/
def derogated : Restriction :=
  { restricted := true, urgentCritical := true, feasibilityCommitment := true,
    statesUsingBefore := 2, participatingStates := 3 }

#guard Restriction.ok { restricted := false }
#guard !Restriction.ok { restricted := true }
#guard derogated.ok
#guard !Restriction.ok { derogated with participatingStates := 4 }
#guard !Restriction.ok { derogated with feasibilityCommitment := false }
#guard componentsOk 100 65 false && !componentsOk 100 64 false && !componentsOk 100 90 true

/-! ## Award and committee (Arts. 11, 12, 16) -/

#guard awardCriteria.length == 10
#guard committeeContext.noOpinionBars

end EuLaw.Programmes.EDIRPA.Tests
