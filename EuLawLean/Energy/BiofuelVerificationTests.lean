import EuLawLean.Energy.BiofuelVerification

/-! Tests for Implementing Regulation (EU) 2022/996 on biofuel verification. -/

namespace EuLaw.Energy.BiofuelVerification

open EuLaw.Time

-- Arts. 3 to 6: governance.
#guard impartial true == true
#guard nonConformityAddressed true == true
#guard complaintsProcedure true == true
#guard publicInfo true == true

-- Arts. 10 and 11: audits and accreditation.
#guard mayParticipate true == true
#guard mayParticipate false == false
#guard accredited "EN ISO/IEC 17065" == true
#guard accredited "ISO 9001" == false
#guard accreditationDate == ⟨2027, 1, 1⟩

-- Arts. 18 and 19: traceability and mass balance.
#guard recordedInDatabase "GHG" == true
#guard massBalanceOk 10 10 == true
#guard massBalanceOk 10 11 == false
#guard massBalanceOk 10 0 == true

-- Arts. 20 to 23: methodology references.
#guard ghgMethodology == "Article 31 of Directive (EU) 2018/2001"
#guard wasteRulesApply true == true
#guard rcfRfnbo "x" == true
#guard coProcessing "x" == true

-- Arts. 26 to 28: low ILUC-risk and entry into force.
#guard unused 5 == true
#guard unused 4 == false
#guard additionalBiomass 100 130 == 30
#guard applicationMonths == 18

end EuLaw.Energy.BiofuelVerification
