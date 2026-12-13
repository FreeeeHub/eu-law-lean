import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Institutions.Comitology
import EuLawLean.Security.SAFE

/-!
# EDIRPA: Regulation (EU) 2023/2418 (defence industry reinforcement through common procurement)

Regulation (EU) 2023/2418 of the European Parliament and of the Council of 18 October 2023 on
establishing an instrument for the reinforcement of the European defence industry through common
procurement (EDIRPA), OJ L, 2023/2418, 26.10.2023, ELI <http://data.europa.eu/eli/reg/2023/2418/oj>,
CELEX 32023R2418.

## Version used

Original text 32023R2418 (CELLAR). CELLAR records one consolidated version, 02023R2418-20231026,
identical to the original, and no amending act. Pending proposals were not checked; none is
modelled. No judgment of the Court of Justice was searched for; none is cited. The calls, the
work programme and the awarded actions were not checked.

Amounts are in euro cents, rates in basis points.

## Checked figures and rules

* Arts. 1 and 17: the Instrument runs from 27 October 2023 to 31 December 2025; entry into force
  on the day following publication (26 October 2023), i.e. 27 October 2023.
* Art. 2(1) and Art. 8(1)(c): common procurement by at least three Member States.
* Art. 4(1): envelope EUR 300 million in current prices.
* Art. 5: associated countries are the EEA EFTA States (Iceland, Liechtenstein, Norway).
* Art. 6(3): retroactive eligibility of actions started from 24 February 2022 and not completed
  before the signature of the grant agreement.
* Art. 7(3): Union contribution per action at most 15 % of the envelope (EUR 45 million) and
  15 % of the estimated value of the common procurement contract. Art. 7(4): 20 % (EUR 60 million)
  where Ukraine or Moldova receive additional quantities, or at least 15 % of the estimated value
  goes to SMEs or mid-caps.
* Art. 8(1): cooperation for common procurement, new or extended to at least one new country,
  at least three Member States, Art. 9 conditions; Art. 8(2): no actions prohibited by
  international law, no lethal autonomous weapons without meaningful human control.
* Art. 9(1) to (3): procurement agent appointed by unanimity; additional quantities for Ukraine
  or Moldova authorised unanimously.
* Art. 9(5) to (9): contractors and involved subcontractors established and managed in the Union
  or an associated country, not third-country controlled unless screened under Regulation
  2019/452 or covered by verified guarantees; assets inside unless no alternative.
* Art. 9(10) and (11): no restriction by a non-associated third country on use, except for
  urgent and critical products with a feasibility commitment, in use before 24 February 2022 in a
  majority of the participating Member States.
* Art. 9(12): components originating in the Union or associated countries at least 65 % of the
  estimated value of the end product. Art. 9(13): an involved subcontractor provides critical
  inputs and is allocated at least 15 % of the contract value.
* Art. 10: eligible entities. Art. 11(1): ten award criteria.
* Art. 12(2) and Art. 16(3): work programme by examination procedure; no opinion means no
  adoption.
* Art. 14(2): evaluation report by 31 December 2026.

## Assumptions

1. Art. 7(3) and (4): both caps apply at once; the contribution is lawful if it does not exceed
   the lower of the two.
2. Art. 9(11)(b): "a majority" of the participating Member States means more than half of them.
3. Art. 9(12): "not lower than 65 %" is checked as `100 * union ≥ 65 * value`.

Not modelled: Arts. 3, 4(2) to (4), 6(1), (2) and (4), 9(4), (7), (8), 11(2) and (3), 12(3) and
(4), 13, 14(1), (3) to (5), 15.
-/

namespace EuLaw.Programmes.EDIRPA

open EuLaw.Time

/-! ## Dates (Arts. 1, 6, 14 and 17) -/

/-- Art. 17: published in the Official Journal on 26 October 2023 (OJ L, 2023/2418). -/
def published : Date := ⟨2023, 10, 26⟩

/-- Art. 17: entry into force on the day following publication. -/
def entryIntoForce : Date :=
  Institutions.OfficialJournal.entryIntoForce published (some .dayFollowing)

/-- Art. 1: the period of the Instrument starts on 27 October 2023. -/
def periodStart : Date := ⟨2023, 10, 27⟩

/-- Art. 1: the period ends on 31 December 2025. -/
def periodEnd : Date := ⟨2025, 12, 31⟩

/-- Arts. 1 and 17: the period starts on the day of entry into force. -/
theorem period_starts_at_entry : entryIntoForce = periodStart := by decide

