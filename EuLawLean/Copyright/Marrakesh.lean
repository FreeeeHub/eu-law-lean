import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Copyright.OrphanWorks

/-!
# The Marrakesh instruments: Directive (EU) 2017/1564 and Regulation (EU) 2017/1563

Directive (EU) 2017/1564 of the European Parliament and of the Council of 13 September 2017
on certain permitted uses of certain works and other subject matter for the benefit of persons
who are blind, visually impaired or otherwise print-disabled (OJ L 242, 20.9.2017, p. 6), and
Regulation (EU) 2017/1563 of the same date on the cross-border exchange between the Union and
third countries of accessible format copies (OJ L 242, 20.9.2017, p. 1). Texts retrieved from
CELLAR on 10 December 2026 (<http://publications.europa.eu/resource/celex/32017L1564> and
`.../32017R1563`).

Status checked on CELLAR the same day: both in force (`resource_legal_in-force` 1, end of
validity 9999-12-31), never amended; the only consolidated versions are 02017L1564-20170920 and
02017R1563-20170920, the original texts. Art. 8 of the Directive amended Art. 5(3)(b) of
Directive 2001/29/EC (consolidated 02001L0029-20171010).

Review: the evaluation due by 11 October 2023 (Art. 10(1) of the Directive, Art. 7 of the
Regulation) was presented late, as COM(2025) 749 final of 11 December 2025 with SWD(2025) 406:
performance in line with expectations, no amendment proposed, and the Art. 3(6) option for
compensation schemes kept (criticised by the European Blind Union, January 2026). No amending
act or proposal exists as of 10 December 2026.

The Marrakesh Treaty (WIPO, 27 June 2013) entered into force on 30 September 2016; the Union
signed it on 30 April 2014 and deposited its instrument on 1 October 2018, the Treaty entering
into force for the Union (exclusive competence, CJEU Opinion 3/15 of 14 February 2017,
EU:C:2017:114) on 1 January 2019. There is no CJEU judgment interpreting the two acts.

Art. 7 of the Directive and Art. 6 of the Regulation refer to Directive 95/46/EC, now read as
references to the GDPR (Art. 94(2) of Regulation 2016/679).

## Modelled

* Art. 2 (both acts): works covered (writings, notation including sheet music, related
  illustrations, in any media including audio; protected and published or lawfully made
  available), beneficiary persons (points (a) to (d), regardless of other disabilities),
  authorised entities (both limbs; recital 13).
* Directive Art. 3(1): the acts permitted to a beneficiary person or a person acting on his
  behalf (making a copy) and to an authorised entity (making, communicating, making available,
  distributing, lending, on a non-profit basis); Art. 3(2) integrity, Art. 3(3) three-step test
  (an input), Art. 3(4) technological measures (Art. 6(4) first, third, fifth subparagraphs of
  Directive 2001/29/EC), Art. 3(5) no contractual override, Art. 3(6) and recital 14
  compensation schemes; recital 14: no prior check of commercial availability.
* Directive Art. 4: free circulation in the internal market.
* Art. 5 (both acts): obligations of authorised entities and information on request.
* Directive Art. 6: voluntary communication of authorised entities (no effect on the exception).
* Directive Art. 8 (Art. 5(3)(b) of Directive 2001/29/EC): optional national exception for other
  disabilities and works.
* Regulation Arts. 3 and 4: export to and import from third countries party to the Treaty;
  recital 7: imported copies circulate like Union copies.
* Dates: entry into force (Art. 12 Directive, Art. 8 Regulation), transposition (Art. 11),
  application of the Regulation (12 October 2018), reports (Art. 9, Art. 10, Art. 7 Reg).

## Assumptions

* Evaluative findings (lawful access, exclusive use, non-profit, integrity, three-step test,
  minimal harm) are Boolean inputs.
* National transposition is taken to be in place from the deadline, 11 October 2018 (late
  transposition and direct effect are not modelled).
* Treaty party status is a parameter `TreatyParties` (country to date of entry into force for
  it); `sampleParties` lists a few parties verified against WIPO notifications, it is not the
  full list. The 27 current Member States are taken from `OrphanWorks.memberStates`; the
  United Kingdom's transition period (2020) is not modelled.
* A compensation tariff is per copy and depends only on the work (recital 14: no more burdensome
  requirements for cross-border exchange, so the recipient plays no role).
-/

namespace EuLaw.Copyright.Marrakesh

open EuLaw.Time
open EuLaw.Copyright.OrphanWorks (Country isMemberState)

/-! ## Key dates -/

/-- Publication of both acts in OJ L 242 of 20 September 2017. -/
def published : Date := ⟨2017, 9, 20⟩

/-- Art. 12 of the Directive and Art. 8 of the Regulation: entry into force on the twentieth day
    following publication. -/
