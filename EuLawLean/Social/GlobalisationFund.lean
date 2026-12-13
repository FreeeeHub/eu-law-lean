import EuLawLean.Institutions.Comitology
import EuLawLean.Social.CollectiveRedundancies
import EuLawLean.Time.Reg1182_71

/-!
# European Globalisation Adjustment Fund for Displaced Workers (EGF)

Regulation (EU) 2021/691, <https://eur-lex.europa.eu/eli/reg/2021/691/oj>.
Consolidation 02021R0691-20260521, <https://eur-lex.europa.eu/eli/reg/2021/691/2026-05-21/eng>,
including Regulation (EU) 2026/1139, <https://eur-lex.europa.eu/eli/reg/2026/1139/oj>.
The proposal COM(2025) 140 has been adopted. The new route concerns *imminent*
displacement. Checked against the EUR-Lex English texts on 12 December 2026.

Partial model. It separates admissibility of a restructuring event, inclusion of a particular
person, eligibility of expenditure and the decision to mobilise. A positive test at one stage
does not authorise a payment. Use distinct persons in each tally, with the Member State's
chosen counting dates and verified NACE, NUTS and company links. Qualitative assessments,
national law and the applicable holiday calendars are inputs. Amounts are euro cents,
rates are basis points. The annual ceiling is supplied in the applicable year's prices.
No model of the full application dossier, monitoring, audits or the Annex indicators.
-/

namespace EuLaw.Social.GlobalisationFund

open EuLaw.Time EuLaw.Time.Reg1182_71
open EuLaw.Social.CollectiveRedundancies (Particulars ReferencePeriod Establishment Termination)

/-- Art. 3(1). Neither the term nor the form of the employment relationship matters. -/
def displaced (economicReasons prematureRedundancy nonRenewal : Bool) : Bool :=
  economicReasons && (prematureRedundancy || nonRenewal)

/-- Art. 3(2). This status alone does not establish cessation of activity. -/
def selfEmployed (naturalPerson : Bool) (employees : Nat) : Bool :=
  naturalPerson && employees < 10

/-- Art. 3(3). Distinct from a person potentially eligible under Art. 6. -/
def beneficiary (naturalPerson participatingInCofundedMeasures : Bool) : Bool :=
  naturalPerson && participatingInCofundedMeasures

/-- Art. 3(4). The prejudice, actual or potential, is through unjustified expenditure. -/
def irregularity (breachByInvolvedOperatorThroughActOrOmission actualPrejudice
    potentialPrejudice : Bool) : Bool :=
  breachByInvolvedOperatorThroughActOrOmission && (actualPrejudice || potentialPrejudice)

/-- Art. 3(6). Evaluate projected redundancies for each undertaking under Art. 1(1)(a)
of Directive 98/59/EC, using its establishment-based windows and the national choice. -/
def restructuring (p : ReferencePeriod) (sites : List Establishment)
    (projected : List Termination) : Bool :=
  CollectiveRedundancies.collective p sites projected

/-- Art. 3(1a). The employer's written particulars are those in Directive 98/59/EC,
Art. 2(3)(b). The assessment is at identification, before any subsequent termination. -/
def imminent (collective expectedRedundancy writtenToRepsDuringConsultation : Bool)
    (notice : Particulars) : Bool :=
  collective && expectedRedundancy && writtenToRepsDuringConsultation && notice.complete

/-- Art. 4(1), Art. 8 and Art. 8a. -/
inductive Route where
  | cessation
  | imminent
  deriving DecidableEq, Repr

/-- Art. 4(1). For a qualifying enterprise request the Member State must apply. -/
def applicationRequired (route : Route) (qualifyingRequest : Bool) : Bool :=
  route == .imminent && qualifyingRequest

/-- Art. 4(2)(b). Test distinct regions by position, even when counts are equal.
An empty list cannot qualify. -/
def qualifyingPair : List Nat → Bool
  | [] => false
  | n :: rest => rest.any (fun m => n + m ≥ 200) || qualifyingPair rest

