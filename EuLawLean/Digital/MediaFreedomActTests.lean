import EuLawLean.Digital.MediaFreedomAct

/-!
# Tests for Regulation (EU) 2024/1083 (European Media Freedom Act)

Dates come from Art. 29 (entry into force and staged application) and Art. 27 (evaluation).
Thresholds come from Art. 10(3) (two-thirds majority), Art. 14(6) (14 calendar days),
Art. 18(4)(b) (24 hours) and Art. 25(2) (100 000 inhabitants). Scenarios are illustrative.
-/

namespace EuLaw.Digital.MediaFreedomActTests

open EuLaw.Time EuLaw.Digital.MediaFreedomAct

/-! ## Timeline (Arts. 27 and 29) -/

#guard publication = ⟨2024, 4, 17⟩
-- Art. 29: entry into force on the twentieth day following publication: 7 May 2024.
#guard entryIntoForce = ⟨2024, 5, 7⟩
-- The staged dates of Art. 29.
#guard art3Date = ⟨2024, 11, 8⟩
#guard feb2025Date = ⟨2025, 2, 8⟩
#guard may2025Date = ⟨2025, 5, 8⟩
#guard generalApplicationDate = ⟨2025, 8, 8⟩
#guard art20Date = ⟨2027, 5, 8⟩
-- Art. 27(1): first evaluation by 8 August 2028, then every four years.
#guard firstEvaluationDeadline = ⟨2028, 8, 8⟩
#guard evaluationDeadline 0 = ⟨2028, 8, 8⟩
#guard evaluationDeadline 1 = ⟨2032, 8, 8⟩
#guard evaluationDeadline 2 = ⟨2036, 8, 8⟩

-- Chronological ordering of all the staged dates.
#guard decide (entryIntoForce < art3Date ∧ art3Date < feb2025Date ∧ feb2025Date < may2025Date ∧
  may2025Date < generalApplicationDate ∧ generalApplicationDate < art20Date ∧
  art20Date < firstEvaluationDeadline)

example : entryIntoForce = ⟨2024, 5, 7⟩ := by decide

-- Art. 29(a): Article 3 applies from 8 November 2024, not before.
#guard !applies 3 0 ⟨2024, 11, 7⟩
#guard applies 3 0 ⟨2024, 11, 8⟩
-- Art. 29(b): Art. 4(1) and (2), Art. 6(3), Arts. 7-13 and Art. 28 from 8 February 2025.
#guard applies 4 1 ⟨2025, 2, 8⟩
#guard applies 4 2 ⟨2025, 2, 8⟩
#guard !applies 4 1 ⟨2025, 2, 7⟩
#guard applies 6 3 ⟨2025, 2, 8⟩
#guard applies 7 0 ⟨2025, 2, 8⟩
#guard applies 13 0 ⟨2025, 2, 8⟩
#guard applies 28 0 ⟨2025, 2, 8⟩
-- Art. 4(3), not listed in Art. 29(b), only applies with the general date.
#guard !applies 4 3 ⟨2025, 5, 1⟩
#guard applies 4 3 ⟨2025, 8, 8⟩
#guard !applies 6 1 ⟨2025, 5, 1⟩
-- Art. 29(c): Articles 14 to 17 from 8 May 2025.
#guard applies 14 0 ⟨2025, 5, 8⟩
#guard applies 17 0 ⟨2025, 5, 8⟩
#guard !applies 14 0 ⟨2025, 5, 7⟩
-- Art. 29: general application from 8 August 2025 (e.g. Arts. 18, 21, 24, 25).
#guard applies 18 0 ⟨2025, 8, 8⟩
#guard applies 25 0 ⟨2025, 8, 8⟩
#guard !applies 18 0 ⟨2025, 8, 7⟩
-- Art. 29(d): Article 20 only from 8 May 2027.
#guard applies 20 0 ⟨2027, 5, 8⟩
#guard !applies 20 0 ⟨2027, 5, 7⟩
#guard !applies 20 0 ⟨2025, 8, 8⟩

-- Staged application is monotone (Art. 29).
example (art para : Nat) {d1 d2 : Date} (h1 : applies art para d1 = true) (h : d1 ≤ d2) :
    applies art para d2 = true :=
  applies_mono art para h1 h

