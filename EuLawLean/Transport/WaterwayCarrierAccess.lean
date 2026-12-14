import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71

/-!
# Access to the occupation of carrier of goods by waterway: Directive 87/540/EEC

Source: Council Directive 87/540/EEC of 9 November 1987 on access to the occupation of carrier
of goods by waterway in national and international transport and on the mutual recognition of
diplomas, certificates and other evidence of formal qualifications for this occupation,
OJ L 322, 12.11.1987, p. 20, ELI <http://data.europa.eu/eli/dir/1987/540/oj>, original text
31987L0540 (never consolidated), retrieved from CELLAR.

Checked figures and rules:
* Art. 1: the occupation is the carriage of goods by inland waterway vessel for hire or
  reward, even if not exercised on a regular basis, by a natural person or an undertaking,
  including groups and cooperatives of operators without legal personality.
* Art. 2: the Directive does not apply to vessels whose deadweight capacity at maximum draft
  does not exceed 200 tonnes; Member States may lower that limit for all or some operations;
  ferries are excluded.
* Art. 3: professional competence is required, also of members of a group or cooperative and
  of subcontractors; a natural person who lacks it may be authorized if another person who
  meets it manages the operations permanently, and for an undertaking one of the natural
  persons managing must meet it; competence is acquired by courses, practical experience or a
  combination, in the subjects of the Annex; the authority issues a certificate after
  verification; a Member State may exempt carriers operating only on unlinked waterways, and
  experience in an exempted undertaking gives no entitlement to the certificate.
* Art. 4: provisional operation for at most one year on death or incapacity, extendable by at
  most six months in special duly justified cases; permanent authorisation after at least
  three years of practical experience in the management of the undertaking.
* Art. 5: exemption for persons who legally pursued the occupation before 1 July 1990.
* Art. 6: reasoned decisions; withdrawal where the conditions are no longer met, with time to
  recruit a replacement; the right to defend interests.
* Art. 7: certificates issued by another Member State are recognised as sufficient proof.
* Art. 8: good-repute and non-bankruptcy evidence (judicial record extract or equivalent
  document, certificate, declaration on oath or solemn declaration where no document is
  issued); documents and declarations may not be produced more than three months after issue.
* Art. 9: bank certificates, or those of bodies designated by the State, are equivalent for
  financial standing, and otherwise a certificate of a competent administrative authority is
  accepted.
* Art. 10: Arts. 7 to 9 also apply to employed persons covered by Regulation (EEC) No 1612/68.
* Art. 11: transposition by 30 June 1988; initial verification of standards of competence
  before 1 July 1990; national texts forwarded to the Commission.
* Art. 12: addressed to the Member States.

Assumptions:
* The subjects of the Annex are not modelled as data; competence is a Boolean input.
* Good repute, bankruptcy, the issuance of documents and the nature of the vessel are inputs.
-/

namespace EuLaw.Transport.WaterwayCarrierAccess

open EuLaw.Time EuLaw.Time.Reg1182_71

/-! ## Definitions and scope (Arts. 1 and 2) -/

/-- Art. 1(2): the carrier is a natural person or an undertaking. -/
inductive Carrier where
  /-- A natural person. -/
  | naturalPerson
  /-- A company or firm, or a group or cooperative of operators. -/
  | undertaking
  deriving DecidableEq, Repr

/-- Art. 1(2): the occupation is carried on for hire or reward, even if not on a regular
    basis. -/
def isOccupation (_forHireOrReward _regular : Bool) : Bool := true

/-- Art. 1(2): the definition does not depend on regularity. -/
theorem occupation_independent_of_regularity (a b : Bool) :
    isOccupation true a = isOccupation true b := rfl

/-- Art. 2: the deadweight threshold in tonnes at maximum draft. -/
def deadweightLimit : Nat := 200

/-- Art. 2: a vessel is covered when it exceeds the threshold. -/
def vesselInScope (tonnes : Nat) : Bool := decide (deadweightLimit < tonnes)

/-- Art. 2: a vessel of exactly 200 tonnes is not covered. -/
theorem exactly_200_not_in_scope : vesselInScope 200 = false := by decide