def entryIntoForce : Date := EuLaw.Institutions.OfficialJournal.entryIntoForce published none

/-- Art. 11(1) of the Directive: transposition deadline, 11 October 2018. -/
def transpositionDeadline : Date := ⟨2018, 10, 11⟩

/-- Art. 8, second paragraph, of the Regulation: applies from 12 October 2018. -/
def regulationApplication : Date := ⟨2018, 10, 12⟩

/-- Art. 9 of the Directive: report on other works and other disabilities, 11 October 2020. -/
def scopeReportDue : Date := ⟨2020, 10, 11⟩

/-- Art. 10(1) of the Directive and Art. 7 of the Regulation: evaluation, 11 October 2023. -/
def reviewDue : Date := ⟨2023, 10, 11⟩

/-- The evaluation report COM(2025) 749 final, 11 December 2025. -/
def reviewPresented : Date := ⟨2025, 12, 11⟩

/-- Entry into force of the Marrakesh Treaty (three months after 20 ratifications). -/
def treatyInForce : Date := ⟨2016, 9, 30⟩

/-- Entry into force of the Treaty for the Union, 1 January 2019. -/
def treatyInForceForUnion : Date := ⟨2019, 1, 1⟩

/-- National measures transposing the Directive apply (assumption: from the deadline). -/
def directiveApplies (d : Date) : Bool := decide (transpositionDeadline ≤ d)

/-- The Regulation applies. -/
def regulationApplies (d : Date) : Bool := decide (regulationApplication ≤ d)

/-! ## Works (Art. 2(1)) -/

/-- Forms of works and other subject matter. -/
inductive Form where
  | book
  | journal
  | newspaper
  | magazine
  | otherWriting
  /-- Notation, including sheet music. -/
  | notation
  /-- Illustrations (covered only when related to a covered writing). -/
  | illustration
  | film
  | musicRecording
  | software
  | visualArt
  deriving DecidableEq, Repr

/-- Media. "In any media, including in audio form such as audiobooks and in digital format". -/
inductive Medium where
  | print
  | audio
  | digital
  deriving DecidableEq, Repr

/-- A work or other subject matter. -/
structure Work where
  form : Form
  medium : Medium := .print
  /-- For illustrations: related to a writing or notation. -/
  relatedIllustration : Bool := false
  isProtected : Bool := true
  /-- Published or otherwise lawfully made publicly available. -/
  publiclyAvailable : Bool := true
  /-- The work is commercially available in an accessible format (recital 14: irrelevant). -/
  commerciallyAccessible : Bool := false
  /-- Protected by a technological measure. -/
  underTPM : Bool := false
  /-- Made available on demand under agreed contractual terms (Art. 6(4), fifth subparagraph,
      of Directive 2001/29/EC). -/
  onDemandContract : Bool := false
  deriving DecidableEq, Repr

/-- Art. 2(1): the form is within the definition. -/
def Form.covered (f : Form) (related : Bool) : Bool :=
  match f with
  | .book | .journal | .newspaper | .magazine | .otherWriting | .notation => true
  | .illustration => related
  | _ => false

/-- Art. 2(1): a work or other subject matter within the acts. -/
def covered (w : Work) : Bool :=
  w.form.covered w.relatedIllustration && w.isProtected && w.publiclyAvailable

/-! ## Beneficiary persons (Art. 2(2)) -/

/-- A natural person. -/
structure Person where
  /-- Point (a). -/
  blind : Bool := false
  /-- Point (b): a visual impairment that cannot be improved to substantially normal function. -/
  uncorrectableVisualImpairment : Bool := false
  /-- Point (c): a perceptual or reading disability (e.g. dyslexia, recital 7). -/
  perceptualOrReadingDisability : Bool := false
  /-- Points (b) and (c): as a result, unable to read printed works to substantially the same
      degree as a person without it. -/
  unableToReadSubstantiallySame : Bool := false
  /-- Point (d): due to a physical disability unable to hold or manipulate a book or to focus or
      move the eyes as normally acceptable for reading. -/
  physicalReadingInability : Bool := false
  /-- Any other disability (e.g. hearing). -/
  otherDisability : Bool := false
  deriving DecidableEq, Repr

/-- Art. 2(2): beneficiary person, regardless of any other disabilities. -/
def isBeneficiary (p : Person) : Bool :=
  p.blind ||
    ((p.uncorrectableVisualImpairment || p.perceptualOrReadingDisability) &&
      p.unableToReadSubstantiallySame) ||
    p.physicalReadingInability

/-! ## Authorised entities (Art. 2(4)) -/