/-- Art. 4(2)(b). Counts are per distinct affected NUTS 2 region. Contiguity is a
finding for the set of regions, and the 200-person test for three or more takes a pair. -/
def sectorCounts (contiguous : Bool) : List Nat → Bool
  | [] => false
  | [n] => decide (200 ≤ n)
  | n :: m :: ns => contiguous && qualifyingPair (n :: m :: ns)

/-- Art. 4(2)(a) to (d). Counts refer only to the stated scope. For (d) only the
requesting enterprise's workers in the one Member State may be counted. -/
inductive Event where
  | enterprise (months own suppliers downstream : Nat)
  | sector (months : Nat) (oneDivision contiguous : Bool) (regions : List Nat)
  | region (months acrossSectors : Nat)
  | projected (own : Nat) (collective singleEnterpriseAndState : Bool)
  deriving Repr

/-- Art. 4(2). Identify the applicable application procedure. -/
def Event.route : Event → Route
  | .projected .. => .imminent
  | _ => .cessation

/-- Art. 4(2). The ordinary tests in a major restructuring. -/
def Event.threshold : Event → Bool
  | .enterprise months own suppliers downstream =>
    months == 4 && own + suppliers + downstream ≥ 200
  | .sector months oneDivision contiguous regions =>
    months == 6 && oneDivision && sectorCounts contiguous regions
  | .region months count => months == 4 && count ≥ 200
  | .projected own collective single => collective && single && own ≥ 200

/-- Art. 4(2)(d). An ordinary imminent-displacement case cannot reach the threshold
by adding workers of a supplier or downstream producer to the enterprise's tally. -/
theorem projected_minimum (n : Nat) (c s : Bool)
    (h : (Event.projected n c s).threshold = true) : 200 ≤ n := by
  simp [Event.threshold] at h
  exact h.2

/-- Art. 4(3) and (4). The applicant identifies unmet criteria. Amounts are the
year's running total for para. 4 alone and the proposed additional contribution. -/
structure Derogation where
  smallMarket : Bool
  exceptional : Bool
  seriousEmploymentImpact : Bool
  seriousEconomicImpact : Bool
  unmetCriteriaIdentified : Bool
  stateSubstantiates : Bool
  enterpriseSubstantiates : Bool
  prior : Nat
  proposed : Nat
  annualCeiling : Nat

/-- Art. 4(3) and (4). The cap limits funding, separately from admissibility. -/
def Derogation.admissible (d : Derogation) (r : Route) : Bool :=
  (d.smallMarket || d.exceptional) && d.seriousEmploymentImpact && d.seriousEconomicImpact &&
    d.unmetCriteriaIdentified &&
    (if r == .cessation then d.stateSubstantiates else d.enterpriseSubstantiates)

/-- Art. 4(4). Small labour markets fall under para. 3 and do not consume this quota. -/
def Derogation.withinQuota (d : Derogation) : Bool :=
  d.smallMarket || (d.prior + d.proposed) * 100 ≤ d.annualCeiling * 15

/-- Art. 4(3) and (4) read with Art. 6, third paragraph. Relaxing the numerical
threshold cannot turn individual projected dismissals into collective redundancies. -/
def Event.collectiveIfProjected : Event → Bool
  | .projected _ collective _ => collective
  | _ => true

/-- Art. 4(2) to (5). Check the scope for mobilisation, with optional derogation.
The public-sector budget-cut exclusion prevails even in an exceptional case. -/
def intervention (e : Event) (major publicBudgetCuts : Bool)
    (d : Option Derogation := none) : Bool :=
  !publicBudgetCuts && e.collectiveIfProjected && ((major && e.threshold) ||
    d.any (fun x => x.admissible e.route && x.withinQuota))

/-- Art. 6. A derogation cannot waive the collective character of the event. -/
theorem individual_projections_excluded (n : Nat) (s major cuts : Bool)
    (d : Option Derogation) :
    intervention (.projected n false s) major cuts d = false := by
  simp [intervention, Event.collectiveIfProjected]

/-- Art. 4(4). With no small-market exception, a larger prior draw cannot restore
room for a proposal that already exceeds the 15 percent ceiling. -/
theorem quota_exhausted (d : Derogation) (more : Nat) (h : d.withinQuota = false) :
    (Derogation.withinQuota { d with prior := d.prior + more }) = false := by
  simp [Derogation.withinQuota] at h ⊢
  exact ⟨h.1, by omega⟩

