import EuLawLean.Social.PensionersSickness

/-!
# Accidents at work, occupational diseases and death grants in Regulation (EC) No 883/2004

Title III, Chapter 2 (benefits in respect of accidents at work and occupational diseases,
Arts. 36 to 41) and Chapter 3 (death grants, Arts. 42 and 43).

Sources, retrieved from CELLAR on 12 December 2026:
* Regulation (EC) No 883/2004 on the coordination of social security systems,
  <https://eur-lex.europa.eu/eli/reg/2004/883/oj>, consolidated text `02004R0883-20261101`;
* the previous consolidated text `02004R0883-20190731`, for Arts. 1(va), 19(1) and 20(1) in the
  version that still applies.

## Which version applies

Arts. 36 to 43 have the same wording in both consolidated texts: Art. 36(1) in the version of
Regulation (EC) No 988/2009, Art. 36(2a) inserted by Regulation (EU) No 465/2012, the rest
unchanged since 2004. Regulation (EU) 2026/2359 did not amend them, but it reworded three
provisions to which the Chapter refers, with application from 2 November 2028 (Art. 91, third
paragraph, point (2)(a), (g) and (h)):
* Art. 19(1): the benefits in kind which become necessary "on medical grounds" during a stay,
  now "on medical grounds or due to the need for long-term care";
* Art. 20(1): the authorisation is now sought only for travel to receive benefits in kind
  "as referred to in Article 1, point (va)(i)", that is medical care;
* Art. 1(va)(i): until then medical care including long-term care benefits in kind; from then
  medical care only, long-term care benefits in kind moving to a new point (ia). Point (ii), on
  accidents at work and occupational diseases, still refers to "point (i) above".
The model selects the version by the date of the situation with `versionOn`. On
12 December 2026 the former text of Arts. 19(1) and 20(1) applies.

## What is modelled

1. Art. 36(1), (2) and (2a): for a situation (competent Member State, Member State of residence,
   Member State where the benefits in kind are provided, purpose of the stay), whether there is
   a right to benefits in kind, which institution provides them, under which legislation and
   which institution bears the cost; the rules of Arts. 17, 18(1), 19(1) and 20(1) are stated
   here as far as this Chapter needs them (`art19Necessary`, `authorisationRequired`); the
   mandatory authorisation of Art. 36(2a), compared with Art. 20(2).
2. Art. 36(3) with Art. 21: cash benefits from the competent institution, and the average income
   taken only from periods completed under the competent legislation.
3. Art. 37: costs of transport of the person and of the body.
4. Art. 38: the single legislation for an occupational disease contracted under several
   legislations.
5. Art. 39: aggravation of an occupational disease, the supplement equal to the difference, and
   the bar on rules of reduction, suspension or withdrawal.
6. Art. 40: Member States without insurance against accidents at work (paras 1 and 2), and the
   conditions of the equivalence of earlier or later accidents (para. 3).
7. Art. 41: reimbursement on actual costs, or by agreement.
8. Arts. 42 and 43: death grants, the deemed place of death and the deemed residence of a
   pensioner, with the institution responsible under Arts. 24 and 25 taken from
   `PensionersSickness`.

The sickness chapter is modelled in `EuLawLean/Social/SicknessBenefits.lean` (Arts. 17 to 21
and 31 to 35) and `EuLawLean/Social/PensionersSickness.lean` (Arts. 22 to 30). The rules of
Arts. 17 to 20 and 35 to which Arts. 36 and 41 refer are restated here in small local
definitions, as far as this Chapter needs them; Art. 43 takes the institution responsible under
Arts. 24 and 25 from `PensionersSickness.outcome`.

Assumptions (also stated at each definition):
* Art. 36(2) is read literally: a person who resides or stays in a Member State other than the
  competent Member State is entitled to the special benefits in kind of the accidents at work
  scheme, without the condition of Art. 19(1) that the benefits become necessary during the
  stay. Art. 36(1) keeps Art. 20(1), so travel with the purpose of receiving the benefits still
  needs an authorisation, which Art. 36(2a) makes mandatory in some cases. The other reading,
  where a stay gives a right only to benefits which become necessary on medical grounds (Art.
  19(1)), is `StayReading.necessityApplies`; `readings_differ_only_for_stay` and
  `readings_disagree` show where the two part.
* Long-term care: whether an accidents at work scheme provides long-term care benefits in kind
  is national law. If it does, the model applies Arts. 19(1) and 20(1) to them as to sickness
  benefits: from 2 November 2028 travel to receive them needs no authorisation under Art. 20(1)
  and falls under the rules on stays. Art. 87b(5) (long-term care applications submitted before
  2 November 2028) concerns Title III, Chapter 1 and is not applied here.
* Art. 38: "the last of those States whose conditions are satisfied" is read in the order of
  the periods of activity: the latest period after which the conditions are satisfied decides,
  even if the State also appears earlier in the career.
* Art. 39(b): where the person pursued the activity under the legislations of several other
  Member States while in receipt of benefits, the input names one of them, the second Member
  State (the text speaks of a single one).
* Art. 39(b): the supplement is `after - before`, in natural numbers: zero if the second State's
  legislation would give no more after the aggravation than before.
* Art. 40(3): conditions (a) and (b) are inputs, worded as in the text.
* Amounts in the Arts. 37 and 41 definitions are national: the model says who meets a cost and
  on what basis, not how much.

Not modelled: national law (what an accident at work or an occupational disease is, the
conditions of entitlement, the amounts, the degree of incapacity and how degrees combine), the
list of benefits of Art. 19(2), Art. 20(2) to (4) and Art. 18(2) (Art. 36(1) does not refer to
them), and the implementing rules of Regulation (EC) No 987/2009, Arts. 33 to 42
(procedures, disputes on the occupational nature of the accident (Art. 35), the procedure going
back from Member State to Member State for an occupational disease (Art. 36(2) and (3)),
advance payments (Art. 37), claims for death grants (Art. 42)) and Annex 2 to that Regulation
(special schemes for civil servants).
-/