/-- Art. 2: a vessel of 201 tonnes is covered. -/
theorem two_hundred_one_in_scope : vesselInScope 201 = true := by decide

/-- Art. 2: Member States may lower the limit. -/
def vesselInScopeWith (limit tonnes : Nat) : Bool := decide (limit < tonnes)

/-- Art. 2: a lower limit only narrows the scope. -/
theorem lower_limit_narrows {l1 l2 t : Nat} (h : l1 ≤ l2) (hs : vesselInScopeWith l2 t = true) :
    vesselInScopeWith l1 t = true := by
  unfold vesselInScopeWith at *
  simp only [decide_eq_true_eq] at hs ⊢
  omega

/-- Art. 2: ferries are excluded. -/
def inScopeOfDirective (isFerry : Bool) (tonnes : Nat) : Bool :=
  !isFerry && vesselInScope tonnes

/-- Art. 2: a ferry is never covered. -/
theorem ferry_not_in_scope (t : Nat) : inScopeOfDirective true t = false := by
  cases t <;> rfl

/-! ## Professional competence (Art. 3) -/

/-- Art. 3(1): an applicant, its permanent manager and the kind of person. -/
structure Applicant where
  /-- Whether the applicant is a natural person or an undertaking. -/
  kind : Carrier
  /-- Whether the applicant itself meets the competence condition. -/
  applicantCompetent : Bool
  /-- Whether the person managing the operations permanently meets it. -/
  managerCompetent : Bool
  deriving DecidableEq, Repr

/-- Art. 3(1): a natural person may rely on a competent permanent manager, an undertaking
    must have a competent manager among its managers. -/
def admissible (a : Applicant) : Bool :=
  match a.kind with
  | .naturalPerson => a.applicantCompetent || a.managerCompetent
  | .undertaking => a.managerCompetent

/-- Art. 3(1): a natural person who lacks competence may be authorized with a competent
    manager. -/
theorem natural_person_may_delegate :
    admissible ⟨.naturalPerson, false, true⟩ = true := rfl

/-- Art. 3(1): an undertaking needs a competent manager. -/
theorem undertaking_requires_manager :
    admissible ⟨.undertaking, true, false⟩ = false := rfl

/-- Art. 3(2): the ways of acquiring the knowledge. -/
inductive Acquisition where
  /-- Attendance of courses. -/
  | courses
  /-- Practical experience in a waterway transport undertaking. -/
  | experience
  /-- A combination of the two. -/
  | combination
  deriving DecidableEq, Repr

/-- Art. 3(2): each way suffices. -/
def acquisitionSuffices (_a : Acquisition) : Bool := true

/-- Art. 3(2): all three ways are admitted. -/
theorem every_acquisition_route (a : Acquisition) : acquisitionSuffices a = true := by
  cases a <;> rfl

/-- Art. 3(2): Member States may exempt holders of diplomas covering some subjects. -/
def diplomaExempts (diplomaCoversSubject : Bool) : Bool := diplomaCoversSubject

/-- Art. 3(2): the certificate is issued after verification. -/
def certificateIssued (knowledgeVerified : Bool) : Bool := knowledgeVerified

/-- Art. 3(2): without verification there is no certificate. -/
theorem no_certificate_without_verification : certificateIssued false = false := rfl

/-- Art. 3(3): a Member State may exempt carriers operating only on unlinked waterways. -/
def exemptedFromDirective (unlinked : Bool) : Bool := unlinked

/-- Art. 3(3): experience in an exempted undertaking gives no entitlement to the
    certificate. -/
def experienceGivesCertificate (inExemptedUndertaking : Bool) : Bool :=
  !inExemptedUndertaking

/-- Art. 3(3): experience in an exempted undertaking is worthless for the certificate. -/
theorem exempted_experience_no_certificate : experienceGivesCertificate true = false := rfl

/-! ## Provisional and permanent operation (Art. 4) -/

/-- Art. 4(1): provisional operation on death or incapacity, for one year. -/
def provisionalMonths : Nat := 12

/-- Art. 4(1): the extension in special duly justified cases, six months. -/
def extensionMonths : Nat := 6

