import EuLawLean.Social.SocialSecurity
import EuLawLean.Social.SicknessBenefits

/-!
# Sickness and long-term care benefits: Title III, Chapter I of Regulation (EC) No 987/2009

Implementing rules for sickness, long-term care, maternity and equivalent paternity benefits:
pension claimants, registration, care during a stay, scheduled treatment, cash benefits,
contributions of pensioners and overlapping long-term care benefits.

Source: Regulation (EC) No 987/2009 laying down the procedure for implementing Regulation (EC)
No 883/2004 (the implementing Regulation), <https://eur-lex.europa.eu/eli/reg/2009/987/oj>,
Arts. 22 to 32 and Annex 2, in the consolidated text `02009R0987-20261101` retrieved from CELLAR
on 12 December 2026, compared with the previous consolidated text `02009R0987-20180101` for the
paragraphs amended by Regulation (EU) 2026/2359 (OJ L, 2026/2359). Under Art. 97, second
paragraph, of the implementing Regulation:
* Art. 26(4), in the version in force from 1 November 2026, applies from that date (point (1)(e));
* Art. 25(1) and (3), Art. 31(2) and Art. 32(1), in the version in force from 1 November 2026,
  apply from 2 November 2028 (point (2)(g) to (i)); until then the earlier text applies. Both
  texts are modelled and selected with `versionOn` of `EuLawLean/Social/SocialSecurity.lean`.
The title of the Chapter, which now names long-term care, was also amended; the other provisions
modelled here are unchanged since 2010. Art. 93 of the implementing Regulation (applicable from
1 November 2026) applies Art. 87b of the basic Regulation to the situations it covers; under
Art. 87b(5), Title III, Chapter 1 in the version in force before 1 November 2026 continues to apply
to long-term care benefits applied for before 2 November 2028. "Basic Regulation" means
Regulation (EC) No 883/2004.

This module reuses `MemberState`, `Version`, `versionOn` and `total` of
`EuLawLean/Social/SocialSecurity.lean`, and `chapterVersion`, `Request` and `mustGrant` of
`EuLawLean/Social/SicknessBenefits.lean` (Arts. 17 to 21 and 31 to 35 of the basic Regulation).

## What is modelled

1. Art. 22: the information on benefits in kind received outside the competent State
   (para. 1); the Member State that may become responsible for the cost of the benefits of a
   pension claimant (para. 2, Art. 22 of the basic Regulation).
2. Art. 23: the general scheme for employed persons where the State of residence or stay has
   several schemes.
3. Art. 24: registration in the State of residence, the validity of the entitlement document until
   its cancellation is notified, and the persons to whom the Article applies.
4. Art. 25: the document and the benefits covered during a stay, in both versions of paras. 1 and
   3; the reimbursement of costs borne by the insured person (paras. 4 to 8): rates of the State of
   stay, applied by its institution or by the competent institution, rates of the competent State
   with the person's agreement or where the State of stay provides no reimbursement, never more
   than the costs incurred; the advance of para. 9.
5. Art. 26: the institution that is competent for scheduled treatment (para. 1), the request and
   its exhaustive refusal grounds, tacit authorisation (para. 2), urgent vitally necessary
   treatment (para. 3), the medical examination (para. 4, both versions), the reimbursement under
   para. 6, the additional reimbursement up to the notional cost of the competent State (para. 7),
   travel and stay costs (para. 8).
6. Arts. 27 and 28: who certifies the incapacity for work, the time limit for sending the
   certificate, the obligations that remain and the call to return to work (Art. 27(4)), the
   checks and examinations by the local institution on request and by an expert of the
   competent institution's choice (a doctor for incapacity, a doctor or other expert for
   long-term care), the binding effect of a certificate drawn up in another Member State with
   Cases C-45/90 and C-206/94 Paletta, who pays the cash benefits, the notification of a refusal,
   the claim for long-term care benefits, and the place of stay (Arts. 27(10), 28(5)).
7. Art. 29: the document of a former frontier worker.
8. Art. 30: the cap on the contributions deducted from pensions paid by several Member States.
9. Art. 31: the information of the person on Art. 34 of the basic Regulation and the guarantee
   of para. 1 on overlapping long-term care benefits, and the information duties of paras. 2
   (both versions) and 3.
10. Art. 32: persons exempted upon request (both versions of para. 1), Annex 2 special schemes for
    civil servants (para. 2), the full costs in a State where benefits in kind do not depend on
    insurance or activity (para. 3).

Arithmetic: amounts are natural numbers (for example cents), rates in basis points, rounded down.

Assumptions (also stated at each definition):
* Art. 93 and Art. 87b(5) of the basic Regulation: the version of Arts. 25(1) and (3), 31(2) and
  32(1) applicable to long-term care benefits is the one `chapterVersion` gives for the basic
  Regulation: the earlier text for benefits applied for before 2 November 2028, whatever the date
  of the situation. The reading that "Title III, Chapter 1" in Art. 87b(5) also covers the
  implementing rules of that Chapter is an assumption.
* Art. 25(5): the amounts "which would have been subject to reimbursement to the institution of the
  place of stay, if Article 62 had applied" belong to the reimbursements between institutions
  (Arts. 62 to 69, not modelled here); they are an input, like the amounts at either State's rates.
* Art. 25(6) and (7) say the competent institution "may" reimburse at its own rates: these are
  options whose lawfulness is checked (`lawfulRoute`), not a choice the model makes.
* Art. 26(6) applies only Art. 25(4) and (5): the rates of the competent State are not available
  for scheduled treatment under para. 6; any further amount comes from para. 7.
* Art. 26(7), "the reimbursed sum may not ... exceed the costs actually incurred": read as a cap
  on everything the insured person receives for the treatment (the para. 6 reimbursement paid to
  the person plus the additional reimbursement). This matches Case C-372/04 Watts, operative
  part 3, under Art. 49 EC (now Art. 56 TFEU), the case law that Art. 26(7) reflects: the
  difference is due "up to the total amount invoiced". The other reading, capping the additional
  amount alone, can pay the person more than the treatment cost (`readingA_overpays`).
* Art. 26(7): taking account of what the person would have paid in the competent State is
  optional ("may"); the amount taken into account is an input that lowers the cap.
* Art. 26(8): the extent of the travel and stay costs assumed is that of the national legislation
  of the competent institution (an input), never more than the costs.
* Art. 26(3): in an urgent vitally necessary case that meets the conditions of the second sentence
  of Art. 20(2) of the basic Regulation, the authorisation is granted even if the same treatment
  could be given in time in the competent State: para. 3 does not refer to that ground of para. 2.
* Art. 26(2): the national deadline for the reply is a number of days from the receipt of the
  request by the competent institution; a reply after the deadline does not undo the tacit
  authorisation.
* Art. 30: which Member State may deduct contributions is Art. 30 of the basic Regulation (not
  modelled here); the deduction schedule of the competent Member State is an input.
* Art. 31(1): the benefits the person "would be entitled to if he resided in that Member State"
  are an input; the reduction applied under Art. 34 of the basic Regulation is an input too. The
  person to be informed of Art. 34 is a person receiving long-term care benefits in cash.
* Art. 27(8): Cases C-45/90 Paletta I (3 June 1992) and C-206/94 Paletta II (2 May 1996),
  operative parts read on CELLAR, interpret Art. 18 of Regulation (EEC) No 574/72, which Art. 27
  replaced in substantially the same terms; they are assumed to carry over. Where the competent
  institution had the person examined by a doctor of its choice, it applies that doctor's
  findings (the text only says it is then no longer bound by the certificate).