/-- An entity serving print-disabled persons. -/
structure Entity where
  establishedIn : Country
  /-- First limb: authorised or recognised by the State to provide education, instructional
      training, adaptive reading or information access to beneficiary persons. -/
  authorisedOrRecognised : Bool := false
  /-- Provides those services to beneficiary persons. -/
  providesServices : Bool := true
  /-- On a non-profit basis. -/
  nonProfitBasis : Bool := true
  /-- Second limb: a public institution or non-profit organisation ... -/
  publicOrNonProfitOrg : Bool := false
  /-- ... providing the services as a primary activity, institutional obligation or as part of
      its public-interest missions. -/
  primaryActivityOrMission : Bool := false
  /-- Has communicated its name and contact details (Art. 6, voluntary). -/
  communicatedToCommission : Bool := false
  deriving DecidableEq, Repr

/-- Art. 2(4) (and Art. 2(c) of the Treaty for third-country entities): an authorised entity. -/
def isAuthorisedEntity (e : Entity) : Bool :=
  e.providesServices &&
    ((e.authorisedOrRecognised && e.nonProfitBasis) ||
      (e.publicOrNonProfitOrg && e.primaryActivityOrMission))

/-- An authorised entity established in a Member State. -/
def isUnionEntity (e : Entity) : Bool := isAuthorisedEntity e && isMemberState e.establishedIn

/-! ## Treaty parties -/

/-- Third countries party to the Marrakesh Treaty, with the date of entry into force for each. -/
structure TreatyParties where
  partyFrom : Country → Option Date

/-- `c` is a third country party to the Treaty on `d`. -/
def thirdCountryParty (tp : TreatyParties) (c : Country) (d : Date) : Bool :=
  !isMemberState c &&
    match tp.partyFrom c with
    | some f => decide (f ≤ d)
    | none => false

/-- A few parties, dates from WIPO notifications: Australia, Brazil, Canada and India among the
    first twenty (in force 30 September 2016), United States (notification No. 52, in force
    8 May 2019), United Kingdom (notification No. 75, in force 1 January 2021). Not exhaustive. -/
def sampleParties : TreatyParties where
  partyFrom
    | "AU" | "BR" | "CA" | "IN" => some treatyInForce
    | "US" => some ⟨2019, 5, 8⟩
    | "GB" => some ⟨2021, 1, 1⟩
    | _ => none

/-! ## Uses -/

/-- Who acts. -/
inductive Actor where
  | beneficiary (p : Person)
  /-- A person acting on behalf of (or assisting) a beneficiary (Art. 3(1)(a), recital 9). -/
  | onBehalf (helper : Person) (b : Person)
  | entity (e : Entity)
  deriving DecidableEq, Repr

/-- The acts of Art. 3(1). -/
inductive Act where
  | makeCopy
  | communicate
  | makeAvailable
  | distribute
  | lend
  deriving DecidableEq, Repr

/-- Acts disseminating an accessible format copy. -/
def Act.isDissemination : Act → Bool
  | .makeCopy => false
  | _ => true

/-- The person or entity receiving a copy. -/
inductive Recipient where
  | none
  | person (p : Person) (residence : Country)
  | entity (e : Entity)
  deriving DecidableEq, Repr

/-- Where the disseminated accessible format copy comes from. -/
inductive CopySource where
  /-- Made in a Member State under the national law transposing the Directive. -/
  | madeInUnion
  /-- Obtained under Art. 4 of the Regulation from a third-country authorised entity. -/
  | importedUnderRegulation
  /-- Any other copy (e.g. a commercial edition, an unlawful copy). -/
  | other
  deriving DecidableEq, Repr

/-- A use of a work. -/
structure Use where
  actor : Actor
  act : Act
  work : Work
  date : Date
  recipient : Recipient := .none
  /-- Lawful access to the work (Art. 3(1)(a), (b)). -/
  lawfulAccess : Bool := true
  /-- For the exclusive use of beneficiary persons. -/
  exclusiveUse : Bool := true
  /-- Dissemination on a non-profit basis (Art. 3(1)(b); recital 6 of the Regulation). -/
  nonProfit : Bool := true
  /-- Art. 3(2): the copy respects the integrity of the work, save required changes. -/
  respectsIntegrity : Bool := true
  /-- Art. 3(3): a special case, no conflict with normal exploitation, no unreasonable
      prejudice. -/
  threeStepTest : Bool := true
  source : CopySource := .madeInUnion
  /-- A contract term purports to exclude or limit the exception (Art. 3(5)). -/
  contractExcludes : Bool := false
  deriving DecidableEq, Repr

/-- A beneficiary person residing in a Member State or an authorised entity established in one. -/
def recipientInUnion : Recipient → Bool
  | .person p c => isBeneficiary p && isMemberState c
  | .entity e => isUnionEntity e
  | .none => false

