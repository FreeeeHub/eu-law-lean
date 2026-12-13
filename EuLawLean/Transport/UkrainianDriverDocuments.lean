import EuLawLean.Institutions.Population2026
import EuLawLean.Migration.TemporaryProtection
import EuLawLean.Transport.DriverQualification
import EuLawLean.Time.Reg1182_71

/-!
# Ukrainian driving licences and professional qualifications

Regulation (EU) 2022/1280, OJ L 195, 22 July 2022, p. 13. The original remains applicable
on 13 December 2026: <https://eur-lex.europa.eu/eli/reg/2022/1280/oj/eng>.
Commission Notice C/2025/988, section 4, explains the obsolete printed suffix:
<https://eur-lex.europa.eu/eli/C/2025/988/oj/eng>. The professional qualification
reference is now read through the codification in Directive (EU) 2022/2561.
The collective protection period is taken from the Council extension decisions, most
recently <https://eur-lex.europa.eu/eli/dec_impl/2026/1912/2026-08-04/eng>.
The individual's actual protection grant, territorial restrictions, Ukrainian rights,
authority findings, national choices and actual issuance are inputs. Eligibility for
protection is determined by the competent authority. Dates are inclusive civil dates.
-/

namespace EuLaw.Transport.UkrainianDriverDocuments

open EuLaw.Time EuLaw.Institutions EuLaw.Transport.DrivingLicences
open EuLaw.Migration.TemporaryProtection (ukraineEndOn)
open EuLaw.Transport.DriverQualification (Sector)

/-- Art. 9(1). Fifth day following publication in the Official Journal. -/
def inForce : Date := OfficialJournal.entryIntoForce ⟨2022, 7, 22⟩ (some (.nthDayFollowing 5))

/-- Art. 9(2). The EU scheme ends the day after the collective protection period ends.
The published schedule assumes no earlier Council termination under Directive 2001/55,
Art. 6. The optional date is the last protected day under such a termination. -/
def appliesOn (day : Date) (earlyEnd : Option Date := none) : Bool :=
  decide (day.Valid ∧ inForce ≤ day ∧ day ≤ ukraineEndOn day) &&
    earlyEnd.all (fun last => decide (last.Valid ∧ day ≤ last))

/-- Arts. 1, 3(1), 4(1), 6(1). A grant is temporary protection with a temporary
residence permit, or adequate national protection under the Directive and Decision
2022/382. The State is the current protection State. Dates delimit the actual continuous
individual protection episode and may span a move between Member States. -/
structure Protection where
  state : MemberState
  firstDay : Date
  lastDay : Date
  earlyCollectiveEnd : Option Date := none
  deriving Repr

/-- Arts. 1, 9. Individual protection cannot extend the operation of the Regulation. -/
def Protection.active (p : Protection) (day : Date) : Bool :=
  appliesOn day p.earlyCollectiveEnd &&
    decide (p.firstDay.Valid ∧ p.lastDay.Valid ∧ p.firstDay ≤ day ∧ day ≤ p.lastDay)

/-- Art. 5. A Ukrainian extension covering this document. The two notification dates are the actual
official communications to the Commission and the Member States. An open-ended
extension requires a current finding that the decision applies on the assessment day. -/
structure Extension where
  applicableOnDay : Bool
  commissionNotified : Option Date
  statesNotified : Option Date
  deriving Repr

/-- Art. 5. The recognition duty requires both official notifications. -/
def Extension.effective (e : Extension) (day : Date) : Bool :=
  let communicated := fun (d : Date) => decide (d.Valid ∧ d ≤ day)
  e.applicableOnDay && e.commissionNotified.any communicated && e.statesNotified.any communicated

/-- Arts. 2 and 5. The underlying Ukrainian validity period, as found on the document
or by the verifying authority. No original expiry denotes an indefinite licence.
`otherwiseValid` excludes withdrawal and other defects independent of expiry. -/
structure UkrainianValidity where
  issued : Date
  expiry : Option Date
  otherwiseValid : Bool := true
  extension : Option Extension := none
  deriving Repr