namespace EuLaw.Social.AccidentsAtWork

open EuLaw.Time EuLaw.Social.SocialSecurity

/-! ## The rules of the sickness chapter to which Art. 36(1) refers -/

/-- The kind of benefits in kind concerned (Art. 1(va)): medical care, or long-term care. -/
inductive Care where
  | medical
  | longTermCare
  deriving DecidableEq, Repr

/-- Art. 19(1), as applied by Art. 36(1): whether benefits in kind of the given kind which a
    person needs during a stay are benefits which become necessary during the stay. Former text:
    "on medical grounds" only; text applicable from 2 November 2028: "on medical grounds or due
    to the need for long-term care". `none` stands for benefits which do not become necessary
    during the stay. The full model of Art. 19 is in `SicknessBenefits`. -/
def art19Necessary : Version → Option Care → Bool
  | _, some .medical => true
  | .reformed, some .longTermCare => true
  | _, _ => false

/-- Art. 20(1), as applied by Art. 36(1): whether travel to another Member State with the
    purpose of receiving benefits in kind of the given kind needs an authorisation from the
    competent institution. Former text: any benefits in kind (Art. 1(va)(i) then included
    long-term care); text applicable from 2 November 2028: only those of Art. 1(va)(i), medical
    care. -/
def authorisationRequired : Version → Care → Bool
  | .current, _ => true
  | .reformed, k => k == .medical

/-- Art. 20(2), second sentence, stated here for comparison (its full model is in
    `SicknessBenefits`): the authorisation must be accorded where the treatment is among the
    benefits provided for by the legislation of the Member State of residence and cannot be given
    there within a medically justifiable time limit. -/
def art20MustGrant (inBasketOfResidence availableInTime : Bool) : Bool :=
  inBasketOfResidence && !availableInTime

/-- Art. 36(2a): the competent institution may not refuse the authorisation of Art. 20(1) to a
    person who has sustained an accident at work or contracted an occupational disease and is
    entitled to benefits chargeable to that institution, where the treatment appropriate to his
    or her condition cannot be given in the Member State of residence within a medically
    justifiable time limit. -/
def art36MustGrant (entitledChargeable availableInTime : Bool) : Bool :=
  entitledChargeable && !availableInTime

/-- Arts. 20(1) and 36(2a): the authorisation is granted where it must be, and otherwise as the
    competent institution decides (`discretion`). -/
def authorisationGranted (entitledChargeable availableInTime discretion : Bool) : Bool :=
  art36MustGrant entitledChargeable availableInTime || discretion

/-- Art. 36(2a) is more favourable than Art. 20(2): for a person entitled to benefits chargeable
    to the competent institution, every case where Art. 20(2) compels the authorisation is a case
    where Art. 36(2a) does. -/
theorem art36_covers_art20 (b a : Bool) (h : art20MustGrant b a = true) :
    art36MustGrant true a = true := by
  cases b <;> cases a <;> simp_all [art20MustGrant, art36MustGrant]

/-- Art. 36(2a) does not require the treatment to be among the benefits of the Member State of
    residence: a treatment outside that basket, not available in time, must be authorised under
    Art. 36(2a) and need not be under Art. 20(2). -/
theorem art36_without_basket :
    art20MustGrant false false = false ∧ art36MustGrant true false = true := by
  decide

/-- Art. 36(2a): when the treatment can be given in time in the Member State of residence, the
    authorisation is in the discretion of the competent institution. -/
theorem in_time_discretionary (e d : Bool) : authorisationGranted e true d = d := by
  cases e <;> cases d <;> rfl

/-! ## Benefits in kind (Art. 36(1), (2) and (2a), Art. 40(1) and (2)) -/

/-- The branch of the institution: accidents at work and occupational diseases, or sickness
    (Art. 40(1) and (2)). -/
inductive Branch where
  | accidentsAtWork
  | sickness
  deriving DecidableEq, Repr

/-- Why the person is in the Member State where the benefits in kind are provided, when it is
    neither the Member State of residence nor the competent Member State. -/
inductive Purpose where
  /-- A stay; `need` is the kind of benefits which become necessary during it, if any. -/
  | stay (need : Option Care)
  /-- Travel with the purpose of receiving benefits in kind of the given kind (Art. 20(1)). -/
  | treatment (care : Care)
  deriving DecidableEq, Repr

/-- The rule under which the benefits in kind are provided. -/
inductive Basis where
  /-- The person resides in the competent Member State and is there: national law alone. -/
  | national
  /-- Art. 36(1) with Art. 17 and Art. 36(2): residence outside the competent Member State. -/
  | residence
  /-- Art. 36(1) with Art. 18(1): stay in the competent Member State, residence elsewhere. -/
  | stayInCompetent
  /-- Art. 36(2) (and, under the other reading, Art. 19(1)): stay elsewhere. -/
  | stay
  /-- Art. 36(1) with Art. 20(1), Art. 36(2) and (2a): authorised travel for treatment. -/
  | authorisedTreatment
  deriving DecidableEq, Repr

/-- Which institution provides the benefits in kind, under which legislation, and which
    institution bears the cost. -/
structure Provision where
  provider : MemberState
  providerBranch : Branch
  legislation : MemberState
  payer : MemberState
  payerBranch : Branch
  basis : Basis
  deriving DecidableEq, Repr

/-- The situation of a person who has sustained an accident at work or contracted an
    occupational disease, when benefits in kind are sought. -/
