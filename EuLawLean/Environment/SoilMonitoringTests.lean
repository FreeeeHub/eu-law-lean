import EuLawLean.Environment.SoilMonitoring

/-! Tests for Directive (EU) 2025/2360 on soil monitoring and resilience. -/

namespace EuLaw.Environment.SoilMonitoring

open EuLaw.Time

-- Arts. 2 to 5: scope, definitions, districts and authorities.
#guard applesTo "agricultural soil" == true
#guard definitionComplete true true == true
#guard definitionComplete true false == false
#guard districtsCover 100 100 == true
#guard districtsCover 50 100 == false
#guard authorityDesignated true == true

-- Arts. 6 to 10: monitoring and assessment.
#guard monitoringPeriodYears == 6
#guard appliesDescriptor "organic carbon" == true
#guard listEstablished true true == true
#guard listEstablished true false == false
#guard samplingUnderAnnexII 42 == true
#guard assessmentYears == 6
#guard needsSupport true == false
#guard needsSupport false == true

-- Arts. 11 and 12: support and land take.
#guard adviceAccessible "farmer" == adviceAccessible "forest owner"
#guard mayCompensate true false == false
#guard mayCompensate false true == false
#guard mayCompensate false false == true

-- Arts. 13 to 17: contaminated sites.
#guard stage .potentiallyContaminated < stage .contaminated
#guard potentiallyContaminated true == true
#guard investigationDue true == true
#guard assessmentNeeded true == false
#guard registerLimit == ⟨2029, 12, 17⟩
#guard registerGeoreferenced == true

-- Arts. 18 to 20: funding, reporting and information.
#guard unionFunding "LIFE" == true
#guard reportYears == 6
#guard reportsTo true true == true
#guard reportsTo true false == false
#guard aggregatedPublic true == true
#guard portalRun true == true

-- Arts. 21 to 28: delegation, committee and final provisions.
#guard delegationFrom == ⟨2025, 12, 16⟩
#guard objectionMonths false == 2
#guard objectionMonths true == 4
#guard examinationArticle == 5
#guard reviewOpen "resident" == reviewOpen "association"
#guard evaluationLimit == ⟨2033, 6, 17⟩
#guard transpositionLimit == ⟨2028, 12, 17⟩
#guard entryDate ⟨2025, 11, 26⟩ == delegationFrom
#guard addressed "Member States" == true
#guard addressed "Third countries" == false

end EuLaw.Environment.SoilMonitoring