Not modelled here: the conditions for granting an authorisation (Art. 20 of the basic Regulation,
in `EuLawLean/Social/SicknessBenefits.lean`; Case C-777/18 WO holds that Art. 26 does not govern
them), which Member State may deduct contributions (Art. 30 of the basic Regulation, in
`EuLawLean/Social/PensionersSickness.lean`), Art. 26(5), Art. 31(4) (implementing measures of
the Administrative Commission), the reimbursements between institutions
(Arts. 62 to 69 and Art. 35 of the basic Regulation), the amount of the advance of Art. 25(9) (no
figure in the text), the content of the Administrative Commission's lists, and national rates,
schedules and deadlines, which are inputs. The application of these Articles to family members
(Art. 25(10), Art. 26(9), Art. 28(6)) needs no separate rule: the functions below apply to them
unchanged.
-/

namespace EuLaw.Social.SicknessProcedure

open EuLaw.Time EuLaw.Social.SocialSecurity

/-! ## Institutions and provisions of the basic Regulation -/

/-- The institutions that act under this Chapter. -/
inductive Institution where
  /-- The competent institution. -/
  | competent
  /-- The institution of the place of residence. -/
  | placeOfResidence
  /-- The institution of the place of stay. -/
  | placeOfStay
  deriving DecidableEq, Repr

/-- The provisions of Title III, Chapter 1 of the basic Regulation to which this Chapter refers.
    `art19` is Art. 19(1) (Art. 19(2) only provides for a list of the Administrative Commission);
    `art27_1` is Art. 27(1) and `art27` the rest of Art. 27. -/
inductive BasicProvision where
  | art17 | art18 | art19 | art20 | art21 | art22 | art23 | art24 | art25 | art26
  | art27_1 | art27 | art28 | art29 | art35
  deriving DecidableEq, Repr

/-! ## Information on benefits in kind abroad (Art. 22(1)) -/

/-- Art. 22(1): the competent authorities or institutions ensure that any necessary information is
    made available to insured persons on the procedures and conditions for the granting of
    benefits in kind received in the territory of a Member State other than that of the competent
    institution. The duty concerns the benefits in kind received in `benefitState` when it is not
    the State of the competent institution. -/
def art22_1InformationDue (benefitState competentState : MemberState) : Bool :=
  benefitState != competentState

/-- Art. 22(1): benefits in kind received in the competent State are outside the duty. -/
theorem art22_1_not_home (s : MemberState) : art22_1InformationDue s s = false := by
  simp [art22_1InformationDue]

/-! ## Pension claimants (Art. 22(2)) -/

/-- Art. 22(2): notwithstanding Art. 5(a) of the basic Regulation (equal treatment of benefits),
    a Member State may become responsible for the cost of the benefits of a pension claimant under
    Art. 22 of the basic Regulation only if the person has claimed a pension under its legislation
    or receives a pension under its legislation in accordance with Arts. 23 to 30 of the basic
    Regulation. -/
def mayBearClaimantCost (claimedPensionThere receivesPensionThere : Bool) : Bool :=
  claimedPensionThere || receivesPensionThere

/-! ## Several schemes in the State of residence or stay (Art. 23) -/

/-- Art. 23: the provisions of the basic Regulation for which, where the legislation of the State
    of residence or stay has more than one sickness, maternity and paternity scheme for more than
    one category of insured persons, the legislation on the general scheme for employed persons
    applies: Arts. 17, 19(1), 20, 22, 24 and 26. -/
def generalSchemeProvisions : List BasicProvision :=
  [.art17, .art19, .art20, .art22, .art24, .art26]

/-- The scheme of the State of residence or stay applied to a provision of the basic Regulation:
    `true` for the general scheme for employed persons, `false` where Art. 23 does not designate
    it (a single scheme, or a provision Art. 23 does not list). -/
def generalSchemeApplies (severalSchemes : Bool) (p : BasicProvision) : Bool :=
  severalSchemes && generalSchemeProvisions.contains p

/-- Art. 23 does not list Art. 21 (cash benefits) or Art. 27 (stay of pensioners): the general
    scheme is not imposed for them. -/
theorem cash_not_general (b : Bool) : generalSchemeApplies b .art21 = false := by
  cases b <;> rfl

/-! ## Residence: registration and its document (Art. 24) -/

/-- Art. 24(1) and (3): the provisions of the basic Regulation for whose application the person
    registers with the institution of the place of residence: Art. 17 (para. 1) and, mutatis
    mutandis, Arts. 22, 24, 25 and 26 (para. 3). -/
def registrationProvisions : List BasicProvision := [.art17, .art22, .art24, .art25, .art26]

/-- Art. 24(1) and (2): the document certifying the right to benefits in kind in the Member State
    of residence, issued by the competent institution upon request of the insured person or of
    the institution of the place of residence. -/
structure ResidenceDocument where
  issued : Date
  /-- The date on which the competent institution informs the institution of the place of
      residence of the cancellation of the document. -/
  cancellationNotified : Option Date
  deriving DecidableEq, Repr

/-- Art. 24(2), first subparagraph: the document remains valid until the competent institution
    informs the institution of the place of residence of its cancellation. -/
def documentValid (doc : ResidenceDocument) (d : Date) : Bool :=
  decide (doc.issued ≤ d) &&
    match doc.cancellationNotified with
    | none => true
    | some c => decide (d < c)

/-- Art. 24(2): the document has no expiry date of its own: without a cancellation it is valid
    on every date from its issue. -/
theorem valid_until_cancelled (doc : ResidenceDocument) (d : Date)
    (hc : doc.cancellationNotified = none) (hd : doc.issued ≤ d) : documentValid doc d = true := by
  simp [documentValid, hc, hd]

/-- Art. 24(2): once the cancellation is notified, the document is no longer valid. -/
theorem invalid_after_cancellation (doc : ResidenceDocument) (c d : Date)
    (hc : doc.cancellationNotified = some c) (hd : c ≤ d) : documentValid doc d = false := by
  have : ¬ d < c := fun h => absurd (Nat.lt_of_lt_of_le h hd) (Nat.lt_irrefl _)
  simp [documentValid, hc, this]

/-! ## Stay: the document and the benefits covered (Art. 25(1) to (3)) -/

/-- Art. 25(1): the provider to whom the insured person presents the document of the competent
    institution. -/
inductive Provider where
  | healthCare
  | longTermCare
  deriving DecidableEq, Repr

/-- Art. 25(1): before 2 November 2028 the document is presented to the health care provider;
    the version of Regulation (EU) 2026/2359 adds the long-term care provider.
    For long-term care benefits the version is `SicknessBenefits.chapterVersion .longTermCare`
    (Art. 93 and Art. 87b(5) of the basic Regulation). -/
def presentsDocumentTo (v : Version) : Provider → Bool
  | .healthCare => true
  | .longTermCare => v == .reformed

/-- Art. 25(3) and Art. 19(1) of the basic Regulation: why the benefits in kind become necessary
    during the stay. -/
inductive Need where
  /-- On medical grounds. -/
  | medical
  /-- Due to the need for long-term care (version applicable from 2 November 2028). -/
  | longTermCare
  deriving DecidableEq, Repr

