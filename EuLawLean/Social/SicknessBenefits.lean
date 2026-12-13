import EuLawLean.Social.SocialSecurity

/-!
# Sickness and long-term care benefits of insured persons in Regulation (EC) No 883/2004

Sickness, long-term care, maternity and equivalent paternity benefits (Title III, Chapter 1).

Arts. 17 to 21 (Title III, Chapter 1, Section 1: insured persons and members of their families,
except pensioners) and Arts. 31 to 35 (Section 3: common provisions, Art. 33a included).

Sources, retrieved from CELLAR on 12 December 2026:
* Regulation (EC) No 883/2004 on the coordination of social security systems,
  <https://eur-lex.europa.eu/eli/reg/2004/883/oj>, consolidated text `02004R0883-20261101`;
* the previous consolidated text `02004R0883-20190731`, for the provisions whose amended version
  does not apply yet;
* Regulation (EU) 2026/2359 of 7 October 2026 (OJ L, 2026/2359, 27.10.2026), which amended
  Arts. 19(1) and 20(1), added Art. 32(3) and Art. 33a, replaced Art. 34 and deleted the entries
  for Estonia, Spain, Croatia, Italy, Lithuania, Hungary, the Netherlands, Finland and Sweden
  from Annex III.

## Which version applies

Art. 91, third paragraph, point (2): the new Art. 19(1), Art. 20(1), Art. 32(3), Art. 33a and
Art. 34 apply from 2 November 2028. Until then the text of `02004R0883-20190731` applies: no
Art. 32(3), no Art. 33a, and the former Art. 34. Art. 91, third paragraph, point (1)(g): the
amended Annex III applies from 1 November 2026. Art. 87b(5): Title III, Chapter 1, in the version
in force before 1 November 2026, continues to apply to long-term care benefits for which the
application was submitted before 2 November 2028, whatever the date of the situation. Arts. 17,
18, 20(2) to (4), 21, 31, 32(1) and (2), 33 and 35 were not amended. On 12 December 2026 the
former version of the whole Section applies, with the new Annex III.

## What is modelled

1. Benefits in kind (Arts. 17 to 20): for a situation (competent Member State, Member State of
   residence, Member State where the benefits are provided, purpose of the stay), whether there
   is a right, which institution provides the benefits, under which legislation, and which
   institution bears the cost. Art. 17 (residence outside the competent State), Art. 18 (stay in
   the competent State, with the Annex III restriction for members of the family of a frontier
   worker, dated), Art. 19 (stay outside the competent State, with the list of benefits that need
   a prior agreement), Art. 20 (travel to receive treatment, authorisation, Art. 20(4) fixed
   amounts), Art. 32(2) (cost borne by the State of residence of the family).
2. Art. 20(2), second sentence: when the authorisation must be granted, with the case law of the
   Court of Justice on that provision and on Art. 22(2) of Regulation (EEC) No 1408/71, and the
   reimbursement owed after a refusal later held unfounded.
3. Art. 21: cash benefits (provider, legislation, cost) and the average or standard income taken
   only from periods completed under the competent legislation.
4. Art. 31 (pensioners who work), Art. 32(1) and (3) (priority of rights), Art. 33 (substantial
   benefits in kind), Art. 33a(2) and (3) (long-term care benefits coordinated under another
   Chapter), Art. 34 (overlapping of long-term care benefits, both versions), Art. 35
   (reimbursement between institutions).

## Case law

Fetched from CELLAR and read in their operative parts:
* C-368/98 Vanbraekel, 12 July 2001 (CELEX 61998CJ0368): the institution of the place of stay
  provides benefits under its own rules as if the person were registered with it; after an
  unfounded refusal the competent institution reimburses what the institution of stay would
  have borne; the additional reimbursement up to the more favourable cover of the State of
  registration follows from Art. 59 EC (later Art. 49 EC, now Art. 56 TFEU), not from the
  Regulation.
* C-372/04 Watts, 16 May 2006 (CELEX 62004CJ0372): the medically justifiable time limit rests
  on an objective medical assessment of the patient; the complementary reimbursement is
  capped at the amount invoiced.
* C-173/09 Elchinov, 5 October 2010 (CELEX 62009CJ0173): the treatment is in the benefits of
  the State of residence when it corresponds to a type of treatment listed there; the
  authorisation cannot be refused when no equally effective treatment can be given without
  undue delay; after an unjustified refusal, the amount of the State of treatment, with a
  complementary reimbursement up to the amount of the State of residence.
* C-268/13 Petru, 9 October 2014 (CELEX 62013CJ0268): a lack of medication, basic medical
  supplies and infrastructure counts; it is assessed over all the hospital establishments of the
  State of residence able to provide the treatment.
* C-777/18 WO, 23 September 2020 (CELEX 62018CJ0777): treatment sought on the person's own
  initiative is scheduled treatment under Art. 20; without authorisation, it is reimbursed if
  the person was prevented from applying for health reasons or urgency and the conditions of the
  second sentence of Art. 20(2) are met.
* C-243/19 A v Veselibas ministrija, 29 October 2020 (CELEX 62019CJ0243): Art. 20(2) does not
  preclude a refusal where effective treatment is available in time in the State of residence
  although its method is contrary to the person's religious beliefs.

## Assumptions (also stated at each definition)

* Art. 20(2): "shall be accorded" makes the grant mandatory when both conditions are met;
  otherwise the decision is discretionary and is an input. `mustGrant` applies Art. 20(2) of
  883/2004 alone: Art. 26(2) of Regulation (EC) No 987/2009 allows a refusal to a person who does
  not reside in the competent State when the same treatment can be given in time in the
  competent State itself; that ground is modelled in `EuLawLean/Social/SicknessProcedure.lean`.