/-- A beneficiary person or an authorised entity in a third country party to the Treaty. -/
def recipientInThirdParty (tp : TreatyParties) (d : Date) : Recipient → Bool
  | .person p c => isBeneficiary p && thirdCountryParty tp c d
  | .entity e => isAuthorisedEntity e && thirdCountryParty tp e.establishedIn d
  | .none => false

/-- Copies that may be disseminated within the Union (recital 7 of the Regulation). -/
def CopySource.usableInUnion : CopySource → Bool
  | .madeInUnion | .importedUnderRegulation => true
  | .other => false

/-- Art. 3(1)(a) and (b): who may make an accessible format copy. -/
def mayMakeCopy : Actor → Bool
  | .beneficiary p => isBeneficiary p
  | .onBehalf _ b => isBeneficiary b
  | .entity e => isUnionEntity e

/-- Art. 3(1)(b), only authorised entities disseminate. -/
def isUnionEntityActor : Actor → Bool
  | .entity e => isUnionEntity e
  | _ => false

/-- Directive Arts. 3 and 4: the use is permitted within the Union. -/
def permittedInUnion (u : Use) : Bool :=
  directiveApplies u.date && covered u.work && u.exclusiveUse && u.threeStepTest &&
    if u.act.isDissemination then
      isUnionEntityActor u.actor && u.nonProfit && u.source.usableInUnion &&
        recipientInUnion u.recipient
    else
      mayMakeCopy u.actor && u.lawfulAccess && u.respectsIntegrity

/-- Regulation Art. 3: export by a Union authorised entity, on a non-profit basis, of a copy made
    under the Directive, to a beneficiary person or authorised entity in a third country party. -/
def exportPermitted (tp : TreatyParties) (u : Use) : Bool :=
  regulationApplies u.date && covered u.work && u.exclusiveUse && u.threeStepTest &&
    u.act.isDissemination && isUnionEntityActor u.actor && u.nonProfit &&
    u.source == .madeInUnion && recipientInThirdParty tp u.date u.recipient

/-- The use is lawful without the rightholder's authorisation under either act. -/
def lawful (tp : TreatyParties) (u : Use) : Bool := permittedInUnion u || exportPermitted tp u

/-- An import under Art. 4 of the Regulation. -/
structure Import where
  /-- A beneficiary person or a Union authorised entity. -/
  importer : Recipient
  /-- The third-country entity that distributed, communicated or made the copy available. -/
  supplier : Entity
  work : Work
  date : Date
  /-- The copy was made available to beneficiary persons or authorised entities. -/
  suppliedToEligible : Bool := true
  deriving DecidableEq, Repr

/-- Regulation Art. 4: import from an authorised entity in a third country party. -/
def importPermitted (tp : TreatyParties) (i : Import) : Bool :=
  regulationApplies i.date && covered i.work && i.suppliedToEligible &&
    isAuthorisedEntity i.supplier && thirdCountryParty tp i.supplier.establishedIn i.date &&
    recipientInUnion i.importer

/-! ## Technological measures (Art. 3(4)) -/

/-- Art. 3(4) with Art. 6(4), first and fifth subparagraphs, of Directive 2001/29/EC: the
    rightholder must make available the means to benefit from the exception, unless the work is
    made available on demand under agreed contractual terms. -/
def tpmMeansRequired (w : Work) : Bool := w.underTPM && !w.onDemandContract

/-! ## Compensation schemes (Art. 3(6), recital 14) -/

/-- A national compensation scheme. -/
structure CompensationScheme where
  state : Country
  /-- Amount per accessible format copy, in euros. -/
  tariff : Work → Nat
  /-- Harm to the rightholder is minimal (no payment, recital 14). -/
  minimalHarm : Work → Bool := fun _ => false

/-- Art. 3(6): only authorised entities established in the scheme's Member State pay; never
    beneficiary persons nor entities in other Member States or third countries. -/
def compensationDue (s : CompensationScheme) (u : Use) : Nat :=
  match u.actor with
  | .entity e =>
    if isMemberState s.state && e.establishedIn == s.state && !s.minimalHarm u.work then
      s.tariff u.work
    else 0
  | _ => 0

/-! ## Obligations of authorised entities (Art. 5 of both acts) -/

/-- Art. 5(1): the practices an authorised entity must establish and follow. -/
structure Practices where
  /-- (a) disseminates only to beneficiary persons or authorised entities. -/
  onlyToEligible : Bool
  /-- (b) discourages unauthorised reproduction and dissemination. -/
  discouragesUnauthorised : Bool
  /-- (c) due care and records. -/
  dueCareAndRecords : Bool
  /-- (d) publishes how it complies. -/
  publishesCompliance : Bool
  /-- Second subparagraph: in full respect of data protection law. -/
  respectsDataProtection : Bool
  deriving DecidableEq, Repr

