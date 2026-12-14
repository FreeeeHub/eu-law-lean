import EuLawLean.Environment.EnvironmentalInformation

namespace EuLaw.Environment.EnvironmentalInformation

open EuLaw.Time

-- Art. 2(1): emission data from an industrial plant; health data without an environmental link.
private def emissionData : Information := { categories := [.b_factors], onEmissions := true }
private def plantPermit : Information := { categories := [.c_measures] }
private def hospitalStats : Information := { categories := [.f_humanHealth] }
private def airHealth : Information :=
  { categories := [.f_humanHealth], healthAffectedByEnvironment := true }
#guard emissionData.isEnvironmental
#guard !hospitalStats.isEnvironmental
#guard airHealth.isEnvironmental
#guard !({ plantPermit with materialForm := false }).isEnvironmental

-- Art. 2(2): a ministry, a privatised water company and a court acting judicially.
private def ministry : Body := { kind := .a_publicAdministration }
private def waterCompany : Body := { kind := .c_underControl }
private def court : Body := { kind := .a_publicAdministration, actingJudicialOrLegislative := true }
private def excluding : Transposition := { excludeJudicialLegislative := true }
#guard isPublicAuthority {} ministry
#guard isPublicAuthority {} waterCompany
#guard isPublicAuthority {} court
#guard !isPublicAuthority excluding court
#guard !isPublicAuthority {} { kind := .other }

-- Arts. 2(3), 2(4) and 3(1): held by, held for, not held; any applicant, no interest needed.
private def citizen : Applicant := { kind := .natural }
#guard accessRight {} ministry emissionData { inPossession := true, producedOrReceived := true } citizen
#guard accessRight {} ministry emissionData { heldOnBehalf := true } { kind := .legal }
#guard !accessRight {} ministry emissionData {} citizen
#guard !accessRight {} ministry hospitalStats { heldOnBehalf := true } citizen

-- Art. 3(2): request received Monday 2 March 2026: one month ends Thursday 2 April,
-- two months end Saturday 2 May, moved to Monday 4 May (Reg 1182/71 Art. 3(4)).
private def march2 : Date := ⟨2026, 3, 2⟩
#guard Date.ofDays (oneMonthEnd [] march2) == ⟨2026, 4, 2⟩
#guard Date.ofDays (twoMonthEnd [] march2) == ⟨2026, 5, 4⟩

-- Easter 2026: Good Friday 3 April and Easter Monday 6 April as holidays.
private def easter2026 : List Date := [⟨2026, 4, 3⟩, ⟨2026, 4, 6⟩]
#guard Date.ofDays (oneMonthEnd easter2026 ⟨2026, 3, 3⟩) == ⟨2026, 4, 7⟩

-- End of month: received 31 January 2026, one month ends 28 February (Saturday) -> 2 March.
#guard Date.ofDays (oneMonthEnd [] ⟨2026, 1, 31⟩) == ⟨2026, 3, 2⟩
#guard Date.ofDays (twoMonthEnd [] ⟨2026, 1, 31⟩) == ⟨2026, 3, 31⟩

-- Art. 3(2)(b): extension notified in time with reasons; too late; without reasons.
private def extOk : Extension := { volumeAndComplexity := true, notifiedOn := some ⟨2026, 3, 20⟩, reasonsGiven := true }
private def extLate : Extension := { extOk with notifiedOn := some ⟨2026, 4, 10⟩ }
private def extNoReasons : Extension := { extOk with reasonsGiven := false }
private def extSimple : Extension := { extOk with volumeAndComplexity := false }
#guard deadline [] march2 (some extOk) == twoMonthEnd [] march2
#guard deadline [] march2 (some extLate) == oneMonthEnd [] march2
#guard deadline [] march2 (some extNoReasons) == oneMonthEnd [] march2
#guard deadline [] march2 (some extSimple) == oneMonthEnd [] march2
#guard deadline [] march2 none == oneMonthEnd [] march2

-- Art. 3(3): clarification asked on 25 March is in time, on 10 April is not.
#guard clarificationTimely [] march2 ⟨2026, 3, 25⟩
#guard !clarificationTimely [] march2 ⟨2026, 4, 10⟩

-- Art. 3(4): copies requested on paper; the data are online (a) with reasons in time.
private def paper : FormatFacts := { specificFormatRequested := true }
private def online : FormatFacts := { paper with publiclyAvailableElsewhere := true, reasonsGivenOn := some ⟨2026, 3, 10⟩ }
#guard paper.mustUseRequested
#guard !paper.decisionLawful [] march2 false
#guard paper.decisionLawful [] march2 true
#guard online.decisionLawful [] march2 false
#guard !({ online with reasonsGivenOn := some ⟨2026, 5, 1⟩ }).decisionLawful [] march2 false

-- Art. 3(5): arrangements.
#guard ({ officialsSupport := true, listsOfAuthorities := true, arrangementsDefined := true, publicInformed := true } : PracticalArrangements).compliant
#guard !({ officialsSupport := true, listsOfAuthorities := false, arrangementsDefined := true, publicInformed := true } : PracticalArrangements).compliant