structure Case where
  date : Date
  competent : MemberState
  residence : MemberState
  /-- The Member State where the benefits in kind are provided. -/
  place : MemberState
  /-- Only used when `place` is neither the Member State of residence nor the competent one. -/
  purpose : Purpose := .stay (some .medical)
  /-- Art. 20(1): the competent institution authorised the travel. -/
  authorised : Bool := false
  /-- Art. 40(1): there is insurance against accidents at work or occupational diseases in the
      Member State where the benefits are provided, with an institution responsible for benefits
      in kind. -/
  insuranceAtPlace : Bool := true
  /-- Art. 40(2): there is insurance against accidents at work or occupational diseases in the
      competent Member State. -/
  insuranceInCompetent : Bool := true
  /-- Art. 40(2): the person is entitled to benefits in kind in the event of sickness, maternity
      or equivalent paternity under the legislation of the competent Member State. -/
  sicknessEntitled : Bool := false
  /-- Art. 40(2): the accident was sustained, or the disease suffered, during a residence or stay
      in another Member State. -/
  occurredAbroad : Bool := true
  deriving DecidableEq, Repr

/-- The two readings of Art. 36(2) for a stay (see the module docstring). -/
inductive StayReading where
  /-- Art. 36(2) as written: a stay gives a right to the special benefits in kind. -/
  | literal
  /-- A stay gives a right only to benefits which become necessary during it (Art. 19(1)). -/
  | necessityApplies
  deriving DecidableEq, Repr

/-- The version of Arts. 19(1) and 20(1) applicable on the date of the situation. -/
def Case.version (c : Case) : Version := versionOn c.date

/-- Art. 40(2): the Chapter applies where the competent Member State insures against accidents
    at work and occupational diseases, and otherwise to a person entitled there to sickness,
    maternity or equivalent paternity benefits in kind who sustains the accident or suffers the
    disease during a residence or stay in another Member State. -/
def Case.chapterApplies (c : Case) : Bool :=
  c.insuranceInCompetent || (c.sicknessEntitled && c.occurredAbroad)

/-- Art. 40(2), last sentence: without insurance against accidents at work in the competent
    Member State, the costs are borne by the institution competent for benefits in kind under its
    legislation, that is in the event of sickness. -/
def Case.payerBranch (c : Case) : Branch :=
  if c.insuranceInCompetent then .accidentsAtWork else .sickness

/-- Art. 36(2), Arts. 17, 19(1) and 20(1): the institution of the place of residence or stay
    provides the benefits in kind on behalf of the competent institution, in accordance with the
    legislation it applies, as though the person were insured under it. Art. 40(1): without
    insurance against accidents at work there, or without an institution responsible for
    benefits in kind, the institution responsible in the event of sickness provides them. -/
def Case.onBehalf (c : Case) (b : Basis) : Provision :=
  { provider := c.place
    providerBranch := if c.insuranceAtPlace then .accidentsAtWork else .sickness
    legislation := c.place
    payer := c.competent
    payerBranch := c.payerBranch
    basis := b }

/-- Art. 36(2) or Art. 19(1), depending on the reading: a stay outside the Member State of
    residence and the competent Member State. -/
def Case.stayRule (c : Case) (r : StayReading) (need : Option Care) : Option Provision :=
  match r with
  | .literal => some (c.onBehalf .stay)
  | .necessityApplies => if art19Necessary c.version need then some (c.onBehalf .stay) else none

/-- Art. 18(1): in the competent Member State the competent institution provides the benefits at
    its own expense, under its legislation, as though the person resided there; national law
    alone when the person does reside there. -/
def Case.inCompetent (c : Case) : Provision :=
  { provider := c.competent
    providerBranch := c.payerBranch
    legislation := c.competent
    payer := c.competent
    payerBranch := c.payerBranch
    basis := if c.residence = c.competent then .national else .stayInCompetent }

/-- Art. 36 with Arts. 17, 18(1), 19(1) and 20(1), and Art. 40(1) and (2): the benefits in kind,
    if any. -/
def benefitsInKind (r : StayReading) (c : Case) : Option Provision :=
  if !c.chapterApplies then none
  else if c.place = c.competent then some c.inCompetent           -- Art. 18(1)
  else if c.place = c.residence then
    some (c.onBehalf .residence)                                  -- Arts. 17 and 36(2)
  else
    match c.purpose with
    | .stay need => c.stayRule r need                             -- Art. 36(2)
    | .treatment k =>
      if authorisationRequired c.version k then
        if c.authorised then some (c.onBehalf .authorisedTreatment) else none  -- Art. 20(1)
      else c.stayRule r (some k)

theorem stayRule_eq (c : Case) (r : StayReading) (n : Option Care) (p : Provision)
    (h : c.stayRule r n = some p) : p = c.onBehalf .stay := by
  unfold Case.stayRule at h
  split at h
  · cases h; rfl
  · split at h
    · cases h; rfl
    · simp at h

/-- Every provision is either that of the competent institution in the competent Member State
    (Art. 18(1)) or one made on its behalf by the institution of the place (Arts. 17, 19(1),
    20(1) and 36(2)). -/
theorem provision_cases (r : StayReading) (c : Case) (p : Provision)
    (h : benefitsInKind r c = some p) :
    (c.place = c.competent ∧ p = c.inCompetent) ∨ ∃ b, p = c.onBehalf b := by
  unfold benefitsInKind at h
  split at h
  · simp at h
  · split at h
    · rename_i hp; cases h; exact Or.inl ⟨hp, rfl⟩
    · split at h
      · cases h; exact Or.inr ⟨_, rfl⟩
      · split at h
        · exact Or.inr ⟨_, stayRule_eq c r _ p h⟩
        · split at h
          · split at h
            · cases h; exact Or.inr ⟨_, rfl⟩
            · simp at h
          · exact Or.inr ⟨_, stayRule_eq c r _ p h⟩

/-- Art. 36(2) and Art. 18(1): whatever the case, the cost is borne by the competent Member
    State. -/
theorem payer_competent (r : StayReading) (c : Case) (p : Provision)
    (h : benefitsInKind r c = some p) : p.payer = c.competent := by
  rcases provision_cases r c p h with ⟨_, rfl⟩ | ⟨b, rfl⟩ <;> rfl