/-- Art. 5(1) complied with. -/
def Practices.compliant (p : Practices) : Bool :=
  p.onlyToEligible && p.discouragesUnauthorised && p.dueCareAndRecords &&
    p.publishesCompliance && p.respectsDataProtection

/-- The obligations bind a Union authorised entity carrying out the acts of Art. 4 of the
    Directive or Arts. 3 and 4 of the Regulation (dissemination, export or import). -/
def obligationsApply (e : Entity) (disseminates exchangesWithThirdCountries : Bool) : Bool :=
  isUnionEntity e && (disseminates || exchangesWithThirdCountries)

/-- Who asks for information. -/
inductive Requester where
  | beneficiary
  | authorisedEntity
  | rightholder
  | publicAtLarge
  deriving DecidableEq, Repr

/-- Art. 5(2): the list of works and formats and the partner entities must be given on request
    to beneficiary persons, other authorised entities or rightholders. -/
def mustProvideInfo : Requester → Bool
  | .publicAtLarge => false
  | _ => true

/-- Art. 5(1)(a) checked on a log of recipients. -/
def logOnlyToEligible (tp : TreatyParties) (d : Date) (log : List Recipient) : Bool :=
  log.all fun r => recipientInUnion r || recipientInThirdParty tp d r

/-! ## Regimes (Art. 8: Art. 5(3)(b) of Directive 2001/29/EC) -/

/-- Which regime governs a use for a person with a disability. -/
inductive Regime where
  /-- The mandatory Marrakesh exception. -/
  | mandatoryException
  /-- The optional national disability exception of Art. 5(3)(b) of Directive 2001/29/EC. -/
  | optionalNational
  /-- Rightholder's authorisation needed. -/
  | authorisation
  deriving DecidableEq, Repr

/-- The regime, given whether the Member State uses the Art. 5(3)(b) option. -/
def regime (nationalOption : Bool) (p : Person) (w : Work) : Regime :=
  if isBeneficiary p && covered w then .mandatoryException
  else if nationalOption && (isBeneficiary p || p.otherDisability) then .optionalNational
  else .authorisation

/-! ## Theorems -/

/-- Art. 12: the Directive (and the Regulation) entered into force on 10 October 2017. -/
theorem entryIntoForce_eq : entryIntoForce = ⟨2017, 10, 10⟩ := by decide

/-- The Regulation applies from the day after the transposition deadline of the Directive. -/
theorem regulation_after_transposition :
    regulationApplication = transpositionDeadline.addDays 1 := by decide

/-- The Union became party to the Treaty after both acts applied. -/
theorem union_party_after_application : regulationApplication < treatyInForceForUnion := by
  decide

/-- The evaluation was presented after the deadline of 11 October 2023. -/
theorem review_late : reviewDue < reviewPresented := by decide

/-- Art. 2(2): a blind person is a beneficiary, whatever other disabilities. -/
theorem blind_beneficiary (p : Person) (h : p.blind = true) : isBeneficiary p = true := by
  simp [isBeneficiary, h]

/-- Art. 2(2): "regardless of any other disabilities". -/
theorem other_disability_irrelevant (p : Person) (b : Bool) :
    isBeneficiary { p with otherDisability := b } = isBeneficiary p := rfl

/-- Art. 2(2)(b): a visual impairment alone is not enough; the person must be unable to read
    printed works to substantially the same degree. -/
theorem impairment_alone_insufficient :
    isBeneficiary { uncorrectableVisualImpairment := true } = false := by decide

/-- Art. 2(1): the medium (print, audio, digital) does not matter. -/
theorem medium_irrelevant (w : Work) (m : Medium) : covered { w with medium := m } = covered w :=
  rfl

/-- Art. 2(1): films, music recordings, software and visual art are outside the acts. -/
theorem film_not_covered (w : Work) (h : w.form = .film) : covered w = false := by
  simp [covered, Form.covered, h]

/-- Art. 2(1): an illustration is covered only when related to a writing. -/
theorem standalone_illustration_not_covered (w : Work) (h : w.form = .illustration)
    (hr : w.relatedIllustration = false) : covered w = false := by
  simp [covered, Form.covered, h, hr]

/-- Art. 2(4), second sentence, recital 13: a public or non-profit body serving print-disabled
    persons as a primary activity is an authorised entity without any State recognition. -/
theorem second_limb_without_recognition (e : Entity) (hs : e.providesServices = true)
    (ho : e.publicOrNonProfitOrg = true) (hp : e.primaryActivityOrMission = true) :
    isAuthorisedEntity e = true := by
  simp [isAuthorisedEntity, hs, ho, hp]