-- Art. 4(2)(d): commercial confidentiality, refusal interest heavier than disclosure interest.
private def commercial : Claim := { ground := .g2d_commercial, established := true, interestInRefusal := 10, publicInterestInDisclosure := 3 }
private def security : Claim := { ground := .g2b_securityDefence, established := true, interestInRefusal := 10, publicInterestInDisclosure := 3 }
private def tie : Claim := { commercial with publicInterestInDisclosure := 10 }
#guard claimSucceeds {} false commercial
-- Art. 4(2) last subparagraph: emissions override (d) but not (b).
#guard !claimSucceeds {} true commercial
#guard claimSucceeds {} true security
-- Weighing: a tie goes to disclosure.
#guard !claimSucceeds {} false tie
-- A Member State that did not transpose Art. 4(2)(d).
private def noCommercial : Transposition := { grounds := allGrounds.filter (· != .g2d_commercial) }
#guard !claimSucceeds noCommercial false commercial
-- Not established.
#guard !claimSucceeds {} false { commercial with established := false }

-- Art. 4(4): a permit file with a confidential process annex and emission figures.
private def processAnnex : Item := { info := plantPermit, claims := [commercial] }
private def emissionFigures : Item := { info := emissionData, claims := [commercial] }
private def permitBody : Item := { info := plantPermit }
private def permitRequest : Request := { items := [permitBody, processAnnex, emissionFigures] }
#guard processAnnex.withheld {}
#guard !emissionFigures.withheld {}
#guard (disclosed {} permitRequest).length == 2
#guard (disclosed {} { permitRequest with separable := false }).length == 0
#guard (disclosedWith {} permitRequest false).length ≤ (disclosedWith {} permitRequest true).length

-- Art. 4(1)(b): a manifestly unreasonable request is refused as a whole.
private def unreasonable : Claim := { ground := .g1b_manifestlyUnreasonable, established := true, interestInRefusal := 5, publicInterestInDisclosure := 1 }
#guard (disclosed {} { permitRequest with requestClaims := [unreasonable] }).isEmpty
-- Art. 4(1)(a): not held is not weighed.
#guard claimSucceeds {} false { ground := .g1a_notHeld, established := true }
-- A request-level ground invoked against a part does not withhold it.
#guard !({ info := plantPermit, claims := [unreasonable] } : Item).withheld {}
-- No claims: everything disclosed.
#guard (disclosed {} { items := [permitBody, permitBody] }).length == 2

-- Art. 4(1)(a) second sentence.
#guard notHeldDutyMet true false true
#guard !notHeldDutyMet true false false
#guard notHeldDutyMet false false false

-- Art. 4(5): written refusal on 30 March with reasons and review information.
private def notice : RefusalNotice := { requestInWriting := true, writtenOrElectronic := true, notifiedOn := ⟨2026, 3, 30⟩, reasonsStated := true, reviewInfo := true }
#guard notice.compliant [] march2 none [.g2d_commercial]
#guard !({ notice with notifiedOn := ⟨2026, 4, 20⟩ }).compliant [] march2 none [.g2d_commercial]
#guard ({ notice with notifiedOn := ⟨2026, 4, 20⟩ }).compliant [] march2 (some extOk) [.g2d_commercial]
#guard !({ notice with writtenOrElectronic := false }).compliant [] march2 none [.g2d_commercial]
#guard ({ notice with requestInWriting := false, writtenOrElectronic := false }).compliant [] march2 none [.g2d_commercial]
#guard !({ notice with reviewInfo := false }).compliant [] march2 none [.g2d_commercial]
#guard !notice.compliant [] march2 none [.g1d_unfinished]
#guard ({ notice with unfinishedDetails := true }).compliant [] march2 none [.g1d_unfinished]

-- Art. 5: in situ examination free; copies at their 20 EUR cost against a reasonable 50 EUR.
#guard !({ service := .inSituExamination, amountCents := 500, reasonableCapCents := 5000, schedulePublished := true } : Charge).lawful
#guard ({ service := .registerAccess, amountCents := 0, reasonableCapCents := 0, schedulePublished := false } : Charge).lawful
#guard ({ service := .supply, amountCents := 2000, reasonableCapCents := 5000, schedulePublished := true, eligibleSupplyCostsCents := some 2000 } : Charge).lawful
#guard !({ service := .supply, amountCents := 6000, reasonableCapCents := 5000, schedulePublished := true } : Charge).lawful
#guard !({ service := .supply, amountCents := 2000, reasonableCapCents := 5000, schedulePublished := false } : Charge).lawful

-- Art. 5(2), C-71/14: a council supplies a property-search result. Two bills with
-- the same total and ceiling differ only in which work the overhead funded.
private def propertySearchFee : Charge := {
  service := .supply
  amountCents := 2000
  reasonableCapCents := 2000
  eligibleSupplyCostsCents := some 2000
  schedulePublished := true
  costFactors := [.postageOrCopying, .answeringRequest, .overheadForAnsweringRequest]
}
#guard propertySearchFee.lawful
#guard !({ propertySearchFee with
  costFactors := [.postageOrCopying, .answeringRequest, .overheadForMaintainingDatabase] }).lawful