* Art. 20(1), new: authorisation is sought for benefits in kind under Art. 1, point (va)(i), that
  is medical care. From 2 November 2028 travel to receive long-term care benefits in kind is
  outside Art. 20; the model then applies Art. 19(1), which covers benefits in kind which become
  necessary "due to the need for long-term care" during the stay.
* Art. 19(1), former text: a need for long-term care counts only if the benefits become
  necessary on medical grounds.
* After an unfounded refusal, the complementary reimbursement compares with the cover of the
  competent State. Vanbraekel speaks of the State of registration and Elchinov of the State of
  residence; in both cases they were the same State. A reviewer should check this reading where
  they differ.
* Art. 32(2): applied to the benefits in kind provided in the State of residence (Art. 17).
* Art. 32(3)(c): if the longest period of insurance does not single out one State, no State is
  returned.
* Art. 21(2) to (4): the average is rounded down; if no period under the competent legislation
  falls within the reference period, the Regulation gives no amount and none is returned.

## Not modelled

National law is an input: who is insured or a member of the family (Art. 1(c) and (i)), what is
in the basket of benefits, the time limits, the amounts. The lists of the Administrative
Commission (Arts. 19(2), 33(2), 33a(1), former Art. 34(2)) and the Member States that use fixed
amounts (Art. 35(2), Annex 3 to Regulation 987/2009) are inputs here, as is Annex XII. Not
modelled: Art. 34(3) in its new version (priority rules of Art. 68(1)) and the adaptations of
Annex III for the EEA EFTA States and Switzerland. Modelled in other modules of
`EuLawLean/Social/`: Arts. 22 to 30 (pension claimants and pensioners) in `PensionersSickness`;
Art. 10 in `CoordinationPrinciples`; the implementing rules of Regulation 987/2009, Arts. 22 to
32 (including Art. 26(7), which codifies the complementary reimbursement for authorised
treatment) in `SicknessProcedure` and Arts. 62 to 69 and Annex 3 in `Reimbursements`; Directive
2011/24/EU on patients' rights in cross-border healthcare in
`EuLawLean/Health/CrossBorderHealthcare.lean`. The entry for the United
Kingdom in Annex III has no counterpart in `MemberState`, and Annex III before 1 May 2014 (the
entries ended by Art. 87(10a)) is not modelled.
-/

namespace EuLaw.Social.SicknessBenefits

open EuLaw.Time EuLaw.Social.SocialSecurity

/-! ## Versions (Art. 91 and Art. 87b(5)) -/

/-- The benefits of Chapter 1: sickness (with maternity and equivalent paternity) and long-term
    care (Art. 1, points (va) and (vb)). -/
inductive Branch where
  | sickness
  | longTermCare
  deriving DecidableEq, Repr

/-- The version of Arts. 19(1), 20(1), 32(3), 33a and 34 applicable to a benefit. Art. 91, third
    paragraph, point (2): the new version applies from 2 November 2028. Art. 87b(5): the former
    version continues to apply to long-term care benefits applied for before that date. -/
def chapterVersion (b : Branch) (d application : Date) : Version :=
  match b with
  | .sickness => versionOn d
  | .longTermCare => if application < reformDate then .current else versionOn d

/-- Art. 87b(5): a long-term care benefit applied for before 2 November 2028 keeps the former
    version of Chapter 1, whatever the date of the situation. -/
theorem early_application_keeps_former (d a : Date) (h : a < reformDate) :
    chapterVersion .longTermCare d a = .current := by
  simp [chapterVersion, h]

/-- Art. 91: on 12 December 2026 the former version applies to every benefit. -/
theorem former_on_12_december_2026 (b : Branch) (a : Date) :
    chapterVersion b ⟨2026, 12, 12⟩ a = .current := by
  cases b
  · simp only [chapterVersion]; decide
  · simp only [chapterVersion]; split <;> decide

/-- Art. 87b(5) only holds back long-term care benefits: applied for from 2 November 2028, they
    follow the same version as sickness benefits. -/
theorem late_application_same_version (d a : Date) (h : ¬ a < reformDate) :
    chapterVersion .longTermCare d a = chapterVersion .sickness d a := by
  simp [chapterVersion, h]

/-! ## Annex III (Art. 18(2)) -/

/-- Art. 91, third paragraph, point (1)(g): the amended Annex III applies from 1 November
    2026. -/
def annexIIIAmendment : Date := ⟨2026, 11, 1⟩

/-- Annex III, "Restriction of rights to benefits in kind for members of the family of a frontier
    worker", on a date from 1 May 2014: Denmark, Ireland, Croatia, Finland and Sweden until
    31 October 2026 (the entries for Estonia, Spain, Italy, Lithuania, Hungary and the
    Netherlands ceased to have effect under Art. 87(10a)); Denmark and Ireland from 1 November
    2026 (Regulation (EU) 2026/2359 deleted the others). The entry for the United Kingdom has no
    counterpart in `MemberState`. -/
def annexIIIOn (d : Date) : List MemberState :=
  if annexIIIAmendment ≤ d then [.DK, .IE] else [.DK, .IE, .HR, .FI, .SE]

/-- The Member State is listed in Annex III on the date. -/
def annexIII (s : MemberState) (d : Date) : Bool := (annexIIIOn d).contains s

/-! ## Benefits in kind (Arts. 17 to 20 and 32(2)) -/

/-- Insured person or member of the family (Art. 1(c) and (i), inputs). -/
inductive Role where
  | insured
  | familyMember
  deriving DecidableEq, Repr

/-- Why the person is in the Member State where the benefits are provided. -/
inductive Purpose where
  /-- A stay during which benefits in kind become necessary (Art. 19(1)). -/
  | stay
  /-- Travel with the purpose of receiving benefits in kind during the stay (Art. 20(1)),
      including treatment sought on the person's own initiative (C-777/18 WO). -/
  | treatment
  deriving DecidableEq, Repr