/-- Art. 5. Only expiry strictly after 31 December 2021 can use the notified extension
route. An ordinary document remains valid through its original expiry date. -/
def UkrainianValidity.validOn (v : UkrainianValidity) (day : Date) : Bool :=
  decide (v.issued.Valid ∧ day.Valid ∧ v.issued ≤ day) && v.otherwiseValid &&
    v.expiry.all (fun last => decide (last.Valid ∧ v.issued ≤ last) &&
      (decide (day ≤ last) || (decide ((⟨2021, 12, 31⟩ : Date) < last) &&
        v.extension.any (fun e => e.effective day))))

/-- Art. 2. A licence proves the listed rights under Ukrainian law. A professional
card certifies a driver in scope of the Association Agreement implementing legislation
for international goods or passenger transport. Other evidence is outside Art. 2. -/
inductive Kind where
  | licence (rights : List Category)
  | internationalCard (sector : Sector)
  | other
  deriving Repr

/-- Art. 7. These are inspection findings. The electronic route requires all three
checks. A paper document can also be the subject of a consultation. -/
inductive Format where
  | paper
  | electronic (authenticity integrity validity : Bool)
  deriving Repr

/-- Art. 7. Outcomes of consulting Ukraine about the rights claimed. -/
inductive Reply where
  | notConsulted | confirmed | negative | noAnswer
  deriving DecidableEq, Repr

structure UkrainianDocument where
  kind : Kind
  validity : UkrainianValidity
  format : Format := .paper
  reply : Reply := .notConsulted
  seriousAuthenticityDoubtsEndangeringRoadSafety : Bool := false
  deriving Repr

/-- Arts. 3, 5 and 7. The result distinguishes mandatory treatment, discretion to refuse,
and absence of entitlement under this Regulation. -/
inductive Treatment where
  | accepted | refusalPermitted | unavailable
  deriving DecidableEq, Repr

/-- Art. 7. Applied to Ukrainian documents for recognition and professional issuance.
A negative or absent reply together with serious authenticity doubts suggesting danger
permits refusal. Failure to verify an electronic document precludes applying the Regulation. -/
def UkrainianDocument.evidence (d : UkrainianDocument) (day : Date) : Treatment :=
  let checkable := match d.format with
    | .paper => true
    | .electronic a i v => a && i && v
  let covered := match d.kind with
    | .other => false
    | _ => true
  if !covered || !checkable || !d.validity.validOn day then .unavailable
  else if (d.reply == .negative || d.reply == .noAnswer) &&
    d.seriousAuthenticityDoubtsEndangeringRoadSafety then .refusalPermitted
  else .accepted

/-- Art. 7. Whether the inspection admits the document, including the actual exercise
of the discretionary refusal. -/
def Treatment.admitted (t : Treatment) (usesRefusal : Bool) : Bool :=
  t == .accepted || (t == .refusalPermitted && !usesRefusal)

/-- Art. 3(1). Recognition throughout the Union of the Ukrainian licence for a
specific category. Recognition and a territorial restriction on driving are separate. -/
def licenceRecognition (p : Protection) (day : Date) (d : UkrainianDocument)
    (category : Category) : Treatment :=
  match d.kind with
  | .licence rights =>
    if p.active day && rights.contains category then d.evidence day else .unavailable
  | _ => .unavailable

/-- Art. 3(1). The State of driving may apply its own restriction, suspension,
withdrawal or cancellation on its territory. -/
def mayDrive (p : Protection) (day : Date) (d : UkrainianDocument) (category : Category)
    (usesRefusal locallyBarred : Bool) : Bool :=
  (licenceRecognition p day d category).admitted usesRefusal && !locallyBarred