/-- Art. 6: communicating its details to the Member State is voluntary and has no bearing on
    authorised entity status. -/
theorem communication_irrelevant (e : Entity) (b : Bool) :
    isAuthorisedEntity { e with communicatedToCommission := b } = isAuthorisedEntity e := rfl

/-- Art. 3(5): a contract term cannot override the exception. -/
theorem contract_no_override (tp : TreatyParties) (u : Use) (b : Bool) :
    lawful tp { u with contractExcludes := b } = lawful tp u := rfl

/-- Recital 14: no prior verification of the commercial availability of accessible formats. -/
theorem commercial_availability_irrelevant (tp : TreatyParties) (u : Use) (b : Bool) :
    lawful tp { u with work := { u.work with commerciallyAccessible := b } } = lawful tp u := rfl

/-- Nothing is permitted before national transposition and application of the Regulation. -/
theorem nothing_before_transposition (tp : TreatyParties) (u : Use)
    (h : u.date < transpositionDeadline) : lawful tp u = false := by
  have h1 : directiveApplies u.date = false := by
    simp only [directiveApplies, decide_eq_false_iff_not]
    show ¬ (transpositionDeadline.toDays ≤ u.date.toDays)
    have : u.date.toDays < transpositionDeadline.toDays := h
    omega
  have h2 : regulationApplies u.date = false := by
    simp only [regulationApplies, decide_eq_false_iff_not]
    show ¬ (regulationApplication.toDays ≤ u.date.toDays)
    have : u.date.toDays < transpositionDeadline.toDays := h
    have e : regulationApplication.toDays = transpositionDeadline.toDays + 1 := by decide
    omega
  simp [lawful, permittedInUnion, exportPermitted, h1, h2]

/-- Art. 3(1)(b): dissemination needs an authorised entity; a beneficiary person may only make a
    copy for himself. -/
theorem beneficiary_cannot_disseminate (u : Use) (p : Person) (ha : u.actor = .beneficiary p)
    (hd : u.act.isDissemination = true) : permittedInUnion u = false := by
  simp [permittedInUnion, hd, ha, isUnionEntityActor]

/-- Art. 3(1)(b): dissemination must be on a non-profit basis. -/
theorem profit_dissemination_unlawful (tp : TreatyParties) (u : Use)
    (hd : u.act.isDissemination = true) (hn : u.nonProfit = false) : lawful tp u = false := by
  simp [lawful, permittedInUnion, exportPermitted, hd, hn]

/-- Art. 3(1): making a copy requires lawful access to the work. -/
theorem copy_needs_lawful_access (tp : TreatyParties) (u : Use) (hc : u.act = .makeCopy)
    (hl : u.lawfulAccess = false) : lawful tp u = false := by
  simp [lawful, permittedInUnion, exportPermitted, hc, hl, Act.isDissemination]

/-- Art. 4: within the Union, the Member State of residence of the beneficiary does not matter. -/
theorem internal_market (u : Use) (p : Person) (c₁ c₂ : Country)
    (h₁ : isMemberState c₁ = true) (h₂ : isMemberState c₂ = true) :
    permittedInUnion { u with recipient := .person p c₁ } =
      permittedInUnion { u with recipient := .person p c₂ } := by
  simp [permittedInUnion, recipientInUnion, h₁, h₂]

/-- Regulation Art. 3: no export to a country that is not party to the Treaty. -/
theorem no_export_to_non_party (tp : TreatyParties) (u : Use) (p : Person) (c : Country)
    (hr : u.recipient = .person p c) (hc : thirdCountryParty tp c u.date = false) :
    exportPermitted tp u = false := by
  simp [exportPermitted, hr, recipientInThirdParty, hc]

/-- Regulation Art. 3 (recital 6): only copies made under the Directive may be exported; a copy
    imported from a third country cannot be re-exported under the Regulation. -/
theorem no_reexport (tp : TreatyParties) (u : Use) (h : u.source = .importedUnderRegulation) :
    exportPermitted tp u = false := by
  simp [exportPermitted, h]

/-- Regulation Art. 3: a third-country entity cannot rely on the Regulation to export. -/
theorem third_country_entity_cannot_export (tp : TreatyParties) (u : Use) (e : Entity)
    (ha : u.actor = .entity e) (he : isMemberState e.establishedIn = false) :
    exportPermitted tp u = false := by
  simp [exportPermitted, ha, isUnionEntityActor, isUnionEntity, he]

/-- Recital 7 of the Regulation: an imported copy circulates in the internal market under the
    same conditions as a copy made in the Union. -/
theorem imported_circulates (u : Use) :
    permittedInUnion { u with source := .importedUnderRegulation } =
      permittedInUnion { u with source := .madeInUnion } := by
  simp [permittedInUnion, CopySource.usableInUnion]

