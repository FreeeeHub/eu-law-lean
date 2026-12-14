import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Conclusion of the EEC-Israel Agreement: Regulation (EEC) No 1274/75

Source: Council Regulation (EEC) No 1274/75 of 20 May 1975 concluding the Agreement between
the European Economic Community and the State of Israel, OJ L 136, 28.5.1975, p. 1, ELI
<http://data.europa.eu/eli/reg/1975/1274/oj>, original text 31975R1274 (never consolidated),
retrieved from CELLAR.

Checked figures and rules:
* Art. 1: the Agreement, the Protocols thereto and the Declarations and Exchange of Letters
  annexed to the Final Act are concluded, adopted and confirmed on behalf of the Community; the
  texts of the Agreement and of the Final Act are annexed.
* Art. 2: by way of derogation from Art. 30 of the Agreement, the Council decides, on a proposal
  from the Commission, the date on which the tariff reductions of Arts. 8 and 9 of Protocol 1
  apply to five groups of agricultural products (citrus puree and pulp, concentrated citrus
  juices, orange juice, tomato juice, peeled tomatoes and tomato concentrates).
* Art. 3: under Art. 30 of the Agreement, the President of the Council notifies that the
  procedures for entry into force are completed on the part of the Community; the date is
  published.
* Art. 4: in the Joint Committee of Art. 19, the Community is represented by the Commission,
  assisted by the Member States.
* Art. 5: entry into force on the day following publication; binding in its entirety and
  directly applicable in all Member States.

Assumptions:
* The Agreement and its Protocols are not modelled, only the rules of the Regulation.
* Entry into force is a fixed day, the day after publication (OJ of 28 May 1975), under
  Regulation 216/2013's model of Art. 297 TFEU clauses.
-/

namespace EuLaw.Trade.IsraelAgreement

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Conclusion of the Agreement (Art. 1) -/

/-- Art. 1: the concluded texts. -/
inductive ConcludedText where
  /-- The Agreement itself. -/
  | agreement
  /-- The Protocols thereto. -/
  | protocols
  /-- The Declarations and Exchange of Letters of the Final Act. -/
  | finalActDeclarations
  deriving DecidableEq, Repr

/-- Art. 1: the three texts concluded. -/
def textsConcluded : List ConcludedText :=
  [.agreement, .protocols, .finalActDeclarations]

/-- Art. 1: three texts are concluded. -/
theorem texts_count : textsConcluded.length = 3 := rfl

/-- Art. 1: the Agreement is among them. -/
theorem agreement_concluded : ConcludedText.agreement ∈ textsConcluded := by decide

/-- Art. 1: the texts of the Agreement and of the Final Act are annexed. -/
def textsAnnexed : Bool := true

/-- Art. 1: they are annexed. -/
theorem texts_are_annexed : textsAnnexed = true := rfl

/-! ## Tariff reductions for the listed products (Art. 2) -/

/-- Art. 2: the agricultural product groups concerned by the derogation. -/
def derogationProducts : List String :=
  ["citrus puree and pulp", "concentrated citrus juices", "orange juice",
   "tomato juice", "peeled tomatoes and tomato concentrates"]

/-- Art. 2: five groups of products are concerned. -/
theorem products_count : derogationProducts.length = 5 := rfl

/-- Art. 2: the date is decided by the Council on a proposal from the Commission. -/
def tariffCutDateDecided (councilDecision commissionProposal : Bool) : Bool :=
  councilDecision && commissionProposal

/-- Art. 2: without a Commission proposal no date is decided. -/
theorem no_date_without_proposal (c : Bool) : tariffCutDateDecided c false = false := by
  cases c <;> rfl

/-- Art. 2: with both, the date is decided. -/
theorem date_decided : tariffCutDateDecided true true = true := rfl

/-- Art. 2: the derogation is from Art. 30 of the Agreement. -/
def derogationArticle : Nat := 30

/-- Art. 2: the derogation concerns Art. 30. -/
theorem derogation_from_art30 : derogationArticle = 30 := rfl

/-! ## Notification (Art. 3) -/

/-- Art. 3: the notification article of the Agreement. -/
def notificationArticle : Nat := 30

/-- Art. 3: the notification is made under Art. 30 of the Agreement. -/
theorem notification_under_art30 : notificationArticle = 30 := rfl

/-- Art. 3: the notification is given by the President of the Council. -/
def mayNotify (isCouncilPresident : Bool) : Bool := isCouncilPresident

/-- Art. 3: a person other than the President of the Council does not notify. -/
theorem only_council_president_notifies : mayNotify false = false := rfl

/-- Art. 3: the date of entry into force is published. -/
def datePublished (published : Bool) : Bool := published

/-- Art. 3: without publication the date is not known from the Official Journal. -/
theorem no_date_without_publication : datePublished false = false := rfl

/-! ## Joint Committee (Art. 4) -/

/-- Art. 4: the Joint Committee is provided in Art. 19 of the Agreement. -/
def jointCommitteeArticle : Nat := 19

/-- Art. 4: the Joint Committee is the one of Art. 19. -/
theorem committee_under_art19 : jointCommitteeArticle = 19 := rfl

/-- Art. 4: the representation of the Community in the Joint Committee. -/
structure Representation where
  /-- Whether the Commission leads the representation. -/
  commission : Bool
  /-- The number of Member State representatives assisting it. -/
  memberStates : Nat
  deriving DecidableEq, Repr

/-- Art. 4: the representation is valid with the Commission assisted by at least one Member
    State representative. -/
def representationValid (r : Representation) : Bool :=
  r.commission && decide (0 < r.memberStates)

/-- Art. 4: without the Commission there is no valid representation. -/
theorem without_commission_invalid (n : Nat) : representationValid ⟨false, n⟩ = false := by
  cases n <;> rfl

/-- Art. 4: the Commission cannot represent the Community alone. -/
theorem commission_alone_invalid : representationValid ⟨true, 0⟩ = false := by decide

/-- Art. 4: the Commission with one Member State representative is valid. -/
theorem commission_and_one_state : representationValid ⟨true, 1⟩ = true := by decide

/-! ## Entry into force (Art. 5) -/

/-- Art. 5: the entry into force of the Regulation, on the day following publication. -/
def regulationEntry (publication : Date) : Date :=
  entryIntoForce publication (some .dayFollowing)

/-- Art. 5: entry into force is the day after publication. -/
theorem regulationEntry_offset (publication : Date) :
    (regulationEntry publication).toDays = publication.toDays + 1 :=
  entryIntoForce_offset publication .dayFollowing 1 rfl

/-- Art. 5: for the OJ of 28 May 1975, entry into force on 29 May 1975. -/
theorem regulationEntry_1975 : regulationEntry ⟨1975, 5, 28⟩ = ⟨1975, 5, 29⟩ := by decide

/-- Art. 5: the Regulation is directly applicable, so no national transposition is needed. -/
def needsTransposition (_memberState : String) : Bool := false

/-- Art. 5: no Member State transposes the Regulation. -/
theorem no_transposition (s : String) : needsTransposition s = false := rfl

/-- Art. 5: the Regulation is directly applicable in every Member State. -/
def directlyApplicable (_memberState : String) : Bool := true

/-- Art. 5: direct applicability does not depend on the Member State. -/
theorem directly_applicable (s : String) : directlyApplicable s = true := rfl

end EuLaw.Trade.IsraelAgreement