/-- A request for benefits in kind. The States are given by name; the competent State is the one
    determined under Title II. -/
structure Case where
  date : Date
  /-- Art. 87b(5): the date of the application, for long-term care benefits. -/
  application : Date := date
  branch : Branch := .sickness
  role : Role := .insured
  competent : MemberState
  residence : MemberState
  /-- The Member State where the benefits in kind are provided. -/
  place : MemberState
  purpose : Purpose := .stay
  /-- Art. 19(1): the benefits become necessary on medical grounds during the stay, taking into
      account their nature and the expected length of the stay. -/
  medicalGrounds : Bool := true
  /-- Art. 19(1), new: the benefits become necessary due to the need for long-term care. -/
  longTermCareNeed : Bool := false
  /-- Art. 19(2): the benefit is on the list of the Administrative Commission of benefits which
      require a prior agreement with the institution providing the care. -/
  priorAgreementListed : Bool := false
  priorAgreement : Bool := false
  /-- Art. 20(1) and (2): authorisation granted by the competent institution (or by the
      institution regarded as competent under Art. 20(4)). -/
  authorised : Bool := false
  /-- Art. 18(2): member of the family of a frontier worker (Art. 1(f)) residing in the same
      Member State as the frontier worker. -/
  frontierFamilySameResidence : Bool := false
  /-- Art. 20(4): the Member State where the insured person resides. -/
  insuredResidence : MemberState := residence
  /-- Art. 20(4) and Art. 35(2): the Member State of residence of the family has opted for
      reimbursement on the basis of fixed amounts. -/
  fixedAmounts : Bool := false
  /-- Art. 32(2): the conditions of that paragraph are met (see `residenceStateBears`). -/
  residenceStateBears : Bool := false
  deriving Repr

/-- The provision of the Regulation that gives the right. -/
inductive Ground where
  /-- Residence and benefits in the competent State: national law alone. -/
  | national
  | art17
  | art18
  | art19
  | art20
  deriving DecidableEq, Repr

/-- Who provides the benefits in kind, under which legislation, at whose expense. -/
structure Provision where
  ground : Ground
  /-- The Member State whose institution provides the benefits. -/
  provider : MemberState
  /-- The Member State whose legislation governs the benefits ("as though insured under it"). -/
  legislation : MemberState
  /-- The Member State whose institution bears the cost. -/
  payer : MemberState
  deriving DecidableEq, Repr

/-- The version applicable to the case. -/
def Case.version (c : Case) : Version := chapterVersion c.branch c.date c.application

/-- Art. 19(1): the benefits become necessary during the stay, on medical grounds or, under the
    new text only, due to the need for long-term care (assumption for the former text: a need
    for long-term care counts only on medical grounds). -/
def Case.necessary (c : Case) : Bool :=
  c.medicalGrounds || (c.version == .reformed && c.longTermCareNeed)

/-- Art. 19(1): benefits in kind which become necessary during a stay outside the competent
    State, provided by the institution of the State of stay under its legislation, on behalf of
    the competent institution. Art. 19(2): the benefits on the list of the Administrative
    Commission require a prior agreement. -/
def art19 (c : Case) : Option Provision :=
  if c.necessary && (!c.priorAgreementListed || c.priorAgreement) then
    some ⟨.art19, c.place, c.place, c.competent⟩
  else none

/-- Art. 20(2) and (4): the cost of authorised treatment is borne by the competent institution,
    or, for members of the family residing in a Member State other than that of the insured
    person which has opted for reimbursement on the basis of fixed amounts, by the institution of
    the place of residence of the family. -/
def art20Payer (c : Case) : MemberState :=
  if c.role = .familyMember ∧ c.residence ≠ c.insuredResidence ∧ c.fixedAmounts = true then
    c.residence
  else c.competent

/-- Art. 20(1) and (2), and (3) for members of the family: with an authorisation, the
    institution of the place of stay provides the benefits under its legislation, on behalf of the
    competent institution (C-368/98 Vanbraekel, point 1); without one, Art. 20 gives no right. -/
def art20 (c : Case) : Option Provision :=
  if c.authorised then some ⟨.art20, c.place, c.place, art20Payer c⟩ else none

/-- Outside the competent State and the State of residence (or in the competent State under the
    Annex III restriction): Art. 19 for a stay, Art. 20 for travel to receive treatment. From
    2 November 2028, Art. 20(1) only covers benefits under Art. 1, point (va)(i), so travel to
    receive long-term care benefits in kind falls under Art. 19(1) (assumption). -/
def outsideCompetent (c : Case) : Option Provision :=
  match c.purpose with
  | .stay => art19 c
  | .treatment =>
    if c.branch = .longTermCare ∧ c.version = .reformed then art19 c else art20 c

/-- Art. 18(2), second subparagraph: a member of the family of a frontier worker, residing in the
    same Member State as the frontier worker, whose competent State is listed in Annex III. -/
def Case.restricted (c : Case) : Bool :=
  c.role == .familyMember && c.frontierFamilySameResidence && annexIII c.competent c.date

/-- Arts. 17 to 20 and 32(2): who provides the benefits in kind, under which legislation, and at
    whose expense; `none` if Section 1 gives no right to them.
    * Art. 17: in the State of residence, by its institution under its legislation, on behalf of
      the competent institution (Art. 32(2): at the expense of the State of residence of the
      family when its conditions are met).
    * Art. 18(1): in the competent State, by the competent institution, at its own expense, as
      though the person resided there; Art. 18(2): not for the Annex III family members, who
      then fall under Art. 19(1) or Art. 20.
    * Arts. 19 and 20: elsewhere. -/
