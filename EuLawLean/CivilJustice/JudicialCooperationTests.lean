import EuLawLean.CivilJustice.JudicialCooperation

/-! Tests for Regulation (EC) No 743/2002 on judicial cooperation in civil matters. -/

namespace EuLaw.CivilJustice.JudicialCooperation

open EuLaw.Time

-- Art. 1: period and Denmark.
#guard programmeStart == (⟨2002, 1, 1⟩ : Date)
#guard programmeEnd == (⟨2006, 12, 31⟩ : Date)
#guard bound true == false
#guard bound false == true

-- Arts. 2 and 3: objectives and eligibility.
#guard objectives.length == 7
#guard activityEligible [] == false
#guard activityEligible [.mutualRecognition] == true

-- Art. 5: project kinds and the three-country minimum.
#guard projectKinds.length == 5
#guard minProjectCountries == 3
#guard projectEligible 2 == false
#guard projectEligible 3 == true
#guard projectEligible 5 == true

-- Art. 6: NGO criteria.
def ngo : NGO := ⟨true, true, true, true, true⟩

#guard ngoEligible ngo == true
#guard ngoEligible { ngo with nonProfit := false } == false
#guard ngoEligible { ngo with constitutedInMemberState := false } == false
#guard ngoEligible { ngo with europeanDimension := false } == false
#guard ngoEligible { ngo with halfMemberStates := false } == false
#guard ngoEligible { ngo with pursuesObjective := false } == false

-- Art. 7: financing.
#guard cofinancingExclusive false == true
#guard cofinancingExclusive true == false
#guard maxSupportPct false == 60
#guard maxSupportPct true == 80
#guard supportWithinLimit 60 false == true
#guard supportWithinLimit 61 false == false
#guard supportWithinLimit 61 true == true
#guard supportWithinLimit 80 true == true

-- Art. 8: work programme and selection.
#guard workProgrammeDeadline 2026 == (⟨2026, 6, 30⟩ : Date)
#guard selectionEligible ⟨true, false, false, false, false, false⟩ == true
#guard selectionEligible ⟨false, true, true, true, true, true⟩ == false

-- Art. 10: report and retention.
#guard reportDeadline [] ⟨2026, 1, 15⟩ == (⟨2026, 4, 15⟩ : Date).toDays
#guard retentionEnd ⟨2026, 1, 15⟩ == (⟨2031, 1, 15⟩ : Date)

-- Arts. 12 to 14: committees and sanctions.
#guard managementPeriodMonths == 3
#guard mayTerminate false false == true
#guard mayTerminate false true == false
#guard mayTerminate true true == true
#guard mayReduce true == true
#guard mayReduce false == false

-- Arts. 15 and 16: report, evaluation, entry into force.
#guard implementationReportDate == (⟨2004, 6, 30⟩ : Date)
#guard evaluationDate == (⟨2005, 12, 31⟩ : Date)
#guard entryIntoForce == (⟨2002, 5, 1⟩ : Date)

end EuLaw.CivilJustice.JudicialCooperation
