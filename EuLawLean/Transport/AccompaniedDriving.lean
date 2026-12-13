import EuLawLean.Transport.LicenceValidity

/-!
# Accompanied driving and novice licences under Directive (EU) 2025/2205

[Arts. 17, 18 and 29, Annex I Part E](https://eur-lex.europa.eu/eli/dir/2025/2205/oj/eng).
Read with Art. 27 of the same act and Directive 2022/2561 for the professional qualification.
The applicant's Art. 10(1) prerequisites are supplied for early accompanied issue in 2028.
Code 98.02 identifies the accompanied licence, and code 98.01 identifies probation and
is completed with the initially recorded end date on exchange, renewal or replacement. These are separate schemes with different start dates.
-/

namespace EuLaw.Transport.AccompaniedDriving

open EuLaw.Time
open EuLaw.Transport.DrivingLicences (Category)
open EuLaw.Transport.LicenceValidity (Provision)

/-- Art. 17(1),(2),(6): evidence at issue. CPCs are identified by their legal basis;
    the paragraph lists Art. 6(1) of Directive 2022/2561 for C and Art. 6(2) for C1/C1E. -/
structure Application where
  category : Category
  birth : Date
  art10IssueConditionsMet : Bool
  nationalAdditionalConditionsMet : Bool
  issuerOffersHeavySchemeForCategory : Bool := false
  holdsArt6_1CPC : Bool := false
  holdsArt6_2CPC : Bool := false
  deriving Repr

/-- Art. 17(1),(2),(6): issue via the early, under-18 scheme with code 98.02. B is mandatory
    subject to the issue requirements; the three named heavy categories depend on participation
    and the right CPC. At 18 ordinary issue is assessed separately. -/
def mayIssueUnder18 (d : Date) (a : Application) : Bool :=
  Provision.accompanied.applies d && decide (DrivingLicences.expiry a.birth 17 ≤ d ∧
    d < DrivingLicences.expiry a.birth 18) && a.art10IssueConditionsMet &&
    a.nationalAdditionalConditionsMet && match a.category with
      | .B => true
      | .C => a.issuerOffersHeavySchemeForCategory && a.holdsArt6_1CPC
      | .C1 | .C1E => a.issuerOffersHeavySchemeForCategory && a.holdsArt6_2CPC
      | _ => false

/-- Art. 17(3),(4): a companion's qualifications on the day of driving. The relevant
    category must have been issued in the Union more than five years previously. A
    disqualification in the issuing State within the preceding five years is disqualifying.
    Temporal status of any disqualification is a supplied finding. -/
structure Companion where
  birth : Date
  relevantCategoryIssued : Date
  holdsRelevantUnionLicence : Bool
  inFrontPassengerSeat : Bool
  ableToGuide : Bool
  compliesWithAlcoholAndDrugRules : Bool
  disqualifiedInLicenceIssuingStateWithinLastFiveYears : Bool
  localDisqualificationEnforcedAfterLocalOffence : Bool
  identificationAndNumberLimitsMet : Bool
  additionalIssuerConditionsMet : Bool
  deriving Repr

/-- Art. 17(3),(4): additional suitable and proportionate conditions on the companion apply
    on the issuing State's own territory to holders of licences issued there. Identification
    and numerical limits, where required, and local enforcement are independent findings. -/
def Companion.eligible (c : Companion) (d : Date) (inDriversIssuingState : Bool) : Bool :=
  decide (DrivingLicences.expiry c.birth 24 ≤ d ∧ DrivingLicences.expiry c.relevantCategoryIssued 5 < d) &&
    c.holdsRelevantUnionLicence && c.inFrontPassengerSeat && c.ableToGuide &&
    c.compliesWithAlcoholAndDrugRules && !c.disqualifiedInLicenceIssuingStateWithinLastFiveYears &&
    !c.localDisqualificationEnforcedAfterLocalOffence && c.identificationAndNumberLimitsMet &&
    (!inDriversIssuingState || c.additionalIssuerConditionsMet)

/-- Art. 17(2),(3): territorial recognition of a valid code-98.02 licence in the scheme.
    B is recognised across Member States; for a heavy category the other State must itself
    issue such licences. Ordinary category entitlement after the 18th birthday is separate. -/
def recognisedUnder18 (category : Category) (inIssuingState participatingHost : Bool) : Bool :=
  match category with
  | .B => true
  | .C | .C1 | .C1E => inIssuingState || participatingHost
  | _ => false

/-- Art. 17: decide the under-18 drive using the issued licence on the date of the journey,
    recognition in the host State and a qualifying companion. The applicant's link to the
    particular licence and its continuing validity are inputs. -/
def accompaniedDriveOK (issued trip : Date) (a : Application) (stillValidCode9802
    inIssuingState participatingHost : Bool) (c : Companion) : Bool :=
  mayIssueUnder18 issued a && stillValidCode9802 && decide (issued ≤ trip ∧ trip < DrivingLicences.expiry a.birth 18) &&
    recognisedUnder18 a.category inIssuingState participatingHost && c.eligible trip inIssuingState

/-- Art. 17(3)(b): the fifth anniversary is still too early, even where all the other
    conditions are fulfilled and the companion is driving in the licence holder's home State. -/
theorem five_year_anniversary_insufficient (c : Companion) (d : Date) (home : Bool)
    (h : d = DrivingLicences.expiry c.relevantCategoryIssued 5) : c.eligible d home = false := by
  subst d
  simp [Companion.eligible, show ¬ DrivingLicences.expiry c.relevantCategoryIssued 5 <
    DrivingLicences.expiry c.relevantCategoryIssued 5 from Nat.lt_irrefl _]

/-- Art. 18(1): prior valid licence for a different category. The previous probation end
    allows the remainder to be calculated from actual dates, including an exhausted period. -/
inductive Prior where | none | onlyAM | other (previousEnd : Date)
  deriving DecidableEq, Repr

/-- Art. 18(1),(6): return the end of probation on passing an Art. 10(1)(a) test. On a
    first licence or a transition from AM only the full nationally fixed period (at least
    24 months) runs. Otherwise the existing end is retained by default; national additional
    or supplementary probation for a new non-AM category is supplied as its resulting later
    end. `none` also covers cases outside this test or invalid national duration inputs. -/
def probationEnd (issued : Date) (category : Category) (art10_1aTestPassed : Bool) (prior : Prior)
    (fullNationalMonths : Nat) (additionalEnd : Option Date := none) : Option Date := do
  if !Provision.ordinary.applies issued || !art10_1aTestPassed || fullNationalMonths < 24 then none
  else if prior == .onlyAM && category == .AM then none
  else
    let baseline := match prior with
      | .none | .onlyAM => issued.addMonths fullNationalMonths
      | .other previous => previous
    match additionalEnd with
    | none => if issued < baseline then some baseline else none
    | some extra =>
      if category != .AM && issued < extra && baseline ≤ extra then some extra else none

/-- Art. 18(5),(6) and Annex I Part E: a licence issued during probation bears code 98.01.
    On exchange, renewal or replacement the code includes the originally recorded end date.
    A residence-authority prolongation for unlawful conduct must itself be recorded. -/
def probationRecordOK (issuedDuringProbation exchangedRenewedOrReplaced prolongedForUnlawfulConduct
    bearsCode9801 originalEndShown newPeriodRecorded : Bool) : Bool :=
  (!issuedDuringProbation || (bearsCode9801 && (!exchangedRenewedOrReplaced || originalEndShown))) &&
    (!prolongedForUnlawfulConduct || newPeriodRecorded)

/-- Art. 18(2)-(4): national measures for novice drivers. Where sanctions are chosen, their
    effectiveness, proportionality, dissuasiveness and non-discrimination are a joint finding.
    A national zero-tolerance regime must be aligned with the novice provisions. Additional
    rules are territorial and must be notified to the Commission. -/
structure NovicePolicy where
  stricterAlcoholRules : Bool
  stricterAlcoholSanctions : Bool
  implementsAlcoholMeasures : Bool
  sanctionsMeetAllSafeguards : Bool
  measuresAgainstDrugDriving : Bool
  measuresOnBeltsAndChildRestraints : Bool
  generalZeroTolerance : Bool
  zeroToleranceAligned : Bool
  additionalDomesticRoadSafetyRules : Bool
  commissionInformedOfExtraRules : Bool
  deriving Repr

/-- Art. 18(2)-(4): check the measures actually chosen and the corresponding duties. -/
def NovicePolicy.complies (p : NovicePolicy) : Bool :=
  (p.stricterAlcoholRules || p.stricterAlcoholSanctions) && p.implementsAlcoholMeasures &&
    (!p.stricterAlcoholSanctions || p.sanctionsMeetAllSafeguards) &&
    p.measuresAgainstDrugDriving && p.measuresOnBeltsAndChildRestraints &&
    (!p.generalZeroTolerance || p.zeroToleranceAligned) &&
    (!p.additionalDomesticRoadSafetyRules || p.commissionInformedOfExtraRules)

/-- Art. 18(1): acquiring a new non-AM category after holding only AM gives the same
    fresh probationary period as having no existing licence. -/
theorem am_starts_fresh (d : Date) (c : Category) (test : Bool) (duration : Nat) (hc : c ≠ .AM) :
    probationEnd d c test .onlyAM duration = probationEnd d c test .none duration := by
  simp [probationEnd, hc]

end EuLaw.Transport.AccompaniedDriving