/-- Art. 3(2). Additional documents which an authority may ask a protected holder
of a valid Ukrainian driving licence to produce. A request to verify identity is optional. -/
inductive AdditionalDocument where
  | passport | temporaryResidence | otherAdequateIdentity | certifiedTranslation | internationalPermit
  deriving DecidableEq, Repr

def identityRequestPermitted : AdditionalDocument → Bool
  | .passport | .temporaryResidence | .otherAdequateIdentity => true
  | .certifiedTranslation | .internationalPermit => false

/-- Art. 4(4). The competent authority or its designated body conducts the concluding
test in a designated testing facility in one of the three prescribed forms. -/
inductive TestMode where
  | written | oral | computer | other
  deriving DecidableEq, Repr

structure ComplementaryTraining where
  totalMinutes : Nat
  individualDrivingMinutes : Nat
  knowledgeVerified : Bool
  concludedWithTest : Bool
  testMode : TestMode
  authorisedTester : Bool
  designatedFacility : Bool
  deriving Repr

/-- Art. 4(4). 35 to 60 hours inclusive, with at least 2.5 hours of individual driving
within the total. Compulsory periodic training can supply these hours. Knowledge is
assessed against Annex I, Section 1, with emphasis on Regulation 561/2006. -/
def ComplementaryTraining.sufficient (c : ComplementaryTraining) : Bool :=
  decide (2100 ≤ c.totalMinutes ∧ c.totalMinutes ≤ 3600 ∧ 150 ≤ c.individualDrivingMinutes ∧
    c.individualDrivingMinutes ≤ c.totalMinutes) &&
    c.knowledgeVerified && c.concludedWithTest && c.testMode != .other &&
    c.authorisedTester && c.designatedFacility

/-- Art. 4(1) and (5). Loss or theft of the original card requires a verified valid
Ukrainian CPC in the relevant sector and a check of non-possession of a corresponding
temporary document from another State. The verifying State must be the protection State. -/
inductive CardEvidence where
  | presented (card : UkrainianDocument)
  | declaredLostOrStolen (sector : Sector) (cpc : UkrainianValidity) (verifiedBy : MemberState)
      (validCpcConfirmed noOtherStateDocumentHeld : Bool)
  deriving Repr

/-- Art. 4(1), (5) and Art. 5. A Ukrainian licence by itself does not prove a CPC. -/
def CardEvidence.sectorOn (e : CardEvidence) (p : Protection) (day : Date)
    (usesRefusal : Bool) : Option Sector :=
  match e with
  | .presented d =>
    match d.kind with
    | .internationalCard sector => if (d.evidence day).admitted usesRefusal then some sector else none
    | _ => none
  | .declaredLostOrStolen sector cpc state verified noOther =>
    if state == p.state && verified && noOther && cpc.validOn day then some sector else none

/-- Arts. 4(1), 6(2). Field and side on the licence/card, or the remarks section of
the Article 5 driver attestation under Regulation 1072/2009. -/
inductive Carrier where
  | qualificationOnLicence | qualificationCard | goodsAttestation | replacementLicence
  deriving DecidableEq, Repr

def Carrier.mark (carrier : Carrier) : String × String :=
  match carrier with
  | .qualificationOnLicence => ("95.01", "licence, side 2, field 12")
  | .qualificationCard => ("95.01", "card, side 2, field 10")
  | .goodsAttestation => ("95.01", "driver attestation, remarks")
  | .replacementLicence => ("99.01", "licence, field 12")

/-- Art. 4(1), (3)-(6). Inputs at issuance. `euLicenceIssuedBy` means an existing
Union-model licence. The attestation issuer is the State of establishment of the haulier
for a qualifying attestation under Regulation 1072/2009, Art. 5(2). -/
structure ProfessionalRequest where
  applicant : Protection
  requested : Bool
  evidence : CardEvidence
  specificSector : Sector
  training : ComplementaryTraining
  euLicenceIssuedBy : Option MemberState
  fitnessExamPassed : Bool
  trainingRulesNotifiedBeforeIssue : Bool
  /-- Art. 4(4), recital 8: the compulsory duration actually prescribed in the relevant
      national implementation, treated as a minimum within the Union limits. -/
  nationalTrainingMinutes : Nat := 2100
  qualifyingAttestationIssuer : Option MemberState := none
  usesDiscretionaryRefusal : Bool := false
  deriving Repr

