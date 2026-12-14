import EuLawLean.Time.Reg1182_71

/-!
# Freedom of establishment in the trade in toxic products: Directive 74/557/EEC

Source: Council Directive 74/557/EEC of 4 June 1974 on the attainment of freedom of establishment
and freedom to provide services in respect of activities of self-employed persons and of
intermediaries engaging in the trade and distribution of toxic products, OJ L 307, 18.11.1974,
p. 5, ELI <http://data.europa.eu/eli/dir/1974/557/oj>, consolidated text 01974L0557-20130701
(amended by Directives 2006/101/EC and 2013/25/EU), retrieved from CELLAR.

Checked figures and rules:
* Art. 1: beneficiaries are natural persons and companies or firms of Title I of the General
  Programmes; the restrictions of Title III are abolished for the activities of Art. 2.
* Art. 2: the Directive applies to self-employed activities in the trade and distribution of
  toxic products (substances and preparations) and of biological pesticides for agriculture;
  amendments of the national product lists are communicated to the Commission, which informs
  the Member States; medicinal products as defined by Directive 65/65/EEC and the trade of
  itinerant traders, hawkers and pedlars are excluded.
* Art. 3: restrictions are abolished whatever the description applied to the person; the
  customary descriptions of intermediaries in commerce are those of Art. 3 of Directive
  64/224/EEC.
* Art. 4: in particular, restrictions are abolished that prevent beneficiaries from
  establishing themselves or providing services under the same conditions and with the same
  rights as nationals, and discriminatory administrative practices; named restrictions in
  Belgium (professional card), France (foreign trader identity card, exclusion from commercial
  lease renewal) and Luxembourg (limited validity of authorisations) are abolished.
* Art. 5: beneficiaries may join professional or trade organisations on the same conditions and
  with the same rights and obligations as nationals, with eligibility for high office; posts may
  be reserved for nationals only where the organisation is connected with the exercise of
  official authority; in Luxembourg, membership of the Chambers does not give the right to take
  part in the election of their management organs.
* Art. 6: no aid liable to distort the conditions of establishment may be granted.
* Art. 7: the host State accepts mutual evidence of good repute and absence of prior bankruptcy
  (extract from the judicial record or equivalent document, certificate of a competent
  authority, declaration on oath or solemn declaration where no document is issued, bank
  certificate for financial standing); documents may not be produced more than three months
  after their date of issue; competent authorities and bodies are designated and notified.
* Art. 8: transposition within six months of notification, under Regulation (EEC) 1182/71.
* Art. 9: addressed to the Member States.

Assumptions:
* The national product lists of the Annex are not modelled; the Annex is not an article.
* Good repute, bankruptcy, the issuance of documents and the nature of an aid are Boolean
  inputs.
-/

namespace EuLaw.InternalMarket.ToxicProductsEstablishment

open EuLaw.Time EuLaw.Time.Reg1182_71

/-! ## Beneficiaries and scope (Arts. 1 and 2) -/

/-- Art. 1: the beneficiaries covered by Title I of the General Programmes. -/
inductive PersonKind where
  /-- A natural person. -/
  | naturalPerson
  /-- A company or firm. -/
  | companyOrFirm
  deriving DecidableEq, Repr

/-- Art. 1: both kinds of person are beneficiaries. -/
def isBeneficiary (_k : PersonKind) : Bool := true

/-- Art. 1: a natural person is a beneficiary. -/
theorem natural_person_beneficiary : isBeneficiary .naturalPerson = true := rfl

/-- Art. 1: a company or firm is a beneficiary. -/
theorem company_beneficiary : isBeneficiary .companyOrFirm = true := rfl

/-- Art. 2(1) and (3): the kinds of product. -/
inductive ProductKind where
  /-- Toxic products, as substances and preparations. -/
  | toxicSubstanceOrPreparation
  /-- Biological pesticides for use in agriculture. -/
  | biologicalPesticide
  /-- Medicinal products as defined by Directive 65/65/EEC. -/
  | medicinalProduct
  deriving DecidableEq, Repr

/-- Art. 2: the products covered, medicinal products being excluded by Art. 2(3). -/
def coveredProduct : ProductKind → Bool
  | .toxicSubstanceOrPreparation => true
  | .biologicalPesticide => true
  | .medicinalProduct => false

/-- Art. 2(3): medicinal products are outside the Directive. -/
theorem medicinal_products_excluded : coveredProduct .medicinalProduct = false := rfl

/-- Art. 2(1): the persons exercising the activity. -/
inductive Trader where
  /-- An established trader. -/
  | established
  /-- An itinerant trader. -/
  | itinerant
  /-- A hawker. -/
  | hawker
  /-- A pedlar. -/
  | pedlar
  deriving DecidableEq, Repr