/-- Art. 4(5). This exclusion cannot be set aside by Art. 4(3) or (4). -/
theorem cuts_excluded (e : Event) (major : Bool) (d : Option Derogation) :
    intervention e major true d = false := by simp [intervention]

/-- Art. 5(a) to (e). One selected basis per person. The authority notice is one
under Art. 3(1) of Directive 98/59/EC and national law supplies the cessation date. -/
inductive CountingDate where
  | authorityNotice (day : Date)
  | individualNotice (day : Date)
  | terminationOrExpiry (day : Date)
  | assignmentEnd (day : Date)
  | selfEmployedCessation (day : Date)
  deriving Repr

/-- Art. 5. The selected date, independently of any later reporting obligation. -/
def CountingDate.day : CountingDate → Date
  | .authorityNotice d | .individualNotice d | .terminationOrExpiry d
  | .assignmentEnd d | .selfEmployedCessation d => d

/-- Art. 5. The State specifies one or more methods. For point (a) the Commission
also needs the actual number before completion. Dates have day precision. -/
def calculationReported (specified : Bool) (dates : List CountingDate)
    (actualNumberReported : Option Date) (assessment : Date) : Bool :=
  specified && !dates.isEmpty &&
    (dates.all (fun d => match d with | .authorityNotice _ => false | _ => true) ||
     actualNumberReported.any (fun d => d < assessment))

/-- Art. 5a. The State communicates the number identified in one or more qualifying
written communications. Repeated identifiers across notices count only once. -/
def projectionReported (notices : List (List Nat)) (communicated : Option Nat) : Bool :=
  !notices.isEmpty && communicated == some notices.flatten.eraseDups.length

/-- Art. 6(b). Six calendar months back, clamping to month end if needed.
No forward working-day adjustment to this retrospective boundary. -/
def sixMonthsBefore (d : Date) : Date :=
  let i := d.year * 12 + d.month - 1 - 6
  let y := i / 12
  let m := i % 12 + 1
  ⟨y, m, min d.day (daysInMonth y m)⟩

/-- Art. 6(a) and (b). For an otherwise qualifying cessation, both endpoints of the
reference period are included. A clear causal link is required only outside it. -/
def cessationWindow (basis : CountingDate) (first last assessment : Date)
    (clearLink : Bool) : Bool :=
  let d := basis.day
  first ≤ last && ((first ≤ d && d ≤ last) ||
    (clearLink && ((sixMonthsBefore first ≤ d && d < first) ||
      (last < d && d < assessment))))

/-- Art. 6(c) and Art. 8a(2). An indirect supplier is outside this extension. -/
inductive EmployerLink where
  | requesting
  | directSupplier
  | downstream
  | other
  deriving Repr

/-- Art. 6(c) and Art. 8a(2). Apply the link test to already identified imminent
workers, including later additions in writing. The employer's own projected redundancies
must themselves be collective. Ending the contract does not revoke eligibility. Separate
exclusively national support outside the package does not affect this test. -/
def includedImminent (employer : EmployerLink) (identifiedImminent agreed sameState
    clearLink : Bool) (reported assessment : Date) : Bool :=
  identifiedImminent && reported < assessment &&
    match employer with
    | .requesting => true
    | .directSupplier | .downstream => agreed && sameState && clearLink
    | .other => false

/-- Art. 6(c). Later identification cannot extend the reporting cutoff. -/
theorem imminent_cutoff (e : EmployerLink) (i a s c : Bool) (r d : Date)
    (h : includedImminent e i a s c r d = true) : r < d := by
  simp [includedImminent] at h
  exact h.1.2

/-! ## Support and applications -/

/-- Art. 7(2)(b) and (3)(a). Total cost excludes the administration in para. 5.
The percentage applies to all point (b) measures together. -/
def limitedMeasures (total limited : Nat) (participationRequired : Bool) : Bool :=
  limited * 100 ≤ total * 35 && (limited == 0 || participationRequired)

