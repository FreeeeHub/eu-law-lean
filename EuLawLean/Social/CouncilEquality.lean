import EuLawLean.Social.EqualityBodies
import EuLawLean.Social.RaceEquality
import EuLawLean.Social.GenderGoodsServices

/-!
# Council Directive (EU) 2024/1499 on standards for equality bodies

Source <https://eur-lex.europa.eu/eli/dir/2024/1499/oj/eng>, OJ L, 29 May 2024.
English text 32024L1499 checked in CELLAR on 13 December 2026. Neither corrigendum
32024L1499R(01) nor 32024L1499R(02) has an English expression. No amending act found.
Companion text <https://eur-lex.europa.eu/eli/dir/2024/1500/oj/eng>.

The two instruments share operational standards. Reuse the tests in EqualityBodies for
each mandate, including the distribution of competences between bodies. Do not reuse
the companion's definition of intersectionality, its victim test or its deletions.
The four underlying Directives supply the rights in issue. An allegation is an input,
not a finding that discrimination has occurred. The model checks national implementation
and example cases. It does not determine direct effect or national remedies.

Assume valid dates and complete reporting histories. The caller assesses the adequacy of
resources, accessibility, cooperation and communication, which measures are appropriate
and the reasonable response period. The reporting window starts at a supplied reference
date because Art. 17(c) does not give a single EU date for the first report.
-/

namespace EuLaw.Social.CouncilEquality

open EuLaw.Time EqualityBodies
open EqualTreatment (Ground)

/-! ## Art. 1, Art. 5 and Art. 6. Scope and individual assistance -/

/-- Art. 1(1)-(2). The four mandates, excluding the two of Directive 2024/1500. -/
def mandates : List UnderlyingDirective :=
  allUnderlying.filter fun d => standardsAct d == .dir2024_1499

/-- Art. 1(2). The enumeration is exhaustive and does not duplicate a mandate. -/
theorem mandates_eq :
    mandates = [.dir79_7, .dir2000_43, .dir2000_78, .dir2004_113] := by decide

/-- Art. 5(2). The protected grounds across the four mandates. Sex comes from 79/7
    and 2004/113, racial or ethnic origin from 2000/43, the others from 2000/78.
    The combination is relevant to prevention, not a new material cause of action. -/
def protectedGround : Ground → Bool
  | .sex | .racialOrEthnicOrigin => true
  | g => g.covered

/-- Art. 5(2). Two distinct protected grounds suffice. Repetition and an unprotected
    ground cannot manufacture a combination. Taking it into consideration is optional. -/
def combinedGrounds (gs : List Ground) : Bool :=
  gs.any fun a => protectedGround a && gs.any fun b => protectedGround b && a != b

/-- Art. 5(2). The same ground twice cannot by itself establish intersectionality. -/
theorem repeated_ground (g : Ground) : combinedGrounds [g, g] = false := by
  cases g <;> decide

/-- Art. 5(2). Age and disability illustrate the difference from the companion act. -/
theorem combination_without_sex :
    combinedGrounds [.age, .disability] = true ∧
    EqualityBodies.intersectional [.age, .disability] = false := by decide

/-- Art. 6(1). Article alleged to have been infringed in an underlying directive. -/
structure AllegedBreach where
  directive : UnderlyingDirective
  article : Nat
  deriving Repr

/-- Art. 6(1). Only the four express cross-references qualify under this Directive. -/
def AllegedBreach.covered (b : AllegedBreach) : Bool :=
  match b.directive with
  | .dir79_7 | .dir2004_113 => b.article == 4
  | .dir2000_43 | .dir2000_78 => b.article == 2
  | _ => false

/-- Arts. 1(2), 6(1). A qualifying allegation belongs to the Council instrument. -/
theorem covered_mandate (b : AllegedBreach) (h : b.covered = true) :
    standardsAct b.directive = .dir2024_1499 := by
  cases b with
  | mk d n => cases d <;> simp_all [AllegedBreach.covered, standardsAct]

/-- Art. 6(1). A person considers they experienced discrimination under at least one
    listed provision. The merits, residence status and nationality are not conditions. -/
def victim (considersDiscriminated : Bool) (claims : List AllegedBreach) : Bool :=
  considersDiscriminated && claims.any AllegedBreach.covered