/-- Art. 25(3): benefits in kind provided in the State of stay under its legislation are covered
    by Art. 19(1) of the basic Regulation when they become necessary, with a view to preventing
    the insured person from being forced to return to the competent Member State before the end of
    the planned stay to obtain the treatment. Current text: on medical grounds; text applicable
    from 2 November 2028: also due to the need for long-term care.
    For long-term care benefits the version is `SicknessBenefits.chapterVersion .longTermCare`
    (Art. 93 and Art. 87b(5) of the basic Regulation). -/
def coveredDuringStay (v : Version) (need : Need) (avoidsForcedReturn : Bool) : Bool :=
  avoidsForcedReturn && (need == .medical || v == .reformed)

/-- Art. 25(3): the reformed text covers everything the current text covers. -/
theorem covered_current_reformed (n : Need) (b : Bool)
    (h : coveredDuringStay .current n b = true) : coveredDuringStay .reformed n b = true := by
  cases n <;> cases b <;> simp_all [coveredDuringStay]

/-- Art. 25(3) and Art. 97, second paragraph, point (2)(g): long-term care needs are not covered
    under Art. 25(3) before 2 November 2028. -/
theorem longTermCare_not_before_reform (d : Date) (h : d < reformDate) (b : Bool) :
    coveredDuringStay (versionOn d) .longTermCare b = false := by
  have hn : ¬ reformDate ≤ d := fun h' => absurd (Nat.lt_of_lt_of_le h h') (Nat.lt_irrefl _)
  cases b <;> simp [coveredDuringStay, versionOn, hn]

/-- Art. 25(3) with Art. 93 and Art. 87b(5) of the basic Regulation: a long-term care benefit
    applied for before 2 November 2028 is never covered under Art. 25(3), even for a stay after
    that date. -/
theorem early_ltc_application_not_covered (d application : Date) (h : application < reformDate)
    (b : Bool) :
    coveredDuringStay (SicknessBenefits.chapterVersion .longTermCare d application)
      .longTermCare b = false := by
  rw [SicknessBenefits.early_application_keeps_former d application h]
  cases b <;> rfl

/-! ## Stay: reimbursement of costs borne by the insured person (Art. 25(4) to (9)) -/

/-- Art. 25(4) to (7): costs the insured person actually bore for benefits in kind provided under
    Art. 19 of the basic Regulation. Amounts are inputs fixed by national rates. -/
structure StayCosts where
  /-- The costs actually incurred by the insured person (para. 8). -/
  incurred : Nat
  /-- The amount reimbursable under the rates of the legislation applied by the institution of the
      place of stay (para. 4), or the amounts of para. 5; `none` if the legislation of the State
      of stay provides no reimbursement under paras. 4 and 5 in the case concerned (para. 7). -/
  atStayRates : Option Nat
  /-- The amount reimbursable under the rates of the legislation of the competent institution
      (paras. 6 and 7). -/
  atCompetentRates : Nat
  /-- Para. 4: the legislation applied by the institution of the place of stay enables the
      reimbursement of those costs to an insured person. -/
  stayReimbursesPersons : Bool
  deriving DecidableEq, Repr

/-- Art. 25(4) to (7): the ways in which the costs can be reimbursed. -/
inductive Route where
  /-- Para. 4: application to the institution of the place of stay, which reimburses at its
      rates. -/
  | stayInstitution
  /-- Para. 5: reimbursement by the competent institution at the rates of the State of stay. -/
  | competentAtStayRates
  /-- Para. 6: reimbursement by the competent institution at its own rates, with the person's
      agreement. -/
  | competentAgreed
  /-- Para. 7: reimbursement by the competent institution at its own rates without the person's
      agreement, where the State of stay provides no reimbursement. -/
  | competentNoStayRates
  deriving DecidableEq, Repr

/-- Art. 25(4) to (7): the institution that reimburses. -/
def payer : Route → Institution
  | .stayInstitution => .placeOfStay
  | _ => .competent

/-- Art. 25(6) and (7): the competent State's rates are applied. -/
def ownRates : Route → Bool
  | .competentAgreed | .competentNoStayRates => true
  | _ => false

/-- Art. 25(4) to (7): whether a route is open. Para. 4 needs the State of stay to reimburse
    insured persons; para. 5 needs rates or amounts of the State of stay; para. 6 needs the
    person's agreement; para. 7 applies where the State of stay provides no reimbursement. -/
def lawfulRoute (c : StayCosts) (agreed : Bool) : Route → Bool
  | .stayInstitution => c.stayReimbursesPersons && c.atStayRates.isSome
  | .competentAtStayRates => c.atStayRates.isSome
  | .competentAgreed => agreed
  | .competentNoStayRates => c.atStayRates.isNone

/-- Art. 25(4) to (8): the amount reimbursed to the insured person on a route: the amount at the
    rates applied, never more than the costs actually incurred (para. 8). -/
def stayReimbursement (c : StayCosts) (r : Route) : Nat :=
  min c.incurred (if ownRates r then c.atCompetentRates else c.atStayRates.getD 0)

/-- Art. 25(8): on every route the reimbursement never exceeds the costs actually incurred. -/
theorem stayReimbursement_le_incurred (c : StayCosts) (r : Route) :
    stayReimbursement c r ≤ c.incurred :=
  Nat.min_le_left _ _

/-- Art. 25(6) and (7): the competent institution may apply its own rates without the person's
    agreement only where the State of stay provides no reimbursement. -/
theorem own_rates_need_agreement (c : StayCosts) (r : Route) (h : lawfulRoute c false r = true)
    (ho : ownRates r = true) : c.atStayRates = none := by
  cases r <;> simp_all [lawfulRoute, ownRates]

/-- Art. 25(4) and (5): the institution of the place of stay reimburses directly only if its
    legislation enables reimbursement to insured persons. -/
theorem stay_route_needs_national_rule (c : StayCosts) (a : Bool)
    (h : lawfulRoute c a .stayInstitution = true) : c.stayReimbursesPersons = true := by
  simp_all [lawfulRoute]

/-- Art. 25(5) and (7): some route is always open: the rates of the State of stay where it has
    them, otherwise those of the competent State. -/
theorem some_route_open (c : StayCosts) (a : Bool) : ∃ r, lawfulRoute c a r = true := by
  cases h : c.atStayRates with
  | none => exact ⟨.competentNoStayRates, by simp [lawfulRoute, h]⟩
  | some _ => exact ⟨.competentAtStayRates, by simp [lawfulRoute, h]⟩

/-- Art. 25(8): a route whose rates exceed the costs reimburses exactly the costs, never a
    profit. -/
theorem reimbursement_full_costs (c : StayCosts) (r : Route) (h : ownRates r = true)
    (hc : c.incurred ≤ c.atCompetentRates) : stayReimbursement c r = c.incurred := by
  simp [stayReimbursement, h, Nat.min_eq_left hc]

/-- Art. 25(9): in the case of substantial expenditure, the competent institution may pay an
    appropriate advance as soon as the person submits the application for reimbursement to it.
    The amount is not fixed by the text. -/
def advanceMayBePaid (substantial applicationSubmitted : Bool) : Bool :=
  substantial && applicationSubmitted

/-! ## Scheduled treatment: authorisation (Art. 26(1) to (4)) -/

/-- Art. 26(1): the competent institution for the purposes of Art. 26 is the institution which
    bears the cost of the scheduled treatment, except in the cases of Arts. 20(4) and 27(5) of the
    basic Regulation, where the benefits in kind provided in the State of residence are reimbursed
    on the basis of fixed amounts: then it is the institution of the place of residence. -/