/-- Art. 4(1), (4)-(6). National rules implementing the training must be notified
before issuing a qualification card or marking a licence. The notification sentence
specifies those two carriers. For the goods attestation the issuing State shall mark
a qualifying attestation once the conditions hold for a presented card. For a lost
or stolen card, paragraph 5 empowers the verifying protection State to decide
whether to mark the licence or attestation, following the other procedures. -/
inductive Issuance where
  | unavailable | mayIssue | mustMarkAttestation
  deriving DecidableEq, Repr

def professionalIssue (r : ProfessionalRequest) (day : Date) (state : MemberState)
    (carrier : Carrier) : Issuance :=
  let sector := r.evidence.sectorOn r.applicant day r.usesDiscretionaryRefusal
  let requestNeeded := match carrier, r.evidence with
    | .goodsAttestation, .presented _ => false
    | _, _ => true
  if !r.applicant.active day || (requestNeeded && !r.requested) || sector != some r.specificSector ||
    !r.training.sufficient || !decide (2100 ≤ r.nationalTrainingMinutes ∧
      r.nationalTrainingMinutes ≤ r.training.totalMinutes) then .unavailable
  else match carrier with
    | .replacementLicence => .unavailable
    | .qualificationOnLicence =>
      if state == r.applicant.state && r.euLicenceIssuedBy == some state &&
        r.trainingRulesNotifiedBeforeIssue then .mayIssue else .unavailable
    | .qualificationCard =>
      if state == r.applicant.state && r.trainingRulesNotifiedBeforeIssue &&
        (r.euLicenceIssuedBy.isSome || r.fitnessExamPassed) then .mayIssue else .unavailable
    | .goodsAttestation =>
      if r.specificSector != .goods || r.qualifyingAttestationIssuer != some state ||
        !(r.euLicenceIssuedBy.isSome || r.fitnessExamPassed) then .unavailable
      else match r.evidence with
        | .presented _ => .mustMarkAttestation
        | .declaredLostOrStolen .. =>
          if state == r.applicant.state then .mayIssue else .unavailable

/-- Art. 6(1)-(4). The positive check establishes category-specific existing and
unrestricted Ukrainian rights and no previous Art. 6 licence from another Member
State. A refusal after a completed adverse check differs from inability to verify. -/
inductive RightsCheck where
  | verified (validity : UkrainianValidity) (rights : List Category) (noOtherStateAlreadyIssued : Bool)
  | impossible | adverse
  deriving Repr

/-- Art. 6(2),(4). A national-only document must differ from the Union model. -/
inductive Replacement where
  | unavailable | unionModel | differentNationalModel
  deriving DecidableEq, Repr

/-- Art. 6. A category-specific replacement at the holder's request in the protection
State following a declaration of loss or theft. This returns the permitted route; actual
issuance is discretionary. National-only conditions include any mandatory domestic checks. -/
def replacementRoute (p : Protection) (day : Date) (state : MemberState)
    (requestedAndLossOrTheftDeclared : Bool) (check : RightsCheck) (category : Category)
    (lightExamRequired examPassed domesticIssueLawful : Bool) : Replacement :=
  if !p.active day || state != p.state || !requestedAndLossOrTheftDeclared then .unavailable
  else match check with
    | .impossible => if domesticIssueLawful then .differentNationalModel else .unavailable
    | .adverse => .unavailable
    | .verified validity rights noOther =>
      if validity.validOn day && rights.contains category && noOther &&
        (!(groupTwo category || lightExamRequired) || examPassed) then .unionModel else .unavailable