/-- Art. 6(1). Additional allegations cannot remove an existing entitlement to assistance. -/
theorem victim_append (c : Bool) (xs ys : List AllegedBreach) (h : victim c xs = true) :
    victim c (xs ++ ys) = true := by
  simp only [victim, Bool.and_eq_true] at h
  simp [victim, h.1, List.any_append, h.2]

/-- Art. 6(2)-(4). The shared five initial information items, receipt and notice of closure
    or pursuit within a reasonable time, here measured in calendar days. A purported answer
    predating the complaint cannot fulfil the duty. -/
def assisted (c : ComplaintHandling) (reasonableDays : Nat) : Bool :=
  c.compliant reasonableDays && c.outcomeNotified.any (fun d => decide (c.complaintDate ≤ d))

/-- Art. 6(4). The notification lies inside the supplied inclusive response interval. -/
theorem response_interval (c : ComplaintHandling) (n : Nat) (d : Date)
    (hd : c.outcomeNotified = some d) (h : assisted c n = true) :
    c.complaintDate ≤ d ∧ d.toDays ≤ c.complaintDate.toDays + n := by
  simp [assisted, ComplaintHandling.compliant, informedInTime, hd] at h
  exact ⟨h.2, h.1.2⟩

/-! ## Arts. 2 to 15 and Art. 20. National arrangements and proceedings -/

/-- Art. 1, Art. 2(1), Art. 3, Art. 4, Art. 8(2)-(3), Art. 9(1), Art. 10(2)-(4),
    Art. 12 and Art. 13. Evaluate the shared organisational standards in each mandate.
    A single body may serve several mandates. The same standards apply to every one. -/
def allMandatesMet (arrangement : UnderlyingDirective → Framework) : Bool :=
  mandates.all fun d => (arrangement d).compliant

/-- Art. 2(1), Art. 3 and Art. 4. No gap in designation can be offset by other mandates. -/
theorem each_designated (f : UnderlyingDirective → Framework) (h : allMandatesMet f = true)
    (d : UnderlyingDirective) (hd : d ∈ mandates) : (f d).system.designated = true := by
  have hc := List.all_eq_true.mp h d hd
  simp only [Framework.compliant, Bool.and_eq_true] at hc
  exact structureCompliant_designated _ hc.1.1.1.1

/-- Art. 2(2), Art. 5(1)-(3), Art. 7, Art. 11, Art. 14, Art. 15 and Art. 20.
    The consultation procedure covers legislation, policies, procedures and programmes.
    Cooperation includes bodies at home, other Member States, the Union and international
    level, including the social partners and civil society. -/
structure NationalMeasures where
  otherEnforcementAndSocialPartnersPreserved : Bool
  awarenessAcrossTerritoryAndAtRiskGroups : Bool
  adaptedCommunicationConsidered : Bool
  sufficientLimitationForCourt : Bool
  defenceRightsProtected : Bool
  cooperationMechanisms : Bool
  consultationProcedure : Bool
  canRecommend : Bool
  canPublish : Bool
  canRequestFollowUp : Bool
  protection : NationalLevel
  deriving Repr

/-- Art. 15. The right to request follow-up is distinct from a guaranteed response. -/
def NationalMeasures.consultation (m : NationalMeasures) : Bool :=
  m.consultationProcedure && m.canRecommend && m.canPublish && m.canRequestFollowUp

/-- Art. 2(2), Art. 5, Art. 7, Art. 11, Art. 14, Art. 15 and Art. 20. Suspension
    during alternative dispute resolution is one possible method. It is not mandatory. -/
def NationalMeasures.met (m : NationalMeasures) : Bool :=
  m.otherEnforcementAndSocialPartnersPreserved && m.awarenessAcrossTerritoryAndAtRiskGroups &&
    m.adaptedCommunicationConsidered && m.sufficientLimitationForCourt &&
    m.defenceRightsProtected && m.cooperationMechanisms && m.consultation && m.protection.permitted

/-- Art. 7. After unsuccessful ADR the parties retain court access. This evaluates
    the shared illustrative national suspension rule on or after the starting date. -/
def courtAfterFailedADR (start filed : Date) (periodDays adrDays : Nat) (suspended : Bool) : Bool :=
  decide (start ≤ filed) && courtAccessGuaranteed .noResolution
    (decide (filed ≤ limitationEnd start periodDays adrDays suspended))