def competentFor26 (costBearer residence : MemberState) (fixedAmountCase : Bool) :
    MemberState :=
  if fixedAmountCase then residence else costBearer

/-- Art. 26(2), first subparagraph: an insured person who does not reside in the competent Member
    State requests the authorisation from the institution of the place of residence, which
    forwards it to the competent institution without delay. -/
def requestAddressedTo (residesInCompetentState : Bool) : Institution :=
  if residesInCompetentState then .competent else .placeOfResidence

/-- Art. 26(2) and (3): a request for authorisation of an insured person who does not reside in
    the competent Member State. -/
structure AuthorisationRequest where
  /-- Para. 2, second subparagraph: the statement of the institution of the place of residence
      that the conditions of the second sentence of Art. 20(2) of the basic Regulation are met in
      the State of residence (the treatment is among the benefits of its legislation and cannot be
      given there within a medically justifiable time limit). -/
  conditionsMetInResidence : Bool
  /-- Para. 2, third subparagraph: the same treatment can be provided in the competent Member
      State itself within a medically justifiable time limit, taking into account the person's
      current state of health and the probable course of the illness. -/
  timelyInCompetentState : Bool
  /-- Para. 3: the person needs urgent vitally necessary treatment. -/
  urgentVital : Bool
  deriving DecidableEq, Repr

/-- Art. 26(2), third subparagraph: the competent institution may refuse the authorisation only
    if, according to the assessment of the institution of the place of residence, the conditions
    of the second sentence of Art. 20(2) of the basic Regulation are not met in the State of
    residence, or if the same treatment can be provided in time in the competent Member State. -/
def mayRefuse (r : AuthorisationRequest) : Bool :=
  !r.conditionsMetInResidence || r.timelyInCompetentState

/-- Art. 26(2): where the conditions are met in the State of residence and the treatment cannot be
    given in time in the competent State, a refusal is never lawful. -/
theorem no_refusal_ground (r : AuthorisationRequest) (hc : r.conditionsMetInResidence = true)
    (ht : r.timelyInCompetentState = false) : mayRefuse r = false := by
  simp [mayRefuse, hc, ht]

/-- Art. 26(2): the competent institution is bound by the assessment of the institution of the
    place of residence: a negative statement is a ground of refusal on its own. -/
theorem negative_statement_ground (r : AuthorisationRequest)
    (hc : r.conditionsMetInResidence = false) : mayRefuse r = true := by
  simp [mayRefuse, hc]

/-- Art. 26(2): even where the conditions are met in the State of residence, the availability of
    the same treatment in time in the competent State is a ground of refusal. -/
theorem competent_state_ground (r : AuthorisationRequest)
    (ht : r.timelyInCompetentState = true) : mayRefuse r = true := by
  simp [mayRefuse, ht]

/-- Art. 26(2): a request built from the assessment of Art. 20(2) of the basic Regulation in
    `SicknessBenefits`: the statement of the institution of the place of residence is `mustGrant`
    of the request assessed in the State of residence, and availability in the competent State is
    assessed in the same way on the establishments of that State (`competentEstablishments`, an
    input). -/
def ofArt20Request (r : SicknessBenefits.Request) (competentEstablishments : List (Option Nat))
    (urgentVital : Bool) : AuthorisationRequest :=
  { conditionsMetInResidence := SicknessBenefits.mustGrant r,
    timelyInCompetentState :=
      SicknessBenefits.availableInTime { r with establishments := competentEstablishments },
    urgentVital := urgentVital }

/-- Art. 26(2) adds a ground to Art. 20(2) of the basic Regulation: a person residing in Belgium
    and insured in the Netherlands, whose treatment is in the Belgian basket but cannot be given in
    Belgium within the 30 days that are medically justifiable, must be authorised under Art. 20(2)
    alone; if a Dutch hospital can treat in 20 days, the Dutch institution may refuse. -/
theorem art26_adds_refusal_ground :
    let r : SicknessBenefits.Request :=
      { inBasket := true, limitDays := 30, establishments := [some 90] }
    SicknessBenefits.mustGrant r = true ∧ mayRefuse (ofArt20Request r [some 20] false) = true := by
  decide

/-- Art. 26(3): the institution that grants the authorisation. In urgent vitally necessary cases
    where the authorisation cannot be refused under the second sentence of Art. 20(2) of the basic
    Regulation, the institution of the place of residence grants it on behalf of the competent
    institution, which it informs immediately; otherwise the competent institution decides. -/
def authorisingInstitution (r : AuthorisationRequest) : Institution :=
  if r.urgentVital && r.conditionsMetInResidence then .placeOfResidence else .competent

/-- Art. 26(3): in that case the authorisation is granted; the third-subparagraph ground of para. 2
    (availability in the competent State) plays no part, since para. 3 does not refer to it. -/
def grantedUnderPara3 (r : AuthorisationRequest) : Bool :=
  r.urgentVital && r.conditionsMetInResidence

/-- Art. 26(3): an urgent case is decided, and granted, by the institution of the place of
    residence whatever the availability of the treatment in the competent State. -/
theorem urgent_by_residence (r : AuthorisationRequest) (hu : r.urgentVital = true)
    (hc : r.conditionsMetInResidence = true) :
    authorisingInstitution r = .placeOfResidence ∧ grantedUnderPara3 r = true := by
  simp [authorisingInstitution, grantedUnderPara3, hu, hc]

/-- Art. 26(2), fourth and fifth subparagraphs: the reply of the competent institution. -/
structure Reply where
  date : Date
  granted : Bool
  deriving DecidableEq, Repr

/-- Art. 26(2), fifth subparagraph: the date on which the national deadline for the reply ends,
    counted in days from the receipt of the request by the competent institution. -/
def replyDeadline (received : Date) (nationalDays : Nat) : Date := received.addDays nationalDays

/-- Art. 26(2), fifth subparagraph: the outcome of the request once the national deadline has
    passed. In the absence of a reply within the deadline the authorisation is considered granted;
    a later reply does not undo it. -/
def authorised (deadline : Date) (reply : Option Reply) : Bool :=
  match reply with
  | none => true
  | some r => if r.date ≤ deadline then r.granted else true

/-- Art. 26(2): silence of the competent institution is an authorisation. -/
theorem silence_authorises (deadline : Date) : authorised deadline none = true := rfl

/-- Art. 26(2): a refusal stands only if it was given within the national deadline. -/
theorem refusal_in_time (deadline : Date) (r : Reply) (h : authorised deadline (some r) = false) :
    r.date ≤ deadline ∧ r.granted = false := by
  by_cases hd : r.date ≤ deadline
  · simp [authorised, hd] at h
    exact ⟨hd, h⟩
  · simp [authorised, hd] at h

/-- Art. 26(2): a longer national deadline never turns a timely refusal into a late one. -/
theorem longer_deadline_keeps_refusal (received : Date) (m n : Nat) (h : m ≤ n) (r : Reply)
    (hr : authorised (replyDeadline received m) (some r) = false) :
    authorised (replyDeadline received n) (some r) = false := by
  obtain ⟨hd, hg⟩ := refusal_in_time _ _ hr
  have : r.date ≤ replyDeadline received n :=
    Nat.le_trans hd (Date.addDays_mono received h)
  simp [authorised, this, hg]

/-- Art. 26(4): who may examine the insured person for the competent institution. -/
inductive Examiner where
  | doctor
  /-- A qualified person, in accordance with national law or practice (version applicable from
      1 November 2026). -/
  | qualifiedPerson
  deriving DecidableEq, Repr

