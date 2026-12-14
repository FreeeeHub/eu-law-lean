import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71

/-!
# Common rules for imports of cetacean products: Regulation (EEC) No 348/81

Source: Council Regulation (EEC) No 348/81 of 20 January 1981 on common rules for imports of
whales or other cetacean products, OJ L 39, 12.2.1981, p. 1, ELI
<http://data.europa.eu/eli/reg/1981/348/oj>, consolidated text 01981R0348-19950101 (amended by
the Acts of Accession of Spain and Portugal and of Austria, Sweden and Finland), retrieved from
CELLAR.

Checked figures and rules:
* Art. 1(1): from 1 January 1982, the introduction into the Community of the products listed
  in the Annex is subject to an import licence, and no licence is issued for products to be
  used for commercial purposes.
* Art. 1(2): Member States notify the Commission before 1 July 1981 of the authorities
  competent to issue the licences, and the Commission informs the other Member States.
* Art. 2(1): a Committee on Cetacean Products of Member State representatives chaired by the
  Commission examines any question on application, including control.
* Art. 2(2): the Commission submits a draft; the Committee gives its opinion within a time
  limit set by the chairman; decisions by a majority of 62 votes weighted under Art. 148(2) of
  the Treaty, the chairman not voting; the Commission adopts in accordance with the opinion,
  otherwise it submits a proposal to the Council acting by qualified majority, and adopts if
  the Council has not acted within three months.
* Art. 3(1): the Commission reports to the Council on extending the Annex list and on
  supervising compliance, with proposals. Art. 3(2): the Council by qualified majority may
  extend the list. Art. 3(3): pending that decision, Member States may take Treaty-compliant
  measures to protect species for products not covered.

Assumptions:
* The Annex product list is not modelled as data; a product's presence in it is an input.
* Entry into force of the Regulation itself is not stated in the text, so only the dates it
  does state (1 January 1982 and 1 July 1981) are modelled.
-/

namespace EuLaw.Environment.CetaceanImports

open EuLaw.Time EuLaw.Time.Reg1182_71

/-! ## Import licences (Art. 1) -/

/-- Art. 1(1): the date from which the licence requirement applies. -/
def licenceFrom : Date := ⟨1982, 1, 1⟩

/-- Art. 1(1): whether the licence requirement applies on a given day. -/
def licenceRequiredFrom (annexProduct : Bool) (d : Date) : Bool :=
  annexProduct && decide (licenceFrom.toDays ≤ d.toDays)

/-- Art. 1(1): before 1 January 1982 the requirement does not apply. -/
theorem no_requirement_before (p : Bool) :
    licenceRequiredFrom p ⟨1981, 12, 31⟩ = false := by
  cases p <;> rfl

/-- Art. 1(1): on 1 January 1982 an Annex product is subject to the requirement. -/
theorem requirement_on_date : licenceRequiredFrom true licenceFrom = true := by decide

/-- Art. 1(1): a product outside the Annex is never subject to it. -/
theorem non_annex_product (d : Date) : licenceRequiredFrom false d = false := by
  cases d <;> rfl

/-- Art. 1(1): whether a licence may be issued, no licence being issued for commercial use. -/
def licenceIssued (annexProduct commercialPurpose : Bool) : Bool :=
  annexProduct && !commercialPurpose

/-- Art. 1(1): no licence for commercial purposes, whether or not the product is in the
    Annex. -/
theorem no_licence_for_commercial (p : Bool) : licenceIssued p true = false := by
  cases p <;> rfl

/-- Art. 1(1): a non-commercial Annex product may be licensed. -/
theorem licence_for_non_commercial : licenceIssued true false = true := rfl

/-- Art. 1(2): the date by which Member States notify the competent authorities. -/
def authorityNotificationLimit : Date := ⟨1981, 7, 1⟩

/-- Art. 1(2): the notification deadline precedes the licence requirement. -/
theorem notification_before_licence :
    authorityNotificationLimit.toDays < licenceFrom.toDays := by decide

/-- Art. 1(2): the Commission informs the other Member States after the notification. -/
def commissionInforms (notified : Bool) : Bool := notified

/-- Art. 1(2): without notification there is nothing to pass on. -/
theorem no_information_without_notification : commissionInforms false = false := rfl

/-! ## Committee procedure (Art. 2) -/

/-- Art. 2(1): the composition of the Committee on Cetacean Products. -/
structure Committee where
  /-- The number of Member State representatives. -/
  memberStates : Nat
  /-- Whether the Commission representative chairs it. -/
  commissionChair : Bool
  deriving DecidableEq, Repr