/-- Arts. 17, 18(1), 19(1), 20 and 36(2): the benefits are always provided under the legislation
    of the Member State where they are provided, by an institution of that Member State. -/
theorem legislation_of_provider (r : StayReading) (c : Case) (p : Provision)
    (h : benefitsInKind r c = some p) : p.legislation = p.provider ∧ p.provider = c.place := by
  rcases provision_cases r c p h with ⟨hp, rfl⟩ | ⟨b, rfl⟩
  · exact ⟨rfl, hp.symm⟩
  · exact ⟨rfl, rfl⟩

/-- Arts. 17 and 36(2): residence outside the competent Member State always gives a right to
    benefits in kind in the Member State of residence, at the expense of the competent
    institution, whatever their purpose and without authorisation. -/
theorem residence_covered (r : StayReading) (c : Case) (ha : c.chapterApplies = true)
    (hp : c.place = c.residence) (hc : c.residence ≠ c.competent) :
    benefitsInKind r c = some (c.onBehalf .residence) := by
  simp [benefitsInKind, ha, hp, hc]

/-- Art. 18(1): in the competent Member State the competent institution provides the benefits at
    its own expense, so there is nothing to reimburse. -/
theorem competent_own_expense (r : StayReading) (c : Case) (ha : c.chapterApplies = true)
    (hp : c.place = c.competent) (p : Provision) (h : benefitsInKind r c = some p) :
    p.provider = p.payer := by
  simp [benefitsInKind, ha, hp] at h
  subst h; rfl

/-- Art. 20(1): until 1 November 2028, travel to receive benefits in kind outside the Member
    State of residence and the competent Member State without authorisation gives no right under
    the Chapter. -/
theorem unauthorised_treatment_current (r : StayReading) (c : Case) (k : Care)
    (hv : c.version = .current) (hp1 : c.place ≠ c.competent) (hp2 : c.place ≠ c.residence)
    (ht : c.purpose = .treatment k) (ha : c.authorised = false) :
    benefitsInKind r c = none := by
  simp [benefitsInKind, hp1, hp2, ht, ha, hv, authorisationRequired]

/-- Art. 20(1) in both versions: travel to receive medical care needs the authorisation. -/
theorem unauthorised_medical (r : StayReading) (c : Case)
    (hp1 : c.place ≠ c.competent) (hp2 : c.place ≠ c.residence)
    (ht : c.purpose = .treatment .medical) (ha : c.authorised = false) :
    benefitsInKind r c = none := by
  cases hv : c.version <;> simp [benefitsInKind, hp1, hp2, ht, ha, hv, authorisationRequired]

/-- Arts. 36(2) and 20(1): an authorised travel for treatment always gives a right to the
    benefits in kind, provided on behalf of the competent institution. -/
theorem authorised_covered (r : StayReading) (c : Case) (k : Care) (ha : c.chapterApplies = true)
    (hp1 : c.place ≠ c.competent) (hp2 : c.place ≠ c.residence)
    (ht : c.purpose = .treatment k) (hau : c.authorised = true) :
    (benefitsInKind r c).isSome = true := by
  cases r <;> cases hv : c.version <;> cases k <;>
    simp [benefitsInKind, ha, hp1, hp2, ht, hau, hv, authorisationRequired, Case.stayRule,
      art19Necessary]

/-- The two readings of Art. 36(2) agree everywhere except for a stay outside the Member State
    of residence and the competent Member State. -/
theorem readings_differ_only_for_stay (c : Case)
    (h : benefitsInKind .literal c ≠ benefitsInKind .necessityApplies c) :
    c.place ≠ c.competent ∧ c.place ≠ c.residence := by
  constructor
  · intro hp; apply h; simp [benefitsInKind, hp]
  · intro hp
    by_cases hc : c.place = c.competent
    · apply h; simp [benefitsInKind, hc]
    · apply h; simp [benefitsInKind, hp]

/-- Under the literal reading a stay gives a right to the special benefits in kind even when they
    do not become necessary during it; under the other reading it does not. -/
theorem readings_disagree (c : Case) (ha : c.chapterApplies = true)
    (hp1 : c.place ≠ c.competent) (hp2 : c.place ≠ c.residence) (hs : c.purpose = .stay none) :
    benefitsInKind .literal c = some (c.onBehalf .stay) ∧
      benefitsInKind .necessityApplies c = none := by
  simp [benefitsInKind, ha, hp1, hp2, hs, Case.stayRule, art19Necessary]

/-- Arts. 19(1) and 20(1) as amended by Regulation (EU) 2026/2359: from 2 November 2028 travel
    to receive long-term care benefits in kind of an accidents at work scheme needs no
    authorisation, and the benefits are due as for a stay (under either reading). -/
theorem longTermCare_reformed (r : StayReading) (c : Case) (ha : c.chapterApplies = true)
    (hv : c.version = .reformed) (hp1 : c.place ≠ c.competent) (hp2 : c.place ≠ c.residence)
    (ht : c.purpose = .treatment .longTermCare) :
    benefitsInKind r c = some (c.onBehalf .stay) := by
  cases r <;> simp [benefitsInKind, ha, hp1, hp2, ht, hv, authorisationRequired, Case.stayRule,
    art19Necessary]

/-- Art. 40(1): the absence of insurance against accidents at work in the Member State of
    residence does not take the right away: the sickness institution provides the benefits. -/
theorem no_insurance_at_place (r : StayReading) (c : Case) (ha : c.chapterApplies = true)
    (hp : c.place = c.residence) (hc : c.residence ≠ c.competent)
    (hi : c.insuranceAtPlace = false) :
    (benefitsInKind r c).map (·.providerBranch) = some .sickness := by
  rw [residence_covered r c ha hp hc]
  simp [Case.onBehalf, hi]

/-- Art. 40(2): without insurance against accidents at work in the competent Member State, a
    person not entitled there to sickness benefits in kind has no right under this Chapter. -/
