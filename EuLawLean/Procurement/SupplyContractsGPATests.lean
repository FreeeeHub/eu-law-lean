import EuLawLean.Procurement.SupplyContractsGPA

/-! Tests for Directive 80/767/EEC on public supply contracts and the Government Procurement
    Agreement. -/

namespace EuLaw.Procurement.SupplyContractsGPA

open EuLaw.Time

-- Art. 1: contracting authorities and the Annex update.
#guard isContractingAuthority ⟨true⟩ == true
#guard isContractingAuthority ⟨false⟩ == false
#guard updateAnnex true == true
#guard updateAnnex false == false

-- Art. 2: the band and its confined scope.
#guard inBand 139999 == false
#guard inBand 140000 == true
#guard inBand 200000 == true
#guard inBand 200001 == false
#guard bandScope .purchasing == true
#guard bandScope .annexIIDefence == true
#guard bandScope .other == false
#guard publicationRulesApply true == true
#guard publicationRulesApply false == false

-- Art. 3: the threshold and the adjustment.
#guard applicableThreshold true == 140000
#guard applicableThreshold false == 200000
#guard adjustmentDecided true == true
#guard adjustmentDecided false == false

-- Art. 4: disapplication of Art. 6(1)(f) of Directive 77/62/EEC.
#guard art6_1_fApplies == false

-- Art. 5: the award report.
#guard reportComplete ⟨true, true, true, true⟩ == true
#guard reportComplete ⟨true, true, false, true⟩ == false
#guard reportComplete ⟨true, false, true, true⟩ == false
#guard reportStays true == true
#guard reportSupplied true == true
#guard reportSupplied false == false

-- Art. 6: the time limits.
#guard openTenderDays == 42
#guard restrictedApplicationDays == 42
#guard publicationDays == 12
#guard restrictedTenderDays == 30
#guard openTenderDeadline [] ⟨2026, 1, 5⟩ == (⟨2026, 2, 16⟩ : Date).toDays

-- Art. 7: third-country treatment.
#guard atLeastAsFavourable true true == true
#guard atLeastAsFavourable true false == false
#guard atLeastAsFavourable false false == true

-- Art. 8: the two-year proposal period.
#guard proposalYears == 2
#guard proposalDeadline [] ⟨2026, 1, 5⟩ == (⟨2028, 1, 5⟩ : Date).toDays

-- Arts. 9 to 11: compliance date, communication and addressees.
#guard complianceLimit.toDays == (⟨1981, 1, 1⟩ : Date).toDays
#guard communicateTexts true == true
#guard addressed "Member States" == true
#guard addressed "Third countries" == false

end EuLaw.Procurement.SupplyContractsGPA