/-- Art. 97, second paragraph, point (1)(e): Art. 26(4), in the version in force from 1 November
    2026, applies from that date. -/
def art26_4Date : Date := ⟨2026, 11, 1⟩

/-- Art. 26(4): at any time during the procedure the competent institution may have the insured
    person examined, in the State of residence or stay, by a doctor of its choice; from 1 November
    2026 also by a qualified person of its choice, in accordance with national law or practice. -/
def examinerAllowed (d : Date) (nationalLawAllowsQualified : Bool) : Examiner → Bool
  | .doctor => true
  | .qualifiedPerson => decide (art26_4Date ≤ d) && nationalLawAllowsQualified

/-- Art. 26(4): before 1 November 2026 only a doctor could examine the person. -/
theorem only_doctor_before (d : Date) (h : d < art26_4Date) (b : Bool) :
    examinerAllowed d b .qualifiedPerson = false := by
  have hn : ¬ art26_4Date ≤ d := fun h' => absurd (Nat.lt_of_lt_of_le h h') (Nat.lt_irrefl _)
  simp [examinerAllowed, hn]

/-! ## Scheduled treatment: costs (Art. 26(6) to (8)) -/

/-- Art. 26(6): Art. 25(4) and (5) apply mutatis mutandis to the costs of scheduled treatment
    borne by the insured person: only the routes at the rates of the State of stay. -/
def scheduledRoute : Route → Bool
  | .stayInstitution | .competentAtStayRates => true
  | _ => false

/-- Art. 26(6): the competent State's rates of Art. 25(6) and (7) are not available for scheduled
    treatment; the competent State's level of cover enters only through para. 7. -/
theorem scheduled_no_own_rates (r : Route) (h : scheduledRoute r = true) : ownRates r = false := by
  cases r <;> simp_all [scheduledRoute, ownRates]

/-- Art. 26(7): the costs of an authorised treatment. -/
structure ScheduledCosts where
  /-- The costs of the treatment the insured person has actually borne. -/
  incurred : Nat
  /-- The actual cost: what the competent institution is obliged to reimburse to the institution of
      the place of stay or to the insured person under para. 6. -/
  actualCost : Nat
  /-- The part of the actual cost reimbursed to the insured person (the rest goes to the
      institution of the place of stay). -/
  reimbursedToPerson : Nat
  /-- The notional cost: what the competent institution would have had to assume for the same
      treatment in the competent Member State. -/
  notionalCost : Nat
  /-- The amount the person would have had to pay if the treatment had been delivered in the
      competent Member State, as far as the competent institution takes it into account (it
      "may"); `0` if it does not. -/
  homeShareTaken : Nat
  deriving DecidableEq, Repr

/-- Art. 26(7): the additional reimbursement, upon request. It is due only if the person bore
    costs and the actual cost is lower than the notional cost; it is at most the excess of the
    notional cost over the actual cost; and everything reimbursed to the person may not exceed the
    costs incurred, less the amount the person would have paid at home where the institution takes
    it into account (reading of the cap, see the module docstring). -/
def additionalReimbursement (c : ScheduledCosts) : Nat :=
  if c.incurred = 0 then 0
  else min (c.notionalCost - c.actualCost) (c.incurred - c.reimbursedToPerson - c.homeShareTaken)

/-- Art. 26(7): the other reading of the cap, on the additional amount alone. -/
def additionalReadingA (c : ScheduledCosts) : Nat :=
  if c.incurred = 0 then 0
  else min (c.notionalCost - c.actualCost) (c.incurred - c.homeShareTaken)

/-- Art. 26(7): nothing additional is due when the actual cost already reaches the notional
    cost. -/
theorem no_additional_without_excess (c : ScheduledCosts) (h : c.notionalCost ≤ c.actualCost) :
    additionalReimbursement c = 0 := by
  unfold additionalReimbursement
  split
  · rfl
  · rw [Nat.sub_eq_zero_of_le h]; exact Nat.zero_min _

/-- Art. 26(7): the additional reimbursement is at most the excess of the notional cost over the
    actual cost. -/
theorem additional_le_excess (c : ScheduledCosts) :
    additionalReimbursement c ≤ c.notionalCost - c.actualCost := by
  unfold additionalReimbursement
  split
  · exact Nat.zero_le _
  · exact Nat.min_le_left _ _

/-- Art. 26(7): the person never receives more than the costs incurred: para. 6 reimbursement plus
    additional reimbursement stay within them. -/
theorem total_le_incurred (c : ScheduledCosts) (h : c.reimbursedToPerson ≤ c.incurred) :
    c.reimbursedToPerson + additionalReimbursement c ≤ c.incurred := by
  have := Nat.min_le_right (c.notionalCost - c.actualCost)
    (c.incurred - c.reimbursedToPerson - c.homeShareTaken)
  unfold additionalReimbursement
  split <;> omega

/-- Art. 26(7): where the competent institution takes the home co-payment into account, the
    person keeps at least that charge, as at home. -/
theorem keeps_home_share (c : ScheduledCosts)
    (h : c.reimbursedToPerson + c.homeShareTaken ≤ c.incurred) :
    c.homeShareTaken ≤ c.incurred - (c.reimbursedToPerson + additionalReimbursement c) := by
  have := Nat.min_le_right (c.notionalCost - c.actualCost)
    (c.incurred - c.reimbursedToPerson - c.homeShareTaken)
  unfold additionalReimbursement
  split <;> omega

/-- Art. 26(7): the competent institution never pays more in total than the larger of the actual
    and the notional cost. -/
theorem competent_outlay_le (c : ScheduledCosts) :
    c.actualCost + additionalReimbursement c ≤ max c.actualCost c.notionalCost := by
  have := additional_le_excess c
  omega

/-- Art. 26(7): the reading capping the additional amount alone can pay the person more than the
    treatment cost: 1000 incurred, 600 reimbursed to the person under para. 6, notional cost
    1500. -/
theorem readingA_overpays :
    let c : ScheduledCosts := { incurred := 1000, actualCost := 600, reimbursedToPerson := 600,
                                notionalCost := 1500, homeShareTaken := 0 }
    c.incurred < c.reimbursedToPerson + additionalReadingA c ∧
      c.reimbursedToPerson + additionalReimbursement c = c.incurred := by
  decide

/-- Art. 26(8): travel and stay costs inseparable from the treatment. The amounts covered are
    those of the national legislation of the competent institution (inputs). -/
structure TravelStay where
  patientCosts : Nat
  /-- The amount the national legislation of the competent institution reimburses for the
      patient's travel and stay. -/
  patientCovered : Nat
  /-- A person must accompany the patient. -/
  companionNecessary : Bool
  companionCosts : Nat
  companionCovered : Nat
  deriving DecidableEq, Repr

/-- Art. 26(8): where the national legislation of the competent institution provides for the
    reimbursement of the costs of travel and stay inseparable from the treatment, such costs for
    the person and, if necessary, for an accompanying person are assumed by that institution when
    an authorisation is granted for treatment in another Member State. -/
def travelAssumed (authorisationGranted nationalProvides : Bool) (t : TravelStay) : Nat :=
  if authorisationGranted && nationalProvides then
    min t.patientCosts t.patientCovered +
      (if t.companionNecessary then min t.companionCosts t.companionCovered else 0)
  else 0