/-- Art. 2(3): only established trade and distribution is covered, not itinerant traders,
    hawkers or pedlars. -/
def coveredTrader : Trader → Bool
  | .established => true
  | .itinerant => false
  | .hawker => false
  | .pedlar => false

/-- Art. 2(3): itinerant traders are outside the Directive. -/
theorem itinerant_traders_excluded : coveredTrader .itinerant = false := rfl

/-- Art. 2: whether a product and a trader fall inside the Directive. -/
def inScope (p : ProductKind) (t : Trader) : Bool := coveredProduct p && coveredTrader t

/-- Art. 2: trade in toxic products by an established trader is in scope. -/
theorem toxic_established_in_scope :
    inScope .toxicSubstanceOrPreparation .established = true := rfl

/-- Art. 2: a medicinal product traded by an established trader is out of scope. -/
theorem medicinal_established_out_of_scope :
    inScope .medicinalProduct .established = false := rfl

/-- Art. 2(2): an amendment of the national lists is communicated to the Commission. -/
def amendmentDuty (amended : Bool) : Bool := amended

/-- Art. 2(2): without an amendment there is nothing to communicate. -/
theorem no_amendment_no_duty : amendmentDuty false = false := rfl

/-! ## Abolition of restrictions (Arts. 3 and 4) -/

/-- Art. 3(1): restrictions are abolished whatever the description applied to the person. -/
def abolitionApplies (_description : String) : Bool := true

/-- Art. 3(1): the abolition does not depend on the description given. -/
theorem abolition_independent_of_description (d1 d2 : String) :
    abolitionApplies d1 = abolitionApplies d2 := rfl

/-- Art. 4(2): the named restrictions. -/
inductive NamedRestriction where
  /-- Belgium: the professional card. -/
  | belgianProfessionalCard
  /-- France: the foreign trader identity card. -/
  | frenchForeignTraderCard
  /-- France: exclusion from the renewal of commercial leases. -/
  | frenchLeaseRenewalExclusion
  /-- Luxembourg: the limited validity of authorisations for foreign nationals. -/
  | luxembourgLimitedAuthorisation
  deriving DecidableEq, Repr

/-- Art. 4(2): every named restriction is abolished. -/
def abolished (_r : NamedRestriction) : Bool := true

/-- Art. 4(2): no named restriction survives. -/
theorem every_named_restriction_abolished (r : NamedRestriction) : abolished r = true := by
  cases r <;> rfl

/-- Art. 4(1): equal treatment of beneficiaries, (a) same conditions and rights, (b) no
    discriminatory administrative practice. -/
def equalTreatment (sameConditions discriminatoryPractice : Bool) : Bool :=
  sameConditions && !discriminatoryPractice

/-- Art. 4(1)(b): a discriminatory administrative practice is never compliant. -/
theorem discriminatory_practice_never_compliant (s : Bool) :
    equalTreatment s true = false := by
  cases s <;> rfl

/-- Art. 4(1): with equal conditions and no discriminatory practice, treatment is compliant. -/
theorem equal_treatment_compliant : equalTreatment true false = true := rfl

/-! ## Professional organisations (Art. 5) -/

/-- Art. 5(2): a post in a professional or trade organisation. -/
structure OrganisationPost where
  /-- Whether the organisation is connected with the exercise of official authority. -/
  connectedWithOfficialAuthority : Bool
  deriving DecidableEq, Repr

/-- Art. 5(2): a post may be reserved for nationals only where the organisation is connected
    with the exercise of official authority. -/
def mayReserveForNationals (p : OrganisationPost) : Bool :=
  p.connectedWithOfficialAuthority

/-- Art. 5(2): an ordinary post may not be reserved for nationals. -/
theorem ordinary_post_not_reserved : mayReserveForNationals ⟨false⟩ = false := rfl

/-- Art. 5(2): a post connected with official authority may be reserved. -/
theorem authority_post_may_be_reserved : mayReserveForNationals ⟨true⟩ = true := rfl

/-- Art. 5(1): membership is open on the same conditions and with the same rights and
    obligations as nationals. -/
def mayJoin (_nationality : Bool) : Bool := true

/-- Art. 5(1): membership does not depend on nationality. -/
theorem join_independent_of_nationality (a b : Bool) : mayJoin a = mayJoin b := rfl

/-- Art. 5(3): in Luxembourg, membership of the Chambers does not give the right to take part
    in the election of their management organs. -/
def mayVoteInChamberManagement (luxembourg : Bool) : Bool := !luxembourg

/-- Art. 5(3): in Luxembourg there is no vote for the management organs. -/
theorem luxembourg_no_vote : mayVoteInChamberManagement true = false := rfl