/-- Regulation Art. 4: import only from a third country party to the Treaty. -/
theorem no_import_from_non_party (tp : TreatyParties) (i : Import)
    (h : thirdCountryParty tp i.supplier.establishedIn i.date = false) :
    importPermitted tp i = false := by
  simp [importPermitted, h]

/-- Art. 5(1)(a) is consistent with the acts: every lawful dissemination goes to an eligible
    recipient. -/
theorem lawful_dissemination_eligible (tp : TreatyParties) (u : Use)
    (hd : u.act.isDissemination = true) (h : lawful tp u = true) :
    logOnlyToEligible tp u.date [u.recipient] = true := by
  simp only [lawful, Bool.or_eq_true, permittedInUnion, exportPermitted, hd, ite_true,
    Bool.and_eq_true] at h
  simp only [logOnlyToEligible, List.all_cons, List.all_nil, Bool.and_true, Bool.or_eq_true]
  rcases h with h | h
  · exact Or.inl h.2.2
  · exact Or.inr h.2

/-- Art. 3(6), recital 14: beneficiary persons never pay compensation. -/
theorem beneficiary_never_pays (s : CompensationScheme) (u : Use) (p : Person)
    (h : u.actor = .beneficiary p) : compensationDue s u = 0 := by
  simp [compensationDue, h]

/-- Recital 14: nor do those acting on their behalf. -/
theorem helper_never_pays (s : CompensationScheme) (u : Use) (q p : Person)
    (h : u.actor = .onBehalf q p) : compensationDue s u = 0 := by
  simp [compensationDue, h]

/-- Art. 3(6), recital 14: entities established in another Member State or a third country do
    not pay under a scheme. -/
theorem foreign_entity_never_pays (s : CompensationScheme) (u : Use) (e : Entity)
    (h : u.actor = .entity e) (hs : e.establishedIn ≠ s.state) : compensationDue s u = 0 := by
  simp [compensationDue, h, hs]

/-- Recital 14: where the harm is minimal, no payment. -/
theorem minimal_harm_no_payment (s : CompensationScheme) (u : Use)
    (h : s.minimalHarm u.work = true) : compensationDue s u = 0 := by
  unfold compensationDue; split <;> simp [h]

/-- Recital 14: the recipient (domestic or cross-border) does not change the compensation. -/
theorem compensation_recipient_independent (s : CompensationScheme) (u : Use) (r : Recipient) :
    compensationDue s { u with recipient := r } = compensationDue s u := rfl

/-- Compensation never exceeds the tariff. -/
theorem compensation_le_tariff (s : CompensationScheme) (u : Use) :
    compensationDue s u ≤ s.tariff u.work := by
  unfold compensationDue; split
  · split <;> omega
  · omega

/-- Art. 3(4): a work made available on demand under contract terms escapes the duty to provide
    the means of circumventing technological measures. -/
theorem on_demand_no_tpm_duty (w : Work) (h : w.onDemandContract = true) :
    tpmMeansRequired w = false := by
  simp [tpmMeansRequired, h]

/-- Art. 5(2): the public at large has no right to the information; rightholders do. -/
theorem info_rightholder : mustProvideInfo .rightholder = true ∧
    mustProvideInfo .publicAtLarge = false := ⟨rfl, rfl⟩

/-- Art. 3(1): the Marrakesh exception is mandatory, independent of the national option. -/
theorem mandatory_independent (p : Person) (w : Work) (h : isBeneficiary p = true)
    (hw : covered w = true) (o : Bool) : regime o p w = .mandatoryException := by
  simp [regime, h, hw]

/-- Art. 8 (recital 20): other disabilities fall under the optional national exception only. -/
theorem other_disability_optional (p : Person) (w : Work) (h : isBeneficiary p = false)
    (ho : p.otherDisability = true) :
    regime true p w = .optionalNational ∧ regime false p w = .authorisation := by
  simp [regime, h, ho]

/-! ## Regulation 2017/1563: subject matter and personal data (Arts. 1 and 6) -/

/-- The exchange a situation describes, for Art. 1 of the Regulation. -/
structure Exchange where
  /-- Between the Union and a third country that is a party to the Marrakesh Treaty. -/
  withThirdCountryParty : Bool
  /-- Of accessible format copies of works or other subject matter. -/
  accessibleFormatCopies : Bool
  /-- For the benefit of beneficiary persons (blind, visually impaired or otherwise
      print-disabled). -/
  forBeneficiaries : Bool
  /-- Within the field harmonised by Directives 2001/29, 2006/115, 2009/24, 96/9 and
      2017/1564. -/
  inHarmonisedField : Bool
  /-- With the authorisation of the rightholder (then no exception is needed). -/
  authorised : Bool := false
  deriving DecidableEq, Repr