/-- Art. 26(8): nothing is due without an authorisation. -/
theorem travel_needs_authorisation (b : Bool) (t : TravelStay) : travelAssumed false b t = 0 := rfl

/-- Art. 26(8): nothing is due where the national legislation of the competent institution does
    not provide for such costs. This matches Case C-372/04 Watts, operative part 3, under Art. 49
    EC (now Art. 56 TFEU): ancillary travel costs are due if the competent legislation imposes a
    corresponding obligation for treatment at home. -/
theorem travel_needs_national_rule (b : Bool) (t : TravelStay) : travelAssumed b false t = 0 := by
  cases b <;> rfl

/-- Art. 26(8): the costs assumed never exceed the costs of the patient and of a necessary
    companion. -/
theorem travel_le_costs (a n : Bool) (t : TravelStay) :
    travelAssumed a n t ≤ t.patientCosts + t.companionCosts := by
  have h1 := Nat.min_le_left t.patientCosts t.patientCovered
  have h2 := Nat.min_le_left t.companionCosts t.companionCovered
  unfold travelAssumed
  split
  · split <;> omega
  · exact Nat.zero_le _

/-! ## Cash benefits: incapacity for work and long-term care (Arts. 27 and 28) -/

/-- Art. 27(1) and (3): who draws up the certificate of incapacity for work. -/
inductive CertificateIssuer where
  /-- The doctor of the State of residence who established the state of health (para. 1). -/
  | treatingDoctor
  /-- The institution of the place of residence, after a medical assessment, where the doctors
      providing treatment there do not issue such certificates (para. 3). -/
  | residenceInstitution
  deriving DecidableEq, Repr

/-- Art. 27(1) and (3): the issuer of the certificate, where the legislation of the competent
    Member State requires one for cash benefits under Art. 21(1) of the basic Regulation; `none`
    if it does not. -/
def certificateIssuer (competentRequires doctorsIssue : Bool) : Option CertificateIssuer :=
  if !competentRequires then none
  else if doctorsIssue then some .treatingDoctor else some .residenceInstitution

/-- Art. 27(2): the insured person sends the certificate to the competent institution within the
    time limit laid down by the legislation of the competent Member State (an input). -/
def certificateInTime (sent deadline : Date) : Bool := decide (sent ≤ deadline)

/-- Art. 27(7), applied to long-term care cash benefits by Art. 28(4): the institution that pays
    the cash benefits. The competent institution pays directly to the person, unless, under the
    second sentence of Art. 21(1) of the basic Regulation, it agreed with the institution of the
    place of residence or stay that the latter provides them at the expense of the competent
    institution. -/
def cashPayer (agreementUnderArt21 : Bool) (residing : Bool) : Institution :=
  if agreementUnderArt21 then (if residing then .placeOfResidence else .placeOfStay)
  else .competent

/-- Art. 27(9): a refusal of cash benefits is notified to the insured person and at the same time
    to the institution of the place of residence. -/
inductive Addressee where
  | insuredPerson
  | residenceInstitution
  deriving DecidableEq, Repr

/-- Art. 27(9): the addressees of a refusal. -/
def refusalNotifiedTo : List Addressee := [.insuredPerson, .residenceInstitution]

/-- Art. 28(1): a claim for long-term care benefits in cash under Art. 21(1) of the basic
    Regulation is made to the competent institution, which informs the institution of the place of
    residence where necessary. -/
def ltcClaimAddressedTo : Institution := .competent

/-- Art. 27(10) and Art. 28(5): the institution that acts locally, the institution of the place of
    residence or, where the insured person stays in a Member State other than the competent
    Member State, the institution of the place of stay (paragraphs 1 to 9 of Art. 27 and 1 to 4
    of Art. 28 "apply mutatis mutandis"). -/
def localInstitution (residing : Bool) : Institution :=
  if residing then .placeOfResidence else .placeOfStay

/-- Art. 27(4): the parties that may call upon the employee to participate in activities designed
    to promote and assist the return to employment: the employer and/or the competent institution,
    "where appropriate". -/
inductive ReturnToWorkParty where
  | employer
  | competentInstitution
  | localInstitution
  deriving DecidableEq, Repr

/-- Art. 27(4), second sentence. -/
def mayCallForReturnToWork : ReturnToWorkParty → Bool
  | .employer => true
  | .competentInstitution => true
  | .localInstitution => false

/-- Art. 27(4), first sentence: forwarding the certificate does not exempt the insured person from
    the obligations of the applicable legislation, in particular towards the employer. The person
    is in order only if those obligations (an input) are fulfilled, whether or not the
    certificate was forwarded. -/
def obligationsInOrder (_certificateForwarded nationalObligationsMet : Bool) : Bool :=
  nationalObligationsMet

/-- Art. 27(4): forwarding the certificate never makes up for an unmet national obligation. -/
theorem forwarding_not_exempt (b : Bool) : obligationsInOrder b false = false := rfl

/-- Arts. 27(5), (6) and 28(2), (3): the cash benefit concerned. -/
inductive CashBenefit where
  /-- Cash benefits relating to incapacity for work (Art. 27). -/
  | incapacity
  /-- Long-term care benefits in cash (Art. 28). -/
  | longTermCare
  deriving DecidableEq, Repr

/-- Arts. 27(6) and 28(3): the expert whom the competent institution may choose. -/
inductive ExpertKind where
  | doctor
  /-- Any other expert (for example a nurse assessing the need for care). -/
  | otherExpert
  deriving DecidableEq, Repr

/-- Art. 27(6): for incapacity for work the competent institution reserves the right to have the
    insured person examined by "a doctor of its choice"; Art. 28(3): to determine the degree of
    need for long-term care, "by a doctor or any other expert of its choice". -/
def competentExpertAllowed : CashBenefit → ExpertKind → Bool
  | .incapacity, .doctor => true
  | .incapacity, .otherExpert => false
  | .longTermCare, _ => true

/-- Arts. 27(6) and 28(3): only for long-term care may the competent institution rely on an
    expert who is not a doctor. -/
theorem otherExpert_only_ltc (b : CashBenefit) :
    competentExpertAllowed b .otherExpert = true ↔ b = .longTermCare := by
  cases b <;> simp [competentExpertAllowed]

/-- Arts. 27(5), (6) and 28(2), (3): an examination of the insured person. -/
inductive Examination where
  /-- Art. 27(5): administrative checks or medical examinations, Art. 28(2): examination of the
      need for long-term care, by the institution of the place of residence (or stay), in
      accordance with the legislation that institution applies. -/
  | byLocalInstitution (inst : Institution)
  /-- Arts. 27(6) and 28(3): by an expert of the competent institution's choice. -/
  | byCompetentChoice (expert : ExpertKind)
  deriving DecidableEq, Repr

/-- Arts. 27(5), (6), (10) and 28(2), (3), (5): the examinations that take place. The local
    institution examines only "at the request of the competent institution"
    (`requestedFromLocal`); the competent institution may in addition use its own expert
    (`ownExpert`), if allowed for the benefit. For long-term care the competent institution gives
    the local institution all the information necessary for the examination (Art. 28(2)). -/
def examinations (b : CashBenefit) (residing requestedFromLocal : Bool)
    (ownExpert : Option ExpertKind) : List Examination :=
  (if requestedFromLocal then [.byLocalInstitution (localInstitution residing)] else []) ++
    match ownExpert with
    | some e => if competentExpertAllowed b e then [.byCompetentChoice e] else []
    | none => []