-- Art. 3 already applied on 1 January 2025, Article 20 does not.
#guard applies 3 0 ⟨2025, 1, 1⟩
#guard !applies 20 0 ⟨2025, 1, 1⟩

/-! ## Chapter I (Arts. 1-2) -/

-- Art. 1(2): seven unaffected acts.
#guard decide ([UnaffectedAct.directive2000_31, .directive2019_790, .regulation2019_1150,
  .regulation2022_2065, .regulation2022_1925, .regulation2024_900, .regulation2016_679].length = 7)

-- Art. 1(3): stricter rules allowed only in the three fields, with higher protection and
-- compliance with Union law.
#guard stricterRulesAllowed true false false true true
#guard !stricterRulesAllowed false false false true true
#guard !stricterRulesAllowed true false false false true
#guard !stricterRulesAllowed true false false true false

-- Art. 2(1): a media service needs all elements.
#guard MediaService.isMediaService
  { providesProgrammesOrPress := true, toGeneralPublic := true, principalPurpose := true,
    editorialResponsibility := true, professionalProvider := true }
#guard !MediaService.isMediaService
  { providesProgrammesOrPress := true, toGeneralPublic := true, principalPurpose := true,
    editorialResponsibility := true, professionalProvider := false }

-- Art. 2(3), 2(15), 2(17), 2(20): definitional predicates.
#guard isPublicServiceMediaProvider true true
#guard !isPublicServiceMediaProvider true false
#guard isMediaMarketConcentration true true
#guard !isMediaMarketConcentration true false
#guard isProprietaryAudienceMeasurement false
#guard !isProprietaryAudienceMeasurement true
#guard isIntrusiveSurveillanceSoftware true true
#guard !isIntrusiveSurveillanceSoftware true false

/-! ## Chapter II (Arts. 3-6) -/

-- Art. 3.
#guard rightOfRecipientsRespected true true true
#guard !rightOfRecipientsRespected true false true

-- Art. 4(4): all five conditions cumulative.
def fullDerogation : DerogationConditions :=
  { providedByLaw := true, charterCompliant := true, overridingPublicInterest := true,
    proportionate := true, authorised := true }
#guard fullDerogation.satisfied
#guard !({ fullDerogation with authorised := false } : DerogationConditions).satisfied
#guard !({ fullDerogation with overridingPublicInterest := false } : DerogationConditions).satisfied

example : fullDerogation.satisfied = true := by decide
example (c : DerogationConditions) (h : c.satisfied = true) :
    c.providedByLaw = true ∧ c.charterCompliant = true ∧ c.overridingPublicInterest = true ∧
    c.proportionate = true ∧ c.authorised = true :=
  (derogation_satisfied_iff c).mp h

-- Art. 4(4) vs Art. 4(5): public interest justifies a source measure but not surveillance
-- software without the no-lesser-measure condition.
#guard sourceMeasureLawful fullDerogation
#guard !(⟨fullDerogation, .otherSeriousCrime, false⟩ : SurveillanceDeployment).lawful
#guard (⟨fullDerogation, .frameworkDecisionOffence, true⟩ : SurveillanceDeployment).lawful

example : sourceMeasureLawful fullDerogation = true ∧
    (⟨fullDerogation, .otherSeriousCrime, false⟩ : SurveillanceDeployment).lawful = false :=
  sourceMeasureLawful_but_surveillance_not fullDerogation .otherSeriousCrime (by decide)

-- Art. 5: the public service media safeguards.
#guard PublicServiceSafeguards.complete
  { independenceAndPlurality := true, transparentAppointment := true,
    reasonedDismissalWithReview := true, sustainableFunding := true, independentMonitoring := true }
#guard !PublicServiceSafeguards.complete
  { independenceAndPlurality := true, transparentAppointment := true,
    reasonedDismissalWithReview := true, sustainableFunding := false, independentMonitoring := true }

-- Art. 6(1) and 6(3).
#guard OwnershipTransparency.complete
  { legalNameAndContact := true, owners := true, beneficialOwners := true, stateAdvertisingAmounts := true }
#guard !OwnershipTransparency.complete
  { legalNameAndContact := true, owners := true, beneficialOwners := false, stateAdvertisingAmounts := true }
