import EuLawLean.InternalMarket.GoodsRecognition

/-! # Mutual recognition: a cross-border product assessment and its review -/

namespace EuLaw.InternalMarket.GoodsRecognition.Tests

open EuLaw.Time

private def january (n : Nat) : Date := ⟨2026, 1, n⟩
private def march (n : Nat) : Date := ⟨2026, 3, n⟩

/- A French producer supplies a professional end user with an item of furniture.
   Germany wishes to require an additional test for an unharmonised characteristic. -/
private def furniture : Case :=
  { goodsOrType := "chair type F", marketing := ⟨.france, .germany, true, true, true, .professionalEndUserInUnion⟩
    article34Goods := true, rule := ⟨true, true, .characteristics⟩
    effect := .additionalTesting, maker := .competentAdministrative }

#guard entryIntoForce == ⟨2019, 4, 18⟩ && !appliesOn ⟨2020, 4, 18⟩ && appliesOn application
#guard furniture.inScope (january 2) true
#guard !({ furniture with marketing := { furniture.marketing with destination := .france } } :
  Case).inScope (january 2) true
private def wholesale : Case :=
  { furniture with marketing := { furniture.marketing with recipient := .intermediary } }
#guard wholesale.candidate (january 2) true && !wholesale.inScope (january 2) true
#guard ({ furniture.marketing with relevantOriginRules := false, compliesWithOriginRules := false } :
  Marketing).lawfulElsewhere
#guard !({ furniture with rule := { furniture.rule with unharmonisedAspect := false } } :
  Case).candidate (january 2) true
#guard !(Requirement.authorisationProcedureAlone).qualifies
#guard (Requirement.productionProcess true false).qualifies && !(Requirement.productionProcess false false).qualifies
#guard (Requirement.lifeCycle true true).qualifies && !(Requirement.lifeCycle false true).qualifies
#guard ({ furniture with effect := .substantiallyEquivalent } : Case).candidate (january 2) true
#guard !({ furniture with maker := .lawEnforcementJudicial true } : Case).candidate (january 2) true
#guard !({ furniture with maker := .nationalCourtJudicial } : Case).candidate (january 2) true
#guard independentDutyRemains .draftTechnicalRuleNotification true
#guard independentDutyRemains .officialControlNoncompliance true

private def ownLabel : ActorFacts := ⟨false, false, true, true, false, false, true⟩
#guard ownLabel.hasRole .producer && !ownLabel.hasRole .distributor
#guard !({ ownLabel with writtenProducerMandate := true, euEstablished := false } :
  ActorFacts).hasRole .representative

private def maker : Signer := ⟨"Fabricant F", .producer, false⟩
private def wholesaler : Signer := ⟨"D Distribution", .distributor, false⟩
private def importer : Signer := ⟨"I Imports", .importer, false⟩
private def agent : Signer := ⟨"A Paris", .representative, true⟩
private def declaration : Declaration :=
  { goodsOrType := "chair type F", claimedOrigin := .france
    first := maker, second := wholesaler, canSupplySupportingEvidence := false
    partOne := ⟨true, true, true, true, true, true, false, false, false, true, true, true, true⟩
    partTwo := ⟨true, true, ⟨2025, 12, 1⟩, true, true⟩
    unionOfficialLanguage := true, destinationLanguageOrTranslation := true, updated := true
    medium := .online true true true, suppliedPerDestinationRequirements := true }

#guard declaration.conforms (january 2)
#guard signatoriesAllowed agent importer false
#guard !signatoriesAllowed { agent with mandatedToDeclare := false } importer true
#guard signatoriesAllowed importer importer true && !signatoriesAllowed importer importer false
#guard !signatoriesAllowed importer wholesaler true
#guard responsibleForPart declaration false == maker && responsibleForPart declaration true == wholesaler
#guard ({ declaration with medium := .paper } : Declaration).conforms (january 2)
#guard !({ declaration with medium := .online true true false } : Declaration).conforms (january 2)
#guard !({ declaration with destinationLanguageOrTranslation := false } : Declaration).conforms (january 2)
#guard !({ declaration with partTwo := { declaration.partTwo with firstAvailability := january 3 } } :
  Declaration).conforms (january 2)
#guard !({ declaration with partOne := { declaration.partOne with assessmentOrTestReferencesAndBody := false } } :
  Declaration).conforms (january 2)
#guard attachmentAvailable true
#guard !(OpeningNotice.mk true true true true false).complete

#guard evidencePath furniture (some declaration) (january 2) false false == .sufficientLawfulMarketing
#guard evidencePath furniture (some declaration) (january 2) true false == .verificationOutstanding
#guard evidencePath furniture (some declaration) (january 2) true true == .sufficientLawfulMarketing
#guard evidencePath furniture (some { declaration with goodsOrType := "table T" }) (january 2)
  false false == .generalAssessment
#guard evidencePath furniture (some { declaration with claimedOrigin := .austria }) (january 2)
  false false == .generalAssessment
#guard !mayRequest .verificationOutstanding .otherProofOfLawfulMarketing true
#guard mayRequest .generalAssessment .otherProofOfLawfulMarketing true
#guard mayRequest .sufficientLawfulMarketing .goodsCharacteristicsForPublicInterest true
#guard !mayRequest .sufficientLawfulMarketing .goodsCharacteristicsForPublicInterest false
#guard !reportTreatment true true true true && reportTreatment true true false true

private def reasons : Reasons := ⟨true, true, true, false, false, true, true, true, true, true⟩
private def justified : Justification := ⟨true, false, true, true, false⟩
private def assess (d : Option Declaration) (otherProof : Bool) (j : Justification) (r : Reasons) :=
  assessRestriction furniture (january 2) true d false false otherProof j r
