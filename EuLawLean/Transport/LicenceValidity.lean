import EuLawLean.Transport.DrivingLicences
import EuLawLean.Transport.DriverQualification

/-!
# Driving licences under the 2025 recast: commencement, age, renewal and validity

[Directive (EU) 2025/2205](https://eur-lex.europa.eu/eli/dir/2025/2205/oj/eng), OJ L,
5 November 2025. As at 13 December 2026 CELLAR serves the original English text.
[Directive (EU) 2025/2206](https://eur-lex.europa.eu/eli/dir/2025/2206/oj/eng), Art. 1,
adds Arts. 15a to 15g and changes Arts. 1, 2, 22 to 24 concerning cross-border
disqualifications. Those mechanisms are outside scope. The recast is in force but its
national measures have staggered application dates; see the Commission's
[implementation strategy](https://transport.ec.europa.eu/document/download/1b275ec6-5f1c-4a8f-9c52-7bd3cd03ae0b_en).

The category identifiers, light/heavy distinction and calendar anniversaries are reused from
the predecessor. Dates are valid civil dates; anniversaries clip to month end. The functions
assess the specified limb of the licence decision. Existing entitlements, national rules,
competence, prior training, and individual health findings are facts, not inferred from age.
-/

namespace EuLaw.Transport.LicenceValidity

open EuLaw.Time
open EuLaw.Transport.DrivingLicences (Category)
open EuLaw.Transport.DriverQualification (Qualification)

/-- Art. 31: the twentieth day following publication on 5 November 2025. -/
def entryIntoForce : Date := ⟨2025, 11, 25⟩

theorem entry_from_publication :
    EuLaw.Institutions.OfficialJournal.entryIntoForce ⟨2025, 11, 5⟩ (some .twentiethDay) =
    entryIntoForce := by decide

/-- Art. 29(1)-(3): the three transposition and application timetables. -/
inductive Provision where | ordinary | alternativeFuelEquivalences | accompanied
  deriving DecidableEq, Repr

/-- Art. 29: last date for adopting and publishing national measures. -/
def Provision.transposeBy : Provision → Date
  | .alternativeFuelEquivalences => DrivingLicences.art6_4cRepealDate
  | _ => ⟨2028, 11, 26⟩

/-- Arts. 29 and 30: beginning of the EU-mandated application period. Arts. 9(2)(j),(k)
    replace the earlier fuel provision; Art. 17 operates during the final predecessor year. -/
def Provision.appliesFrom : Provision → Date
  | .ordinary => DrivingLicences.repealDate
  | .alternativeFuelEquivalences => DrivingLicences.art6_4cRepealDate
  | .accompanied => ⟨2028, 11, 26⟩

/-- Art. 29: the required application date has been reached. -/
def Provision.applies (p : Provision) (day : Date) : Bool := decide (p.appliesFrom ≤ day)

/-- Art. 29(1)-(4): national adoption and publication by the deadline; immediate notice,
    reference in or accompanying official publication, and communication of main national texts. -/
def transpositionOK (p : Provision) (adopted published : Date) (immediatelyInformed
    referenceInOrWithPublication mainTextsCommunicated : Bool) : Bool :=
  decide (adopted ≤ published ∧ published ≤ p.transposeBy) && immediatelyInformed &&
    referenceInOrWithPublication && mainTextsCommunicated

/-- Art. 30: separate repeal dates and correlation of references under Annex VII. -/
inductive Predecessor where | directive2006 | oldAlternativeFuelRule | chipRegulation2012
  deriving DecidableEq, Repr

/-- Art. 30(1),(2): date from which the predecessor reference is read through the correlation
    table. The content of the individual table entries is outside this calculation. -/
def Predecessor.repealedOn : Predecessor → Date
  | .oldAlternativeFuelRule => DrivingLicences.art6_4cRepealDate
  | _ => DrivingLicences.repealDate

/-- Art. 32: the directive is addressed to the Member States. -/
def addressees : List String := ["Member States"]

/-- Art. 7(1): minimum age for the ordinary Union route. A heavy tricycle and a motorcycle
    have separate category A ages. A full CPC is the Art. 6(1) CPC, an accelerated one the
    Art. 6(2) CPC under Directive 2022/2561. Separate national exceptions are outside this figure. -/
def ordinaryMinAge (category : Category) (heavyTricycle : Bool) (cpc : Option Qualification) : Nat :=
  match category, cpc with
  | .A, _ => if heavyTricycle then 21 else 20
  | .C, some .full | .CE, some .full => 18
  | .D, some _ | .DE, some _ => 21
  | c, _ => DrivingLicences.minAge DrivingLicences.defaultAges c

/-- Art. 7(1)(c)(i): for category A motorcycles two years of A2 experience are required;
    direct access from 24 depends on the waiver being available. -/
def ordinaryAgeOK (category : Category) (age yearsOnA2 : Nat) (heavyTricycle waiverAt24 : Bool)
    (cpc : Option Qualification) : Bool :=
  decide (ordinaryMinAge category heavyTricycle cpc ≤ age) &&
    (category != .A || heavyTricycle || 2 ≤ yearsOnA2 || (waiverAt24 && 24 ≤ age))

/-- Arts. 6(1)(c)(i), 7(2)(b) and 9(4)(c): optional, issuing-territory B1 for category B
    vehicles capped by technical means at 45 km/h, up to 2 500 kg. The national route normally
    starts at 16; lowering its minimum to 15 requires the Commission's prior agreement. -/
def youthB1AgeAndVehicleOK (age nationalMinimum : Nat) (massKg speedKmh : Rat)
    (limitedB1Introduced inIssuingState categoryBVehicle speedTechnicallyLimited commissionAgreed : Bool) : Bool :=
  limitedB1Introduced && inIssuingState && categoryBVehicle && speedTechnicallyLimited &&
    decide (0 < massKg ∧ massKg ≤ 2500 ∧ 0 < speedKmh ∧ speedKmh ≤ 45 ∧
      nationalMinimum ≤ age ∧ age < 21) &&
    ((nationalMinimum == 15 && commissionAgreed) || (16 ≤ nationalMinimum && nationalMinimum ≤ 18))

/-- Art. 7(2)(d),(4), 17(5): a national B or BE route can start at 17 independently of
    the Union accompanied scheme. A host may recognise this under-age entitlement. -/
def nationalCarAgeRecognised (category : Category) (age : Nat)
    (issuerReducedAge inIssuingState hostRecognises : Bool) : Bool :=
  (category == .B || category == .BE) && issuerReducedAge && age == 17 &&
    (inIssuingState || hostRecognises)

/-- Art. 9(2)(j),(k): vehicle and trailer facts for the early alternative-fuel equivalences.
    Masses are the maximum authorised masses. The B-trailer qualification is completion of
    the applicable training, test or both under Art. 6(1)(c)(ii). -/
structure AlternativeFuelVehicle where
  approvedUnder2018_858 : Bool
  whollyOrPartlyAlternativeFuel : Bool
  tractorKg : Rat
  motorCaravan : Bool
  trailer : Bool
  combinationKg : Rat
  trailerO1orO2 : Bool
  bTrailerQualification : Bool
  deriving Repr

/-- Art. 9(2)(j),(k) and Art. 29(2): two years from first issue of the corresponding B or BE
    category, with recognition starting in 2027. The exclusion of motor caravans and the
    5 000 kg combination ceiling are in point (j); point (k) instead specifies O1 or O2. -/
def fuelEquivalence (category : Category) (firstIssued day : Date) (v : AlternativeFuelVehicle) : Bool :=
  Provision.alternativeFuelEquivalences.applies day &&
    decide (DrivingLicences.expiry firstIssued 2 ≤ day ∧ 3500 < v.tractorKg ∧ v.tractorKg ≤ 4250) &&
    v.approvedUnder2018_858 && v.whollyOrPartlyAlternativeFuel && match category with
      | .B => !v.motorCaravan && (!v.trailer || (v.bTrailerQualification && v.combinationKg ≤ 5000))
      | .BE => v.trailer && v.trailerO1orO2
      | _ => false

/-- Art. 10(2): national decision to use ten years for light categories requires national law
    authorising the licence as personal ID. The default is fifteen; heavy categories get five. -/
def validityYears (category : Category) (validAsNationalID stateUsesTenYears : Bool) : Nat :=
  if DrivingLicences.groupTwo category then 5
  else if validAsNationalID && stateUsesTenYears then 10 else 15

/-- Art. 10(2): grounds supplied for an individual shorter administrative term.
    The senior ground requires residence in the issuing State, age at least 65 at renewal
    and more frequent medical checks, self-assessments or other specific measures. -/
structure Grounds where
  noviceSafetyMeasures : Bool := false
  moreFrequentIndividualChecksOrSpecificMeasuresNecessary : Bool := false
  temporaryResidencePermitOrProtection : Bool := false
  residentHere : Bool := false
  seniorMoreFrequentMeasures : Bool := false
  deriving Repr

/-- Art. 10(2): the senior ground only applies upon renewal. The separate individual
    grounds may apply on issue as well. A mere birthday cannot reduce an existing licence. -/
def Grounds.permitShortening (g : Grounds) (renewal atLeast65 : Bool) : Bool :=
  g.noviceSafetyMeasures || g.moreFrequentIndividualChecksOrSpecificMeasuresNecessary ||
    g.temporaryResidencePermitOrProtection ||
    (renewal && g.residentHere && atLeast65 && g.seniorMoreFrequentMeasures)

/-- Art. 10(2) and Art. 6(1)(c)(i): an ordinary licence or the specific B1 licence
    marked 60.03 which expires at age 21 and cannot be renewed. -/
inductive LicenceKind where | ordinary (category : Category) | limitedB1
  deriving DecidableEq, Repr

/-- Art. 10(2): assess the proposed expiry on issue or renewal. An ordinary licence can
    be shortened only on an applicable ground. A validly issued special B1 licence has
    the mandatory expiry even if the time left until age 21 is just one day. Chip/QR
    condition and the number of devices displaying one credential have no bearing on the term. -/
def validityTermOK (kind : LicenceKind) (decision birth proposedExpiry : Date)
    (renewal validAsID tenYearsChosen : Bool) (g : Grounds) : Bool :=
  match kind with
  | .limitedB1 =>
      !renewal && decide (birth ≤ decision ∧ decision < DrivingLicences.expiry birth 21) &&
        proposedExpiry == DrivingLicences.expiry birth 21
  | .ordinary c =>
      let standard := DrivingLicences.expiry decision (validityYears c validAsID tenYearsChosen)
      proposedExpiry == standard ||
        (g.permitShortening renewal (decide (DrivingLicences.expiry birth 65 ≤ decision)) && decide (decision < proposedExpiry ∧ proposedExpiry < standard))

/-- Arts. 10(3), 20(3): on expiry the normal-residence State is competent, with an alternative
    on proof of six preceding months of study at application. Exceptionally, the issuing State
    may renew when establishment of normal residence cannot be proved. Normal residence here
    includes any Art. 20(2) diplomatic-service deemed residence established on the facts. The citizenship/language
    route of Art. 20(4) is confined to first issue of category B. -/
structure RenewalVenue where
  normalResidenceHere : Bool
  precedingStudyMonthsProven : Nat
  issuingState : Bool
  exceptionallyUnableToProveNormalResidence : Bool
  deriving Repr

/-- Art. 10(3)(b), Art. 20(3): the three permitted grounds of renewal jurisdiction. -/
def RenewalVenue.competent (v : RenewalVenue) : Bool :=
  v.normalResidenceHere || 6 ≤ v.precedingStudyMonthsProven ||
    (v.issuingState && v.exceptionallyUnableToProveNormalResidence)

/-- Art. 11(2),(3),(6): national choice for a light-category assessment. The national
    monitoring system follows a prior examination or self-assessment and reacts to significant
    changes; its operation and the Annex III requirements are supplied findings. -/
inductive FitnessRoute where | medical | selfAssessment | nationalSystem | bothAlternatives
  deriving DecidableEq, Repr

/-- Arts. 10(3)(a) and 11(2),(3),(6): record the evidence used at renewal. -/
structure FitnessEvidence where
  meetsMinimumStandards : Bool
  examinationCoveringAnnex : Bool
  requiredAnnexAssessmentsMet : Bool
  selfAssessmentCompleted : Bool := false
  qualifyingNationalSystem : Bool := false
  likelyConditionFoundViaAlternatives : Bool := false
  deriving Repr

/-- Arts. 10(3)(a) and 11(2),(3),(6): assess the fitness limb of renewal. A heavy category
    always requires examination. National light-category alternatives preserve independent
    Annex III checks and require medical examination when they disclose a likely condition.
    Applying Art. 11 to AM is a national choice. -/
def renewalFitnessOK (category : Category) (applyArt11ToAM : Bool) (route : FitnessRoute)
    (e : FitnessEvidence) : Bool :=
  e.meetsMinimumStandards && (if category == .AM && !applyArt11ToAM then true else
    e.requiredAnnexAssessmentsMet && (if DrivingLicences.groupTwo category then e.examinationCoveringAnnex
    else (match route with
      | .medical => e.examinationCoveringAnnex
      | .selfAssessment => e.selfAssessmentCompleted
      | .nationalSystem => e.qualifyingNationalSystem
      | .bothAlternatives => e.selfAssessmentCompleted && e.qualifyingNationalSystem) &&
      (!e.likelyConditionFoundViaAlternatives || e.examinationCoveringAnnex)))

/-- Arts. 10(2),(3), 11 and 29: decision on the fitness, venue and proposed term of a renewal
    at expiry under the recast. The supplied category and DOB concern the licence holder;
    other national conditions, disqualifications and verification duties are outside this test. -/
def renewalOK (kind : LicenceKind) (decision birth proposedExpiry : Date)
    (validAsID tenYearsChosen : Bool) (grounds : Grounds) (venue : RenewalVenue)
    (applyArt11ToAM : Bool) (route : FitnessRoute) (evidence : FitnessEvidence) : Bool :=
  Provision.ordinary.applies decision && venue.competent &&
    match kind with
    | .limitedB1 => false
    | .ordinary c => renewalFitnessOK c applyArt11ToAM route evidence &&
        validityTermOK kind decision birth proposedExpiry true validAsID tenYearsChosen grounds

/-- Art. 12(1)-(3): an extension of a licence which would otherwise expire during a crisis,
    or a further extension while that crisis persists. The maximum applies separately to
    each grant. Commission measures require duly justified imperative urgency and a crisis
    affecting at least two Member States, and may be limited to certain categories. -/
inductive ExtensionBasis where
  | national (dulyJustified : Bool)
  | commission (affectedStates : Nat) (justifiedImperativeUrgency implementingActCoversCategory : Bool)
  deriving Repr

/-- Art. 12(1),(3): a proposed extension and the conditions at its grant or renewal. -/
structure Extension where
  basis : ExtensionBasis
  applicableCrisis : Bool
  wouldOtherwiseExpire : Bool
  furtherGrant : Bool
  crisisPersists : Bool
  currentExpiry : Date
  newExpiry : Date
  deriving Repr

/-- Art. 12(1),(3) and Art. 29: legal grounds and duration for a national grant or an
    immediately applicable Commission implementing act adopted under Art. 26(3).
    The national notification and publication duties are assessed separately. -/
def Extension.permitted (e : Extension) (decision : Date) : Bool :=
  Provision.ordinary.applies decision && e.applicableCrisis && e.wouldOtherwiseExpire &&
    (!e.furtherGrant || e.crisisPersists) &&
    decide (e.currentExpiry < e.newExpiry ∧ e.newExpiry ≤ e.currentExpiry.addMonths 6) &&
    match e.basis with
    | .national justified => justified
    | .commission states urgent covers => decide (2 ≤ states) && urgent && covers

/-- Art. 12(2),(4): recognition of a valid extension. National grants are mutually
    recognised. A host may opt out of a Commission extension after informing the Commission
    if it is and is likely to remain unaffected by the difficulties, or has mitigated them
    with appropriate national measures. Publication and onward notices are separate duties. -/
def extensionRecognised (e : Extension) (decision : Date) (hostDecidesOptOut priorNotice
    unaffectedAndUnlikelyToBeAffected appropriateNationalMitigation : Bool) : Bool :=
  e.permitted decision && match e.basis with
    | .national _ => true
    | .commission .. => !(hostDecidesOptOut && priorNotice &&
        (unaffectedAndUnlikelyToBeAffected || appropriateNationalMitigation))

/-- Art. 12(2): the host's local opt-out option cannot defeat recognition of a valid
    national extension, including where the host would have satisfied the Commission-act
    opt-out conditions. -/
theorem national_extension_recognised (e : Extension) (d : Date) (j : Bool)
    (hb : e.basis = .national j) (valid : e.permitted d = true) (opt notice unaffected mitigated : Bool) :
    extensionRecognised e d opt notice unaffected mitigated = true := by
  simp [extensionRecognised, hb, valid]

/-- Arts. 6(1)(c)(i) and 10(2): the 60.03 entitlement cannot be renewed under any
    national identification, fitness or residence policy. -/
theorem limitedB1_never_renewed (decision birth expiry : Date) (id ten : Bool)
    (g : Grounds) (venue : RenewalVenue) (am : Bool) (route : FitnessRoute) (e : FitnessEvidence) :
    renewalOK .limitedB1 decision birth expiry id ten g venue am route e = false := by
  simp [renewalOK]

/-- Arts. 10(3)(a), 11(2),(3): a successful renewal of any heavy category requires a medical
    examination even where national law offers both alternatives for ordinary car licences. -/
theorem heavy_renewal_needs_exam (c : Category) (hc : DrivingLicences.groupTwo c = true)
    (am : Bool) (r : FitnessRoute) (e : FitnessEvidence)
    (h : renewalFitnessOK c am r e = true) : e.examinationCoveringAnnex = true := by
  cases c <;> simp_all [DrivingLicences.groupTwo, renewalFitnessOK]

end EuLaw.Transport.LicenceValidity
