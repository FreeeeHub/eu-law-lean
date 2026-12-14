import EuLawLean.Health.SoHO

/-! Tests for Regulation (EU) 2024/1938 on substances of human origin. -/

namespace EuLaw.Health.SoHO

open EuLaw.Time

-- Arts. 2 to 15: scope, kinds, measures and authorities.
#guard inScope "transfusion" == true
#guard isSoHO .blood == true
#guard measureAllowed .introduced == true
#guard authorityDesignated true == true
#guard authorityIndependent true true == true
#guard authorityIndependent true false == false
#guard published true == true
#guard responsibleFor "inspection" == true
#guard mayDelegate "body" == true
#guard informsRegularly true == true
#guard auditsDelegated true == true
#guard coordinated false false == true
#guard coordinated true false == false
#guard cooperatesAcross "health" == true
#guard cooperatesWithCommission true == true
#guard feesTransparent true == true

-- Arts. 16 to 26: registration and authorisation.
#guard registerMaintained true == true
#guard mayRegister true == true
#guard authorisationSystem true == true
#guard preparationAuthorised true == true
#guard assessmentComplete true == true
#guard establishmentSystem true == true
#guard establishmentAuthorised true == true
#guard importingAuthorised true == true

-- Arts. 27 to 34: inspections, data, traceability and vigilance.
#guard inspected true == true
#guard followUpRequired true == true
#guard mayInspectOthers "x" == true
#guard activityDataVerified true == true
#guard traceabilityInPlace true == true
#guard vigilanceSupervised true == true
#guard rapidAlert true == true
#guard rapidAlert false == false

-- Arts. 35 to 51: duties of entities and establishments.
#guard registeredBeforeActivity true == true
#guard responsiblePersonAppointed true == true
#guard qmsMaintained true == true
#guard mayRelease true == true
#guard dataReported true == true
#guard traceabilityLinks true == true
#guard singleEuropeanCode true == true
#guard vigilanceSystem true == true
#guard mayCarryOut true == true
#guard mayImport true == true
#guard releasingOfficerAppointed true == true
#guard physicianAppointed true == true
#guard exportComplies true == true

-- Arts. 52 to 61: donor and recipient protection.
#guard dignityRespected true == true
#guard donorStandardsMet ⟨true, true, true⟩ == true
#guard donorStandardsMet ⟨true, true, false⟩ == false
#guard incentiveAllowed true == false
#guard consentInformed true == true
#guard recipientProtected true == true
#guard releaseProcedure true == true
#guard exceptionalRelease true true == true
#guard exceptionalRelease true false == false

-- Arts. 62 to 76: supply, emergencies and governance.
#guard sufficiencyEnsured "France" == true
#guard emergencyPlanDrawn "France" == true
#guard supplyAlert true true == true
#guard supplyAlert false true == false
#guard emergencyDerogation true true == true
#guard disasterDerogation true == true
#guard entityPlan true == true
#guard boardEstablished == true
#guard boardTasks "coordination" == true
#guard commissionControls "France" == true
#guard platformEstablished == true
#guard platformFunction "exchange" == true
#guard confidential true == true
#guard dataProtected "processing" == true

-- Arts. 77 to 87: delegation, penalties and final provisions.
#guard delegationPeriod == none
#guard urgentEntry true == true
#guard examinationArticle == 5
#guard validPenalty ⟨true, true, true⟩ == true
#guard validPenalty ⟨true, false, true⟩ == false
#guard transitionalEstablishments false == true
#guard transitionalPreparations false == true
#guard outsideOldDirectives true == true
#guard storedMayBeUsed true == true
#guard repealedDirectives.length == 2
#guard repealEffective == ⟨2027, 8, 7⟩
#guard evaluationLimit == ⟨2032, 8, 8⟩
#guard (entryDate ⟨2024, 7, 17⟩).toDays < repealEffective.toDays

end EuLaw.Health.SoHO