#guard editorialIndependenceMeasures true true
#guard !editorialIndependenceMeasures true false

/-! ## Chapter III, Sections 1-2 (Arts. 7-13) -/

-- Art. 7(3).
#guard nraAdequateResources true true true
#guard !nraAdequateResources true false true

-- Art. 10(3): two-thirds majority of the members with voting rights.
#guard twoThirdsMajority 18 27
#guard !twoThirdsMajority 17 27
#guard twoThirdsMajority 2 3
#guard !twoThirdsMajority 1 3
#guard twoThirdsMajority 0 0
#guard !twoThirdsMajority 0 1

example : twoThirdsMajority 18 27 = true ∧ twoThirdsMajority 17 27 = false := by decide
example {v1 v2 t : Nat} (h : v1 ≤ v2) (h1 : twoThirdsMajority v1 t = true) :
    twoThirdsMajority v2 t = true :=
  twoThirdsMajority_mono_votes h h1
example {v t : Nat} (h : 3 * v < 2 * t) : twoThirdsMajority v t = false := not_twoThirdsMajority h

-- Art. 10(5): Chair term one year, renewable once; Art. 10(6): Commission non-voting.
#guard chairTermYears = 1
#guard commissionNonVoting

-- Arts. 8, 9, 11, 12.
#guard boardEstablished
#guard boardIndependent true
#guard !boardIndependent false
#guard secretariatIndependent true true true
#guard !secretariatIndependent true true false
#guard consultationDone true true true

-- Art. 13(1)(a)-(p): the tasks of the Board ((d) and (i) split into their sub-points).
#guard decide ([BoardTask.technicalExpertise, .promoteCooperation, .opinionAvmsd, .opinionCooperation,
  .opinionEnforcement, .opinionThirdCountryMeasures, .opinionVlopDialogue, .opinionNationalMeasures,
  .opinionDraftAssessment, .opinionConcentration, .guidelines, .mediate, .harmonisedStandards,
  .coordinateThirdCountry, .structuredDialogue, .audienceBestPractices, .mediaLiteracy,
  .annualReport].length = 18)

/-! ## Chapter III, Section 3 (Arts. 14-17) -/

-- Art. 14(6): accelerated cooperation within 14 calendar days.
#guard acceleratedCooperationDays = 14
#guard acceleratedReplyOnTime 100 114
#guard !acceleratedReplyOnTime 100 115
#guard acceleratedReplyOnTime 0 14
#guard !acceleratedReplyOnTime 0 15

example : acceleratedReplyOnTime 100 114 = true ∧ acceleratedReplyOnTime 100 115 = false := by
  decide

-- Art. 14(3): refusal only on the three listed grounds.
#guard refusalJustified true false false
#guard refusalJustified false true false
#guard refusalJustified false false true
#guard !refusalJustified false false false

-- Arts. 15-17.
#guard enforcementRequestDulyJustified true true true
#guard !enforcementRequestDulyJustified true false true
#guard guidanceAssistance true true true
#guard thirdCountryCoordination true true true
#guard !thirdCountryCoordination false true true

/-! ## Chapter III, Section 4 (Arts. 18-20) -/

-- Art. 18(1)(a)-(g): a complete declaration.
def completeDecl : VlopDeclaration :=
  { declaresMediaService := true, declaresArt6Compliance := true, declaresIndependence := true,
    declaresOversight := true, declaresHumanReviewAI := true, providesContact := true,
    providesRegulatorContact := true }
#guard completeDecl.complete
#guard !({ completeDecl with declaresOversight := false } : VlopDeclaration).complete

example (d : VlopDeclaration) (h : d.complete = true) :
    d.declaresMediaService = true ∧ d.declaresArt6Compliance = true ∧ d.declaresIndependence = true ∧
    d.declaresOversight = true ∧ d.declaresHumanReviewAI = true ∧ d.providesContact = true ∧
    d.providesRegulatorContact = true :=
  (vlopDeclaration_complete_iff d).mp h

-- Art. 18(4)(b): the 24-hour window, in minutes on one clock.
#guard replyWindowHours = 24
#guard suspensionLawful 1000 (1000 + 24 * 60) false true
#guard !suspensionLawful 1000 (1000 + 24 * 60 - 1) false true
#guard suspensionLawful 1000 1001 true true
#guard !suspensionLawful 1000 99999 false false

