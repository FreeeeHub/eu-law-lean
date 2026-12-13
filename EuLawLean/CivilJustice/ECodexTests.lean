import EuLawLean.CivilJustice.ECodex

/-!
# Tests: e-CODEX Regulation (EU) 2022/850
-/

namespace EuLaw.CivilJustice.ECodex.Tests

open EuLaw.Time EuLaw.CivilJustice.ECodex

/-! ## Dates and handover (Arts. 6, 10, 12, 13, 21) -/

#guard entryIntoForceDate == ⟨2022, 6, 20⟩
#guard implementingActsDue == ⟨2022, 12, 31⟩ && handoverDocumentDue == ⟨2022, 12, 31⟩
#guard parliamentUpdateDue == ⟨2023, 7, 31⟩
#guard governanceFrom == ⟨2023, 1, 1⟩
-- A document delivered on 31 December 2022: the six months end on 30 June 2023.
#guard handoverProcessEnd ⟨2022, 12, 31⟩ == ⟨2023, 6, 30⟩
#guard handoverProcessEnd ⟨2022, 11, 15⟩ == ⟨2023, 5, 15⟩
#guard takeoverDateOk ⟨2023, 7, 1⟩ && takeoverDateOk ⟨2023, 12, 31⟩
#guard !takeoverDateOk ⟨2023, 6, 30⟩ && !takeoverDateOk ⟨2024, 1, 1⟩

/-- Art. 10(4): an illustrative takeover date within the window. -/
def takeover : Date := ⟨2023, 7, 1⟩

#guard managerOn takeover ⟨2023, 6, 30⟩ == .managingEntity
#guard managerOn takeover ⟨2023, 7, 1⟩ == .euLISA
#guard !changeAllowed takeover ⟨2023, 3, 1⟩ false
#guard changeAllowed takeover ⟨2023, 3, 1⟩ true
#guard changeAllowed takeover ⟨2023, 9, 1⟩ false

/-! ## Territorial scope (recitals 48 and 49) -/

#guard !bound .denmark && !bound .ireland && bound .estonia

/-! ## Components and access points (Arts. 3, 5, 7 to 9, 11, 17) -/

#guard !euLISAResponsible .gateway
#guard euLISAResponsible .connector && euLISAResponsible .proceduralStandards
#guard euLISAResponsible .annexAssets

#guard AccessPoint.authorised ⟨.memberState, true, 1, false⟩
#guard !AccessPoint.authorised ⟨.memberState, false, 1, false⟩
#guard !AccessPoint.authorised ⟨.memberState, true, 0, false⟩
#guard !AccessPoint.authorised ⟨.memberState, true, 3, true⟩
#guard AccessPoint.authorised ⟨.commission, true, 2, false⟩

#guard liableFor ⟨.memberState, true, 1, false⟩ == .operatingEntity
#guard incidentRecipients ⟨.memberState, true, 1, false⟩ == [.euLISA, .listingMemberState]
#guard incidentRecipients ⟨.commission, true, 1, false⟩ == [.euLISA, .commission]
#guard statementCurrent ⟨2026, 3, 1⟩ ⟨2027, 2, 28⟩ false
#guard !statementCurrent ⟨2026, 3, 1⟩ ⟨2027, 3, 1⟩ false
#guard !statementCurrent ⟨2026, 3, 1⟩ ⟨2026, 4, 1⟩ true
#guard ioCorrespondentsOk 1 && !ioCorrespondentsOk 2

/-! ## Costs (Art. 20) -/

#guard payer .euLISATask == .unionBudget
#guard payer .memberStateTask == .memberStatesOrEntities
#guard payer .operatingEntityTask == .memberStatesOrEntities
#guard ioSupportAllowed false && !ioSupportAllowed true

/-! ## Governance (Arts. 12 and 13) -/

#guard advisoryMaxGapMonths false == 2 && advisoryMaxGapMonths true == 6
#guard meetingInTime (advisoryMaxGapMonths false) ⟨2023, 1, 15⟩ ⟨2023, 3, 15⟩
#guard !meetingInTime (advisoryMaxGapMonths false) ⟨2023, 1, 15⟩ ⟨2023, 3, 16⟩
#guard meetingInTime boardMaxGapMonths ⟨2024, 1, 10⟩ ⟨2024, 7, 10⟩
#guard Board.ok ⟨1, 8, 1⟩ && !Board.ok ⟨1, 9, 0⟩ && !Board.ok ⟨0, 8, 2⟩
#guard termEnd ⟨2023, 1, 1⟩ == ⟨2027, 1, 1⟩

/-! ## Statistics, reports and evaluations (Arts. 15 and 16) -/

#guard statisticsDue takeover 2023 == none
#guard statisticsDue takeover 2024 == some ⟨2024, 1, 31⟩
#guard reportDue takeover 1 == ⟨2025, 7, 1⟩ && reportDue takeover 2 == ⟨2027, 7, 1⟩
#guard evaluationDue takeover 0 == ⟨2026, 7, 1⟩ && evaluationDue takeover 1 == ⟨2030, 7, 1⟩
#guard (List.range 10).all fun n => (List.range 10).all fun k =>
  reportDue takeover (n + 1) != evaluationDue takeover k

/-! ## Committee and eu-LISA (Arts. 18 and 19) -/

#guard !committeeContext.noOpinionBars && !committeeContext.allParticipate
#guard site == "Tallinn"

end EuLaw.CivilJustice.ECodex.Tests