/-- Art. 7(2). Combine all qualifying investments per beneficiary before testing. -/
def investmentsWithinLimit (byBeneficiary : List Nat) : Bool :=
  byBeneficiary.all (fun cents => cents ≤ 2_200_000)

/-- Art. 7(2), final subparagraph. Recital 17 of Regulation 2026/1139 explains the
ban in terms of workers still employed. We read it with point (c), preserving point (b)
and para. 3(a) for actual cessations. The alternative applies the final sentence to both. -/
inductive Reading where
  | imminentOnly
  | allPackages
  deriving DecidableEq, Repr

/-- Art. 7(2). Test just the final exclusion. The underlying measure must separately
qualify as active assistance under para. 1 and the appropriate list under para. 2. -/
def lastExclusionSatisfied (reading : Reading) (r : Route)
    (shortTimeWork allowances startupGrants : Bool) : Bool :=
  (reading == .imminentOnly && r == .cessation) ||
    !(shortTimeWork || allowances || startupGrants)

/-- Art. 7(2)(c). Both readings exclude allowances for the imminent route. -/
theorem no_imminent_allowances (reading : Reading) (s g : Bool) :
    lastExclusionSatisfied reading .imminent s true g = false := by
  cases reading <;> cases s <;> rfl

/-- Art. 7(2)(b). A job-search allowance on the cessation route separates the readings. -/
theorem readings_differ :
    lastExclusionSatisfied .imminentOnly .cessation false true false = true ∧
    lastExclusionSatisfied .allPackages .cessation false true false = false := by decide

/-- Art. 7(2)(b). At a fixed cost, a reduction in a compliant time-limited component
preserves the ceiling and conditionality test. -/
theorem reduced_allowances (total old new : Nat) (active : Bool)
    (h : limitedMeasures total old active = true) (hle : new ≤ old) :
    limitedMeasures total new active = true := by
  simp [limitedMeasures] at h ⊢
  exact ⟨by omega, by rcases h.2 with z | a <;> simp_all⟩

/-- Art. 7(1) to (4) and Art. 9(1) to (5). Tests on a proposed package. Qualitative
findings include the digital and sustainable skills, individual and local needs, and
the legal and State aid assessment. Double funding is assessed per specific measure. -/
structure Package where
  activeAndSuitableForRoute : Bool
  skillsAndLabourMarketNeeds : Bool
  consultation : Bool
  replacesEmployerDuty : Bool
  replacesPassiveProtection : Bool
  necessaryTemporaryOneOff : Bool
  complementsNationalMeasures : Bool
  compliantWithUnionAndNationalLaw : Bool
  otherUnionFundingForSameMeasure : Bool
  shortTimeWork : Bool
  allowances : Bool
  startupGrants : Bool
  total : Nat
  limited : Nat
  activeParticipationRequired : Bool
  investments : List Nat

/-- Art. 7(1) to (4) and Art. 9(1) to (3), (5). On the imminent route we use
point (c), with no point (b) component or investment aid. Entrepreneurship promotion
is distinct from a grant. Administrative expenditure is handled separately. -/
def Package.passes (p : Package) (r : Route) (reading := Reading.imminentOnly) : Bool :=
  p.activeAndSuitableForRoute && p.skillsAndLabourMarketNeeds && p.consultation &&
  !p.replacesEmployerDuty && !p.replacesPassiveProtection && p.necessaryTemporaryOneOff &&
  p.complementsNationalMeasures && p.compliantWithUnionAndNationalLaw &&
  !p.otherUnionFundingForSameMeasure &&
  lastExclusionSatisfied reading r p.shortTimeWork p.allowances p.startupGrants &&
  limitedMeasures p.total p.limited p.activeParticipationRequired &&
  investmentsWithinLimit p.investments &&
  (r == .cessation || (p.limited == 0 && p.investments.sum == 0))

/-- Art. 8(1) and (2). For criteria met on or after 1 January 2021, assume suspension
through 3 May inclusive. The first running day for a suspended start is 4 May. -/
def cessationFilingDue (hol : List Date) (criteriaMet : Date) : Date :=
  let restart : Date := ⟨2021, 5, 3⟩
  periodEndDate hol (if criteriaMet < restart then restart else criteriaMet) (.weeks 12)