/-- Art. 27(5), Art. 28(2): the local institution never examines on its own initiative. -/
theorem no_local_examination_without_request (b : CashBenefit) (r : Bool) (e : ExpertKind)
    (inst : Institution) : .byLocalInstitution inst ∉ examinations b r false (some e) := by
  unfold examinations
  cases h : competentExpertAllowed b e <;> simp

/-- Art. 27(5): the report of the examining doctor, in particular on the probable duration of
    the incapacity, goes without delay from the local institution to the competent institution. -/
def reportSentTo : Institution := .competent

/-- Art. 27(1), (3), (5), (6) and (8): the medical evidence on the incapacity for work. -/
structure IncapacityEvidence where
  /-- The Member State where the certificate was drawn up. -/
  issuedIn : MemberState
  /-- The days of incapacity that the certificate (or the report of para. 5) establishes. -/
  certifiedDays : Nat
  /-- The days established by the doctor of the competent institution's choice, if it had the
      person examined (para. 6). -/
  ownExaminationDays : Option Nat := none
  /-- A national court found, on evidence adduced for example by the employer, that the person
      was not incapacitated at all (abuse or fraud; Case C-206/94 Paletta II). -/
  abuseFound : Bool := false
  deriving DecidableEq, Repr

/-- Art. 27(8) with Case C-45/90 Paletta I (3 June 1992), operative part: the particulars of a
    certificate drawn up in another Member State have the same legal value as a certificate drawn
    up in the competent Member State, so the competent institution (even where it is the employer)
    is bound in fact and in law by the findings on the commencement and duration of the
    incapacity, unless it has the person examined by a doctor of its choice (para. 6). Case
    C-206/94 Paletta II (2 May 1996), point 2 of the operative part: the employer may still adduce
    evidence supporting a finding by the national court of abuse or fraud, the person not having
    been sick at all. Both judgments interpret Art. 18 of Regulation (EEC) No 574/72, which
    Art. 27 of the implementing Regulation replaced in substantially the same terms (assumption:
    the case law carries over). Assumption: when the competent institution had the person
    examined, the findings of its doctor are the ones it applies. Returns the days recognised. -/
def recognisedIncapacityDays (e : IncapacityEvidence) : Nat :=
  if e.abuseFound then 0 else e.ownExaminationDays.getD e.certifiedDays

/-- Art. 27(8) and Paletta I: without its own examination and without a finding of abuse, the
    competent institution recognises exactly the days certified in the other Member State. -/
theorem bound_by_certificate (e : IncapacityEvidence) (ho : e.ownExaminationDays = none)
    (ha : e.abuseFound = false) : recognisedIncapacityDays e = e.certifiedDays := by
  simp [recognisedIncapacityDays, ho, ha]

/-- Art. 27(8): the Member State where the certificate was drawn up makes no difference. -/
theorem certificate_state_irrelevant (e : IncapacityEvidence) (s : MemberState) :
    recognisedIncapacityDays { e with issuedIn := s } = recognisedIncapacityDays e := rfl

/-! ## Former frontier workers (Art. 29) -/

/-- Art. 29: a former frontier worker, or a member of the family, who travels to the Member State
    of last activity to receive benefits in kind under Art. 28 of the basic Regulation submits a
    document of the competent institution to the institution of the place of stay, if that State is
    no longer the competent Member State. -/
def frontierDocumentRequired (lastActivity competentState : MemberState) : Bool :=
  lastActivity != competentState

/-! ## Contributions of pensioners (Art. 30) -/

/-- Art. 30: a pension and the contributions deducted from it. -/
structure PensionDeduction where
  state : MemberState
  pension : Nat
  deducted : Nat
  deriving DecidableEq, Repr

/-- The total of the pensions. -/
def totalPensions (ps : List PensionDeduction) : Nat := total (ps.map (·.pension))

/-- The total of the deductions. -/
def totalDeducted (ps : List PensionDeduction) : Nat := total (ps.map (·.deducted))

/-- Art. 30: the ceiling: the amount deducted in respect of a person who receives the same amount
    of pension from the competent Member State, under its schedule `schedule` (an input). -/
def contributionCeiling (schedule : Nat → Nat) (ps : List PensionDeduction) : Nat :=
  schedule (totalPensions ps)

/-- Art. 30: the amount of contributions that may be deducted from all the pensions paid. -/
def allowedDeduction (schedule : Nat → Nat) (ps : List PensionDeduction) : Nat :=
  min (totalDeducted ps) (contributionCeiling schedule ps)

/-- Art. 30: the amount to be refunded or not deducted. -/
def excessDeduction (schedule : Nat → Nat) (ps : List PensionDeduction) : Nat :=
  totalDeducted ps - contributionCeiling schedule ps

/-- Art. 30: "under no circumstances" more than the ceiling. -/
theorem allowed_le_ceiling (f : Nat → Nat) (ps : List PensionDeduction) :
    allowedDeduction f ps ≤ contributionCeiling f ps :=
  Nat.min_le_right _ _

/-- Art. 30: the excess and the amount allowed make up what was deducted. -/
theorem allowed_add_excess (f : Nat → Nat) (ps : List PensionDeduction) :
    allowedDeduction f ps + excessDeduction f ps = totalDeducted ps := by
  unfold allowedDeduction excessDeduction
  omega

/-- Art. 30: a person with a single pension from the competent State, deducted under its schedule,
    is exactly at the ceiling. -/
theorem single_competent_pension (f : Nat → Nat) (s : MemberState) (p : Nat) :
    excessDeduction f [{ state := s, pension := p, deducted := f p }] = 0 := by
  simp [excessDeduction, contributionCeiling, totalDeducted, totalPensions, total]

/-- A proportional schedule: `rate` basis points of the pension, rounded down. -/
def proportional (rate : Nat) (p : Nat) : Nat := rate * p / 10000

theorem total_proportional_le (rate : Nat) (ps : List PensionDeduction) :
    total (ps.map (fun x => proportional rate x.pension)) ≤
      proportional rate (totalPensions ps) := by
  induction ps with
  | nil => simp [total, totalPensions, proportional]
  | cons x l ih =>
    simp only [List.map, total, totalPensions, proportional] at ih ⊢
    rw [Nat.mul_add]
    generalize rate * x.pension = a at ih ⊢
    generalize rate * total (l.map (·.pension)) = b at ih ⊢
    omega

/-- Art. 30: if the competent State applies a proportional rate and no pension is charged more
    than that rate, the ceiling is respected without any adjustment. -/
theorem proportional_within_ceiling (rate : Nat) (ps : List PensionDeduction)
    (h : ∀ x ∈ ps, x.deducted ≤ proportional rate x.pension) :
    excessDeduction (proportional rate) ps = 0 := by
  have hle : totalDeducted ps ≤ total (ps.map (fun x => proportional rate x.pension)) := by
    induction ps with
    | nil => simp [totalDeducted, total]
    | cons x l ih =>
      simp only [totalDeducted, List.map, total] at ih ⊢
      have hx := h x (by simp)
      have hl := ih (fun y hy => h y (by simp [hy]))
      omega
  have := total_proportional_le rate ps
  simp only [excessDeduction, contributionCeiling]
  omega

/-- Art. 30: the ceiling can bind. Under a schedule with a minimum contribution of 30 per pension
    (illustrative), two pensions of 300 each charged 30 each exceed the 30 due on a single pension
    of 600. -/