/-- Art. 4(3),(7), Art. 6(3),(5). Sight of a lawfully issued temporary document is a
finding. Its issuer and issue date are known. A professional mark also expires with
the underlying driving licence; an individual protection end applies to all routes.
An indefinite underlying licence is represented by `none`. -/
structure Issued where
  state : MemberState
  issueDay : Date
  form : Carrier
  underlyingLicenceExpiry : Option Date := none
  qualifiedSector : Option Sector := none
  licensedCategories : List Category := []
  printed2025Suffix : Bool := false
  deriving Repr

/-- Art. 4(2)-(3),(7), Art. 6(3),(5), Commission Notice C/2025/988 section 4. In all
Member States, a 95.01 document proves initial qualification; 99.01 evidences driving
rights only. For a lawfully issued document its pre-2025 printed suffix has no effect. -/
def Issued.recognised (doc : Issued) (p : Protection) (day : Date) : Bool :=
  p.active day && p.active doc.issueDay && decide (doc.issueDay ≤ day) &&
    (doc.form == .replacementLicence ||
      doc.underlyingLicenceExpiry.all (fun last => decide (last.Valid ∧ day ≤ last)))

/-- Art. 4(1)-(2). Record an actual authorised issue or marking. Being eligible for
a discretionary document is insufficient without actual issuance. A permanent
underlying licence has no expiry. -/
def issuedQualification? (r : ProfessionalRequest) (day : Date) (state : MemberState)
    (carrier : Carrier) (underlyingExpiry : Option Date) (actuallyIssued : Bool) : Option Issued :=
  if !actuallyIssued || professionalIssue r day state carrier == .unavailable ||
    !underlyingExpiry.all (fun last => decide (last.Valid ∧ day ≤ last)) then none
  else some { state, issueDay := day, form := carrier, underlyingLicenceExpiry := underlyingExpiry,
              qualifiedSector := some r.specificSector,
              printed2025Suffix := decide (day < (⟨2025, 2, 13⟩ : Date)) }

/-- Art. 4(2)-(3). Proof of initial qualification is sector-specific. A recognition
decision for an ordinary driving licence does not prove a professional qualification. -/
def Issued.provesQualification (doc : Issued) (p : Protection) (day : Date) (sector : Sector) : Bool :=
  doc.recognised p day && doc.form != .replacementLicence && doc.qualifiedSector == some sector &&
    (doc.form != .goodsAttestation || sector == .goods)

/-- Art. 6(2)-(3). A verified, actually issued 99.01 document evidences the recorded
categories. Territorial restrictions remain a separate check on the right to drive. -/
def Issued.provesReplacedRight (doc : Issued) (p : Protection) (day : Date)
    (category : Category) : Bool :=
  doc.form == .replacementLicence && doc.recognised p day && doc.licensedCategories.contains category

/-- Art. 6(4)-(5). A different national model is confined to the issuing territory and
becomes void at the collective end. The protection State is assessed at issue.
Its continuing validity under domestic law is a separate finding. -/
def nationalReplacementUsable (p : Protection) (issued day : Date) (issuer drivingIn : MemberState)
    (nationallyValid : Bool) : Bool :=
  issuer == p.state && issuer == drivingIn && p.active issued && appliesOn day p.earlyCollectiveEnd &&
    decide (issued ≤ day) && nationallyValid

/-- Arts. 4(3), 6(3). The holder must be adequately informed of the actual
limitation. The 2025 Commission guidance recommends omitting the obsolete date
when marking the code. These are separate from continued recognition of old documents. -/
def issueCommunication (d : Issued) (holderAdequatelyInformed : Bool) : Bool × Bool :=
  (holderAdequatelyInformed, d.printed2025Suffix == decide (d.issueDay < (⟨2025, 2, 13⟩ : Date)))