/-- Art. 8a(1). Start on the first forwarding to the competent authority, not on a
later communication enlarging the group of workers. -/
def enterpriseRequestDue (hol : List Date) (firstForwarded : Date) : Date :=
  periodEndDate hol firstForwarded (.weeks 14)

/-- Art. 8a(1) and (2). Check the timing and undertaking to offer assistance throughout.
The admissible event can include the Art. 4(3) or (4) derogation. -/
def enterpriseRequest (hol : List Date) (firstForwarded request : Date)
    (admissibleEvent wholeImplementation sameStateForAll : Bool) : Bool :=
  admissibleEvent && wholeImplementation && sameStateForAll &&
  firstForwarded ≤ request && request ≤ enterpriseRequestDue hol firstForwarded

/-- Art. 8(4) to (6), Art. 8a(6), (9) to (11) and Art. 17(1), (6).
Exclude the triggering day, Saturdays, Sundays and the relevant public holidays. -/
def workingEnd (hol : List Date) (start : Nat) : Nat → Nat
  | 0 => start
  | n + 1 => nextWorkingDay hol (workingEnd hol start n + 1)

/-- Art. 8(5) and Art. 8a(10). Every extra working day strictly extends the period. -/
theorem working_step (hol : List Date) (start n : Nat) :
    workingEnd hol start n < workingEnd hol start (n + 1) := by
  exact le_nextWorkingDay hol (workingEnd hol start n + 1)

/-- Art. 8a(6). The State receives the complete request before this clock runs. -/
def submissionDue (hol : List Date) (completeRequest : Date) : Date :=
  Date.ofDays (workingEnd hol completeRequest.toDays 15)

/-- Art. 8(4), (6) and Art. 8a(9), (11). Use the later receipt if translation is needed.
For assessment the first input is receipt of the complete application. -/
def commissionStart (receipt : Date) (translation : Option Date) : Nat :=
  max receipt.toDays (translation.getD receipt).toDays

/-- Art. 8(4) and Art. 8a(9). Acknowledge and request any necessary information. -/
def acknowledgementDue (hol : List Date) (filed : Date) (translation : Option Date) : Date :=
  Date.ofDays (workingEnd hol (commissionStart filed translation) 10)

/-- Art. 8(5) and Art. 8a(10). A duly reasoned request adds ten working days. -/
def replyDue (hol : List Date) (requested : Date) (reasonedExtension : Bool) : Date :=
  Date.ofDays (workingEnd hol requested.toDays (if reasonedExtension then 25 else 15))

/-- Art. 8(6) and Art. 8a(11). Ordinary end of the independent Commission assessment. -/
def assessmentDue (hol : List Date) (complete : Date) (translation : Option Date) : Date :=
  Date.ofDays (workingEnd hol (commissionStart complete translation) 50)

/-- Art. 8(6) and Art. 8a(11). Prior notice, reasons and an actual new date are needed.
Assume notice strictly before the due date at day precision. -/
def assessmentExtension (hol : List Date) (due notice newDue : Date)
    (cannotMeet reasoned : Bool) : Bool :=
  cannotMeet && reasoned && notice < due && due < newDue &&
    newDue.toDays ≤ workingEnd hol due.toDays 20

/-- Art. 8a(12)(p) and (q) and Art. 8a(2). The enterprise retains responsibility for
national co-financing. Any qualifying supplier and downstream contributions are inputs,
checked for proportionality separately. This concerns the package, not Art. 7(5). -/
def nationalFunding (required enterprise partners state other : Nat)
    (proportionate : Bool) : Bool :=
  0 < enterprise && enterprise + partners == required &&
    (partners == 0 || proportionate) && state == 0 && other == 0


/-! ## Rates, timing and closure -/

/-- Art. 11(1). Aggregate Commission technical and administrative expenditure. -/
def technicalAssistance (annualMaximum used proposed : Nat) : Bool :=
  decide ((used + proposed) * 1000 ≤ annualMaximum * 15)

/-- Art. 13(2) and (2a). Input the highest applicable national ESF+ rate in basis
points. Only the State's Art. 7(5) expenditure for Art. 6(c) receives the special rate. -/
def rate (r : Route) (stateAdministration : Bool) (highestESF : Nat) : Nat :=
  if r == .imminent && stateAdministration then 10_000 else max 6_000 highestESF