#guard !({ propertySearchFee with costFactors := [.maintainingDatabase], amountCents := 1 }).lawful
#guard !({ propertySearchFee with reasonableCapCents := 1999 }).lawful
-- A council sets a EUR 20 tariff for an ordinary property search. Its substantiated supply
-- costs, including attributable overheads, are EUR 8. The non-deterrent total is still too high.
private def markedUpSearch : Charge := { propertySearchFee with eligibleSupplyCostsCents := some 800 }
#guard markedUpSearch.assessment? == some false
#guard ({ markedUpSearch with amountCents := 800 }).assessment? == some true
#guard ({ markedUpSearch with eligibleSupplyCostsCents := none }).assessment? == none
#guard ({ markedUpSearch with eligibleSupplyCostsCents := none, schedulePublished := false }).assessment? == some false

-- Recital 18: a public weather service relies on commercial supply to continue collecting and
-- publishing its observations. A market-based EUR 20 charge may exceed its EUR 8 supply cost.
private def weatherServiceFee : Charge := { markedUpSearch with
  commercialSupply := some { necessaryForContinuedCollectionAndPublication := true, chargeIsMarketBased := true } }
#guard weatherServiceFee.assessment? == some true
#guard ({ weatherServiceFee with commercialSupply := some ⟨false, true⟩ }).assessment? == some false
#guard ({ weatherServiceFee with commercialSupply := some ⟨true, false⟩ }).assessment? == some false
#guard ({ weatherServiceFee with amountCents := 800, commercialSupply := some ⟨false, true⟩ }).assessment? == some true
#guard ({ weatherServiceFee with service := .inSituExamination }).assessment? == some false
-- Art. 5(3): publication alone does not establish that the schedule and the circumstances
-- of levying or waiving the fee have been made available to applicants.
#guard !({ propertySearchFee with scheduleAvailable := false }).lawful
#guard !({ propertySearchFee with levyAndWaiverConditionsDisclosed := false }).lawful
#guard ({ propertySearchFee with amountCents := 0, schedulePublished := false }).lawful

-- Art. 6(1): no answer, a late answer, an answer in time.
#guard ignored [] march2 none none
#guard ignored [] march2 none (some ⟨2026, 4, 15⟩)
#guard !ignored [] march2 none (some ⟨2026, 4, 1⟩)
#guard !ignored [] march2 (some extOk) (some ⟨2026, 4, 15⟩)
private def review : ReviewSystem := { administrativeReview := true, expeditious := true, freeOrInexpensive := true, courtReview := true, finalDecisionsBinding := true, writtenReasonsOnRefusal := true }
#guard review.compliant
#guard !({ review with courtReview := false }).compliant

-- Art. 7: minimum list, pre-2003 information, four-year reports, imminent threat.
#guard coversMinimum minimumItems
#guard !coversMinimum [.a_texts, .b_policies]
#guard !electronicRequired ⟨2001, 5, 1⟩ false
#guard electronicRequired ⟨2001, 5, 1⟩ true
#guard electronicRequired ⟨2003, 2, 14⟩ false
#guard nextReportDue ⟨2020, 6, 30⟩ == ⟨2024, 6, 30⟩
#guard reportIntervalsOk [⟨2016, 6, 30⟩, ⟨2020, 6, 30⟩, ⟨2024, 6, 30⟩]
#guard !reportIntervalsOk [⟨2016, 6, 30⟩, ⟨2020, 6, 30⟩, ⟨2024, 7, 1⟩]
#guard threatDisseminationOk ⟨2026, 7, 1⟩ ⟨2026, 7, 1⟩
#guard !threatDisseminationOk ⟨2026, 7, 1⟩ ⟨2026, 7, 3⟩
#guard !mustDisseminate {} processAnnex
#guard mustDisseminate {} emissionFigures

-- Art. 8(2).
#guard measurementReplyDue emissionData true
#guard !measurementReplyDue plantPermit true

-- Arts. 9 to 12.
#guard regimeOn ⟨2004, 6, 1⟩ == .dir90_313
#guard regimeOn ⟨2005, 2, 14⟩ == .dir2003_4
#guard commissionGuidanceBy == entryIntoForce.addMonths 12

-- Art. 1.
#guard articleObjective 4 == some .accessRight && articleObjective 7 == some .dissemination
-- Art. 6: reconsideration within weeks, free of charge, then a court whose decision binds.
#guard accessToJusticeCompliant { reconsiderationOrIndependentReview := true, expeditious := true, freeOrInexpensive := true } { courtOrIndependentBody := true, decisionsMayBecomeFinal := true, finalDecisionsBinding := true, writtenReasonsForRefusals := true }
#guard !accessToJusticeCompliant { reconsiderationOrIndependentReview := true, expeditious := true, freeOrInexpensive := false } { courtOrIndependentBody := true, decisionsMayBecomeFinal := true, finalDecisionsBinding := true, writtenReasonsForRefusals := true }
-- Art. 8.
#guard qualityMet false false false false && !qualityMet true false true true
#guard measurementReplyCompliant true false true && !measurementReplyCompliant true false false

end EuLaw.Environment.EnvironmentalInformation