/-- Art. 2(1): the Committee is valid with Member State representatives and the Commission as
    chairman. -/
def committeeValid (c : Committee) : Bool :=
  decide (0 < c.memberStates) && c.commissionChair

/-- Art. 2(1): without the Commission chair there is no valid Committee. -/
theorem no_committee_without_chair (n : Nat) : committeeValid ⟨n, false⟩ = false := by
  cases n <;> rfl

/-- Art. 2(1): a Committee with representatives and the chair is valid. -/
theorem committee_with_chair_valid : committeeValid ⟨1, true⟩ = true := by decide

/-- Art. 2(2)(a): the qualified majority threshold, in votes. -/
def majorityVotes : Nat := 62

/-- Art. 2(2)(a): the weighted votes of the Member States count, the chairman does not vote. -/
def voteCount (memberStatesVotes _chairmanVotes : Nat) : Nat :=
  memberStatesVotes

/-- Art. 2(2)(a): the chairman's votes are never counted. -/
theorem chairman_not_counted (m c : Nat) : voteCount m c = m := rfl

/-- Art. 2(2)(a): a weighted majority of at least 62 votes. -/
def isMajority (votes : Nat) : Bool := decide (majorityVotes ≤ votes)

/-- Art. 2(2)(a): 62 votes are a majority. -/
theorem sixty_two_is_majority : isMajority 62 = true := by decide

/-- Art. 2(2)(a): 61 votes are not. -/
theorem sixty_one_not_majority : isMajority 61 = false := by decide

/-- Art. 2(2): the outcome of the Committee's opinion. -/
inductive Opinion where
  /-- In accordance with the draft. -/
  | inFavour
  /-- Not in accordance with the draft. -/
  | against
  /-- No opinion within the time limit. -/
  | noOpinion
  deriving DecidableEq, Repr

/-- Art. 2(2)(b) and (c): the Commission adopts directly only when the opinion is in favour. -/
def commissionAdopts : Opinion → Bool
  | .inFavour => true
  | .against => false
  | .noOpinion => false

/-- Art. 2(2)(c): without an opinion, the Commission cannot adopt directly. -/
theorem no_adoption_without_opinion : commissionAdopts .noOpinion = false := rfl

/-- Art. 2(2)(c): after submitting a proposal, the Commission adopts only if the Council has not
    acted within three months. -/
def commissionAdoptsAfterCouncil (councilActed : Bool) : Bool := !councilActed

/-- Art. 2(2)(c): if the Council has acted, the Commission does not adopt. -/
theorem no_adoption_when_council_acted : commissionAdoptsAfterCouncil true = false := rfl

/-- Art. 2(2)(c): the Council period, three months. -/
def councilMonths : Nat := 3

/-- Art. 2(2)(c): the end of the Council period, under Regulation 1182/71. -/
def councilDeadline (hol : List Date) (proposal : Date) : Nat :=
  periodEnd hol proposal (.months councilMonths)

/-- Art. 2(2)(c): the Council period lasts at least three months. -/
theorem councilDeadline_ge (hol : List Date) (d : Date) :
    (d.addMonths 3).toDays ≤ councilDeadline hol d := by
  unfold councilDeadline councilMonths
  exact lastDay_le_periodEnd hol d (.months 3)

/-! ## Extension of the Annex list (Art. 3) -/

/-- Art. 3(1): the Commission reports on extending the Annex list and on supervision. -/
def reportDuty (submitted : Bool) : Bool := submitted

/-- Art. 3(2): the Council extends the list by qualified majority on a Commission proposal. -/
def mayExtend (qualifiedMajority commissionProposal : Bool) : Bool :=
  qualifiedMajority && commissionProposal

/-- Art. 3(2): without a Commission proposal the list is not extended. -/
theorem no_extension_without_proposal (q : Bool) : mayExtend q false = false := by
  cases q <;> rfl

/-- Art. 3(2): with both, the list is extended. -/
theorem extension_decided : mayExtend true true = true := rfl

/-- Art. 3(3): pending the decision, Member States may protect species for products not
    covered, in compliance with the Treaty. -/
def mayProtect (pendingDecision treatyCompliant : Bool) : Bool :=
  pendingDecision && treatyCompliant

/-- Art. 3(3): after the decision, the protective power of this paragraph no longer applies. -/
theorem protection_only_pending (t : Bool) : mayProtect false t = false := by
  cases t <;> rfl

end EuLaw.Environment.CetaceanImports
