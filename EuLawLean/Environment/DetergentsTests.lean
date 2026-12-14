import EuLawLean.Environment.Detergents

/-! Tests for Regulation (EU) 2026/405 on detergents and surfactants. -/

namespace EuLaw.Environment.Detergents

open EuLaw.Time

-- Arts. 1 to 3: market rules.
#guard mayBeMadeAvailable true == true
#guard mayRestrict true == false
#guard mayRestrict false == true
#guard otherActsAffected "REACH" == false

-- Art. 4: biodegradability.
#guard filmsLimit.toDays < organicLimit.toDays
#guard aboveThreshold 1000 == true
#guard aboveThreshold 999 == false
#guard biodegradable true == true

-- Arts. 5 and 6: micro-organisms and phosphorus.
#guard withinLimit 0 0 == true
#guard withinLimit 1 0 == false
#guard microOrganismsOk true == true

-- Art. 7: animal testing.
#guard validatedMethod true true == true
#guard validatedMethod false true == false

-- Arts. 8 to 16: obligations.
#guard manufacturerDiligent true true == true
#guard manufacturerDiligent true false == false
#guard representativeValid true true == true
#guard representativeValid false true == false
#guard importerMayPlace true true == true
#guard importerMayPlace true false == false
#guard distributorDiligent true == true
#guard refillAllowed "detergent" == true
#guard actsAsManufacturer true == true
#guard mustMarkPackager true == true
#guard mustIdentify true == true
#guard dataSheetUse true == true

-- Arts. 17 to 20: labelling.
#guard labelled true == true
#guard physicalDuplicateNeeded true == false
#guard digitalLabelComplete true true == true
#guard distanceSaleValid true true == true

-- Arts. 21 to 25: DPP.
#guard passportNeeded true == true
#guard interoperable true == true
#guard sameIdentifiers true == true
#guard uploadedToRegistry true == true
#guard customsVerifies true == true

-- Arts. 26 to 29: surveillance.
#guard mayEvaluate "x" == true
#guard safeguard true == true
#guard riskRestriction true == true
#guard formalNonCompliance false == true

-- Arts. 30 to 32: delegation and committee.
#guard delegationFrom == ⟨2026, 3, 22⟩
#guard delegationYears == 5
#guard reportMonthsBeforeEnd == 9
#guard objectionMonths false == 2
#guard objectionMonths true == 4
#guard examinationArticle == 5

-- Arts. 33 to 37: penalties, review, repeal and entry into force.
#guard validPenalty ⟨true, true, true⟩ == true
#guard validPenalty ⟨true, true, false⟩ == false
#guard reportLimit == ⟨2033, 3, 23⟩
#guard repealDate == ⟨2029, 9, 23⟩
#guard applicationDate == repealDate
#guard mayContinue true == true
#guard mayContinue false == false
#guard (entryDate ⟨2026, 3, 2⟩).toDays == (⟨2026, 3, 2⟩ : Date).toDays + 20

end EuLaw.Environment.Detergents