/-- Art. 1 of the Regulation: its uniform rules govern the cross-border exchange, without the
    rightholder's authorisation, of accessible format copies between the Union and third
    countries party to the Treaty, for beneficiary persons, within the harmonised field.
    Exchanges between Member States fall under the Directive instead. -/
def Exchange.governedByRegulation (x : Exchange) : Bool :=
  x.withThirdCountryParty && x.accessibleFormatCopies && x.forBeneficiaries &&
    x.inHarmonisedField && !x.authorised

/-- Art. 1 of the Regulation: an authorised exchange needs no uniform rule. -/
theorem authorised_outside_regulation (x : Exchange) (h : x.authorised = true) :
    x.governedByRegulation = false := by
  simp [Exchange.governedByRegulation, h]

/-- Art. 1 of the Regulation: an exchange inside the Union is not governed by it. -/
theorem internal_outside_regulation (x : Exchange) (h : x.withThirdCountryParty = false) :
    x.governedByRegulation = false := by
  simp [Exchange.governedByRegulation, h]

/-- The data-protection acts Art. 6 of the Regulation names, and those now applying. -/
inductive DataAct where
  | directive95_46
  | gdpr
  | ePrivacy2002_58
  deriving DecidableEq, Repr

/-- Art. 6 of the Regulation: processing of personal data under it complies with Directives
    95/46/EC and 2002/58/EC; under Art. 94(2) of Regulation 2016/679 the reference to 95/46 is
    read, from 25 May 2018, as a reference to the GDPR. -/
def art6Applicable (d : Date) : List DataAct :=
  if (⟨2018, 5, 25⟩ : Date) ≤ d then [.gdpr, .ePrivacy2002_58]
  else [.directive95_46, .ePrivacy2002_58]

/-- Art. 6: when the Regulation became applicable (12 October 2018), the GDPR and the ePrivacy
    Directive governed its processing. -/
theorem art6_at_application :
    art6Applicable regulationApplication = [.gdpr, .ePrivacy2002_58] := by decide

/-- Art. 13 of 32017L1564: the act is addressed to the Member States, which are bound by it;
    individuals are reached through the national measures. -/
def art13Addressees : List String := ["Member States"]

/-! ## Subject matter, information exchange and personal data (Arts. 1, 6 and 7) -/

/-- Art. 1: the Directive lays down rules on uses of works and other subject matter without
    the rightholder's authorisation for the benefit of persons who are blind, visually
    impaired or otherwise print-disabled. `unauthorisedUse` and `forPrintDisabled` are the two
    elements; uses with authorisation remain under the general rules. -/
def withinSubjectMatter (unauthorisedUse forPrintDisabled : Bool) : Bool :=
  unauthorisedUse && forPrintDisabled

/-- Art. 6(1): the Member State encourages authorised entities established in its territory
    that carry out the acts of Art. 4 of the Directive or Arts. 3 and 4 of Regulation 2017/1563
    to communicate their names and contact details. Communication stays voluntary. -/
def encouragedToCommunicate (e : Entity) (carriesOutCrossBorderActs : Bool) (state : Country) :
    Bool :=
  isAuthorisedEntity e && e.establishedIn == state && carriesOutCrossBorderActs

/-- Art. 6(2): the Member State passes on what it received; the Commission publishes it on a
    central information access point and keeps it up to date. -/
structure InformationFlow where
  receivedByState : List String
  forwardedToCommission : List String
  publishedOnline : List String
  deriving DecidableEq, Repr

/-- Art. 6(2): every name received is forwarded and published. -/
def InformationFlow.dutiesMet (f : InformationFlow) : Bool :=
  f.receivedByState.all (f.forwardedToCommission.contains ·) &&
    f.forwardedToCommission.all (f.publishedOnline.contains ·)

/-- Art. 6: the voluntary communication has no effect on whether an entity is authorised
    (restating `communication_irrelevant` for Art. 6(1)). -/
theorem art6_voluntary (e : Entity) (b : Bool) :
    isAuthorisedEntity { e with communicatedToCommission := b } = isAuthorisedEntity e := rfl

/-- Art. 7: personal data processed under the Directive must comply with Directives 95/46/EC
    and 2002/58/EC; the reference to Directive 95/46/EC is read as one to Regulation 2016/679
    (Art. 94(2) GDPR). -/
def dataProtectionRules : List String := ["Regulation (EU) 2016/679", "Directive 2002/58/EC"]

/-- Art. 7: processing is lawful under the Directive only if it complies with both sets of
    rules (findings). -/
def processingCompliant (gdprCompliant ePrivacyCompliant : Bool) : Bool :=
  gdprCompliant && ePrivacyCompliant

end EuLaw.Copyright.Marrakesh