example (s t : Nat) (h : t < s + 24 * 60) : suspensionLawful s t false true = false :=
  suspension_within_24h_unlawful s t h
example (s t : Nat) (h : s + 24 * 60 ≤ t) : suspensionLawful s t false true = true :=
  suspension_after_24h_lawful s t h
example (s t : Nat) (h : t < s + 24 * 60) : suspensionLawful s t true true = true :=
  suspension_crisis_exception s t h
example (s t : Nat) (c : Bool) : suspensionLawful s t c false = false :=
  suspension_without_statement_unlawful s t c

-- Arts. 18(5), 19, 20.
#guard priorityComplaintHandling true true
#guard !priorityComplaintHandling false true
#guard structuredDialogueAnnual true true
#guard !structuredDialogueAnnual true false
#guard customisationRight true true
#guard !customisationRight true false

/-! ## Chapter III, Section 5 (Arts. 21-23) -/

-- Art. 21(1): the six qualities of a lawful national measure.
#guard nationalMeasureLawful true true true true true true
#guard !nationalMeasureLawful true true true true false true
#guard appealRight true true true
#guard !appealRight false true true

-- Art. 22(1)-(2): a complete concentration assessment.
#guard ConcentrationAssessment.complete
  { rulesFair := true, notificationOrPowers := true, nraInvolved := true, criteriaAndTimeframes := true,
    pluralismImpact := true, editorialSafeguards := true, economicSustainability := true,
    findingsAndCommitments := true }
#guard !ConcentrationAssessment.complete
  { rulesFair := true, notificationOrPowers := true, nraInvolved := true, criteriaAndTimeframes := true,
    pluralismImpact := true, editorialSafeguards := true, economicSustainability := false,
    findingsAndCommitments := true }

-- Art. 23.
#guard boardOpinionOnConcentration true true true
#guard !boardOpinionOnConcentration false true true
#guard !boardOpinionOnConcentration true true false

/-! ## Chapter III, Section 6 (Arts. 24-25) -/

-- Art. 24(1)-(2): seven principles plus the proprietary duties.
#guard audienceMeasurementCompliant true true true true true true true
#guard !audienceMeasurementCompliant true true true true true false true
#guard proprietaryMeasurementDuties true true
#guard !proprietaryMeasurementDuties true false

-- Art. 25(1): award criteria.
#guard stateAdvertisingAwardLawful true true true true
#guard !stateAdvertisingAwardLawful true true false true

-- Art. 25(2): the 100 000 inhabitant boundary.
#guard subnationalExempt 99999
#guard !subnationalExempt 100000
#guard subnationalExempt 0
#guard !subnationalExempt 1000000

example : subnationalExempt 99999 = true ∧ subnationalExempt 100000 = false := by decide
example {a b : Nat} (h : a ≤ b) (hb : subnationalExempt b = true) : subnationalExempt a = true :=
  subnationalExempt_mono h hb

-- Art. 25(2)(a)-(c): disclosure completeness, with and without the exemption.
#guard disclosureComplete { legalNames := true, businessGroups := true, amounts := true } false
#guard disclosureComplete { legalNames := true, businessGroups := false, amounts := true } true
#guard !disclosureComplete { legalNames := true, businessGroups := false, amounts := true } false
#guard !disclosureComplete { legalNames := false, businessGroups := true, amounts := true } false

example : disclosureComplete
    { legalNames := true, businessGroups := false, amounts := true } true = true :=
  exempt_entity_compliant_without_businessGroups

/-! ## Chapter IV (Arts. 26-29) -/

-- Art. 26: annual independent monitoring presented to the European Parliament.
#guard monitoringExercise true true true
#guard !monitoringExercise true false true

-- Art. 27: first evaluation examines the secretariat.
#guard firstEvaluationExaminesSecretariat

-- Art. 28: Article 30b deleted; references construed as Art. 13(1)(c).
#guard art30bDeleted
#guard art30bReferencesConstruedAsArt13_1_c

-- Art. 29: binding in its entirety and directly applicable.
#guard bindingDirectlyApplicable

end EuLaw.Digital.MediaFreedomActTests