def benefitsInKind (c : Case) : Option Provision :=
  if c.place = c.residence then
    if c.residence = c.competent then some ⟨.national, c.competent, c.competent, c.competent⟩
    else
      some ⟨.art17, c.residence, c.residence,
        if c.role = .familyMember ∧ c.residenceStateBears = true then c.residence
        else c.competent⟩
  else if c.place = c.competent ∧ c.restricted = false then
    some ⟨.art18, c.competent, c.competent, c.competent⟩
  else outsideCompetent c

/-- Art. 35(1): the benefits give rise to a reimbursement between institutions when they are
    provided by the institution of one Member State on behalf of that of another. -/
def Provision.reimbursed (p : Provision) : Bool := p.provider != p.payer

/-! ### Theorems on benefits in kind -/

/-- Arts. 17, 18(1), 19(1) and 20(2): the benefits in kind are always provided under the
    legislation of the institution that provides them, "as though" the person were insured (or
    resided) there. -/
theorem legislation_of_provider (c : Case) (p : Provision) (h : benefitsInKind c = some p) :
    p.legislation = p.provider := by
  unfold benefitsInKind outsideCompetent art19 art20 at h
  repeat' split at h
  all_goals first
    | (simp only [Option.some.injEq] at h; subst h; rfl)
    | simp at h

/-- For an insured person (as opposed to a member of the family, Arts. 20(4) and 32(2)), the cost
    of benefits in kind is always borne by the competent institution. -/
theorem insured_cost_competent (c : Case) (p : Provision) (hr : c.role = .insured)
    (h : benefitsInKind c = some p) : p.payer = c.competent := by
  unfold benefitsInKind outsideCompetent art19 art20 art20Payer at h
  repeat' split at h
  all_goals first
    | (simp only [Option.some.injEq] at h; subst h; rfl)
    | (simp only [Option.some.injEq] at h; subst h; simp_all)
    | simp at h

/-- Art. 18(1): in the competent State the competent institution provides the benefits "at its
    own expense": no reimbursement between institutions under Art. 35. -/
theorem art18_not_reimbursed (c : Case) (p : Provision) (h : benefitsInKind c = some p)
    (hg : p.ground = .art18) : p.reimbursed = false := by
  unfold benefitsInKind outsideCompetent art19 art20 at h
  repeat' split at h
  all_goals (try (simp only [Option.some.injEq] at h; subst h))
  all_goals simp_all [Provision.reimbursed]

/-- Arts. 17 and 35(1): an insured person residing outside the competent State receives benefits
    in kind in the State of residence, and that State is reimbursed by the competent State. -/
theorem art17_reimbursed (c : Case) (hp : c.place = c.residence) (hc : c.residence ≠ c.competent)
    (hr : c.role = .insured) :
    benefitsInKind c = some ⟨.art17, c.residence, c.residence, c.competent⟩ ∧
      (Provision.mk .art17 c.residence c.residence c.competent).reimbursed = true := by
  simp [benefitsInKind, hp, hc, hr, Provision.reimbursed]

/-- Art. 18(1): a person residing outside the competent State who goes there, even to receive
    treatment, needs no authorisation, unless the Annex III restriction applies. -/
theorem art18_without_authorisation (c : Case) (hp : c.place = c.competent)
    (hr : c.residence ≠ c.competent) (hx : c.restricted = false) :
    benefitsInKind c = some ⟨.art18, c.competent, c.competent, c.competent⟩ := by
  simp [benefitsInKind, hp, hx, Ne.symm hr]

/-- Art. 18(2) and Art. 20(1) and (3): a member of the family under the Annex III restriction who
    travels to the competent State to receive treatment needs an authorisation. -/
theorem annexIII_treatment_needs_authorisation (c : Case) (hp : c.place = c.competent)
    (hr : c.residence ≠ c.competent) (hx : c.restricted = true) (hu : c.purpose = .treatment)
    (hb : c.branch = .sickness) (ha : c.authorised = false) : benefitsInKind c = none := by
  have : c.place ≠ c.residence := by rw [hp]; exact fun h => hr h.symm
  simp [benefitsInKind, this, hx, outsideCompetent, hu, hb, art20, ha]