/-- Art. 7. Suspending the limitation period during ADR can only preserve or extend access. -/
theorem suspension_preserves (start filed : Date) (p a : Nat)
    (h : courtAfterFailedADR start filed p a false = true) :
    courtAfterFailedADR start filed p a true = true := by
  simp [courtAfterFailedADR, courtAccessGuaranteed] at h ⊢
  exact ⟨h.1, Nat.le_trans h.2 (suspension_never_shortens start p a)⟩

/-- Art. 8(4), Art. 9 and Art. 11. A proposed assessment must be allowed to proceed,
    be of an authorised form, meet the content and publication conditions and be backed
    by the appropriate mechanism. Binding decisions additionally need judicial review. -/
def assessmentAllowed (forms : List Form) (assessment : Assessment) (courtPending stayOption
    followUp enforcement judicialReview : Bool) : Bool :=
  mayProceed courtPending stayOption && forms.contains assessment.form && assessment.compliant &&
    match assessment.form with
    | .opinion => followUp
    | .decision => enforcement && judicialReview

/-- Art. 9(2), Art. 11. A follow-up mechanism cannot replace review of a binding decision. -/
theorem binding_requires_review (fs : List Form) (a : Assessment) (p s f e : Bool)
    (ha : a.form = .decision) : assessmentAllowed fs a p s f e false = false := by
  simp [assessmentAllowed, ha]

/-! ## Art. 16, Art. 17 and Art. 21. Data and reports -/

/-- Art. 16(1) and Art. 21. For one processing operation on personal data collected
    for activity reporting. The two sets of requirements are cumulative. -/
def activityDataAllowed (form : DataForm) (anonymisationPossible necessary special safeguards : Bool) :
    Bool :=
  dataFormPermitted form anonymisationPossible && processingPermitted necessary special safeguards

/-- Art. 21(2). Special-category data need safeguards even when the reporting format passes. -/
theorem special_needs_safeguards (f : DataForm) (a n : Bool) :
    activityDataAllowed f a n true false = false := by
  simp [activityDataAllowed, processingPermitted]

/-- Art. 16(1)-(4). The ability to recommend collection is required even if no coordination
    role is assigned. Statistics are those deemed necessary under paragraph 3. -/
structure DataMandate where
  activityDataCollected : Bool
  disaggregatedByGroundAndField : Bool
  followsIndicators : Bool
  canSurveyIndependently : Bool
  statisticsNeeded : Bool
  canAccessStatistics : Bool
  canRecommendCollection : Bool
  deriving Repr

/-- Art. 16. Test the system of collection and access separately from individual processing. -/
def DataMandate.met (m : DataMandate) : Bool :=
  m.activityDataCollected && m.disaggregatedByGroundAndField && m.followsIndicators &&
    m.canSurveyIndependently && (!m.statisticsNeeded || m.canAccessStatistics) &&
    m.canRecommendCollection

/-- Art. 17(c). In chronological order, consecutive publications with recommendations
    must be at most four years apart. Include the first and last open intervals. The
    supplied start is a previous publication or the start of the first cycle. At the end
    of the due date a missing report is overdue. -/
def stateReportWindow (lastReport asOf : Date) : List Date → Bool
  | [] => decide (lastReport ≤ asOf ∧ asOf < nextStateReportDue lastReport)
  | d :: ds => decide (lastReport ≤ d ∧ d ≤ nextStateReportDue lastReport) &&
      stateReportWindow d asOf ds

/-- Art. 17(c). With no intervening publication an expired cycle cannot pass vacuously. -/
theorem expired_empty_cycle (s d : Date) (h : nextStateReportDue s ≤ d) :
    stateReportWindow s d [] = false := by
  simp [stateReportWindow]
  exact fun _ => Nat.not_lt_of_le h

/-- Art. 17(a)-(c). The inclusive year range is the set of completed annual reporting
    years under review. Work programme and reports are supplied only if complete. -/
def reportsMet (r : Reporting) (firstYear lastYear : Nat) (start asOf : Date) : Bool :=
  r.workProgramme && annualReportsComplete r.annualReports firstYear lastYear &&
    stateReportWindow start asOf r.stateReports

/-! ## Art. 18, Art. 19 and Art. 22. Monitoring and dialogue -/

/-- Art. 18(1), Art. 22. The list covers resources, independence, access, effectiveness
    and changes to mandates, powers or structure. Quality covers comparability, objectivity
    and reliability. No ranking or individual recommendations may be the purpose. -/