/-- Art. 1: whether a day falls within the period of the Instrument. -/
def inPeriod (d : Date) : Bool := decide (periodStart ≤ d) && decide (d ≤ periodEnd)

/-- Art. 6(3) and Art. 9(11)(b): 24 February 2022, the reference date. -/
def referenceDate : Date := ⟨2022, 2, 24⟩

/-- Art. 6(3): an action started before the request may be covered if it did not start before
    24 February 2022 and is not completed before the signature of the grant agreement (`none`: not
    completed). -/
def retroactiveOk (started signature : Date) (completed : Option Date) : Bool :=
  decide (referenceDate ≤ started) &&
    match completed with
    | none => true
    | some c => decide (signature ≤ c)

/-- Art. 14(2): evaluation report by 31 December 2026. -/
def evaluationReportDue : Date := ⟨2026, 12, 31⟩

/-! ## Budget and caps (Arts. 4 and 7) -/

/-- Art. 4(1): financial envelope, EUR 300 million. -/
def envelope : Nat := 300_000_000 * 100

/-- Art. 7(4)(a) and (b): facts enabling the higher cap. -/
structure CapFacts where
  /-- Art. 7(4)(a) and Art. 9(3): Ukraine or Moldova receive additional quantities. -/
  ukraineOrMoldova : Bool := false
  /-- Art. 7(4)(b): share of the estimated value allocated to SMEs or mid-caps, basis points. -/
  smeShareBp : Nat := 0
  deriving DecidableEq, Repr

/-- Art. 7(3) and (4): the cap, 15 % or, if a condition of Art. 7(4) is met, 20 %. -/
def capBp (f : CapFacts) : Nat :=
  if f.ukraineOrMoldova || decide (1500 ≤ f.smeShareBp) then 2000 else 1500

/-- Art. 7(3) and (4), Assumption 1: the maximum Union contribution to an action whose common
    procurement contract has estimated value `value`. -/
def maxContribution (f : CapFacts) (value : Nat) : Nat :=
  min (envelope * capBp f / 10000) (value * capBp f / 10000)

/-- Art. 7(3) and (4): whether a contribution is within the caps. -/
def contributionOk (f : CapFacts) (value contribution : Nat) : Bool :=
  decide (contribution ≤ maxContribution f value)

/-- Art. 7(4): the 20 % cap requires one of its two conditions. -/
theorem higher_cap_conditions (f : CapFacts) (h : capBp f = 2000) :
    f.ukraineOrMoldova = true ∨ 1500 ≤ f.smeShareBp := by
  unfold capBp at h
  by_cases hu : f.ukraineOrMoldova = true
  · exact Or.inl hu
  · by_cases hs : 1500 ≤ f.smeShareBp
    · exact Or.inr hs
    · simp [hu, hs] at h

/-- Art. 7(3): the 15 % cap on the envelope is EUR 45 million; Art. 7(4): the 20 % cap is
    EUR 60 million. -/
theorem envelope_caps :
    envelope * 1500 / 10000 = 45_000_000 * 100 ∧ envelope * 2000 / 10000 = 60_000_000 * 100 := by
  decide

/-- Arts. 4(1) and 7(3): at most six actions can each receive the 15 % maximum within the
    envelope. -/
theorem at_most_six_at_fifteen (n : Nat) (h : n * (envelope * 1500 / 10000) ≤ envelope) :
    n ≤ 6 := by
  simp only [envelope] at h
  omega

/-- Arts. 4(1) and 7(4): at most five actions can each receive the 20 % maximum. -/
theorem at_most_five_at_twenty (n : Nat) (h : n * (envelope * 2000 / 10000) ≤ envelope) :
    n ≤ 5 := by
  simp only [envelope] at h
  omega

/-! ## Eligible actions (Arts. 2, 5, 8 and 10) -/

/-- Art. 5: the associated countries, EEA EFTA States. -/
inductive Associated where
  | iceland | liechtenstein | norway
  deriving DecidableEq, Repr

/-- Art. 8(1) and (2): the facts of an action. -/
structure Action where
  /-- Art. 8(1)(c): participating Member States. -/
  memberStates : Nat
  /-- Art. 5: participating associated countries. -/
  associated : List Associated := []
  /-- Art. 8(1)(a): addresses the most urgent and critical needs, objectives of Art. 3. -/
  urgentCriticalNeeds : Bool := true
  /-- Art. 8(1)(b): new cooperation, or existing cooperation extended to a new country. -/
  newOrExtended : Bool := true
  /-- Art. 8(1)(d): the conditions of Art. 9 are met. -/
  art9Met : Bool := true
  /-- Art. 8(2)(a): goods or services prohibited by international law. -/
  prohibitedByIntlLaw : Bool := false
  /-- Art. 8(2)(b): lethal autonomous weapons without meaningful human control. -/
  autonomousWeaponsNoControl : Bool := false
  deriving DecidableEq, Repr