/-- Art. 20(1): travel to a third Member State to receive medical care gives no right under the
    Regulation without an authorisation, even if the treatment is medically necessary (C-777/18
    WO: treatment sought on the person's own initiative is scheduled treatment). -/
theorem treatment_needs_authorisation (c : Case) (hp : c.place ≠ c.residence)
    (hc : c.place ≠ c.competent) (hu : c.purpose = .treatment) (hb : c.branch = .sickness)
    (ha : c.authorised = false) : benefitsInKind c = none := by
  simp [benefitsInKind, hp, hc, outsideCompetent, hu, hb, art20, ha]

/-- Art. 19(1): during a stay outside the competent State, benefits that do not become
    necessary during the stay are not provided. -/
theorem stay_not_necessary (c : Case) (hp : c.place ≠ c.residence) (hc : c.place ≠ c.competent)
    (hu : c.purpose = .stay) (hn : c.necessary = false) : benefitsInKind c = none := by
  simp [benefitsInKind, hp, hc, outsideCompetent, hu, art19, hn]

/-! ## Authorisation to receive treatment (Art. 20(2), second sentence) -/

/-- A request for authorisation under Art. 20(1). The conditions are assessed in the Member State
    of residence. -/
structure Request where
  /-- The treatment is among the benefits provided for by the legislation of the Member State of
      residence; it is so if it corresponds to a type of treatment listed there (C-173/09
      Elchinov, point 3). -/
  inBasket : Bool
  /-- The time limit which is medically justifiable, in days, from an objective medical
      assessment of the person's state of health and of the probable course of the illness
      (C-372/04 Watts, point 1). -/
  limitDays : Nat
  /-- For each establishment of the Member State of residence able to provide the treatment, or
      an equally effective one: the delay within which it can give it, in days, or `none` if it
      cannot, for instance for lack of medication, basic medical supplies or infrastructure
      (C-268/13 Petru; C-173/09 Elchinov, point 3). -/
  establishments : List (Option Nat)
  /-- The method of treatment available is contrary to the person's religious beliefs. Without
      effect under Art. 20(2) (C-243/19, point 1). -/
  contraryToBeliefs : Bool := false
  /-- The person was prevented from applying for authorisation, or could not wait for the
      decision, for reasons relating to the state of health or the need for urgent treatment
      (C-777/18 WO, point 1). -/
  preventedFromApplying : Bool := false
  deriving DecidableEq, Repr

/-- The treatment, or an equally effective one, can be given in the Member State of residence
    within the medically justifiable time limit by at least one establishment. -/
def availableInTime (r : Request) : Bool :=
  r.establishments.any fun e =>
    match e with
    | some days => decide (days ≤ r.limitDays)
    | none => false

/-- Art. 20(2), second sentence: the authorisation "shall be accorded" where the treatment is
    among the benefits of the State of residence and cannot be given there within a medically
    justifiable time limit. This is Art. 20(2) of 883/2004 alone: Art. 26(2) of Regulation
    987/2009 also allows a refusal when the treatment can be given in time in the competent
    State, which is modelled in `EuLawLean/Social/SicknessProcedure.lean`. -/
def mustGrant (r : Request) : Bool := r.inBasket && !availableInTime r

/-- Art. 20(1) and (2): the authorisation is granted if it must be, or if the competent
    institution grants it of its own accord (an input). -/
def granted (r : Request) (discretion : Bool) : Bool := mustGrant r || discretion

/-- C-777/18 WO, point 1: scheduled treatment received without authorisation is reimbursed under
    the Regulation if the person was prevented from applying and the conditions of the second
    sentence of Art. 20(2) are met. -/
def reimbursedWithoutAuthorisation (r : Request) : Bool := r.preventedFromApplying && mustGrant r

/-- Art. 20(2): when both conditions are met, the competent institution has no discretion. -/
theorem mustGrant_granted (r : Request) (d : Bool) (h : mustGrant r = true) :
    granted r d = true := by
  simp [granted, h]

/-- Art. 20(2): a treatment outside the benefits of the State of residence gives no right to the
    authorisation, however long the wait there. -/
theorem outside_basket (r : Request) (h : r.inBasket = false) : mustGrant r = false := by
  simp [mustGrant, h]

/-- C-268/13 Petru: if no establishment of the State of residence can give the treatment (for
    lack of medication, supplies or infrastructure), the authorisation must be granted for a
    treatment in the basket. -/
theorem no_establishment_must_grant (r : Request) (hb : r.inBasket = true)
    (h : ∀ e ∈ r.establishments, e = none) : mustGrant r = true := by
  have : availableInTime r = false := by
    simp only [availableInTime, List.any_eq_false]
    intro e he
    simp [h e he]
  simp [mustGrant, hb, this]

/-- C-268/13 Petru: the assessment covers all establishments; one establishment able to give
    the treatment in time removes the right to the authorisation. -/
theorem establishment_in_time (r : Request) (days : Nat) (h : days ≤ r.limitDays) :
    mustGrant { r with establishments := some days :: r.establishments } = false := by
  simp [mustGrant, availableInTime, h]

theorem availableInTime_mono (r : Request) (l : Nat) (hl : r.limitDays ≤ l)
    (h : availableInTime r = true) : availableInTime { r with limitDays := l } = true := by
  simp only [availableInTime, List.any_eq_true] at h ⊢
  obtain ⟨e, he, hd⟩ := h
  refine ⟨e, he, ?_⟩
  cases e with
  | none => simp at hd
  | some d => simp only [decide_eq_true_eq] at hd ⊢; omega

/-- C-372/04 Watts: a longer medically justifiable time limit can only remove the right to the
    authorisation, never create it. -/
theorem longer_limit (r : Request) (l : Nat) (hl : r.limitDays ≤ l)
    (h : mustGrant { r with limitDays := l } = true) : mustGrant r = true := by
  simp only [mustGrant, Bool.and_eq_true, Bool.not_eq_true'] at h ⊢
  refine ⟨h.1, ?_⟩
  cases ha : availableInTime r
  · rfl
  · have := availableInTime_mono r l hl ha
    rw [this] at h
    exact absurd h.2 (by simp)

/-- C-777/18 WO: without authorisation, reimbursement requires the conditions under which the
    authorisation must be granted. -/
theorem withoutAuthorisation_mustGrant (r : Request) (h : reimbursedWithoutAuthorisation r = true) :
    mustGrant r = true := by
  simp only [reimbursedWithoutAuthorisation, Bool.and_eq_true] at h
  exact h.2

/-! ### Reimbursement after an unfounded refusal -/

/-- C-368/98 Vanbraekel, point 1, and C-173/09 Elchinov, point 4: after a refusal later held
    unfounded, the competent institution reimburses the amount which the institution of the place
    of stay would have borne under its legislation. -/
def regulationAmount (stay : Nat) : Nat := stay

/-- C-368/98 Vanbraekel, point 1 (Art. 59 EC, now Art. 56 TFEU), C-372/04 Watts, point 3, and
    C-173/09 Elchinov, point 4: if the cover of the competent State for the same treatment at
    home is higher, a complementary reimbursement of the difference, the cover at home being
    taken up to the amount invoiced. This rests on the Treaty, not on Art. 20. Assumption: the
    cover compared is that of the competent State (the State of registration and of residence in
    those cases). -/
def complementaryAmount (stay home invoiced : Nat) : Nat := min home invoiced - stay

/-- The total reimbursement after an unfounded refusal. -/
def reimbursementAfterRefusal (stay home invoiced : Nat) : Nat :=
  regulationAmount stay + complementaryAmount stay home invoiced

/-- The person receives the higher of the amount under the legislation of the State of stay and
    the cover at home (capped at the amount invoiced). -/
theorem reimbursementAfterRefusal_eq (stay home invoiced : Nat) :
    reimbursementAfterRefusal stay home invoiced = max stay (min home invoiced) := by
  simp only [reimbursementAfterRefusal, regulationAmount, complementaryAmount]
  omega

/-- The complementary reimbursement never lowers the amount due under the Regulation. -/
theorem reimbursementAfterRefusal_ge (stay home invoiced : Nat) :
    stay ≤ reimbursementAfterRefusal stay home invoiced := by
  simp only [reimbursementAfterRefusal, regulationAmount]
  omega

/-- C-372/04 Watts, point 3: when the amount of the State of stay does not exceed the invoice,
    the person is never reimbursed more than the amount invoiced. -/
theorem reimbursementAfterRefusal_le_invoiced (stay home invoiced : Nat) (h : stay ≤ invoiced) :
    reimbursementAfterRefusal stay home invoiced ≤ invoiced := by
  rw [reimbursementAfterRefusal_eq]
  omega

/-! ## Cash benefits (Art. 21) -/

/-- Who pays cash benefits, under which legislation, at whose expense. -/
structure CashProvision where
  provider : MemberState
  legislation : MemberState
  payer : MemberState
  deriving DecidableEq, Repr

/-- Art. 21(1): cash benefits are provided by the competent institution under its legislation;
    by agreement between the competent institution and that of the place of residence or stay,
    the latter may provide them, at the expense of the competent institution and under the
    legislation of the competent State. -/
def cashBenefits (competent place : MemberState) (agreement : Bool) : CashProvision :=
  ⟨if agreement then place else competent, competent, competent⟩

/-- Art. 21(1): cash benefits always follow the legislation, and are at the expense, of the
    competent State, unlike benefits in kind provided elsewhere (Arts. 17, 19 and 20). -/
theorem cash_competent (competent place : MemberState) (a : Bool) :
    (cashBenefits competent place a).legislation = competent ∧
      (cashBenefits competent place a).payer = competent :=
  ⟨rfl, rfl⟩

/-- A period completed under the legislation of a Member State, with the income confirmed as
    paid, the contribution basis applied (Art. 21(2)) or the standard income (Art. 21(3)). -/
structure IncomePeriod where
  state : MemberState
  /-- The period, for instance a month number. -/
  period : Nat
  amount : Nat
  deriving DecidableEq, Repr

/-- The periods completed under the legislation of the competent State within the reference
    period `[first, last]` of that legislation. -/
def ownPeriods (competent : MemberState) (first last : Nat) (l : List IncomePeriod) :
    List IncomePeriod :=
  l.filter fun p =>
    p.state == competent && decide (first ≤ p.period) && decide (p.period ≤ last)

/-- Art. 21(2) to (4): the average income, contribution basis or standard income, determined
    exclusively from the periods completed under the competent legislation, also where the
    reference period corresponds wholly or partly to periods completed elsewhere (para. 4).
    Rounded down. If no such period falls within the reference period, the Regulation gives no
    amount: `none`. -/
def averageBasis (competent : MemberState) (first last : Nat) (l : List IncomePeriod) :
    Option Nat :=
  let own := ownPeriods competent first last l
  if own.length = 0 then none else some (total (own.map (·.amount)) / own.length)

/-- Art. 21(2) and (4): periods completed under the legislation of other Member States do not
    change the average, whatever their income. -/
theorem average_ignores_foreign (competent : MemberState) (first last : Nat)
    (l f : List IncomePeriod) (h : ∀ p ∈ f, p.state ≠ competent) :
    averageBasis competent first last (l ++ f) = averageBasis competent first last l := by
  have hf : ownPeriods competent first last f = [] := by
    simp only [ownPeriods, List.filter_eq_nil_iff]
    intro p hp
    simp [h p hp]
  have : ownPeriods competent first last (l ++ f) = ownPeriods competent first last l := by
    unfold ownPeriods at hf ⊢
    rw [List.filter_append, hf, List.append_nil]
  simp only [averageBasis, this]

/-! ## Pensioners who work (Art. 31) -/

/-- The Section of Chapter 1 that governs a person. -/
inductive Section where
  /-- Section 1: Arts. 17 to 21. -/
  | insuredPersons
  /-- Section 2: Arts. 23 to 30 (modelled in `PensionersSickness`). -/
  | pensioners
  deriving DecidableEq, Repr

/-- Art. 31: Arts. 23 to 30 do not apply to a pensioner, or a member of the family, entitled to
    benefits under the legislation of a Member State on the basis of an activity as an employed
    or self-employed person; Arts. 17 to 21 apply instead. -/
def sectionFor (pensioner activityBased : Bool) : Section :=
  if pensioner && !activityBased then .pensioners else .insuredPersons

/-- Art. 31: the right based on an activity always prevails over the status of pensioner. -/
theorem working_pensioner (p : Bool) : sectionFor p true = .insuredPersons := by
  cases p <;> rfl

/-! ## Priority of rights (Art. 32) -/

/-- The basis of a right to benefits in kind: an activity as an employed or self-employed
    person, the receipt of a pension, or residence alone. For a derivative right, the basis is
    that of the insured person. -/
inductive Basis where
  | activity
  | pension
  | residence
  deriving DecidableEq, Repr

/-- A right to benefits in kind under the legislation of a Member State. -/
structure Right where
  state : MemberState
  basis : Basis
  deriving DecidableEq, Repr

/-- Art. 32(1): an independent right takes priority over a derivative right of a member of the
    family; the derivative right takes priority where the independent right exists in the
    Member State of residence directly and solely on the basis of residence there. Returns the
    right that prevails. -/
def art32_1 (residence : MemberState) (independent derivative : Right) : Right :=
  if independent.state = residence ∧ independent.basis = .residence then derivative
  else independent

/-- Art. 32(1): an independent right based on an activity or a pension always prevails. -/
theorem independent_activity_prevails (r : MemberState) (i d : Right)
    (h : i.basis ≠ .residence) : art32_1 r i d = i := by
  simp [art32_1, h]

/-- Art. 32(2): members of the family residing in a Member State where the right to benefits in
    kind is not subject to conditions of insurance or activity receive them at the expense of
    the competent institution of that State, if the spouse or the person caring for the children
    pursues an activity there or receives from that State a pension based on an activity. -/
def residenceStateBears (noInsuranceCondition spouseActiveOrPensioned : Bool) : Bool :=
  noInsuranceCondition && spouseActiveOrPensioned

/-- A derivative right of a member of the family under the legislation of a Member State
    (Art. 32(3), new). -/
structure DerivativeRight where
  state : MemberState
  /-- The basis of the right of the insured person. -/
  basis : Basis
  /-- The period of insurance of that insured person under the national pension scheme of that
      State, in months (Art. 32(3)(c)). -/
  pensionMonths : Nat
  deriving DecidableEq, Repr

/-- Art. 32(3)(a): the best basis available: activity, then pension, then residence. -/
def bestBasis (l : List DerivativeRight) : Basis :=
  if l.any (·.basis == .activity) then .activity
  else if l.any (·.basis == .pension) then .pension
  else .residence

/-- The largest pension period in a list. -/
def maxMonths : List DerivativeRight → Nat
  | [] => 0
  | r :: l => max r.pensionMonths (maxMonths l)

/-- Art. 32(3), applicable from 2 November 2028: the Member State whose derivative right takes
    priority. (a) by basis; (b) among rights on the same basis, the State of residence of the
    member of the family; (c) failing that, the longest period of insurance of the insured person
    under a national pension scheme. `none` under the former text, which has no such rule, or
    if (c) does not single out one State (assumption). -/
def art32_3 (v : Version) (familyResidence : MemberState) (l : List DerivativeRight) :
    Option MemberState :=
  match v with
  | .current => none
  | .reformed =>
    let a := l.filter (·.basis == bestBasis l)
    match dedup (a.map (·.state)) with
    | [] => none
    | [s] => some s
    | states =>
      if familyResidence ∈ states then some familyResidence
      else
        match dedup ((a.filter (·.pensionMonths == maxMonths a)).map (·.state)) with
        | [s] => some s
        | _ => none

/-- Art. 32(3)(a)(i): a single right based on an activity of the insured person prevails over
    rights based on a pension or on residence. -/
theorem art32_3_activity (fam : MemberState) (r : DerivativeRight) (l : List DerivativeRight)
    (hr : r.basis = .activity) (hl : ∀ x ∈ l, x.basis ≠ .activity) :
    art32_3 .reformed fam (r :: l) = some r.state := by
  have hb : bestBasis (r :: l) = .activity := by simp [bestBasis, hr]
  have hf : l.filter (·.basis == .activity) = [] := by
    simp only [List.filter_eq_nil_iff]
    intro x hx
    simp [hl x hx]
  simp [art32_3, hb, hr, hf, dedup]

/-! ## Substantial benefits in kind (Art. 33) -/

/-- A prosthesis, a major appliance or another substantial benefit in kind. -/
structure SubstantialBenefit where
  /-- Art. 33(2): on the list of the Administrative Commission (an input). -/
  listed : Bool
  /-- The Member State whose institution recognised the right. -/
  recognisedBy : MemberState
  recognised : Date
  /-- The date on which the person became insured under the legislation of another Member
      State. -/
  newInsurance : Date
  /-- The date on which the benefit is awarded. -/
  awarded : Date
  deriving DecidableEq, Repr

/-- Art. 33(1): a right recognised before the person became insured with the institution of
    another Member State is provided at the expense of the first institution, even if the
    benefit is awarded afterwards. -/
def substantialPayer (b : SubstantialBenefit) (competent : MemberState) : MemberState :=
  if b.listed ∧ b.recognised < b.newInsurance then b.recognisedBy else competent

/-- Art. 33(1): a listed benefit recognised before the change of insurance stays at the expense
    of the first institution, whichever State is now competent and whenever it is awarded (the
    date of the award plays no part). -/
theorem substantial_first_institution (b : SubstantialBenefit) (c : MemberState)
    (hl : b.listed = true) (hr : b.recognised < b.newInsurance) :
    substantialPayer b c = b.recognisedBy := by
  simp [substantialPayer, hl, hr]

/-! ## Long-term care benefits (Arts. 33a and 34) -/

/-- A long-term care benefit (Art. 1, point (vb)). -/
structure LongTermCareBenefit where
  /-- Annex XII: the benefit is listed with the number of the Chapter of Title III under which
      it is coordinated. -/
  annexXII : Option Nat := none
  /-- Art. 33a(2): the overall outcome is at least as favourable as coordination under
      Chapter 1. -/
  atLeastAsFavourable : Bool := true
  deriving DecidableEq, Repr

/-- Art. 33a(2), applicable from 2 November 2028: the Chapter of Title III under which a
    long-term care benefit is coordinated. Chapter 1 as a rule; another Chapter if the benefit is
    listed in Annex XII and the overall outcome is at least as favourable. Under the former text
    long-term care benefits are coordinated as sickness benefits (Chapter 1). -/
def ltcChapter (v : Version) (b : LongTermCareBenefit) : Nat :=
  match v, b.annexXII with
  | .reformed, some ch => if b.atLeastAsFavourable then ch else 1
  | _, _ => 1

/-- Art. 34 applies to long-term care benefits of Chapter 1 and, by Art. 33a(3), to the benefits
    listed in Annex XII although they are coordinated under another Chapter. -/
def art34Applies (v : Version) (b : LongTermCareBenefit) : Bool :=
  ltcChapter v b == 1 || (v == .reformed && b.annexXII.isSome)

/-- Art. 33a(3): no long-term care benefit escapes the overlapping rule of Art. 34 by being
    coordinated under another Chapter. -/
theorem art34_always_applies (v : Version) (b : LongTermCareBenefit) :
    art34Applies v b = true := by
  cases v <;> cases h : b.annexXII <;> simp [art34Applies, ltcChapter, h]

/-- Art. 33a(2): under the former text there is no derogation. -/
theorem ltcChapter_former (b : LongTermCareBenefit) : ltcChapter .current b = 1 := rfl

/-- The overlap of long-term care benefits in cash with benefits in kind for the same purpose. -/
structure LtcOverlap where
  /-- Long-term care benefits in cash from the competent Member State under Art. 21 or 29. -/
  cash : Nat
  /-- The person claims and receives benefits in kind intended for the same purpose from the
      institution of the State of residence or stay. -/
  inKindReceived : Bool
  /-- The institution of the competent State reimburses those benefits in kind under Art. 35. -/
  reimbursedUnder35 : Bool := true
  /-- Former Art. 34(1): the amount of the benefit in kind which is or could be claimed from the
      institution of the first Member State required to reimburse the cost. -/
  claimable : Nat
  /-- New Art. 34(1): the value of those benefits in kind. -/
  value : Nat
  deriving DecidableEq, Repr

/-- The deduction under each version of Art. 34(1). -/
def LtcOverlap.deduction (o : LtcOverlap) : Version → Nat
  | .current => o.claimable
  | .reformed => o.value

/-- Art. 34(1), both versions: Art. 10 applies; if the person receives the benefits in kind, the
    cash benefit is reduced by the amount claimable (former text) or by their value (new text). -/
def reducedCash (v : Version) (o : LtcOverlap) : Nat :=
  if o.inKindReceived && o.reimbursedUnder35 then o.cash - o.deduction v else o.cash

/-- Art. 34(2), new (former Art. 34(3)): Member States may agree on other measures, which may not
    be less advantageous than para. 1. -/
def agreementLawful (v : Version) (o : LtcOverlap) (agreedCash : Nat) : Bool :=
  decide (reducedCash v o ≤ agreedCash)

/-- Art. 34(1): the reduction never exceeds the cash benefit. -/
theorem reducedCash_le (v : Version) (o : LtcOverlap) : reducedCash v o ≤ o.cash := by
  unfold reducedCash; split <;> omega

/-- Art. 34(1), new: counting the benefits in kind at their value, the person receives in total
    the higher of the cash benefit and the benefits in kind: no loss, no overlap. -/
theorem reformed_total (o : LtcOverlap) (h : o.inKindReceived = true)
    (hr : o.reimbursedUnder35 = true) :
    reducedCash .reformed o + o.value = max o.cash o.value := by
  simp only [reducedCash, h, hr, Bool.and_self, ↓reduceIte, LtcOverlap.deduction]
  omega

/-- Without benefits in kind received, the cash benefit is paid in full. -/
theorem no_inKind_full (v : Version) (o : LtcOverlap) (h : o.inKindReceived = false) :
    reducedCash v o = o.cash := by
  simp [reducedCash, h]

/-! ## Reimbursement between institutions (Art. 35) -/

/-- Art. 35(2) and (3): how the reimbursement is determined. -/
inductive Method where
  /-- On production of proof of actual expenditure. -/
  | actualExpenditure
  /-- On the basis of fixed amounts (Member States whose structures make actual expenditure
      inappropriate; Annex 3 to Regulation 987/2009, an input), the amount given. -/
  | fixedAmount (amount : Nat)
  /-- Another method agreed between Member States (para. 3), the amount given. -/
  | agreed (amount : Nat)
  /-- Waiver of all reimbursement agreed between Member States (para. 3). -/
  | waived
  deriving DecidableEq, Repr

/-- Art. 35(1) to (3): the amount reimbursed for benefits in kind of an actual cost `cost`. -/
def reimbursement (m : Method) (cost : Nat) : Nat :=
  match m with
  | .actualExpenditure => cost
  | .fixedAmount a => a
  | .agreed a => a
  | .waived => 0

/-- Art. 35: the claim of the providing State on the State bearing the cost, if any. -/
def claim (p : Provision) (m : Method) (cost : Nat) : Option (MemberState × MemberState × Nat) :=
  if p.reimbursed then some (p.provider, p.payer, reimbursement m cost) else none

/-- Art. 35(1) and (2): on actual expenditure, the reimbursement is full. -/
theorem full_reimbursement (p : Provision) (cost : Nat) (h : p.reimbursed = true) :
    claim p .actualExpenditure cost = some (p.provider, p.payer, cost) := by
  simp [claim, h, reimbursement]

/-- Art. 18(1): no claim arises for benefits provided by the competent institution in the
    competent State. -/
theorem art18_no_claim (c : Case) (p : Provision) (m : Method) (cost : Nat)
    (h : benefitsInKind c = some p) (hg : p.ground = .art18) : claim p m cost = none := by
  simp [claim, art18_not_reimbursed c p h hg]

end EuLaw.Social.SicknessBenefits