/-- Art. 7. The authority must take all appropriate preventive measures; a consultation
may be made at any time. An optional refusal requires the two specified grounds.
The last argument concerns refusal on this particular ground, independently of other
lawful grounds such as an established expiry. -/
def preventionComplies (d : UkrainianDocument) (day : Date)
    (allAppropriateMeansUsed refusedOnConsultationGround : Bool) : Bool :=
  allAppropriateMeansUsed && (!refusedOnConsultationGround || d.evidence day == .refusalPermitted)

/-- Art. 8. The Commission reports to both Parliament and Council every six months
from entry. Period zero nominally ends six months after entry; the calendar always
remains anchored to the entry date. -/
def reportingAnniversary (period : Nat) : Date := inForce.addMonths (6 * (period + 1))

/-- Art. 8. Latest reporting date in days since the calendar epoch, with the working-day
rule of Regulation 1182/71, Art. 3(4). Holidays are those of the reporting institution. -/
def reportingDeadline (period : Nat) (holidays : List Date := []) : Nat :=
  EuLaw.Time.Reg1182_71.nextWorkingDay holidays (reportingAnniversary period).toDays

/-- Art. 8. The report concerns implementation and mainly uses the information supplied
by Member States. Its period of reference is given separately from its communication date. -/
def reportComplete (period : Nat) (sent : Date) (holidays : List Date)
    (informedParliament informedCouncil aboutImplementation mainlyStateInformation : Bool) : Bool :=
  let start := inForce.addMonths (6 * period)
  appliesOn start && decide (sent.Valid ∧ start < sent ∧ sent.toDays ≤ reportingDeadline period holidays) &&
    informedParliament && informedCouncil && aboutImplementation && mainlyStateInformation

/-- Art. 4(4). Any accepted course contains at least 150 minutes of individual driving. -/
theorem training_individual_minimum (c : ComplementaryTraining) (h : c.sufficient = true) :
    150 ≤ c.individualDrivingMinutes := by
  simp [ComplementaryTraining.sufficient] at h
  omega

/-- Art. 6(2). An EU model for a heavy category requires a successful examination
even when the State does not require examinations for light categories. -/
theorem heavy_without_exam (p : Protection) (d : Date) (s : MemberState)
    (request : Bool) (v : UkrainianValidity) (rights : List Category) (noOther : Bool)
    (c : Category) (heavy : groupTwo c = true) (light native : Bool) :
    replacementRoute p d s request (.verified v rights noOther) c light false native =
      .unavailable := by
  simp [replacementRoute, heavy]

/-- Art. 4(7) and Art. 6(5). When the scheme has ended, neither temporary Union
code can be used, even if an individual permit or underlying licence runs longer. -/
theorem expired_scheme_invalidates (doc : Issued) (p : Protection) (day : Date)
    (stopped : appliesOn day p.earlyCollectiveEnd = false) : doc.recognised p day = false := by
  simp [Issued.recognised, Protection.active, stopped]

/-- Art. 3(1). A territorial suspension always precludes driving under this route. -/
theorem locally_barred (p : Protection) (day : Date) (d : UkrainianDocument) (c : Category)
    (refuses : Bool) : mayDrive p day d c refuses true = false := by simp [mayDrive]

/-- Arts. 4(3), 6(3). Removing the obsolete suffix never changes recognition. -/
theorem printed_suffix_irrelevant (d : Issued) (p : Protection) (day : Date) :
    ({ d with printed2025Suffix := true }).recognised p day =
    ({ d with printed2025Suffix := false }).recognised p day := rfl

/-- Art. 6(1),(4). Where verification fails, the authority cannot issue the Union model. -/
theorem impossible_never_union (p : Protection) (d : Date) (s : MemberState)
    (requested : Bool) (c : Category) (light pass natLaw : Bool) :
    replacementRoute p d s requested .impossible c light pass natLaw ≠ .unionModel := by
  simp [replacementRoute]
  split <;> simp_all
  split <;> decide

end EuLaw.Transport.UkrainianDriverDocuments