theorem minimum_contribution_exceeds :
    let f : Nat → Nat := fun p => if p = 0 then 0 else max 30 (p * 500 / 10000)
    excessDeduction f [{ state := .FR, pension := 300, deducted := 30 },
      { state := .DE, pension := 300, deducted := 30 }] = 30 := by
  decide

/-! ## Overlapping long-term care benefits (Art. 31) -/

/-- Art. 31(1), first sentence: the competent institution informs the person concerned of the
    rule of Art. 34 of the basic Regulation on the prevention of overlapping of long-term care
    benefits. Assumption: the person concerned is a person receiving long-term care benefits in
    cash from the competent institution, to whom Art. 34 of the basic Regulation may apply. -/
def art34NoticeDue (receivesLtcCash : Bool) : Option Institution :=
  if receivesLtcCash then some .competent else none

/-- Art. 31(1), second sentence: the application of Art. 34 of the basic Regulation must ensure
    that a person not residing in the competent Member State is entitled to benefits of at least
    the same total amount or value as those to which the person would be entitled if residing in
    that State (`residentEntitlement`, an input). `reduction` is the reduction of the cash benefit
    applied under Art. 34 of the basic Regulation and `inKindValue` the value of the benefits in
    kind received. -/
def guaranteeMet (residentEntitlement cash reduction inKindValue : Nat) : Bool :=
  decide (residentEntitlement ≤ (cash - reduction) + inKindValue)

/-- Art. 31(1): with the cash benefit of the competent State as the resident entitlement, the
    guarantee holds exactly when the cash benefit is reduced by no more than the value of the
    benefits in kind received. -/
theorem guarantee_iff (cash reduction inKindValue : Nat) (h : reduction ≤ cash) :
    guaranteeMet cash cash reduction inKindValue = true ↔ reduction ≤ inKindValue := by
  simp [guaranteeMet]
  omega

/-- Art. 31(2): the list of long-term care benefits in kind to which the information duty refers:
    the list of Art. 34(2) of the basic Regulation in the current text, the list of Art. 33a(1)
    in the text applicable from 2 November 2028. -/
inductive LtcList where
  | art34_2
  | art33a_1
  deriving DecidableEq, Repr

/-- Art. 31(2): the list referred to, by version.
    For long-term care benefits the version is `SicknessBenefits.chapterVersion .longTermCare`
    (Art. 93 and Art. 87b(5) of the basic Regulation). -/
def ltcListReferred : Version → LtcList
  | .current => .art34_2
  | .reformed => .art33a_1

/-- Art. 31(2): the competent institution informs the institution of the place of residence or
    stay about the payment of long-term care benefits in cash where the legislation applied by the
    latter provides for long-term care benefits in kind included in the list referred to.
    `inList l` says whether that legislation provides for such benefits in kind in list `l` (an
    input: the lists are drawn up by the Administrative Commission). -/
def informsOfCashPayment (v : Version) (inList : LtcList → Bool) : Bool :=
  inList (ltcListReferred v)

/-- Art. 31(2) with Art. 93 and Art. 87b(5) of the basic Regulation: for long-term care cash
    benefits applied for before 2 November 2028 the duty keeps following the list of Art. 34(2) of
    the basic Regulation, whatever the date. -/
theorem informs_early_application (d application : Date) (h : application < reformDate)
    (inList : LtcList → Bool) :
    informsOfCashPayment (SicknessBenefits.chapterVersion .longTermCare d application) inList =
      inList .art34_2 := by
  rw [SicknessBenefits.early_application_keeps_former d application h]
  rfl

/-- Art. 31(2) and Art. 97, second paragraph, point (2)(h): for benefits applied for from
    2 November 2028, the duty follows the list of Art. 33a(1). -/
theorem informs_late_application (d application : Date) (h : ¬ application < reformDate)
    (hd : reformDate ≤ d) (inList : LtcList → Bool) :
    informsOfCashPayment (SicknessBenefits.chapterVersion .longTermCare d application) inList =
      inList .art33a_1 := by
  simp [SicknessBenefits.chapterVersion, h, versionOn, hd, informsOfCashPayment,
    ltcListReferred]

/-- Art. 31(3): having received that information, the institution of the place of residence or
    stay informs the competent institution, without delay, of any long-term care benefit in kind
    for the same purpose granted under its legislation to the person and of the rate of
    reimbursement applicable to it (`rates`, one per benefit, in basis points); `none` when no
    information was received. -/
def residenceReply (informed : Bool) (rates : List Nat) : Option (List Nat) :=
  if informed then some rates else none

/-! ## Special implementing measures (Art. 32) -/

/-- Art. 32(1): the compulsory insurance from which a person is exempted upon request. -/
inductive Insurance where
  | sickness
  | longTermCare
  deriving DecidableEq, Repr

/-- Art. 32(1): the institution of another Member State does not, solely because of the exemption,
    become responsible for the costs of benefits under Title III, Chapter I of the basic
    Regulation. Current text: exemption from compulsory sickness insurance; text applicable from
    2 November 2028: also from compulsory long-term care insurance. -/
def noCostShiftOnExemption (v : Version) : Insurance → Bool
  | .sickness => true
  | .longTermCare => v == .reformed

/-- Art. 32(1): an exemption from long-term care insurance alone is covered only from 2 November
    2028. -/
theorem ltc_exemption_from_reform (d : Date) :
    noCostShiftOnExemption (versionOn d) .longTermCare = decide (reformDate ≤ d) := by
  unfold versionOn
  split <;> simp_all [noCostShiftOnExemption]

/-- Art. 32(2): the provisions on cash benefits (Arts. 21 and 29 of the basic Regulation), which
    Art. 32(2) and Annex 2 do not restrict. -/
def cashProvisions : List BasicProvision := [.art21, .art29]

/-- Art. 32(2) and Annex 2: whether a provision of Title III, Chapter 1 of the basic Regulation
    applies to persons entitled to benefits in kind solely under a special scheme for civil
    servants of a Member State listed in Annex 2. Only the provisions relating to benefits in kind
    are restricted. Part A, Germany (special sickness scheme for civil servants): none of them.
    Part B, Spain (special schemes for civil servants, the armed forces, court officials and
    administrative staff): only Art. 19, Art. 27(1) and Art. 35. Other Member States are not in
    Annex 2: all apply. -/
def annex2Applies (s : MemberState) (p : BasicProvision) : Bool :=
  cashProvisions.contains p ||
    match s with
    | .DE => false
    | .ES => p == .art19 || p == .art27_1 || p == .art35
    | _ => true

/-- Art. 32(2): Annex 2 never takes away the cash benefit provisions. -/
theorem annex2_keeps_cash (s : MemberState) (p : BasicProvision) (h : p ∈ cashProvisions) :
    annex2Applies s p = true := by
  simp [annex2Applies, h]

/-- Annex 2, Part B: a Spanish civil servant keeps benefits in kind during a stay (Art. 19 of the
    basic Regulation) but not those of residence in another State (Art. 17). -/
theorem spain_stay_only : annex2Applies .ES .art19 = true ∧ annex2Applies .ES .art17 = false :=
  ⟨rfl, rfl⟩

/-- Art. 32(3): persons exempted under para. 1 or covered by para. 2, and their family members,
    who reside in a Member State where the right to benefits in kind is not subject to conditions
    of insurance or of activity, pay the full costs of the benefits in kind provided there. -/
def liableForFullCosts (exemptedOrAnnex2 residenceBasedState : Bool) : Bool :=
  exemptedOrAnnex2 && residenceBasedState

end EuLaw.Social.SicknessProcedure