/-- Art. 2(1) and Art. 8(1)(c): common procurement needs at least three Member States. -/
def minMemberStates : Nat := 3

/-- Art. 8(1) and (2): eligibility of an action. -/
def Action.eligible (a : Action) : Bool :=
  a.urgentCriticalNeeds && a.newOrExtended && decide (minMemberStates ≤ a.memberStates) &&
    a.art9Met && !a.prohibitedByIntlLaw && !a.autonomousWeaponsNoControl

/-- Art. 8(1)(c): a consortium of two Member States is never eligible, whatever the number of
    associated countries. -/
theorem two_states_never (a : Action) (h : a.memberStates ≤ 2) : a.eligible = false := by
  have h3 : decide (minMemberStates ≤ a.memberStates) = false :=
    decide_eq_false (by simp only [minMemberStates]; omega)
  simp [Action.eligible, h3]

/-- Art. 10: eligible entities. -/
inductive Entity where
  /-- Art. 10(a): public authorities of Member States. -/
  | memberStateAuthority
  /-- Art. 10(b): public authorities of associated countries. -/
  | associatedAuthority
  /-- Art. 10(c) and Art. 2(5): procurement agents. -/
  | procurementAgent
  /-- Any other entity, for instance an undertaking. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 10: only public authorities and procurement agents are eligible for funding. -/
def Entity.eligible : Entity → Bool
  | .other => false
  | _ => true

/-! ## Procurement agent and additional quantities (Art. 9(1) to (3)) -/

/-- Art. 2(5): kinds of procurement agent. -/
inductive AgentKind where
  /-- Art. 2(5): a contracting authority established in a Member State or an associated country. -/
  | contractingAuthority
  /-- Art. 2(5): the European Defence Agency. -/
  | eda
  /-- Art. 2(5): an international organisation. -/
  | internationalOrganisation
  /-- Any other body. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 2(5) and Art. 9(1): the agent is of a lawful kind and appointed by all the participating
    countries (unanimity). -/
def agentOk (k : AgentKind) (inFavour participants : Nat) : Bool :=
  k != .other && inFavour == participants && decide (0 < participants)

/-- Art. 9(3): additional quantities for Ukraine or Moldova need the approval of every
    participating Member State. -/
def additionalQuantitiesAuthorised (approvals participatingStates : Nat) : Bool :=
  approvals == participatingStates

/-! ## Contractors and subcontractors (Art. 9(5) to (9), (13)) -/

/-- Art. 9(5) and (6): a contractor or subcontractor involved in the common procurement. -/
structure Undertaking where
  /-- Art. 9(5): established in the Union or an associated country. -/
  establishedInside : Bool
  /-- Art. 9(5): executive management structures in the Union or an associated country. -/
  managementInside : Bool
  /-- Art. 9(5): controlled by a non-associated third country or entity. -/
  foreignControlled : Bool := false
  /-- Art. 9(5): screened under Regulation 2019/452, with mitigation where necessary. -/
  screened : Bool := false
  /-- Art. 9(6): guarantees verified by the Member State or associated country of establishment. -/
  verifiedGuarantees : Bool := false
  /-- Art. 9(9): the infrastructure and assets used are inside. -/
  assetsInside : Bool := true
  /-- Art. 9(9): no readily available alternative inside, and use outside does not contravene
      security and defence interests and the objectives. -/
  assetsOutsideJustified : Bool := false
  deriving DecidableEq, Repr

/-- Art. 9(5) and (6): establishment, management and control; Art. 9(9): assets. -/
def Undertaking.ok (u : Undertaking) : Bool :=
  let control :=
    (u.managementInside && (!u.foreignControlled || u.screened)) ||
      (u.foreignControlled && u.verifiedGuarantees)
  u.establishedInside && control && (u.assetsInside || u.assetsOutsideJustified)

/-- Art. 9(5) and (6): an undertaking established outside the Union and the associated countries
    never qualifies. -/
theorem outside_never (u : Undertaking) (h : u.establishedInside = false) : u.ok = false := by
  simp [Undertaking.ok, h]

/-- Art. 9(13): the threshold for a subcontractor to be involved, 15 % of the contract value (the
    same figure as Art. 16 of the SAFE Regulation 2025/1106). -/
