import EuLawLean.Environment.OffshoreSafety

/-! Tests for Directive 2013/30/EU on the safety of offshore oil and gas operations. -/

namespace EuLaw.Environment.OffshoreSafety

open EuLaw.Time

-- Arts. 2 to 6: principles and licensing.
#guard isMajorAccident .explosion == true
#guard suitableMeasuresTaken true == true
#guard licenceGranted true == true
#guard mayDrillExploration true == true
#guard operationsLawful true true == true
#guard operationsLawful true false == false

-- Arts. 7 to 10: liability and authorities.
#guard liabilityExtended false == true
#guard authorityIndependent true == true
#guard emsaAssists "inspection" == true

-- Arts. 11 to 19: documents and powers.
#guard documentsSubmitted 9 9 == true
#guard documentsSubmitted 8 9 == false
#guard reportByOperator true == true
#guard reportByOwner true == false
#guard internalPlanRequired "x" == true
#guard wellNotified true == true
#guard jointNotification true == true
#guard verificationScheme true == true
#guard mayProhibit "risk" == true
#guard policyPrepared true == true

-- Art. 20: operations outside the Union.
#guard outsideApplies true == true
#guard outsideApplies false == false

-- Arts. 21 to 32: compliance, information and emergencies.
#guard measuresComplied true == true
#guard confidentialReporting true == true
#guard infoShared "item" == true
#guard infoPublic true == true
#guard annualReport 2026 == true
#guard investigationStarted true == true
#guard cooperates "authority" == true
#guard internalPlanActivated true == true
#guard externalPlansCover 3 == true
#guard notifiedWithoutDelay true == true
#guard transboundary true == true
#guard assistancePrepared false == true

-- Arts. 33 to 44: delegation and final provisions.
#guard internationalCoordination "IMO" == true
#guard penalty true == true
#guard delegationFrom == ⟨2013, 7, 18⟩
#guard objectionMonths false == 2
#guard objectionMonths true == 4
#guard advisoryArticle == 4
#guard amends2004_35 == true
#guard financialReportLimit == ⟨2014, 12, 31⟩
#guard reviewLimit == ⟨2019, 7, 19⟩
#guard transpositionLimit == ⟨2015, 7, 19⟩
#guard transitionalPlanned == ⟨2016, 7, 19⟩
#guard transitionalExisting == ⟨2018, 7, 19⟩
#guard addressed "Member States" == true
#guard addressed "Third countries" == false

end EuLaw.Environment.OffshoreSafety