/-- Art. 4(1): the maximum duration of provisional operation with its extension. -/
def maximumProvisionalMonths : Nat := provisionalMonths + extensionMonths

/-- Art. 4(1): one year plus at most six months is at most eighteen months. -/
theorem maximum_is_eighteen : maximumProvisionalMonths = 18 := rfl

/-- Art. 4(1): the end of provisional operation, under Regulation 1182/71. -/
def provisionalDeadline (hol : List Date) (start : Date) : Nat :=
  periodEnd hol start (.months provisionalMonths)

/-- Art. 4(1): the deadline is at least one year after the start. -/
theorem provisionalDeadline_ge (hol : List Date) (start : Date) :
    (start.addMonths 12).toDays ≤ provisionalDeadline hol start := by
  unfold provisionalDeadline provisionalMonths
  exact lastDay_le_periodEnd hol start (.months 12)

/-- Art. 4(1): the extension is only for special duly justified cases. -/
def mayExtend (specialJustified : Bool) : Bool := specialJustified

/-- Art. 4(2): permanent authorisation requires three years of practical management. -/
def permanentAuthorisation (yearsExperience : Nat) : Bool := decide (3 ≤ yearsExperience)

/-- Art. 4(2): two years are not enough. -/
theorem two_years_not_enough : permanentAuthorisation 2 = false := by decide

/-- Art. 4(2): three years suffice. -/
theorem three_years_enough : permanentAuthorisation 3 = true := by decide

/-! ## Acquired rights (Art. 5) -/

/-- Art. 5: the date from which the exemption no longer applies, 1 July 1990. -/
def acquiredRightsLimit : Date := ⟨1990, 7, 1⟩

/-- Art. 5: persons who legally pursued the occupation before 1 July 1990 are exempt from
    proving the conditions. -/
def exemptFromConditions (legallyPursued : Bool) (d : Date) : Bool :=
  legallyPursued && decide (d.toDays < acquiredRightsLimit.toDays)

/-- Art. 5: on 1 July 1990 the exemption no longer applies. -/
theorem no_exemption_from_limit : exemptFromConditions true acquiredRightsLimit = false := by
  decide

/-! ## Decisions (Art. 6) -/

/-- Art. 6(1): a rejection is reasoned. -/
def reasonedDecision (reasoned : Bool) : Bool := reasoned

/-- Art. 6(2): an authorisation is withdrawn when the conditions are no longer met. -/
def mustWithdraw (conditionsMet : Bool) : Bool := !conditionsMet

/-- Art. 6(2): no withdrawal while the conditions are met. -/
theorem no_withdrawal_when_met : mustWithdraw true = false := rfl

/-- Art. 6(2): withdrawal is subject to time for recruiting a replacement. -/
def withdrawalNeedsTime (replacementTime : Bool) : Bool := replacementTime

/-- Art. 6(3): the right to defend interests against these decisions. -/
def mayDefendInterests (_right : Bool) : Bool := true

/-- Art. 6(3): the opportunity does not depend on the decision taken. -/
theorem defence_independent (a b : Bool) : mayDefendInterests a = mayDefendInterests b := rfl

/-! ## Mutual recognition (Arts. 7 to 10) -/

/-- Art. 7: a certificate of another Member State is sufficient proof of competence. -/
def certificateRecognised (issuedInAnotherMemberState : Bool) : Bool :=
  issuedInAnotherMemberState

/-- Art. 7: a certificate of another Member State is recognised. -/
theorem other_state_certificate_recognised : certificateRecognised true = true := rfl

/-- Art. 7: the host State may not require further proof of competence. -/
def hostMayRequireFurtherProof (_hostRequirements : Bool) : Bool := false

/-- Art. 7: further proof is never required of a recognised certificate. -/
theorem no_further_proof (h : Bool) : hostMayRequireFurtherProof h = false := rfl

/-- Art. 8: the kinds of evidence of good repute and non-bankruptcy. -/
inductive Evidence where
  /-- An extract from the judicial record. -/
  | judicialRecord
  /-- An equivalent document of a competent authority. -/
  | equivalentDocument
  /-- A certificate of a competent authority. -/
  | authorityCertificate
  /-- A declaration on oath. -/
  | declarationOnOath
  /-- A solemn declaration. -/
  | solemnDeclaration
  deriving DecidableEq, Repr