def involvedThresholdBp : Nat := 1500

/-- Art. 9(13): the involved-subcontractor threshold equals SAFE's. -/
theorem threshold_as_safe : involvedThresholdBp = Security.SAFE.involvedThresholdBp := rfl

/-- Art. 9(13): a subcontractor is involved if it provides critical inputs with unique attributes
    essential to the product and is allocated at least 15 % of the contract value. -/
def subcontractorInvolved (criticalInputs : Bool) (shareBp : Nat) : Bool :=
  criticalInputs && decide (involvedThresholdBp ≤ shareBp)

/-- Art. 9(4) and (13): the Art. 9(5) to (9) requirements bind contractors and involved
    subcontractors only. -/
def subcontractorOk (criticalInputs : Bool) (shareBp : Nat) (u : Undertaking) : Bool :=
  !subcontractorInvolved criticalInputs shareBp || u.ok

/-! ## Products (Art. 9(10) to (12)) -/

/-- Art. 9(10) and (11): the facts about restrictions on the use of the product. -/
structure Restriction where
  /-- Art. 9(10): subject to a restriction by a non-associated third country or entity limiting a
      Member State's use. -/
  restricted : Bool
  /-- Art. 9(11): an urgent and critical defence product. -/
  urgentCritical : Bool := false
  /-- Art. 9(11)(a): commitment to study replacing the restricted components. -/
  feasibilityCommitment : Bool := false
  /-- Art. 9(11)(b): participating Member States whose armed forces used it before
      24 February 2022. -/
  statesUsingBefore : Nat := 0
  /-- Art. 9(11)(b): participating Member States. -/
  participatingStates : Nat := 3
  deriving DecidableEq, Repr

/-- Art. 9(10) and (11), Assumption 2: no restriction, or the derogation for urgent and critical
    products with a feasibility commitment, in use before 24 February 2022 in more than half of
    the participating Member States. -/
def Restriction.ok (r : Restriction) : Bool :=
  !r.restricted ||
    (r.urgentCritical && r.feasibilityCommitment &&
      decide (r.participatingStates < 2 * r.statesUsingBefore))

/-- Art. 9(12): minimum share of components from the Union or associated countries, 65 %. -/
def unionComponentsMinBp : Nat := 6500

/-- Art. 9(12), Assumption 3: the cost of Union or associated-country components is at least
    65 % of the estimated value of the end product, and no component comes from a third country
    contravening security and defence interests. -/
def componentsOk (value unionCost : Nat) (hostileSource : Bool) : Bool :=
  !hostileSource && decide (value * unionComponentsMinBp ≤ unionCost * 10000)

/-- Art. 9(12): the complement is the 35 % non-Union ceiling also used by SAFE (Art. 16 of
    Regulation 2025/1106). -/
theorem complement_as_safe : unionComponentsMinBp + Security.SAFE.componentCapBp = 10000 := rfl

/-- Art. 9(12): when the rule is met, components from elsewhere cost at most 35 % of the value. -/
theorem nonUnion_at_most_35 (value unionCost : Nat) (h : componentsOk value unionCost false = true)
    (hle : unionCost ≤ value) : 10000 * (value - unionCost) ≤ 3500 * value := by
  have h' : value * 6500 ≤ unionCost * 10000 := by
    simp only [componentsOk, unionComponentsMinBp, Bool.not_false, Bool.true_and] at h
    exact of_decide_eq_true h
  omega

/-! ## Award, work programme and committee (Arts. 11, 12 and 16) -/

/-- Art. 11(1)(a) to (j): the award criteria. -/
inductive AwardCriterion where
  | participants | estimatedValue | edtibContribution | stockpiles | cooperation | obstacles
  | adaptation | smes | crossBorderSupply | quality
  deriving DecidableEq, Repr

/-- Art. 11(1): the ten award criteria. -/
def awardCriteria : List AwardCriterion :=
  [.participants, .estimatedValue, .edtibContribution, .stockpiles, .cooperation, .obstacles,
    .adaptation, .smes, .crossBorderSupply, .quality]

/-- Art. 11(1): ten criteria. -/
theorem ten_criteria : awardCriteria.length = 10 := rfl

/-- Art. 12(2) and Art. 16(3): the work programme is adopted by examination procedure, and where
    the committee delivers no opinion the Commission does not adopt (Art. 5(4)(b) of Regulation
    182/2011). -/
def committeeContext : Institutions.Comitology.Context :=
  { subject := .other, noOpinionBars := true, allParticipate := true }

end EuLaw.Programmes.EDIRPA
