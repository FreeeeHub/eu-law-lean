import EuLawLean.Time.Calendar
import EuLawLean.Social.SocialSecurity
import EuLawLean.Social.PensionPortability

/-!
# Directive 98/49/EC: supplementary pension rights of persons moving within the Community

Source: Council Directive 98/49/EC of 29 June 1998 on safeguarding the supplementary pension
rights of employed and self-employed persons moving within the Community, OJ L 209, 25.7.1998,
p. 46, ELI <http://data.europa.eu/eli/dir/1998/49/oj>, CELEX 31998L0049. Text retrieved from
CELLAR on 11 December 2026 (<http://publications.europa.eu/resource/celex/31998L0049>). CELLAR
records no amending act and no corrigendum: the version used is the original text 31998L0049.
Directive 2014/50/EU (CELEX 32014L0050, read on CELLAR on 11 December 2026) does not amend or
repeal it: its recital 4 calls Directive 98/49/EC "an initial specific measure", and the two
Directives apply side by side (see the section on Directive 2014/50 below). Regulation (EC)
No 883/2004 (CELEX 32004R0883, read on CELLAR on 11 December 2026), Art. 90(2): references to
Regulation (EEC) No 1408/71 in Directive 98/49/EC are to be read as referring to Regulation
883/2004.

Checked figures and rules:
* Art. 1: the Directive protects members of supplementary pension schemes who move from one
  Member State to another; it covers voluntary and compulsory schemes, except schemes covered by
  Regulation (EEC) No 1408/71.
* Art. 2: it applies to members and others holding entitlement who have acquired or are
  acquiring rights in one or more Member States.
* Art. 3(a): supplementary pension: retirement pensions and, where the scheme rules provide for
  them, invalidity and survivors' benefits, intended to supplement or replace statutory social
  security benefits for the same contingencies. Art. 3(b): supplementary pension scheme: any
  occupational scheme established in conformity with national legislation and practice (group
  insurance, sectoral pay-as-you-go scheme, funded scheme, book-reserve pension promise, other
  collective or comparable arrangement). Art. 3(c): pension rights. Art. 3(d): vested pension
  rights: entitlement obtained after fulfilment of the conditions of the scheme rules and, where
  applicable, national legislation. Art. 3(e): posted worker: a person posted to work in another
  Member State who under Title II of Regulation 1408/71 continues to be subject to the
  legislation of the Member State of origin. Art. 3(f): contribution.
* Art. 4: vested pension rights of members for whom contributions are no longer made because they
  move to another Member State are preserved to the same extent as for members for whom
  contributions are no longer made but who remain within the same Member State; the same applies
  to other persons holding entitlement.
* Art. 5: schemes make payment in other Member States, net of any taxes and transaction charges
  which may be applicable, of all benefits due.
* Art. 6(1): contributions can continue to be made to a scheme established in a Member State by or
  on behalf of a posted worker who is a member, during the posting in another Member State.
  Art. 6(2): where they continue, the posted worker and, where applicable, the employer are
  exempted from any obligation to contribute to a supplementary pension scheme in another Member
  State (the text says "another Member State", not only the host State).
* Art. 7: adequate information to scheme members when they move to another Member State, on their
  pension rights and the choices available under the scheme, at least corresponding to the
  information given to members for whom contributions cease but who remain in the same Member
  State.
* Art. 8: Member States may apply Art. 6 only to postings that commence on or after 25 July 2001.
* Art. 9: judicial process for persons who consider themselves wronged, after possible recourse to
  other competent authorities.
* Art. 10(1): transposition not later than 36 months following entry into force (25 July 2001),
  or by agreement of management and labour by that date. Art. 10(2): communication of the
  national provisions by 25 January 2002. Art. 10(3): Commission report within six years of entry
  into force (25 July 2004).
* Art. 11: entry into force on the day of publication, 25 July 1998. Art. 12: addressed to the
  Member States.

Case law: in Joined Cases C-180/98 to C-184/98 Pavlov (judgment of 12 September 2000, whose
operative part, read in this run, concerns the competition rules), the Court observed (para. 66)
that the Directive does not differentiate between the pensions of employed persons and those of
self-employed persons; this is reflected in `Scheme.inScope_selfEmployed`. The judgments of
21 September 1999 in C-67/96 Albany, C-115/97 Brentjens and C-219/97 Drijvende Bokken mention the
Directive only for the social function of supplementary pensions; no rule is taken from them.

Pending proposals were not checked against their text; none is modelled.

## Model

A scheme and a person are in scope (Arts. 1 to 3) on Boolean inputs for the qualitative elements
of the definitions. A national preservation regime is a function giving the preserved value of
vested rights, in cents, for each leaver; Art. 4 compares each leaver who moves to another Member
State with the same leaver staying in the same Member State (the "twin"). A cross-border payment
(Art. 5) records the benefit due, the taxes and transaction charges and the amount paid. Posting
(Arts. 3(e) and 6) reuses the applicable-legislation rules of Regulation 883/2004 in
`EuLaw.Social.SocialSecurity`. Information (Art. 7) is a list of items.

## Assumptions

* Arts. 1 and 3(e): following Art. 90(2) of Regulation 883/2004, the references to Regulation
  1408/71 are read as references to Regulation 883/2004 (Title II, applicable legislation).
  Whether a scheme is covered by the coordination Regulation (as "legislation" or by a
  declaration, third to fifth recitals) is an input.
* Art. 3(e): the posting test is that of Art. 12 of Regulation 883/2004 as modelled in
  `EuLaw.Social.SocialSecurity`, at every date, including postings that began while Regulation
  1408/71 applied (such as those of Art. 8); its own Title II is not modelled.
* Art. 3(e): a person is a posted worker when the situation records a posting to a host State
  different from the sending State and the applicable legislation under Title II of Regulation
  883/2004 is that of the sending State. Art. 6(1): the scheme is established in a Member State
  other than the host State.
* Art. 4: "to the same extent" is read as "not less favourably": a regime that treats movers
  better than stayers complies. The stayer used for comparison has the same record (rights,
  membership, holder) and differs only in staying in the same Member State. Art. 4 imposes equal
  treatment, not a minimum level of preservation: a regime preserving nothing for anyone complies
  (`forfeitAll_art4`); a substantive preservation rule came with Art. 5(1) of Directive 2014/50.
* Art. 5: the taxes and transaction charges are inputs; whether a charge is "applicable" is not
  assessed. Paying more than the net amount complies.
* Art. 6(2): the exemption covers every Member State other than the State of the scheme to which
  contributions continue, the host State included.
* Art. 7: the adequacy of the information is not assessed; the model checks that it covers the
  pension rights and the choices available, and every item given to a comparable stayer.
* Art. 8: the option is a Member State choice; with it, postings commencing before 25 July 2001
  are outside Art. 6.
* Art. 10(1): the 36 months and the six years run from entry into force, computed with
  `Date.addMonths`; 25 July 2001 agrees with the date of Art. 8.
-/

namespace EuLaw.Social.SupplementaryPensions

open EuLaw.Time
open EuLaw.Social.SocialSecurity (MemberState)

/-! ## Dates (Arts. 8, 10 and 11) -/

/-- Art. 11: publication in OJ L 209 of 25 July 1998. -/
def publication : Date := ⟨1998, 7, 25⟩

/-- Art. 11: the Directive enters into force on the day of its publication. -/
def entryIntoForce : Date := publication

/-- Art. 10(1): transposition not later than 36 months following entry into force. -/
def transpositionDeadline : Date := entryIntoForce.addMonths 36

/-- Art. 10(2): communication of the national provisions by 25 January 2002. -/
def communicationDeadline : Date := ⟨2002, 1, 25⟩

/-- Art. 10(3): Commission report within six years of entry into force. -/
def reportDeadline : Date := entryIntoForce.addMonths 72

/-- Art. 8: Member States may apply Art. 6 only to postings commencing on or after this date. -/
def art8Date : Date := ⟨2001, 7, 25⟩

/-- Art. 10(1): the transposition deadline is 25 July 2001. -/
theorem transpositionDeadline_eq : transpositionDeadline = ⟨2001, 7, 25⟩ := by decide

/-- Arts. 8 and 10(1): the Art. 8 date is the transposition deadline. -/
theorem art8Date_eq_transposition : art8Date = transpositionDeadline := by decide

/-- Art. 10(3): the report is due by 25 July 2004. -/
theorem reportDeadline_eq : reportDeadline = ⟨2004, 7, 25⟩ := by decide

/-- Arts. 10 and 11: the dates are in order. -/
theorem dates_in_order :
    entryIntoForce < transpositionDeadline ∧ transpositionDeadline < communicationDeadline ∧
      communicationDeadline < reportDeadline := by decide

/-! ## Scope and definitions (Arts. 1 to 3) -/

/-- Art. 3(a): the contingencies covered by a supplementary pension. -/
inductive Contingency where
  | retirement
  | invalidity
  | survivors
  deriving DecidableEq, Repr

/-- Art. 3(b): the forms of supplementary pension scheme given as examples. -/
inductive SchemeForm where
  | groupInsurance
  | sectoralPayAsYouGo
  | funded
  | bookReserves
  | otherCollective
  deriving DecidableEq, Repr

/-- Art. 3(b): a pension scheme, with the qualitative elements of the definitions as inputs. -/
structure Scheme where
  /-- Art. 3(b): the Member State where the scheme is established. -/
  state : MemberState
  form : SchemeForm
  /-- Art. 3(b): established in conformity with national legislation and practice. -/
  establishedNationally : Bool := true
  /-- Art. 3(b): an occupational scheme intended to provide a supplementary pension. -/
  occupational : Bool := true
  /-- Art. 3(a): the benefits supplement or replace statutory social security benefits for the
      same contingencies. -/
  supplementsStatutory : Bool := true
  /-- Art. 3(a): the scheme rules provide for invalidity benefits. -/
  providesInvalidity : Bool := false
  /-- Art. 3(a): the scheme rules provide for survivors' benefits. -/
  providesSurvivors : Bool := false
  /-- Art. 1: the scheme is covered by the social security coordination Regulation. -/
  coveredByCoordination : Bool := false
  /-- Art. 1: membership is compulsory. -/
  compulsory : Bool := false
  /-- Art. 3(b): the scheme is for self-employed persons. -/
  forSelfEmployed : Bool := false
  deriving DecidableEq, Repr

/-- Art. 3(b): the scheme is a supplementary pension scheme. -/
def Scheme.isSupplementary (s : Scheme) : Bool :=
  s.establishedNationally && s.occupational && s.supplementsStatutory

/-- Art. 1: the Directive applies to supplementary pension schemes not covered by the
    coordination Regulation. -/
def Scheme.inScope (s : Scheme) : Bool := s.isSupplementary && !s.coveredByCoordination

/-- Art. 3(a): the benefits for a contingency are a supplementary pension. -/
def Scheme.supplementaryPension (s : Scheme) : Contingency → Bool
  | .retirement => s.supplementsStatutory
  | .invalidity => s.supplementsStatutory && s.providesInvalidity
  | .survivors => s.supplementsStatutory && s.providesSurvivors

/-- Art. 1: schemes covered by the coordination Regulation are excluded. -/
theorem Scheme.coordination_excluded (s : Scheme) (h : s.coveredByCoordination = true) :
    s.inScope = false := by
  simp [Scheme.inScope, h]

/-- Art. 1: voluntary and compulsory schemes are treated alike. -/
theorem Scheme.inScope_compulsory (s : Scheme) (b : Bool) :
    ({ s with compulsory := b } : Scheme).inScope = s.inScope := rfl

/-- Art. 1 and C-180/98 Pavlov, para. 66: the scope does not depend on whether the scheme is for
    employed or self-employed persons. -/
theorem Scheme.inScope_selfEmployed (s : Scheme) (b : Bool) :
    ({ s with forSelfEmployed := b } : Scheme).inScope = s.inScope := rfl

/-- Art. 3(a): invalidity and survivors' benefits are supplementary pensions only where the
    scheme rules provide for them. -/
theorem Scheme.invalidity_needs_rules (s : Scheme) (h : s.providesInvalidity = false) :
    s.supplementaryPension .invalidity = false := by
  simp [Scheme.supplementaryPension, h]

/-- Art. 2: the capacity in which a person holds entitlement. -/
inductive Holder where
  /-- A member of the scheme. -/
  | member
  /-- Another person holding entitlement under the scheme (for example a survivor). -/
  | otherEntitlement
  deriving DecidableEq, Repr

/-- Art. 2: a person holding entitlement under a scheme. -/
structure Person where
  holder : Holder
  /-- Art. 2: the person has acquired or is in the process of acquiring rights. -/
  acquiringRights : Bool
  deriving DecidableEq, Repr

/-- Arts. 1 and 2: the Directive applies to the person with regard to the scheme. -/
def Person.inScope (p : Person) (s : Scheme) : Bool := s.inScope && p.acquiringRights

/-- Art. 2: members and other entitlement holders are covered alike. -/
theorem Person.inScope_holder (p : Person) (s : Scheme) (h : Holder) :
    ({ p with holder := h } : Person).inScope s = p.inScope s := rfl

/-- Art. 3(c) and (d): pension rights under the scheme rules, in cents. -/
structure Rights where
  /-- Art. 3(c): the value of the pension rights. -/
  accrued : Nat
  /-- Art. 3(d): the conditions required by the scheme rules and national legislation are
      fulfilled. -/
  conditionsFulfilled : Bool
  deriving DecidableEq, Repr

/-- Art. 3(d): the value of the vested pension rights. -/
def Rights.vested (r : Rights) : Nat := if r.conditionsFulfilled then r.accrued else 0

/-- Art. 3(c) and (d): vested rights never exceed the pension rights. -/
theorem Rights.vested_le (r : Rights) : r.vested ≤ r.accrued := by
  unfold Rights.vested; split <;> omega

/-- Art. 3(d): without fulfilment of the conditions there are no vested rights. -/
theorem Rights.vested_zero (r : Rights) (h : r.conditionsFulfilled = false) : r.vested = 0 := by
  simp [Rights.vested, h]

/-! ## Equal treatment in the preservation of vested rights (Art. 4) -/

/-- Art. 4: where the person goes when contributions cease. -/
inductive Move where
  /-- The person remains within the same Member State. -/
  | withinState
  /-- The person moves to another Member State. -/
  | toOtherMemberState
  deriving DecidableEq, Repr

/-- Art. 4: a person for whom contributions to a scheme cease. -/
structure Leaver where
  holder : Holder := .member
  rights : Rights
  /-- Months of membership of the scheme. -/
  membershipMonths : Nat
  /-- Art. 4: contributions are no longer being made to the scheme. -/
  contributionsCeased : Bool := true
  move : Move
  deriving DecidableEq, Repr

/-- Art. 4: the comparable person who remains within the same Member State. -/
def Leaver.twin (l : Leaver) : Leaver := { l with move := .withinState }

/-- Art. 4: contributions are no longer made as a consequence of a move to another Member State. -/
def Leaver.mover (l : Leaver) : Bool := l.contributionsCeased && l.move == .toOtherMemberState

/-- A national regime for the preservation of vested pension rights: the value preserved, in
    cents, for each leaver (Art. 4). -/
structure Regime where
  preserve : Leaver → Nat

/-- Art. 4 for one leaver: a mover's vested rights are preserved at least to the extent of those
    of the comparable stayer. -/
def Regime.equalFor (r : Regime) (l : Leaver) : Bool :=
  !l.mover || decide (r.preserve l.twin ≤ r.preserve l)

/-- Art. 4: the regime treats every mover at least as well as the comparable stayer. -/
def Regime.Art4 (r : Regime) : Prop := ∀ l, r.equalFor l = true

/-- Art. 4: a regime that does not depend on the move. -/
def Regime.moveNeutral (r : Regime) : Prop := ∀ l, r.preserve l.twin = r.preserve l

/-- Helper for Art. 4: the twin stays in the same Member State. -/
theorem Leaver.twin_not_mover (l : Leaver) : l.twin.mover = false := by
  simp [Leaver.twin, Leaver.mover]

/-- Helper for Art. 4: the twin of the twin is the twin. -/
theorem Leaver.twin_twin (l : Leaver) : l.twin.twin = l.twin := rfl

/-- Helper for Art. 4: the twin keeps the rights and the holder. -/
theorem Leaver.twin_rights (l : Leaver) : l.twin.rights = l.rights ∧ l.twin.holder = l.holder :=
  ⟨rfl, rfl⟩

/-- Art. 4: a regime that does not depend on the move complies. -/
theorem Regime.art4_of_moveNeutral (r : Regime) (h : r.moveNeutral) : r.Art4 := by
  intro l
  simp [Regime.equalFor, h l]

/-- Art. 4: under a compliant regime, a mover keeps at least what the comparable stayer keeps. -/
theorem Regime.mover_ge_twin (r : Regime) (h : r.Art4) (l : Leaver) (hl : l.mover = true) :
    r.preserve l.twin ≤ r.preserve l := by
  have := h l
  simp [Regime.equalFor, hl] at this
  exact this

/-- Art. 4: the rule says nothing on leavers who stay within the same Member State. -/
theorem Regime.equalFor_stayer (r : Regime) (l : Leaver) (h : l.move = .withinState) :
    r.equalFor l = true := by
  simp [Regime.equalFor, Leaver.mover, h]

/-- Art. 4: it says nothing either where contributions have not ceased. -/
theorem Regime.equalFor_active (r : Regime) (l : Leaver) (h : l.contributionsCeased = false) :
    r.equalFor l = true := by
  simp [Regime.equalFor, Leaver.mover, h]

/-- Art. 4 for a population: the Boolean check on a list of leavers. -/
def Regime.equalForAll (r : Regime) (ls : List Leaver) : Bool := ls.all r.equalFor

/-- Art. 4: a compliant regime passes the check on any population. -/
theorem Regime.equalForAll_of_art4 (r : Regime) (h : r.Art4) (ls : List Leaver) :
    r.equalForAll ls = true := by
  simp [Regime.equalForAll, List.all_eq_true]
  intro l _
  exact h l

/-- Art. 3(d): a regime keeping the full value of the vested rights. -/
def keepVested : Regime := ⟨fun l => l.rights.vested⟩

/-- Art. 4: a regime forfeiting all rights of every leaver. -/
def forfeitAll : Regime := ⟨fun _ => 0⟩

/-- Art. 4 (counterexample): a regime that cuts the value preserved for movers by `bp` basis
    points. -/
def exportCut (bp : Nat) : Regime :=
  ⟨fun l => match l.move with
    | .withinState => l.rights.vested
    | .toOtherMemberState => l.rights.vested * (10000 - bp) / 10000⟩

/-- Art. 4: keeping the vested value for everyone complies. -/
theorem keepVested_art4 : keepVested.Art4 :=
  keepVested.art4_of_moveNeutral (fun _ => rfl)

/-- Art. 4 (counterexample to a minimum-preservation reading): forfeiting everything for everyone
    complies with Art. 4, which requires equal treatment only. -/
theorem forfeitAll_art4 : forfeitAll.Art4 :=
  forfeitAll.art4_of_moveNeutral (fun _ => rfl)

/-- Art. 4: a mover with vested rights worth 10 000 euros (witness). -/
def sampleMover : Leaver :=
  { rights := ⟨1000000, true⟩, membershipMonths := 120, move := .toOtherMemberState }

/-- Art. 4: a 20 % cut for movers breaches the equal treatment rule. -/
theorem exportCut_breach : ¬ (exportCut 2000).Art4 := by
  intro h
  exact absurd (h sampleMover) (by decide)

/-- Art. 4: the cut regime still complies for stayers (non-vacuity of the comparison). -/
theorem exportCut_stayer : (exportCut 2000).equalFor sampleMover.twin = true := by decide

/-! ## Relation with Directive 2014/50 -/

/-- Directive 2014/50, Art. 3(c) and (g): the departure of a leaver, an active member if he is a
    member for whom contributions were made until they ceased, whose employment ends for the given
    reason. -/
def Leaver.toDeparture (l : Leaver) (reason : PensionPortability.EndReason) :
    PensionPortability.Departure :=
  ⟨l.holder == .member && l.contributionsCeased, reason, l.move == .toOtherMemberState⟩

/-- Art. 4 and Directive 2014/50, Art. 2(5): the stayer used as the benchmark by Art. 4 is never
    an outgoing worker under Directive 2014/50. -/
theorem twin_not_outgoing (l : Leaver) (reason : PensionPortability.EndReason) :
    (l.twin.toDeparture reason).outgoing = false :=
  PensionPortability.not_outgoing_within_state _ (by simp [Leaver.toDeparture, Leaver.twin])

/-- Art. 4 and Directive 2014/50, Art. 3(g): a mover whose employment ends for a reason other than
    pension eligibility is an outgoing worker under Directive 2014/50, which adds the
    substantive guarantees of its Arts. 4 and 5 to the equal treatment of Art. 4. -/
theorem mover_outgoing (l : Leaver) (h : l.move = .toOtherMemberState) (hh : l.holder = .member)
    (hc : l.contributionsCeased = true) : (l.toDeparture .other).outgoing = true := by
  simp [Leaver.toDeparture, PensionPortability.Departure.outgoing, h, hh, hc]

/-- Art. 4 and Directive 2014/50, Art. 3(g): another entitlement holder (a survivor) is protected
    by Art. 4 but is not an outgoing worker under Directive 2014/50. -/
theorem other_holder_not_outgoing (l : Leaver) (reason : PensionPortability.EndReason)
    (hh : l.holder = .otherEntitlement) : (l.toDeparture reason).outgoing = false := by
  simp [Leaver.toDeparture, PensionPortability.Departure.outgoing, hh]

/-! ## Cross-border payments (Art. 5) -/

/-- Art. 5: a benefit due to a member or other entitlement holder, in cents. -/
structure Payment where
  /-- Art. 5: the benefit due under the scheme. -/
  due : Nat
  /-- Art. 5: taxes applicable. -/
  taxes : Nat
  /-- Art. 5: transaction charges applicable. -/
  charges : Nat
  /-- Art. 5: the beneficiary is to be paid in another Member State. -/
  toOtherMemberState : Bool
  /-- Art. 5: the scheme makes the payment there. -/
  paidThere : Bool
  /-- The amount actually paid. -/
  paid : Nat
  deriving DecidableEq, Repr

/-- Art. 5: the benefit due net of taxes and transaction charges. -/
def Payment.net (p : Payment) : Nat := p.due - p.taxes - p.charges

/-- Art. 5: a payment in another Member State is made, of all the benefit due, with no deduction
    other than taxes and transaction charges. -/
def Payment.art5Compliant (p : Payment) : Bool :=
  !p.toOtherMemberState || (p.paidThere && decide (p.net ≤ p.paid))

/-- Art. 5: the net amount never exceeds the benefit due. -/
theorem Payment.net_le_due (p : Payment) : p.net ≤ p.due := by
  unfold Payment.net; omega

/-- Art. 5: a scheme refusing to pay in another Member State breaches Art. 5. -/
theorem Payment.refusal_breach (p : Payment) (h : p.toOtherMemberState = true)
    (hr : p.paidThere = false) : p.art5Compliant = false := by
  simp [Payment.art5Compliant, h, hr]

/-- Art. 5: under a compliant payment abroad, the amount paid plus taxes and charges covers the
    benefit due. -/
theorem Payment.covers_due (p : Payment) (h : p.toOtherMemberState = true)
    (hc : p.art5Compliant = true) : p.due ≤ p.paid + p.taxes + p.charges := by
  simp [Payment.art5Compliant, h, Payment.net] at hc
  omega

/-- Art. 5: any further deduction (an "export" charge `x` beyond taxes and charges) breaches
    Art. 5. -/
theorem Payment.extra_deduction_breach (p : Payment) (h : p.toOtherMemberState = true) (x : Nat)
    (hx : 0 < x) (hle : x ≤ p.net) (hp : p.paid = p.net - x) : p.art5Compliant = false := by
  simp [Payment.art5Compliant, h, hp]
  intro _
  omega

/-! ## Posted workers (Arts. 3(e), 6 and 8) -/

/-- Art. 3(e): the person is posted to another Member State and remains subject to the
    legislation of the sending State under Title II of the coordination Regulation. -/
def isPostedWorker (s : SocialSecurity.Situation) : Bool :=
  match s.posting with
  | some p => p.sending != p.host && SocialSecurity.applicableLegislation s == p.sending
  | none => false

/-- Art. 3(e) with Regulation 883/2004, Art. 12: a qualifying posting makes a posted worker. -/
theorem posted_of_qualifying (s : SocialSecurity.Situation) (p : SocialSecurity.Posting)
    (h16 : s.art16Agreement = none) (hc : s.civilServant = none) (hm : s.militaryService = none)
    (hu : s.unemploymentBenefitFrom = none) (hp : s.posting = some p)
    (hq : SocialSecurity.postingQualifies (SocialSecurity.postingVersion s.date p) p = true)
    (hd : p.sending ≠ p.host) : isPostedWorker s = true := by
  have ha := SocialSecurity.posting_keeps_sending s p h16 hc hm hu hp hq
  simp [isPostedWorker, hp, ha, hd]

/-- Art. 3(e) with Regulation 883/2004, Art. 12: a posting anticipated to last more than 24 months
    does not make a posted worker (absent other rules). -/
theorem not_posted_over_24 (s : SocialSecurity.Situation) (p : SocialSecurity.Posting)
    (h16 : s.art16Agreement = none) (hc : s.civilServant = none) (hm : s.militaryService = none)
    (hu : s.unemploymentBenefitFrom = none) (hp : s.posting = some p)
    (h24 : 24 < p.anticipatedMonths) (hd : p.sending ≠ p.host) : isPostedWorker s = false := by
  have hq := SocialSecurity.posting_over_24 (SocialSecurity.postingVersion s.date p) p h24
  have ha : SocialSecurity.applicableLegislation s = p.host := by
    unfold SocialSecurity.applicableLegislation
    rw [h16, hc, hm, hu, hp]
    cases SocialSecurity.versionOn s.date <;> simp_all
  simp [isPostedWorker, hp, ha, Ne.symm hd]

/-- Art. 6: a posting case. -/
structure PostingCase where
  situation : SocialSecurity.Situation
  /-- Art. 8: the day the posting commences. -/
  postingStart : Date
  /-- Art. 6(1): the Member State where the scheme is established. -/
  schemeState : MemberState
  /-- Art. 6(1): the posted worker is a member of the scheme. -/
  member : Bool
  /-- Art. 6(2): contributions continue to be made to the scheme. -/
  contributionsContinue : Bool
  deriving Repr

/-- Art. 6(1): the host State of the posting, if any. -/
def PostingCase.host (c : PostingCase) : Option MemberState :=
  c.situation.posting.map (·.host)

/-- Arts. 3(e) and 6(1): a posted worker, posted to a State other than that of the scheme. -/
def PostingCase.posted (c : PostingCase) : Bool :=
  isPostedWorker c.situation &&
    match c.situation.posting with
    | some p => p.host != c.schemeState
    | none => false

/-- Arts. 6 and 8: Art. 6 applies to the case; `art8Option` is the Member State's choice to apply
    Art. 6 only to postings commencing on or after 25 July 2001. -/
def art6Applies (art8Option : Bool) (c : PostingCase) : Bool :=
  c.posted && c.member && (!art8Option || decide (art8Date ≤ c.postingStart))

/-- Art. 6(1): national law must enable contributions to continue during the posting. -/
def art6_1Compliant (art8Option : Bool) (c : PostingCase) (continuationEnabled : Bool) : Bool :=
  !art6Applies art8Option c || continuationEnabled

/-- Art. 6(2): the posted worker and the employer are exempted from contributing in State `m`. -/
def exempt (art8Option : Bool) (c : PostingCase) (m : MemberState) : Bool :=
  art6Applies art8Option c && c.contributionsContinue && m != c.schemeState

/-- Art. 6(2): the obligation to contribute in State `m` that remains, where `national m` is the
    obligation national law would impose. -/
def obligation (art8Option : Bool) (c : PostingCase) (national : MemberState → Bool)
    (m : MemberState) : Bool :=
  national m && !exempt art8Option c m

/-- Art. 6(2): the exemption covers every Member State other than that of the scheme. -/
theorem no_obligation_elsewhere (o : Bool) (c : PostingCase) (national : MemberState → Bool)
    (h : art6Applies o c = true) (hk : c.contributionsContinue = true) (m : MemberState)
    (hm : m ≠ c.schemeState) : obligation o c national m = false := by
  simp [obligation, exempt, h, hk, hm]

/-- Art. 6(2): where contributions continue, there is no obligation in the host State. -/
theorem no_host_obligation (o : Bool) (c : PostingCase) (national : MemberState → Bool)
    (h : art6Applies o c = true) (hk : c.contributionsContinue = true) (m : MemberState)
    (hm : c.host = some m) : obligation o c national m = false := by
  apply no_obligation_elsewhere o c national h hk m
  have h' := h
  unfold art6Applies PostingCase.posted at h'
  unfold PostingCase.host at hm
  cases hp : c.situation.posting with
  | none => simp [hp] at h'
  | some p =>
    simp [hp] at h' hm
    subst hm
    exact h'.1.1.2

/-- Art. 6(2): the obligations in the State of the scheme are not affected. -/
theorem scheme_state_unaffected (o : Bool) (c : PostingCase) (national : MemberState → Bool) :
    obligation o c national c.schemeState = national c.schemeState := by
  simp [obligation, exempt]

/-- Art. 6(2): without continued contributions there is no exemption. -/
theorem no_exemption_without_contributions (o : Bool) (c : PostingCase)
    (national : MemberState → Bool) (h : c.contributionsContinue = false) (m : MemberState) :
    obligation o c national m = national m := by
  simp [obligation, exempt, h]

/-- Art. 8: with the option, a posting commencing before 25 July 2001 is outside Art. 6. -/
theorem art8_early_posting (c : PostingCase) (h : c.postingStart < art8Date) :
    art6Applies true c = false := by
  have : ¬ art8Date ≤ c.postingStart := by
    intro h'
    exact absurd (Nat.lt_of_lt_of_le h h') (Nat.lt_irrefl _)
  simp [art6Applies, this]

/-- Art. 8: without the option, the commencement date is irrelevant. -/
theorem art8_no_option (c : PostingCase) : art6Applies false c = (c.posted && c.member) := by
  simp [art6Applies]

/-- Art. 6: the exemption only reduces obligations. -/
theorem obligation_le_national (o : Bool) (c : PostingCase) (national : MemberState → Bool)
    (m : MemberState) (h : obligation o c national m = true) : national m = true := by
  simp [obligation] at h
  exact h.1

/-! ## Information (Art. 7) -/

/-- Art. 7: items of information given to a scheme member. -/
inductive InfoItem where
  /-- The member's pension rights. -/
  | pensionRights
  /-- The choices available under the scheme. -/
  | choices
  /-- Any other item. -/
  | other (name : String)
  deriving DecidableEq, Repr

/-- Art. 7: the information given to a member moving to another Member State covers the pension
    rights and the choices, and every item given to a comparable member who stays. -/
def art7Compliant (mover stayer : List InfoItem) : Bool :=
  decide (InfoItem.pensionRights ∈ mover) && decide (InfoItem.choices ∈ mover) &&
    stayer.all (fun i => decide (i ∈ mover))

/-- Art. 7: a compliant mover gets at least every item the stayer gets. -/
theorem art7_includes_stayer (mover stayer : List InfoItem) (h : art7Compliant mover stayer = true)
    (i : InfoItem) (hi : i ∈ stayer) : i ∈ mover := by
  simp [art7Compliant, List.all_eq_true] at h
  exact h.2 i hi

/-- Art. 7: the pension rights and the choices are always covered. -/
theorem art7_minimum (mover stayer : List InfoItem) (h : art7Compliant mover stayer = true) :
    InfoItem.pensionRights ∈ mover ∧ InfoItem.choices ∈ mover := by
  simp [art7Compliant] at h
  exact ⟨h.1.1, h.1.2⟩

/-! ## Remedies (Art. 9) -/

/-- Art. 9: the route available to a person who considers himself wronged. -/
structure Remedies where
  /-- Prior recourse to other competent authorities (optional). -/
  otherAuthorities : Bool
  /-- Judicial process. -/
  judicial : Bool
  deriving DecidableEq, Repr

/-- Art. 9: a judicial process must be available, after possible recourse to other authorities. -/
def Remedies.art9Compliant (r : Remedies) : Bool := r.judicial

/-- Art. 9: recourse to other authorities alone is not enough. -/
theorem Remedies.authorities_only (r : Remedies) (h : r.judicial = false) :
    r.art9Compliant = false := by
  simp [Remedies.art9Compliant, h]

/-- Art. 12: the Directive is addressed to the Member States; persons are bound only through the
    national measures. -/
def art12Addressees : List String := ["Member States"]

end EuLaw.Social.SupplementaryPensions