structure Indicators where
  adopted : Date
  procedure : Procedure
  coversAllTopics : Bool
  qualityAssured : Bool
  rankingPurpose : Bool
  countryRecommendations : Bool
  deriving Repr

/-- Art. 18(1), Art. 22(2). The deadline and examination procedure are common to both acts. -/
def Indicators.met (i : Indicators) : Bool :=
  decide (inForce ≤ i.adopted ∧ i.adopted ≤ indicatorsDeadline) &&
    i.procedure == indicatorsProcedure && i.coversAllTopics && i.qualityAssured &&
    !i.rankingPurpose && !i.countryRecommendations

/-- Art. 18(2). State submissions start on the cycle ending 19 June 2031, then every
    five years. A submitted date and information relate to the specified cycle. -/
def stateInformation (cycle : Nat) (submitted : Date) (functioning activityReports
    equalityReports : Bool) : Bool :=
  decide (inForce ≤ submitted ∧ submitted ≤ memberStateInfoDue cycle) &&
    functioning && activityReports && equalityReports

/-- Art. 18(3), Art. 19(1)-(3). Parliament may invite the Commission and express views.
    Relevant dialogue, including resolutions, must be taken into account as appropriate.
    No invitation, resolution or annual Commission report is assumed mandatory. -/
structure CommissionReport where
  usesStateInfo : Bool
  usesAdditionalData : Bool
  independenceAndEffectivenessByIndicator : Bool
  relevantDialogue : Bool
  relevantResolution : Bool
  consideredDialogue : Bool
  consideredResolution : Bool
  deriving Repr

/-- Art. 18(3), Art. 19(3). Relevant views must also be considered when reviewing
    operation of the Directive. Relevance is the caller's assessment of appropriateness. -/
def CommissionReport.met (r : CommissionReport) : Bool :=
  r.usesStateInfo && r.usesAdditionalData && r.independenceAndEffectivenessByIndicator &&
    (!r.relevantDialogue || r.consideredDialogue) &&
    (!r.relevantResolution || r.consideredResolution)

/-! ## Art. 23 to Art. 26. Deletions and application -/

/-- Art. 23. Only the two former Chapter III mandates change their reference. -/
inductive FormerChapter where
  | race
  | goodsAndServices
  deriving DecidableEq, Repr

/-- Art. 23 and Art. 25. On deletion, a reference to either former body points to
    the equality bodies designated under Art. 2(1). Consult the underlying acts. -/
def refersToNewBody (d : Date) : FormerChapter → Bool
  | .race => RaceEquality.equalityBodyRegime d == .dir2024_1499
  | .goodsAndServices => GenderGoodsServices.equalityBodyRegime d == .dir2024_1499

/-- Art. 23 and Art. 25. Both underlying modules switch precisely on 19 June 2026. -/
theorem switch_iff (d : Date) (c : FormerChapter) :
    refersToNewBody d c = true ↔ art23Applies ≤ d := by
  by_cases h : (⟨2026, 6, 19⟩ : Date) ≤ d <;> cases c <;> simp [refersToNewBody, RaceEquality.equalityBodyRegime,
    GenderGoodsServices.equalityBodyRegime, RaceEquality.art13DeletionDate,
    GenderGoodsServices.art12DeletionDate, art23Applies, h]

/-- Art. 24(1)-(2). The State must inform the Commission immediately, cite the Directive
    in the provisions or on official publication, and communicate the main provisions.
    Immediacy is a factual input. Earlier national measures may already be in force. -/
def transposed (effective : Date) (immediatelyInformed citedInLaw citedOnPublication
    mainTextsSent : Bool) : Bool :=
  decide (effective ≤ transposition) && immediatelyInformed &&
    (citedInLaw || citedOnPublication) && mainTextsSent

/-- Art. 24(1), Art. 25 and Art. 26. Publication, entry into force, addressees and
    the separate date for the amendments coincide with the companion Directive. -/
theorem dates_and_addressees :
    published = ⟨2024, 5, 29⟩ ∧ inForce = ⟨2024, 6, 18⟩ ∧
    transposition = ⟨2026, 6, 19⟩ ∧ art23Applies = transposition ∧
    addressees = [.memberStates] := by decide

end EuLaw.Social.CouncilEquality