/-- Art. 13(2) and (2a). The 60 percent floor holds on both routes. -/
theorem rate_floor (r : Route) (admin : Bool) (esf : Nat) :
    6_000 ≤ rate r admin esf := by
  unfold rate
  split <;> omega

/-- Art. 13(2) and (2a). A valid ESF+ rate never produces over-financing. -/
theorem rate_ceiling (r : Route) (admin : Bool) (esf : Nat) (h : esf ≤ 10_000) :
    rate r admin esf ≤ 10_000 := by
  unfold rate
  split <;> omega

/-- Art. 13(5). Test the initial annual reservation for Art. 8 applications. -/
def reserveAdequate (annual reserved : Nat) : Bool :=
  reserved ≤ annual && reserved * 100 ≥ annual * 40

/-- Art. 13(5). Only the part neither used nor earmarked at the close of 30 June
is treated as available for Art. 8a. Use the same financial year for all amounts. -/
def releasable (onDate : Date) (reserved usedOrEarmarkedAtJuneEnd : Nat) : Nat :=
  if (⟨onDate.year, 6, 30⟩ : Date) < onDate then reserved - usedOrEarmarkedAtJuneEnd else 0

/-- Art. 13(5). Apply to the cumulative contribution for imminent workers under
Art. 4(2)(d) per enterprise, Member State and financial year, excluding the State's
own administrative costs. This checks only this cap, not available appropriations. -/
def enterpriseCap (already proposed : Nat) : Bool :=
  decide (already + proposed ≤ 400_000_000)

/-- Art. 13(5). Splitting a contribution cannot avoid the cap on a running ledger. -/
theorem cumulative_cap (prior a b : Nat) :
    (enterpriseCap prior a && enterpriseCap (prior + a) b) = enterpriseCap prior (a + b) := by
  apply Bool.eq_iff_iff.mpr
  simp [enterpriseCap]
  omega

/-- Art. 15(1). Joint decision following the proposal to Parliament and Council. -/
def mobilisationDue (hol : List Date) (proposal : Date) : Date :=
  periodEndDate hol proposal (.weeks 6)

/-- Art. 15(2). Notification to the Commission of approval by Parliament and Council
of the transfer is the entry date used below. -/
def financialDecisionEffective (approvalNotified : Date) : Date := approvalNotified

/-- Art. 16. Exceptional postponement concerns the proposal and transfer request.
Appropriations must become available in the year after application. -/
def postponement (application available : Date) (remaining needed : Nat)
    (exceptional enoughThen respectsAnnualCeiling : Bool) : Bool :=
  exceptional && remaining < needed && available.year == application.year + 1 &&
    enoughThen && respectsAnnualCeiling

/-- Art. 3(5) and Art. 14(2). The end for implementation is computed from the
decision's entry into force even if services started earlier. -/
def implementationEnd (hol : List Date) (effective : Date) : Date :=
  periodEndDate hol effective (.months 24)

/-- Art. 20(1) and (3). Use the end of the relevant calendar month after expiry.
Assume the following-working-day adjustment for these submission deadlines. -/
def reportDue (hol : List Date) (expiry : Date) (enterprise : Bool) : Date :=
  let m := expiry.addMonths (if enterprise then 6 else 7)
  let last : Date := ⟨m.year, m.month, daysInMonth m.year m.month⟩
  Date.ofDays (nextWorkingDay hol last.toDays)

/-- Art. 14(1) to (4). Duration is the full course length in calendar months. -/
inductive Expense where
  | services
  | educationOrTraining (months : Nat) (accessed : Date)
  | administration
  deriving Repr

/-- Art. 14(1) to (4). Input the two start dates in the application. For long courses
the beneficiary must access the course within implementation. Only its expenditure
window extends. For administration "until" includes the report deadline. -/
def expenditureWindow (hol : List Date) (effective serviceStart adminStart spent : Date)
    (kind : Expense) : Bool :=
  let expiry := implementationEnd hol effective
  let due := reportDue hol expiry false
  match kind with
  | .administration => adminStart ≤ spent && spent ≤ due
  | .services => serviceStart ≤ spent && spent ≤ expiry
  | .educationOrTraining months accessed =>
    serviceStart ≤ accessed && accessed ≤ expiry &&
    serviceStart ≤ spent && (if 24 ≤ months then spent < due else spent ≤ expiry)