theorem no_insurance_in_competent (r : StayReading) (c : Case)
    (hi : c.insuranceInCompetent = false) (hs : c.sicknessEntitled = false) :
    benefitsInKind r c = none := by
  simp [benefitsInKind, Case.chapterApplies, hi, hs]

/-- Art. 40(2): ... and for a person who is so entitled, the cost falls on the sickness
    institution of the competent Member State. -/
theorem no_insurance_sickness_pays (r : StayReading) (c : Case) (p : Provision)
    (hi : c.insuranceInCompetent = false) (h : benefitsInKind r c = some p) :
    p.payerBranch = .sickness := by
  rcases provision_cases r c p h with ⟨_, rfl⟩ | ⟨b, rfl⟩ <;>
    simp [Case.inCompetent, Case.onBehalf, Case.payerBranch, hi]

/-! ## Cash benefits (Art. 36(3) with Art. 21) -/

/-- Which institution provides cash benefits, under which legislation, at whose expense. -/
structure CashProvision where
  provider : MemberState
  legislation : MemberState
  payer : MemberState
  deriving DecidableEq, Repr

/-- Art. 36(3) with Art. 21(1): cash benefits are provided by the competent institution under its
    legislation; by agreement between the competent institution and the institution of the place
    of residence or stay, the latter may provide them, at the expense of the competent
    institution and under the legislation of the competent Member State. -/
def cashBenefits (competent place : MemberState) (agreement : Bool) : CashProvision :=
  { provider := if agreement then place else competent
    legislation := competent
    payer := competent }

/-- A period during which an income was paid (or a contribution basis applied), under the
    legislation of a Member State. -/
structure IncomePeriod where
  state : MemberState
  months : Nat
  /-- The total income (or contribution basis) for the period. -/
  income : Nat
  deriving DecidableEq, Repr

/-- The periods completed under the legislation of the given Member State. -/
def ownPeriods (competent : MemberState) : List IncomePeriod → List IncomePeriod
  | [] => []
  | p :: l => if p.state = competent then p :: ownPeriods competent l else ownPeriods competent l

/-- Art. 36(3) with Art. 21(2) and (4): a legislation which bases cash benefits on an average
    income (or contribution basis) determines it exclusively from the incomes paid during the
    periods completed under it. Monthly average, rounded down; `none` if there is no such period
    (the Regulation then gives no amount). -/
def averageIncome (competent : MemberState) (l : List IncomePeriod) : Option Nat :=
  let own := ownPeriods competent l
  let months := total (own.map (·.months))
  if months = 0 then none else some (total (own.map (·.income)) / months)

/-- Art. 36(3): cash benefits are always at the expense of the competent institution, under its
    legislation. -/
theorem cash_competent (competent place : MemberState) (a : Bool) :
    (cashBenefits competent place a).payer = competent ∧
      (cashBenefits competent place a).legislation = competent :=
  ⟨rfl, rfl⟩

/-- Art. 21(2): an income earned under the legislation of another Member State does not change
    the average. -/
theorem average_ignores_foreign (competent : MemberState) (p : IncomePeriod)
    (l : List IncomePeriod) (h : p.state ≠ competent) :
    averageIncome competent (p :: l) = averageIncome competent l := by
  simp [averageIncome, ownPeriods, h]

/-! ## Costs of transport (Art. 37) -/

/-- The transport of a person who has sustained an accident at work or is suffering from an
    occupational disease, to the place of residence or to a hospital. -/
structure Transport where
  competent : MemberState
  residence : MemberState
  /-- The Member State of the destination (the place of residence or the hospital). -/
  destination : MemberState
  /-- The legislation of the competent Member State provides for meeting the costs of such
      transport. -/
  legislationProvides : Bool
  /-- Art. 1(f): the person is a frontier worker. -/
  frontierWorker : Bool := false
  /-- The competent institution gave prior authorisation, taking into account the reasons
      justifying the transport. -/
  authorised : Bool := false
  deriving DecidableEq, Repr

/-- Art. 37(1): the competent institution meets the costs of transport to the corresponding place
    in another Member State where the person resides, provided it gave prior authorisation; no
    authorisation is required for a frontier worker. -/
def transportCostsMet (t : Transport) : Bool :=
  t.legislationProvides && t.residence != t.competent && t.destination == t.residence &&
    (t.frontierWorker || t.authorised)

/-- Art. 37(1): a frontier worker needs no authorisation. -/
theorem frontier_no_authorisation (t : Transport) (hl : t.legislationProvides = true)
    (hr : t.residence ≠ t.competent) (hd : t.destination = t.residence)
    (hf : t.frontierWorker = true) : transportCostsMet t = true := by
  simp [transportCostsMet, hl, hr, hd, hf]

/-- Art. 37(1): any other person does. -/
theorem authorisation_needed (t : Transport) (hf : t.frontierWorker = false)
    (ha : t.authorised = false) : transportCostsMet t = false := by
  simp [transportCostsMet, hf, ha]

/-- Art. 37(1): the Regulation extends a transport right of the competent legislation to the
    Member State of residence; it creates none where that legislation has none. -/
theorem no_national_right (t : Transport) (h : t.legislationProvides = false) :
    transportCostsMet t = false := by
  simp [transportCostsMet, h]

/-- The transport of the body of a person killed in an accident at work to the place of
    burial. -/
structure BodyTransport where
  competent : MemberState
  /-- The Member State where the person was residing at the time of the accident. -/
  residenceAtAccident : MemberState
  burial : MemberState
  /-- The competent legislation provides for meeting the costs of transporting the body to the
      place of burial. -/
  legislationProvides : Bool
  deriving DecidableEq, Repr

/-- Art. 37(2): the competent institution meets, in accordance with its legislation, the costs of
    transporting the body to the corresponding place in another Member State where the person was
    residing at the time of the accident. No authorisation is required. -/