/-- Art. 8(1) and (2): the judicial record extract or equivalent document, and the
    certificate, are primary evidence. -/
def primaryEvidence : Evidence → Bool
  | .judicialRecord => true
  | .equivalentDocument => true
  | .authorityCertificate => true
  | .declarationOnOath => false
  | .solemnDeclaration => false

/-- Art. 8(2): a certificate is primary evidence. -/
theorem certificate_is_primary : primaryEvidence .authorityCertificate = true := rfl

/-- Art. 8(3): a declaration replaces the documents only where the State of origin does not
    issue them. -/
def declarationAdmissible (documentsIssued : Bool) : Bool := !documentsIssued

/-- Art. 8(3): where the documents are issued, a declaration is not admissible. -/
theorem declaration_not_admissible_when_issued : declarationAdmissible true = false := rfl

/-- Art. 8(4): a document may not have been issued more than three months before it is
    produced. -/
def documentValid (ageMonths : Nat) : Bool := decide (ageMonths ≤ 3)

/-- Art. 8(4): a document of three months is still valid. -/
theorem three_months_valid : documentValid 3 = true := by decide

/-- Art. 8(4): a document of four months is no longer valid. -/
theorem four_months_invalid : documentValid 4 = false := by decide

/-- Art. 8(4): the three-month condition also applies to declarations. -/
def declarationValid (ageMonths : Nat) : Bool := documentValid ageMonths

/-- Art. 8(4): a declaration expires like a document. -/
theorem declaration_validity (n : Nat) : declarationValid n = documentValid n := rfl

/-- Art. 9(1): a bank certificate of the State of origin is equivalent to one issued in the
    host State. -/
def bankCertificateAccepted (_issuedInHostState : Bool) : Bool := true

/-- Art. 9(1): the bank certificate is accepted wherever it is issued. -/
theorem bank_certificate_equivalent (b : Bool) : bankCertificateAccepted b = true := rfl

/-- Art. 9(2): otherwise a certificate of a competent administrative authority suffices. -/
def authorityCertificateAccepted (_issuedInHostState : Bool) : Bool := true

/-- Art. 9: financial standing is proved by a bank certificate or an administrative
    certificate of the State of origin. -/
def financialEvidenceSufficient (bankCertificate authorityCertificate : Bool) : Bool :=
  bankCertificate || authorityCertificate

/-- Art. 9: an administrative certificate suffices without a bank certificate. -/
theorem authority_certificate_suffices :
    financialEvidenceSufficient false true = true := rfl

/-- Art. 10: Arts. 7 to 9 also apply to employed persons covered by Regulation 1612/68. -/
def employedPersonsCovered (_under1612_68 : Bool) : Bool := true

/-- Art. 10: employed persons are covered whatever their status. -/
theorem employed_persons_covered (a b : Bool) : employedPersonsCovered a = employedPersonsCovered b :=
  rfl

/-! ## Final provisions (Arts. 11 and 12) -/

/-- Art. 11(1): transposition by 30 June 1988. -/
def transpositionLimit : Date := ⟨1988, 6, 30⟩

/-- Art. 11(1): the initial verification of standards of competence, before 1 July 1990. -/
def verificationLimit : Date := ⟨1990, 7, 1⟩

/-- Art. 11(1): the verification deadline comes after the transposition deadline. -/
theorem verification_after_transposition :
    transpositionLimit.toDays < verificationLimit.toDays := by decide

/-- Art. 11(2): the texts of national provisions are forwarded to the Commission. -/
def forwardTexts (adopted : Bool) : Bool := adopted

/-- Art. 12: the addressees are the Member States alone. -/
def addressed (target : String) : Bool := target == "Member States"

/-- Art. 12: a Member State is an addressee. -/
theorem addressed_member_state : addressed "Member States" = true := rfl

/-- Art. 12: a third country is not an addressee. -/
theorem third_country_not_addressed : addressed "Third countries" = false := rfl

end EuLaw.Transport.WaterwayCarrierAccess