/-- Art. 17(1). In principle the Commission makes a single payment for the entire
contribution within 15 working days. Later payment is not deemed automatically void. -/
def ordinaryPrefinancing (hol : List Date) (effective paid : Date)
    (contribution : Nat) (payments : List Nat) : Bool :=
  payments == [contribution] && effective ≤ paid &&
    paid.toDays ≤ workingEnd hol effective.toDays 15

/-- Art. 17(5). One increase above 20 percent suffices. Read a positive change
from zero as requiring prior notification. A decrease never triggers notice. -/
def advanceNoticeNeeded (items : List (Nat × Nat)) : Bool :=
  items.any (fun item => item.2 * 100 > item.1 * 120)

/-- Art. 17(6). The deadline applies to the package share or first instalment.
An intermediary may not delay it. Art. 7(5) funds stay with public authorities. -/
def enterprisePayment (hol : List Date) (receipt firstPayment : Date)
    (withoutUndueDelay termsRecorded administrationPublic intermediaryDelay : Bool) : Bool :=
  receipt ≤ firstPayment && firstPayment.toDays ≤ workingEnd hol receipt.toDays 10 &&
    withoutUndueDelay && termsRecorded && administrationPublic && !intermediaryDelay

/-- Art. 18. Check the ISO currency codes for all amounts in all related documents. -/
def expressedInEuro (codes : List String) : Bool := codes.all (· == "EUR")

/-- Art. 20(2). Wind up from receipt of all required information, not report expiry. -/
def closureDue (hol : List Date) (completeInformation : Date) : Date :=
  periodEndDate hol completeInformation (.months 6)

/-- Art. 24(1). Cost shortfall after the State has had the opportunity to comment.
A higher actual cost does not increase the awarded contribution. -/
def shortfall (contribution packageCost : Nat) : Nat := contribution - packageCost

/-- Art. 24(2). With non-compliance established and no agreement, the correction
decision runs from receipt of the State's observations. -/
def correctionDue (hol : List Date) (observations : Date) : Date :=
  periodEndDate hol observations (.months 12)

/-- Art. 27(1) and (2) and Art. 28(1). Before repeal, and afterwards for open
legacy actions or the outstanding Art. 20(1)(b) evaluation, 1309/2013 still applies.
The flags concern the particular action or evaluation being examined. -/
def predecessorApplies (day : Date) (openLegacyAction outstandingExPostEvaluation : Bool) :
    Bool :=
  day < (⟨2021, 1, 1⟩ : Date) || openLegacyAction || outstandingExPostEvaluation

/-- Art. 28(2). The envelope may finance necessary transitional technical assistance. -/
def transitionFunding (technicalAssistanceForTransition necessary : Bool) : Bool :=
  technicalAssistanceForTransition && necessary

/-- Art. 28(3). Post-2027 budgeting for eligible Art. 7(1) or (5) measures. -/
def followUpAppropriation (year : Nat) (necessary unfinishedAtEnd2027 eligibleMeasure : Bool) :
    Bool :=
  year > 2027 && necessary && unfinishedAtEnd2027 && eligibleMeasure

/-- Art. 29. Entry into force on publication. -/
def entryIntoForce : Date := ⟨2021, 5, 3⟩

/-- Art. 29. The general application date is earlier, except for Art. 15. -/
def appliesFrom (article15 : Bool) : Date := if article15 then entryIntoForce else ⟨2021, 1, 1⟩

/-- Art. 2 of Regulation 2026/1139. The imminent route starts the day after
publication in OJ L, 2026/1139 of 20 May 2026. -/
def routeAvailable (r : Route) (day : Date) : Bool :=
  if r == .imminent then day ≥ (⟨2026, 5, 21⟩ : Date) else day ≥ appliesFrom false

/-! ## Reporting, surveys and control -/