def bodyTransportCostsMet (b : BodyTransport) : Bool :=
  b.legislationProvides && b.residenceAtAccident != b.competent &&
    b.burial == b.residenceAtAccident

/-- Art. 37(2): burial in a third Member State, neither competent nor of residence at the time of
    the accident, is not covered by the Regulation. -/
theorem burial_elsewhere (b : BodyTransport) (h : b.burial ≠ b.residenceAtAccident) :
    bodyTransportCostsMet b = false := by
  simp [bodyTransportCostsMet, h]

/-! ## Exposure to the same risk in several Member States (Art. 38) -/

/-- A period during which the person pursued, under the legislation of a Member State, an
    activity which by its nature is likely to cause the disease. -/
structure Exposure where
  state : MemberState
  /-- The conditions of that legislation for benefits for the disease are satisfied. -/
  conditionsSatisfied : Bool
  deriving DecidableEq, Repr

/-- Art. 38: the benefits are provided exclusively under the legislation of the last of the
    Member States whose conditions are satisfied. The list is in chronological order; the
    latest period whose conditions are satisfied decides (assumption: "last" refers to the order
    of the periods of activity). Regulation (EC) No 987/2009, Art. 36(1) to (3), sends the
    claim back from Member State to Member State, from the last to the first; that procedure is
    not modelled. -/
def art38State : List Exposure → Option MemberState
  | [] => none
  | e :: l =>
    match art38State l with
    | some s => some s
    | none => if e.conditionsSatisfied then some e.state else none

/-- Art. 38: the Member State designated is one whose conditions are satisfied. -/
theorem art38_satisfied (l : List Exposure) (s : MemberState) (h : art38State l = some s) :
    ∃ e ∈ l, e.state = s ∧ e.conditionsSatisfied = true := by
  induction l with
  | nil => simp [art38State] at h
  | cons e l ih =>
    simp only [art38State] at h
    split at h
    · rename_i s' hs
      obtain ⟨e', he', h1, h2⟩ := ih (by rw [hs, h])
      exact ⟨e', by simp [he'], h1, h2⟩
    · split at h
      · rename_i hc
        cases h
        exact ⟨e, by simp, rfl, hc⟩
      · simp at h

/-- Art. 38: the last Member State of exposure is designated if its conditions are satisfied. -/
theorem art38_last (l : List Exposure) (e : Exposure) (h : e.conditionsSatisfied = true) :
    art38State (l ++ [e]) = some e.state := by
  induction l with
  | nil => simp [art38State, h]
  | cons x l ih => simp [art38State, ih]

/-- Art. 38: otherwise the search goes back to the previous Member States. -/
theorem art38_back (l : List Exposure) (e : Exposure) (h : e.conditionsSatisfied = false) :
    art38State (l ++ [e]) = art38State l := by
  induction l with
  | nil => simp [art38State, h]
  | cons x l ih => simp [art38State, ih]

/-- Art. 38: no benefits under the Regulation only if no legislation's conditions are
    satisfied. -/
theorem art38_none (l : List Exposure) :
    art38State l = none ↔ ∀ e ∈ l, e.conditionsSatisfied = false := by
  induction l with
  | nil => simp [art38State]
  | cons e l ih =>
    simp only [art38State, List.mem_cons, forall_eq_or_imp]
    cases h : art38State l with
    | some s =>
      simp only [reduceCtorEq, false_iff, Classical.not_and_iff_not_or_not]
      right
      intro hall
      have := ih.mpr hall
      rw [h] at this
      exact absurd this (by simp)
    | none =>
      have := ih.mp h
      cases hc : e.conditionsSatisfied <;> simp <;> exact this

/-! ## Aggravation of an occupational disease (Art. 39) -/

/-- An aggravation of an occupational disease for which the person has received or is receiving
    benefits under the legislation of a first Member State. Amounts are national inputs. -/
structure Aggravation where
  first : MemberState
  /-- Art. 39(b): another Member State under whose legislation the person, while in receipt of
      benefits, pursued an activity as an employed or self-employed person likely to cause or
      aggravate the disease (one State, see the module docstring); `none` for point (a). -/
  activityElsewhere : Option MemberState
  /-- The benefits due under the first legislation without, and taking into account, the
      aggravation. -/
  firstWithout : Nat
  firstWith : Nat
  /-- The benefits which would be due under the second legislation, if the disease had occurred
      under it, before and after the aggravation. -/
  secondBefore : Nat := 0
  secondAfter : Nat := 0
  deriving DecidableEq, Repr

/-- Art. 39: point (b) applies when the activity was pursued under the legislation of another
    Member State. -/
def Aggravation.second (g : Aggravation) : Option MemberState :=
  match g.activityElsewhere with
  | some s => if s = g.first then none else some s
  | none => none

/-- Art. 39(b): the supplement granted by the second Member State, equal to the difference between
    the benefits due after the aggravation and those which would have been due before it, under
    its legislation, if the disease had occurred under it. -/
def supplement (before after : Nat) : Nat := after - before

/-- Art. 39(a) and (b): the benefits due from each Member State. (a) The first institution bears
    the cost under its legislation, taking the aggravation into account. (b) It bears the cost
    without taking the aggravation into account, and the second Member State grants the
    supplement. -/
def aggravationPayments (g : Aggravation) : List (MemberState × Nat) :=
  match g.second with
  | none => [(g.first, g.firstWith)]
  | some s => [(g.first, g.firstWithout), (s, supplement g.secondBefore g.secondAfter)]

/-- Art. 39(c): the rules of a Member State on reduction, suspension or withdrawal may be invoked
    against the person only outside point (b). The national rule is an input: the amount after
    it, for each Member State. -/
def paidAfterNationalRules (g : Aggravation) (rule : MemberState → Nat → Nat) :
    List (MemberState × Nat) :=
  match g.second with
  | none => (aggravationPayments g).map fun (s, a) => (s, rule s a)
  | some _ => aggravationPayments g