/-- Art. 5(3): outside Luxembourg the exception does not apply. -/
theorem outside_luxembourg_vote : mayVoteInChamberManagement false = true := rfl

/-! ## Aids (Art. 6) -/

/-- Art. 6: no aid liable to distort the conditions of establishment. -/
def mayGrantAid (distortsConditions : Bool) : Bool := !distortsConditions

/-- Art. 6: a distortive aid is prohibited. -/
theorem no_distortive_aid : mayGrantAid true = false := rfl

/-- Art. 6: an aid that does not distort the conditions of establishment is not prohibited by
    this Article. -/
theorem harmless_aid_not_prohibited : mayGrantAid false = true := rfl

/-! ## Evidence of good repute and financial standing (Art. 7) -/

/-- Art. 7(1) to (3): the kinds of evidence offered by a national of another Member State. -/
inductive Evidence where
  /-- An extract from the judicial record. -/
  | judicialRecord
  /-- An equivalent document issued by a competent authority. -/
  | equivalentDocument
  /-- A certificate of good repute. -/
  | authorityCertificate
  /-- A declaration on oath. -/
  | declarationOnOath
  /-- A solemn declaration where an oath does not exist. -/
  | solemnDeclaration
  deriving DecidableEq, Repr

/-- Art. 7(1) and (2): the extract from the judicial record or an equivalent document, and the
    certificate, are primary evidence. -/
def primaryEvidence : Evidence → Bool
  | .judicialRecord => true
  | .equivalentDocument => true
  | .authorityCertificate => true
  | .declarationOnOath => false
  | .solemnDeclaration => false

/-- Art. 7(2): a certificate is primary evidence. -/
theorem certificate_is_primary : primaryEvidence .authorityCertificate = true := rfl

/-- Art. 7(3): a declaration replaces the documents only where the country of origin does not
    issue them. -/
def declarationAdmissible (documentsIssued : Bool) : Bool := !documentsIssued

/-- Art. 7(3): where the documents are issued, a declaration is not admissible. -/
theorem declaration_not_admissible_when_issued : declarationAdmissible true = false := rfl

/-- Art. 7(3): where no document is issued, a declaration is admissible. -/
theorem declaration_admissible_when_not_issued : declarationAdmissible false = true := rfl

/-- Art. 7(4): a document may not be produced more than three months after its date of issue. -/
def documentValid (ageMonths : Nat) : Bool := decide (ageMonths ≤ 3)

/-- Art. 7(4): a document of exactly three months is still valid. -/
theorem three_months_valid : documentValid 3 = true := by decide

/-- Art. 7(4): a document of four months is no longer valid. -/
theorem four_months_invalid : documentValid 4 = false := by decide

/-- Art. 7(4): validity is monotone in the age of the document. -/
theorem documentValid_of_le {a b : Nat} (hab : a ≤ b) (hb : documentValid b = true) :
    documentValid a = true := by
  unfold documentValid at *
  simp only [decide_eq_true_eq] at hb ⊢
  omega

/-- Art. 7(5): the competent authorities and bodies issuing the documents are designated. -/
def authoritiesDesignated (designated : Bool) : Bool := designated

/-- Art. 7(5): without designation no document can be issued. -/
theorem no_designation_no_documents : authoritiesDesignated false = false := rfl

/-- Art. 7(6): a bank certificate of the Member State of origin is equivalent to one issued in
    the host State. -/
def bankCertificateAccepted (_issuedInHostState : Bool) : Bool := true

/-- Art. 7(6): the bank certificate is accepted wherever it is issued. -/
theorem bank_certificate_equivalent (b : Bool) : bankCertificateAccepted b = true := rfl

/-! ## Transposition and addressees (Arts. 8 and 9) -/

/-- Art. 8: six months from notification. -/
def transpositionMonths : Nat := 6

/-- Art. 8: the last day of transposition, under Regulation 1182/71. -/
def transpositionDeadline (hol : List Date) (notified : Date) : Nat :=
  periodEnd hol notified (.months transpositionMonths)

/-- Art. 8: the deadline is at least six months after notification. -/
theorem transpositionDeadline_ge (hol : List Date) (notified : Date) :
    (notified.addMonths 6).toDays ≤ transpositionDeadline hol notified := by
  unfold transpositionDeadline transpositionMonths
  exact lastDay_le_periodEnd hol notified (.months 6)

/-- Art. 9: the addressees are the Member States alone. -/
def addressed (target : String) : Bool := target == "Member States"

/-- Art. 9: a Member State is an addressee. -/
theorem addressed_member_state : addressed "Member States" = true := rfl

/-- Art. 9: a third country is not an addressee. -/
theorem third_country_not_addressed : addressed "Third countries" = false := rfl

end EuLaw.InternalMarket.ToxicProductsEstablishment