/-- Art. 21(1). The first report covers the preceding two years, including the
predecessor instrument. Input a zero-based report index. -/
def activityReportDue (index : Nat) : Date := ⟨2021 + 2 * index, 8, 1⟩

/-- Art. 22(1)(a) and (b). Statutory dates for the two Commission evaluations. -/
def evaluationDue (retrospective : Bool) : Date :=
  if retrospective then ⟨2029, 12, 31⟩ else ⟨2025, 6, 30⟩

/-- Art. 22(4). Launch during the sixth following calendar month. The survey
must stay open through the end of at least four weeks. -/
def surveyPeriod (hol : List Date) (expiry launch lastOpen : Date) : Bool :=
  let m := expiry.addMonths 6
  launch.year == m.year && launch.month == m.month &&
    periodEndDate hol launch (.weeks 4) ≤ lastOpen

/-- Art. 22(4). For an enterprise implementing the package, inform representatives
as well as participants and report distribution and reminders to the Member State.
The Member State's own reporting line leads to the Commission. -/
def surveyDistribution (enterpriseImplementation toParticipants toRepresentatives : Bool)
    (reminders : Nat) (reportedToState reportedToCommission : Bool) : Bool :=
  toParticipants && reminders ≥ 1 &&
    (if enterpriseImplementation then toRepresentatives && reportedToState
     else reportedToCommission)

/-- Art. 23(5). Earliest Commission on-site check with twelve working days of
notice. Assume the check follows the expiry of twelve full working days. -/
def earliestCheck (hol : List Date) (notice : Date) : Date :=
  Date.ofDays (workingEnd hol notice.toDays 12 + 1)

/-- Art. 23(8). Retain expenditure documents for the Commission and Court of
Auditors for three years after winding-up. -/
def keepThrough (hol : List Date) (woundUp : Date) : Date :=
  periodEndDate hol woundUp (.years 3)

/-- Art. 23(4) and Art. 24(2). Default interest on the amount the Member State
failed to repay in time. The rate is not supplied by these provisions. -/
def defaultInterestDue (undue repaidOnTime : Nat) : Bool :=
  decide (repaidOnTime < undue)

/-- Art. 25(3). No earlier than the day following publication, even if an earlier
date was purportedly specified. Existing delegated acts in force are unaffected. -/
def revocationEffective (publication : Date) (specified : Option Date) : Date :=
  let next := publication.addDays 1
  match specified with
  | none => next
  | some d => if next < d then d else next

/-- Art. 25(6). Either institution can obtain two extra months. Use a single
four-month period from notification, before working-day adjustment. -/
def objectionEnd (hol : List Date) (notified : Date) (epExtension councilExtension : Bool) :
    Date :=
  periodEndDate hol notified (.months (if epExtension || councilExtension then 4 else 2))

/-- Art. 25(6). The scrutiny condition for Art. 23(6) delegated acts. Evaluate
on or after notification. A timely objection by either institution blocks the act.
The no-objection declarations are those made before expiry and received by today. -/
def scrutinyCleared (today deadline : Date) (epObjects councilObjects
    epWaives councilWaives : Bool) : Bool :=
  !epObjects && !councilObjects && (deadline < today || (epWaives && councilWaives))

/-- Art. 25(6). One declaration alone cannot end scrutiny early. -/
theorem one_waiver_insufficient (today deadline : Date) (h : today ≤ deadline) :
    scrutinyCleared today deadline false false true false = false := by
  change today.toDays ≤ deadline.toDays at h
  have hn : ¬deadline < today := Nat.not_lt_of_ge h
  simp [scrutinyCleared, hn]

/-- Art. 22(6), Art. 23(7) and Art. 26(1) and (2). Both the survey and the
irregularity format use Art. 4 of Regulation 182/2011. The opinion is advisory. -/
def implementingProcedure (b : EuLaw.Institutions.Ballot) :
    EuLaw.Institutions.Comitology.Opinion × EuLaw.Institutions.Comitology.Outcome :=
  (EuLaw.Institutions.Comitology.advisoryOpinion b,
   EuLaw.Institutions.Comitology.advisoryOutcome b)

end EuLaw.Social.GlobalisationFund