/-- Art. 39(a): one institution pays, taking the aggravation into account. -/
theorem point_a (g : Aggravation) (h : g.second = none) :
    aggravationPayments g = [(g.first, g.firstWith)] := by
  simp [aggravationPayments, h]

/-- Art. 39(b): what the first Member State pays does not depend on the aggravation. -/
theorem point_b_first_ignores (g : Aggravation) (s : MemberState) (h : g.second = some s)
    (x : Nat) :
    (aggravationPayments { g with firstWith := x }).head? = some (g.first, g.firstWithout) := by
  have h' : ({ g with firstWith := x } : Aggravation).second = some s := h
  simp [aggravationPayments, h']

/-- Art. 39(b): the supplement brings the second Member State's part exactly to the difference;
    the person receives the first benefit without the aggravation plus that difference. -/
theorem point_b_total (g : Aggravation) (s : MemberState) (h : g.second = some s)
    (hle : g.secondBefore ≤ g.secondAfter) :
    total ((aggravationPayments g).map (·.2)) + g.secondBefore =
      g.firstWithout + g.secondAfter := by
  simp [aggravationPayments, h, total, supplement]
  omega

/-- Art. 39(b) is not Art. 47(2): the total does not have to equal what the first Member State
    would have paid taking the aggravation into account. -/
theorem point_b_not_first_with :
    ∃ g : Aggravation, g.second.isSome ∧
      total ((aggravationPayments g).map (·.2)) ≠ g.firstWith :=
  ⟨{ first := .BE, activityElsewhere := some .DE, firstWithout := 400, firstWith := 600,
     secondBefore := 300, secondAfter := 450 }, by decide⟩

/-- Art. 39(c): under point (b), no rule of reduction, suspension or withdrawal changes what the
    two Member States pay. -/
theorem point_c (g : Aggravation) (s : MemberState) (h : g.second = some s)
    (rule : MemberState → Nat → Nat) :
    paidAfterNationalRules g rule = aggravationPayments g := by
  simp [paidAfterNationalRules, h]

/-- Art. 39: an activity "under the legislation of another Member State" excludes the first
    Member State itself. -/
theorem same_state_point_a (g : Aggravation) (h : g.activityElsewhere = some g.first) :
    g.second = none := by
  simp [Aggravation.second, h]

/-! ## Equivalence of earlier or later accidents (Art. 40(3)) -/

/-- Art. 40(3): Art. 5 applies to the competent institution as regards the equivalence of
    accidents at work and occupational diseases which have occurred, or have been confirmed
    subsequently, under the legislation of another Member State, when assessing the degree of
    incapacity, the right to benefits or their amount, on condition that (a) no compensation is
    due in respect of an accident at work or occupational disease which had occurred or been
    confirmed previously under the legislation it applies, and (b) no compensation is due in
    respect of one which had occurred or been confirmed subsequently, under the legislation of
    the other Member State. -/
def foreignAccidentEquivalent (compensationPrevious compensationSubsequent : Bool) : Bool :=
  !compensationPrevious && !compensationSubsequent

/-- Art. 40(3): compensation due under either point excludes the equivalence. -/
theorem compensation_excludes (a b : Bool) (h : a = true ∨ b = true) :
    foreignAccidentEquivalent a b = false := by
  rcases h with h | h <;> simp [foreignAccidentEquivalent, h]

/-! ## Reimbursement between institutions (Art. 41) -/

/-- An arrangement between Member States under Art. 41(2) (Art. 35(3) for sickness). -/
inductive Arrangement where
  /-- No arrangement: Art. 41(1). -/
  | none
  /-- Another method of reimbursement, giving the amount shown. -/
  | otherMethod (amount : Nat)
  /-- A waiver of all reimbursement. -/
  | waiver
  deriving DecidableEq, Repr

/-- The basis of reimbursement of benefits in kind. -/
inductive ReimbursementBasis where
  | actualExpenditure
  | fixedAmounts
  deriving DecidableEq, Repr

/-- Art. 35(2), stated here for comparison (its full model is in `SicknessBenefits`): for
    sickness benefits, fixed amounts for the Member States whose legal or administrative
    structures make reimbursement on actual expenditure not appropriate. -/
def sicknessBasis (fixedAmountState : Bool) : ReimbursementBasis :=
  if fixedAmountState then .fixedAmounts else .actualExpenditure

/-- Art. 41(1): for this Chapter, reimbursement is made on the basis of actual costs, whatever
    the Member State. -/
def accidentsBasis (_fixedAmountState : Bool) : ReimbursementBasis := .actualExpenditure

/-- Art. 41 with Art. 35(1): the reimbursement owed to the institution that provided the benefits
    in kind on behalf of the competent institution. Benefits provided at the competent
    institution's own expense (Art. 18(1)) are not reimbursed. -/
def reimbursement (p : Provision) (actualCost : Nat) (a : Arrangement) : Nat :=
  if p.provider = p.payer then 0
  else
    match a with
    | .none => actualCost
    | .otherMethod x => x
    | .waiver => 0

/-- Arts. 35(1) and 41(1): without an arrangement, the reimbursement is full, on actual costs. -/
theorem full_reimbursement (p : Provision) (c : Nat) (h : p.provider ≠ p.payer) :
    reimbursement p c .none = c := by
  simp [reimbursement, h]

/-- Art. 41(1): fixed amounts, possible for sickness benefits, are never the basis here. -/
theorem never_fixed_amounts :
    accidentsBasis true = .actualExpenditure ∧ sicknessBasis true = .fixedAmounts := by
  decide

/-- Arts. 18(1) and 41: when the competent institution provided the benefits itself there is no
    reimbursement, whatever the arrangement. -/
theorem no_reimbursement_own_expense (r : StayReading) (c : Case) (p : Provision) (x : Nat)
    (a : Arrangement) (ha : c.chapterApplies = true) (hp : c.place = c.competent)
    (h : benefitsInKind r c = some p) : reimbursement p x a = 0 := by
  simp [reimbursement, competent_own_expense r c ha hp p h]

/-! ## Death grants (Arts. 42 and 43) -/

/-- National conditions on territory for a death grant: the death occurred in the territory,
    the person entitled resides there, the deceased resided there. -/
structure Territorial where
  deathInTerritory : Bool := false
  entitledResident : Bool := false
  deceasedResident : Bool := false
  deriving DecidableEq, Repr

/-- Whether the territorial conditions of the legislation of Member State `s` are satisfied by
    the actual places, without coordination. -/
def territorialMet (s : MemberState) (t : Territorial)
    (placeOfDeath entitledResidence deceasedResidence : MemberState) : Bool :=
  (!t.deathInTerritory || placeOfDeath == s) && (!t.entitledResident || entitledResidence == s) &&
    (!t.deceasedResident || deceasedResidence == s)

/-- Art. 42(1) and (2): when an insured person or a member of his or her family dies in a Member
    State other than the competent one, the death is deemed to have occurred in the competent
    Member State; the competent institution provides the death grants even if the person
    entitled resides in another Member State. Art. 42(3): the same applies when the death is the
    result of an accident at work or an occupational disease, so the model makes no distinction.
    The residence of the deceased is not addressed by Art. 42 and is left as it is. -/
def art42Met (competent : MemberState) (t : Territorial)
    (_placeOfDeath _entitledResidence deceasedResidence : MemberState) : Bool :=
  territorialMet competent { t with entitledResident := false } competent competent
    deceasedResidence

theorem pick_mem (l : List PensionersSickness.PensionSource)
    (c : PensionersSickness.PensionSource) (h : PensionersSickness.pick l = some c) : c ∈ l := by
  induction l with
  | nil => simp [PensionersSickness.pick] at h
  | cons a l ih =>
    simp only [PensionersSickness.pick] at h
    split at h
    · cases h; simp
    · split at h
      · rename_i b hb _
        cases h; exact List.mem_cons_of_mem _ (ih hb)
      · cases h; simp

/-- Art. 43(1): the Member State of the institution responsible for the cost of the pensioner's
    benefits in kind under Arts. 24 and 25, from `PensionersSickness.outcome`. Under Art. 23,
    and under the residual case where the Member State of residence keeps the cost, the pensioner
    resides in that State and Art. 43 is not needed: `none`. -/
def art43State (p : PensionersSickness.Pensioner) : Option MemberState :=
  match PensionersSickness.outcome p with
  | .art24 s | .art25 s => some s
  | _ => none

theorem outcome_pick (p : PensionersSickness.Pensioner) (s : MemberState)
    (h : PensionersSickness.outcome p = .art24 s ∨ PensionersSickness.outcome p = .art25 s) :
    ∃ c, PensionersSickness.pick (PensionersSickness.candidates p) = some c ∧ c.state = s := by
  unfold PensionersSickness.outcome at h
  repeat' split at h
  all_goals simp_all

/-- Art. 43(1) concerns a pensioner residing in a Member State other than that of the
    institution: the State designated is never the State of residence. -/
theorem art43State_not_residence (p : PensionersSickness.Pensioner) (s : MemberState)
    (h : art43State p = some s) : s ≠ p.residence := by
  unfold art43State at h
  have ho :
      PensionersSickness.outcome p = .art24 s ∨ PensionersSickness.outcome p = .art25 s := by
    cases hc : PensionersSickness.outcome p <;> rw [hc] at h <;> simp_all
  obtain ⟨c, hc, rfl⟩ := outcome_pick p s ho
  have hm := pick_mem _ _ hc
  simp only [PensionersSickness.candidates, List.mem_filter] at hm
  intro heq
  simp [heq] at hm

/-- Art. 43(1): on the death of a pensioner residing in a Member State other than that of the
    institution responsible for the cost of benefits in kind under Arts. 24 and 25, that
    institution provides the death grants under its legislation, at its own expense, as though
    the pensioner had been residing in its Member State at the time of death. Art. 43(2): the
    same applies mutatis mutandis to members of the pensioner's family. `bikState` is the Member
    State of that institution (`art43State`). -/
def art43Met (bikState : MemberState) (t : Territorial)
    (placeOfDeath entitledResidence _deceasedResidence : MemberState) : Bool :=
  territorialMet bikState t placeOfDeath entitledResidence bikState

/-- Art. 42(1) and (2): neither the place of death nor the residence of the person entitled
    affects the right. -/
theorem art42_places_irrelevant (c : MemberState) (t : Territorial) (p p' r r' d : MemberState) :
    art42Met c t p r d = art42Met c t p' r' d := rfl

/-- Art. 42(1): a condition that the death occur in the territory never excludes a death in
    another Member State; without the Regulation it would. -/
theorem death_abroad :
    territorialMet .FR { deathInTerritory := true } .ES .FR .FR = false ∧
      art42Met .FR { deathInTerritory := true } .ES .FR .FR = true := by
  decide

/-- Art. 42(2): nor does a condition that the person entitled reside there. -/
theorem entitled_abroad :
    territorialMet .FR { entitledResident := true } .FR .PT .FR = false ∧
      art42Met .FR { entitledResident := true } .FR .PT .FR = true := by
  decide

/-- Art. 43(1): the residence of the pensioner does not affect the right. -/
theorem art43_residence_irrelevant (b : MemberState) (t : Territorial) (p r d d' : MemberState) :
    art43Met b t p r d = art43Met b t p r d' := rfl

/-- Art. 43(1): a condition that the deceased resided in the territory is satisfied for a
    pensioner who resided in another Member State. -/
theorem pensioner_abroad :
    territorialMet .DE { deceasedResident := true } .DE .DE .ES = false ∧
      art43Met .DE { deceasedResident := true } .DE .DE .ES = true := by
  decide

end EuLaw.Social.AccidentsAtWork