#guard assess (some declaration) false justified reasons == .restrictionSupported
#guard assess none false justified reasons == .establishOriginMarketing
#guard assess none true justified reasons == .restrictionSupported
#guard assess (some declaration) false { justified with alreadyAdequatelyProtected := true } reasons ==
  .restrictionUnjustified
#guard assess (some declaration) false { justified with necessary := false } reasons == .restrictionUnjustified
#guard assess (some declaration) false justified { reasons with argumentsSummarised := false } ==
  .decisionDraftIncomplete
#guard assess (some declaration) false justified { reasons with relevantChangesExist := true } ==
  .decisionDraftIncomplete
#guard assess (some declaration) false justified { reasons with nationalRemediesAndTimeLimits := false } ==
  .decisionDraftIncomplete

private def delayedRisk : Suspension := ⟨true, true, true, true, false, false⟩
private def moralBan : Suspension := ⟨true, false, false, false, true, true⟩
private def decision : DecisionNotice := ⟨january 2, some (january 8)⟩
private def access (d : Date) (prior : Bool) (s : Option Suspension) (n : Option DecisionNotice) :=
  interimAccess furniture d true prior s n
#guard access (january 7) false none (some decision) == .mayMarket
#guard access (january 8) false none (some decision) == .restrictionNotified
#guard access (january 7) true none (some decision) == .underPriorAuthorisation
#guard access (january 7) false (some delayedRisk) none == .temporarilySuspended
#guard access (january 7) false (some { delayedRisk with rapidInterventionNeeded := false }) none == .mayMarket
#guard access (january 7) false (some moralBan) none == .temporarilySuspended
#guard access (january 7) false (some { moralBan with generallyProhibited := false }) none == .mayMarket

private def dual : PeerNotice := ⟨false, true, true, true⟩
private def system : PeerNotice := ⟨true, false, false, false⟩
#guard suspensionNotification moralBan true true false dual
#guard !suspensionNotification delayedRisk true true false dual
#guard !suspensionNotification delayedRisk false true true dual
#guard !({ dual with supportingEvidenceIncluded := false } : PeerNotice).channel
#guard !({ dual with alertExpresslyDualPurpose := false } : PeerNotice).channel

/- Friday 2 January is excluded. Without holidays the 15th working day is Friday 23rd;
   a Monday holiday moves it to the 26th. The 20-day peer deadline runs from adoption. -/
#guard deadline [] (january 2) 15 == january 23
#guard deadline [january 5] (january 2) 15 == january 26
#guard !responseWindow [] (january 2) (january 22) && responseWindow [] (january 2) (january 23)
#guard responseWindow [] (january 2) (january 29)
#guard finalNotification [] decision true (january 30) true system
#guard !finalNotification [] decision true (january 31) true dual
#guard !finalNotification [] { decision with operatorNotified := none } true (january 30) true dual
#guard finalNotification [] decision true (january 30) true dual
#guard !finalNotification [] decision false (january 30) true dual
#guard contactReplyRequired .operator true && contactReplyRequired .authorityOfOtherState true
#guard !contactReplyRequired .other true
#guard contactReplyComplies [] (january 2) (january 23) 0 true
#guard !contactReplyComplies [] (january 2) (january 23) 1 true
#guard !verificationReply [] (january 2) (january 24) true
#guard verificationReply [january 5] (january 2) (january 26) true

/- Realistic SOLVIT timeline. Receipt on 2 January; the initial deadline falls on Friday
   6 March. A three-working-day information wait moves it to Wednesday 11 March. An overlap
   inside that same wait, a weekend, a spurious request or a same-day reply add no days. -/
private def wait : InformationWait := ⟨january 12, some (january 15), true⟩
private def shorter : InformationWait := ⟨january 13, some (january 14), true⟩
private def status (asOf : Date) (waits : List InformationWait) :=
  opinionStatus true [] (january 2) asOf waits false
#guard opinionTriggered true true .homeCentre && opinionTriggered true true .leadCentre
#guard !opinionTriggered true true .operatorDirectly
#guard opinionDeadline [] (january 2) (march 11) [] == march 6
#guard status (march 6) [] == .withinTime && status (march 7) [] == .late
#guard opinionDeadline [] (january 2) (march 11) [wait, shorter] == march 11
#guard status (march 11) [wait] == .withinTime && status (march 12) [wait] == .late
#guard status (march 11) [{ wait with necessaryAndThroughRelevantCentre := false }] == .late
#guard status (march 9) [⟨march 9, none, true⟩] == .late
#guard status (march 9) [⟨march 6, none, true⟩] == .withinTime
#guard opinionDeadline [] (january 2) (march 11) [⟨january 12, some (january 12), true⟩] == march 6
#guard opinionStatus true [] (january 2) (march 11) [] true == .noOpinionRequired
#guard !(OpinionHandling.mk true true true true false false false true true true).compliant

#guard (ContactPoint.mk true true true true true true).compliant
#guard !cooperationDuties true true true true false
#guard !implementingActComplies true true false
#guard financingAvailable .cooperationAndSupport true true true
#guard !financingAvailable .other true true true
#guard !financialProtection true true true false false false
#guard auditPower .subcontractor true && !auditPower .other true
#guard olafMayInvestigate true true true true && !olafMayInvestigate true true true false
#guard !auditClause true true true false
#guard evaluationDate 0 == ⟨2025, 4, 20⟩ && evaluationDate 1 == ⟨2029, 4, 20⟩
#guard !evaluationComplies 0 ⟨2025, 4, 21⟩ true true true true true
#guard !evaluationComplies 1 ⟨2029, 4, 18⟩ true true true true false

end EuLaw.InternalMarket.GoodsRecognition.Tests
