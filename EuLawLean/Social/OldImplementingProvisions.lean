import EuLawLean.Social.OldFamilyBenefits
import EuLawLean.Social.OldApplicableLegislation
import EuLawLean.Social.OldUnemploymentBenefits
import EuLawLean.Social.ApplicableLegislationProcedure
import EuLawLean.Social.RecoveryAndOffsetting

/-!
# General provisions and applicable legislation under Regulation (EEC) No 574/72

Source: Regulation (EEC) No 574/72 of the Council of 21 March 1972 laying down the procedure for
implementing Regulation (EEC) No 1408/71, OJ L 74, 27.3.1972, p. 1, CELEX 31972R0574, Title I
"General provisions" (Arts. 1 to 4), Title II "Implementation of the general provisions of the
Regulation" (Arts. 5 to 10a) and Title III "Implementation of the provisions of the Regulation for
determining the legislation applicable" (Arts. 10b to 14). Version used: the last consolidated
text, `01972R0574-20090302` (last amendment: Commission Regulation (EC) No 120/2009), retrieved
from CELLAR on 13 December 2026, compared with the French text of the same consolidation. The
provisions are those of the consolidated version of Regulation (EC) No 118/97 (the base `B`), with
Art. 2(1) as amended by Regulation (EC) No 631/2004 (`M10`), Arts. 8(3) and 9(3) inserted by
Regulation (EC) No 1606/98 (`M3`), and Art. 10c, the first sentence and point 1(a) of Art. 12a
inserted by Regulation (EC) No 647/2005 (`M12`). "The Regulation" means Regulation (EEC)
No 1408/71, as in the text. The miscellaneous, transitional and final provisions (Titles VI to VII)
are in `EuLawLean/Social/OldImplementingFinalProvisions.lean`.

Regulation 574/72 was repealed by Art. 96 of Regulation (EC) No 987/2009 from 1 May 2010 and stays
in force for the same residual cases as Regulation 1408/71 (`OldPensionCoordination.governing`).
The successor rules are Arts. 2 to 10 and 15 to 21 of Regulation 987/2009, modelled in
`EuLawLean/Social/ImplementingGeneralProvisions.lean` and
`EuLawLean/Social/ApplicableLegislationProcedure.lean`, and Arts. 58 and 59 for family benefits.

Reading of the text. Typing errors of the English plain text read as the French text: the heading
of Art. 11 refers to "Articles 14 (1) and 14b 81)", read as Art. 14b(1); Art. 12a(8) refers to
"Article 14 14c (b)", read as Art. 14c(b) ("article 14 quater point b)"); Art. 10(1)(b)(i) says
"theses Articles". Art. 4(10)(b) lists "13 (3) and (3)" where the French text has "article 13
paragraphes 2 et 3"; the list is not modelled. Art. 12a(5)(e) "The institution concerned" is read
as the institutions concerned.

## What is modelled

1. Arts. 2 and 3: the tasks of the Administrative Commission, the channels of exchange between
   institutions (telematic exchange only by agreement), direct applications and liaison bodies,
   direct service by registered letter.
2. Art. 5: replacement of the arrangements implementing conventions, compared with Art. 8(1) of
   987/2009 (`art5_eq_art8_1`, the same rule).
3. Art. 6: the scheme joined for voluntary insurance among several schemes of one Member State,
   and the certified statement of foreign periods.
4. Art. 7: the division of the amounts not paid under strict application of the rules against
   overlapping (`art7_eq_art10`, the wording of Art. 10 of 987/2009; `art7_eq_art46c`, the
   division of Art. 46c of 1408/71) and the exchange of information.
5. Arts. 8 to 9a: maternity benefits (State of confinement, else the legislation last applicable;
   Case 143/79 Walsh), sickness benefits between Ireland and the United Kingdom, benefits in kind
   under the double affiliation of Arts. 14c(b) and 14f, the Greek rules of Arts. 8a and 9a, death
   grants (place of death, legislation last applicable, double affiliation).
6. Art. 10: suspension of a right not subject to conditions of insurance or employment (point
   (a)), priority of the State of residence where an activity is pursued there (points (b)(i) and
   (b)(ii)), the Greek rule of para. 2 and the sharing of the cost of para. 3, with the case law.
7. Art. 10a and Annex 8: the split of family benefits when the legislation changes between two
   payment dates, pro rata or, between the pairs of Annex 8, borne by the first institution.
8. Art. 10b: the institution asked for the date on which a legislation ceases to apply.
9. Arts. 10c to 12b, 13(3) and 14(2): who issues and who requests the certificate on the applicable
   legislation, who receives a copy, the institutions that inform each other under double
   affiliation (Arts. 12a(8) and 12b), the six-month time limit for a common agreement and the
   principal activity of a self-employed person (Art. 12a(5)), the binding effect of the E 101
   certificate with the case law.
10. Arts. 12, 13(4) and 14(4): the place at which German legislation applies.
11. Arts. 13 and 14: the time limit and the effect of the option of mission staff, the option of
    auxiliary staff at the conclusion of the contract.

## Differences from Regulation 987/2009, proved below or shown in the tests

* Voluntary insurance: the scheme specified by the national legislation prevails over the
  person's choice; Regulations 883/2004 and 987/2009 have no counterpart to Art. 6(1), and if the
  second sentence of Art. 14(2) of 883/2004 is read as covering schemes of one Member State, the
  result differs (`legislation_prevails_over_choice`; same result otherwise, `choice_agrees`).
* Family benefits: outside Annex 8 the benefits are split pro rata on a change of legislation,
  where Art. 59 of 987/2009 leaves the month to the institution that paid at its beginning
  (`pro_rata_differs_from_art59`); with a monthly pair of Annex 8, the same result
  (`annex8_month_eq_art59`). Art. 10(1) gives the family the higher amount, as Art. 68(2) of
  883/2004 does (`art10_a_eq_art68`), except under the literal reading of point (b)(ii)
  (`art10_b_ii_full_less`).
* Multi-State activity: no provisional determination; the institution of the State whose
  legislation applies issues the certificate, where under Art. 16(2) of 987/2009 the institution of
  the place of residence determines the legislation (`residence_gets_copy`); for a
  self-employed person with no activity in the State of residence, the legislation is fixed by
  common agreement within six months (`agreement_six_months`); the principal activity is first
  the place of the fixed premises (`premises_decide`), where Art. 14(9) of 987/2009 weighs it among
  all aspects.
* The option of mission staff (no counterpart in 883/2004) takes effect on the date of entry into
  employment if exercised within three months (`mission_option_retroactive`).
* Same result: the arrangements of Art. 5 (`art5_eq_art8_1`), the division of Art. 7(1)
  (`art7_eq_art10`), the certificate requested by the worker or the employer for a posting
  (`posting_requesters`), its binding effect in social security (`e101_as_a1`), the option of
  auxiliary or contract staff (`art14_eq_art17`), the cost sharing of Art. 10(3) and the second
  sentence of Art. 58 of 987/2009 (same wording).

Arithmetic: amounts in natural numbers (for example cents), divisions rounded down.

## Case law

Operative parts read on CELLAR on 13 December 2026; the judgments were found through the CELLAR
metadata of judgments interpreting 31972R0574, and the version each interpreted is given:
* Case 143/79 Walsh, 22 May 1980 (original wording of Art. 8): "the legislations of two or more
  Member States" includes the provisions of the Community Regulations (point 2); Art. 8 applies only
  to the extent that a claim may in fact be satisfied under two or more legislations, and only for
  the period for which benefits can be claimed under the legislation it specifies (point 4).
* Art. 10, in the wording of Regulation (EEC) No 878/73: Case 9/79 Koschniske, 12 July 1979 (the
  spouse in point (b) includes a husband); Case 104/80 Beeck, 19 February 1981 (point 2: the
  benefits of the State of employment are suspended only up to the amount received in the State
  of residence by the spouse working there, the rule now in point (b)(i)); Case 149/82
  Robards, 3 February 1983 (point 1: suspension whenever the other institution has in fact granted
  benefits under Art. 73, without examining whether its conditions were met); Case 104/84 Kromhout,
  4 July 1985 (point 2: the amount suspended is limited to the overlap; point 3: also for a right
  conditional on residence alone).
* Case 377/85 Burchell, 9 July 1987: the first sentence of Art. 10(1)(a) then applied only to
  benefits due under Art. 73 or 74 (grounds, para. 14), not to benefits due under national law
  alone (point 2). The consolidated text expressly covers benefits due "only in pursuance of the
  national legislation of another Member State"; the model follows it and point 2 is not applied.
* Case C-119/91 McMenamin, 9 December 1992, and Case C-153/03 Weide, 7 July 2005 (wording of
  Regulation 118/97): an activity in the State of residence by the person having the care of the
  children suspends the right under Art. 73 up to the amount of the benefits of the State of
  residence, whoever that State designates as directly entitled.
* Case C-543/03 Dodl and Oberhollenzer, 7 June 2005 (wording of Regulation (EC) No 410/2002):
  the State of employment pays in principle (Art. 10(1)(a)); the State of residence pays where the
  person having the care of the children works there, the State of employment being suspended up
  to its amount (Art. 10(1)(b)(i)).
* Case C-16/09 Schwemmer, 14 October 2010 (wording of Regulation 647/2005): a right in the State of
  residence not subject to conditions of insurance is not suspended, even partially, where the
  other parent would be entitled in the State of employment but has not applied. Grounds, para. 58:
  a provision for preventing overlap such as Art. 10 cannot lead to the grant of an amount lower
  than either benefit taken individually (cited as grounds, not as the operative part).
* Case C-347/12 Wiering, 8 May 2014 (Art. 10(1)(b)(i), wording of Regulation 118/97): only
  benefits of the same kind are taken into account; the amounts here are those of the same kind.
* Case C-247/09 Xhymshiti, 18 November 2010: Art. 10(1)(a) is irrelevant for a third-country
  national whose situation is governed by the legislation of the Member State of residence alone;
  Case C-250/13 Wagener, 30 April 2014: the currency conversion for the differential supplement of
  Art. 10(1)(a) follows Art. 107(6) (cited only).
* E 101 certificate (Arts. 11, 11a and 12a): Case C-202/97 Fitzwilliam, 10 February 2000 (point 3:
  binding on the institutions of the other Member States, which may ask the issuer to re-examine
  and withdraw it); Case C-178/97 Banks, 30 March 2000 (points 2 and 3: binding as long as not
  withdrawn or declared invalid; may have retroactive effect); Case C-2/05 Herbosch Kiere,
  26 January 2006 (binds the courts of the host State); Case C-72/14 X, 9 September 2015 (point 1:
  not binding for a worker within the Rhine boatmen Agreement); Case C-620/15 A-Rosa, 27 April 2017
  (Art. 12a(1a): binding even when the conditions clearly are not met); Case C-359/16 Altun,
  6 February 2018, and Joined Cases C-370/17 and C-37/18 Vueling, 2 April 2020 (point 1: fraud
  only after a prompt request for review left unanswered); Case C-17/19 Bouygues, 14 May 2020
  (binding only in the area of social security, for E 101 and A1 certificates alike).

Judgments on Art. 10 of 574/72 read only for the comparison with Arts. 77 and 79 of 1408/71: Cases
733/79 Laterza, 1/88 Baldi, 115/77 Laumann and 100/78 Rossi (see `OldFamilyBenefits`). They
interpret the Regulation, not Art. 10, and no judgment read decides whether Laumann and Rossi apply
to Art. 10(1)(b)(ii). Case C-72/14 X also interprets Arts. 10c, 11a and 12b. No judgment in the
CELLAR metadata interprets Arts. 1 to 7, 8a, 9, 9a, 10a, 10b, 12, 13 or 14.

## Assumptions (also stated at each definition)

* Art. 6(1): where the person was compulsorily insured in one of the schemes by the last activity,
  Art. 6(1) does not apply and national law decides. The comparison reads the second sentence of
  Art. 14(2) of 883/2004 as covering a choice between schemes of one Member State.
* Art. 8(1): Art. 8 does not apply when the legislation it designates cannot satisfy the claim
  (Walsh, point 4).
* Art. 8(3): point (a) concerns benefits provided in one of the two Member States, point (b) those
  provided elsewhere; benefits in kind in one of the two States, neither legislation reimbursing,
  are not settled by Art. 8(3).
* Art. 9(2): read literally, every right lapses when none was acquired under the legislation last
  applicable (`all_lapse_literal`).
* Art. 10(1): the "first Member State" is the Member State of residence of the family member, the
  case of every judgment read. Point (b)(ii) "shall be suspended" is modelled in both readings of
  Art. 79(3) (`OldFamilyBenefits.Suspension79`); the theorems on the amount received use the
  suspension up to the amount paid, the reading the Court gave Art. 79(3) (Laumann, Rossi) and the
  one consistent with Schwemmer, para. 58, and `art10_b_ii_full_less` shows the literal reading.
  Where the right of the State of residence is based on an occupation, Art. 76 of 1408/71 governs
  (`OldFamilyBenefits.art76`), with the same payments as point (b)(i) (`art10_b_i_eq_art76`).
* Art. 10(3): half of the higher amount is rounded down; with equal amounts the first State given
  pays.
* Art. 10a: under Annex 8 the first institution bears the amount of its legislation for the whole
  period; Art. 59 of 987/2009 is compared for a payment period of one calendar month only.
* Arts. 12a(5)(b) and 13(1): the periods are computed under Regulation (EEC, Euratom) No 1182/71,
  which the implementing Regulation does not mention; public holidays are an input.
* Art. 12a(5)(d): fixed premises in two or more States, or in none, count as "failing this".
* Art. 13(1): the date of engagement is the date of entry into employment; a first option out of
  time is not valid, and renewals presuppose a valid first option.
* Art. 14(1): "at the time when the contract of employment is concluded" means on that day, as
  `ApplicableLegislationProcedure.validOption` reads Art. 17 of 987/2009.

## Not modelled

Art. 1 (definitions by reference) and Art. 4 (the list of the Annexes); the content of Annexes 1 to
5, 9 and 10 (authorities, institutions, agreements, designated bodies); the forms and their content;
the information and copies exchanged under Arts. 7(2), 12a(2)(b), 12a(5)(e) and 12a(6)(b) beyond who
receives them; the notification and common agreement of Art. 12a(6) (Art. 14a(4)) and the points of
Art. 12a applied to each activity under Art. 12a(8), first subparagraph, the legislation designated
under Arts. 14a(4), 14c(b), 14e and 14f being in `OldApplicableLegislation`; the conversion of Art.
10a(c) (Art. 15(3), in `OldPensionProcedure`); the 13 pairs of Annex 8 with the United Kingdom,
which has no `MemberState` counterpart, and the EEA and Swiss adaptations, which are not in the
consolidated text; national conditions of entitlement and amounts.
-/

namespace EuLaw.Social.OldImplementingProvisions

open EuLaw.Time EuLaw.Social.SocialSecurity

/-! ## Title I: documents, information and communications (Arts. 2 and 3) -/

/-- The bodies to which Arts. 2 and 3 give a task or a power. -/
inductive Body where
  | administrativeCommission
  | advisoryCommittee
  | competentAuthorities
  | institution
  deriving DecidableEq, Repr

/-- The tasks of Art. 2. -/
inductive Task2 where
  /-- Art. 2(1), first subparagraph: drawing up the models of the documents. -/
  | models
  /-- Art. 2(2): assembling information on the provisions within the scope ("may"). -/
  | information
  /-- Art. 2(3): preparing guides on the rights and formalities of the persons concerned. -/
  | guides
  deriving DecidableEq, Repr

/-- Art. 2: every task of the article falls to the Administrative Commission. -/
def responsible2 : Task2 → Body := fun _ => .administrativeCommission

/-- Art. 2(2): the only optional task. -/
def mandatory2 : Task2 → Bool
  | .information => false
  | _ => true

/-- Art. 2(3), second subparagraph: the Advisory Committee is consulted before the guides are
    drawn up. -/
def guidesMayBeDrawnUp (advisoryCommitteeConsulted : Bool) : Bool := advisoryCommitteeConsulted

/-- How documents travel between institutions (Art. 2(1), second subparagraph). -/
inductive Channel where
  | paperOrOther
  /-- Telematic services, as standardised electronic messages under Title VIa. -/
  | telematic
  deriving DecidableEq, Repr

/-- Art. 2(1), second subparagraph: documents may be transferred on paper or in another form; by
    telematic services only under an agreement between the competent authorities (or their
    designated bodies) of the sending and of the receiving Member State. -/
def channelAllowed (c : Channel) (agreementSenderReceiver : Bool) : Bool :=
  match c with
  | .paperOrOther => true
  | .telematic => agreementSenderReceiver

/-- Art. 2(1): telematic exchange is never available without the agreement of both sides. -/
theorem telematic_needs_agreement : channelAllowed .telematic false = false := rfl

/-- How a request reaches the institution of another Member State (Art. 3(2)). -/
inductive Route where
  | direct
  | liaisonBodies
  deriving DecidableEq, Repr

/-- Art. 3(2): any institution of a Member State, and any person residing or staying in a Member
    State, may apply to the institution of another Member State directly or through the liaison
    bodies; liaison bodies exist only where the competent authorities designated them
    (Art. 3(1), "may designate"). -/
def routeAllowed (r : Route) (liaisonDesignated : Bool) : Bool :=
  match r with
  | .direct => true
  | .liaisonBodies => liaisonDesignated

/-- Art. 3(2): a direct application is always open. -/
theorem direct_always (l : Bool) : routeAllowed .direct l = true := rfl

/-- Art. 3(3): decisions and other documents of an institution intended for a person residing or
    staying in another Member State may be communicated to that person directly by registered
    letter with acknowledgement of receipt. Whether another form of service is valid is left to
    the legislation of the institution. -/
def directServiceAllowed (recipientState institutionState : MemberState)
    (registeredWithAcknowledgement : Bool) : Bool :=
  recipientState != institutionState && registeredWithAcknowledgement

/-! ## Arrangements implementing conventions (Art. 5) -/

/-- The conventions referred to in Art. 5. -/
inductive Convention where
  /-- Conventions replaced by Regulation 1408/71 under its Art. 6. -/
  | replaced
  /-- Provisions of conventions kept by Art. 7(2)(c) of Regulation 1408/71 (Annex III). -/
  | kept
  deriving DecidableEq, Repr

/-- Art. 5: the provisions of the arrangements for implementing a convention are replaced by the
    implementing Regulation: always for the conventions of Art. 6 of Regulation 1408/71; for the
    provisions of conventions kept by Art. 7(2)(c), unless they are listed in Annex 5. -/
def arrangementReplaced (c : Convention) (inAnnex5 : Bool) : Bool :=
  match c with
  | .replaced => true
  | .kept => !inAnnex5

/-- Art. 5 against Art. 8(1) of Regulation 987/2009: the same rule. An arrangement survives only
    for a convention that the basic Regulation keeps (Annex III to 1408/71, Annex II to 883/2004)
    and only if the implementing Regulation lists it (Annex 5 to 574/72, Annex 1 to 987/2009). -/
theorem art5_eq_art8_1 (c : Convention) (listed : Bool) :
    !arrangementReplaced c listed =
      ImplementingGeneralProvisions.arrangementContinues (c == .kept) listed := by
  cases c <;> cases listed <;> rfl

/-! ## Voluntary or optional continued insurance (Art. 6) -/

/-- Art. 6(1): a person who satisfies, by virtue of Arts. 9 and 15(3) of Regulation 1408/71, the
    conditions for admission to voluntary or optional continued insurance for pensions in several
    schemes of the same Member State. Schemes are numbered within that Member State. -/
structure VoluntaryChoice where
  /-- The schemes whose conditions of admission are satisfied. -/
  eligible : List Nat
  /-- The scheme under which the person was compulsorily insured by virtue of the last
      employment or self-employment, if it is one of them. -/
  compulsoryByLastActivity : Option Nat := none
  /-- The scheme that the legislation of the Member State specifies, if any. -/
  specifiedByLegislation : Option Nat := none
  /-- The scheme the person chooses. -/
  choice : Option Nat := none
  deriving DecidableEq, Repr

/-- Art. 6(1): the scheme joined: where the person was not compulsorily insured under one of the
    schemes by virtue of the last activity, the scheme specified by the legislation or, failing
    that, the scheme of the person's choice. `none` when Art. 6(1) does not apply (fewer than two
    schemes, or compulsory insurance under one of them by the last activity: the national
    legislation then decides, assumption) or when no eligible scheme is chosen. -/
def art6Scheme (v : VoluntaryChoice) : Option Nat :=
  if v.eligible.length < 2 || v.compulsoryByLastActivity.isSome then none
  else
    match v.specifiedByLegislation with
    | some s => some s
    | none => v.choice.filter (v.eligible.contains ·)

/-- Art. 14(2), second sentence, of Regulation 883/2004: where there is a choice between several
    voluntary or optional continued insurance schemes, the person joins only the scheme of his or
    her choice. Assumption: read as covering a choice between schemes of one Member State. Read
    only as a rule against joining schemes in several Member States, it says nothing on the point,
    and Regulations 883/2004 and 987/2009 have no counterpart to Art. 6(1). -/
def art14_2Scheme (v : VoluntaryChoice) : Option Nat := v.choice.filter (v.eligible.contains ·)

/-- Art. 6(1) against Art. 14(2) of Regulation 883/2004 in the reading of `art14_2Scheme`: the
    scheme specified by the national legislation prevails over the person's choice under 574/72,
    not under 883/2004. -/
theorem legislation_prevails_over_choice :
    art6Scheme ⟨[1, 2], none, some 1, some 2⟩ = some 1 ∧
      art14_2Scheme ⟨[1, 2], none, some 1, some 2⟩ = some 2 := by
  decide

/-- Art. 6(1): without a scheme specified by the legislation, the two Regulations agree. -/
theorem choice_agrees (v : VoluntaryChoice) (h2 : 2 ≤ v.eligible.length)
    (hc : v.compulsoryByLastActivity = none) (hs : v.specifiedByLegislation = none) :
    art6Scheme v = art14_2Scheme v := by
  have : ¬ v.eligible.length < 2 := by omega
  simp [art6Scheme, art14_2Scheme, this, hc, hs]

/-- Art. 6(2): Art. 9(2) of Regulation 1408/71 (periods completed in other Member States counted
    for admission to voluntary insurance) can be invoked only on submission of a certified
    statement of those periods, issued on request by the institutions of the other Member States.
    The foreign periods taken into account, in months. -/
def foreignPeriods6 (statementSubmitted : Bool) (foreign : Nat) : Nat :=
  if statementSubmitted then foreign else 0

/-! ## Rules against overlapping (Art. 7) -/

/-- Art. 7(1): where benefits due under the legislation of two or more Member States are subject
    to mutual reduction, suspension or withdrawal, the amount that would not be paid under strict
    application of the national provisions is divided by the number `n` of benefits subject to
    reduction, suspension or withdrawal. The reading and the rounding (down) are those of
    `ImplementingGeneralProvisions.art10Reduction`: each benefit's own reduction under strict
    application is divided. -/
def art7Reduction (n strict : Nat) : Nat := strict / n

/-- Art. 7(1) and Art. 10 of Regulation 987/2009 have the same wording: the same function. -/
theorem art7_eq_art10 : art7Reduction = ImplementingGeneralProvisions.art10Reduction := rfl

/-- Art. 7(1): no benefit is reduced more than under strict application of national law. -/
theorem art7_le_strict (n strict : Nat) : art7Reduction n strict ≤ strict :=
  Nat.div_le_self _ _

/-- Art. 7(1) against Art. 46c(1) and (3)(a) of Regulation 1408/71 for an independent pension
    reduced because of a benefit of a different kind: Art. 46c divides the amount not paid by the
    divisor of Art. 46c(3)(a) in the same way (`OldPensionCoordination.reduction1408`), so the
    general rule and the pension rule coincide. -/
theorem art7_eq_art46c (r : PensionCoordination.DivisorReading) (rule : Nat → Nat)
    (bs : List PensionCoordination.SubjectBenefit) (b : PensionCoordination.SubjectBenefit)
    (x : Nat) (hc : b.calculation = .independent) (hp : b.proportional = false) :
    OldPensionCoordination.reduction1408 r rule bs b x =
      art7Reduction (PensionCoordination.divisor r bs) (rule x) := by
  simp [OldPensionCoordination.reduction1408, art7Reduction, hc, hp]

/-- Art. 7(2): for Arts. 12(2) to (4) and 46a to 46c of Regulation 1408/71 the competent
    institutions provide each other, at their request, with all appropriate information. -/
def informationDue (requested : Bool) : Bool := requested

/-! ## Overlapping of sickness, maternity and death grants (Arts. 8 to 9a) -/

/-- Art. 8(1): the Member State designated where maternity benefits can be claimed under the
    legislations of the Member States `entitledUnder`: the State of confinement if it is one of
    them; otherwise (confinement in another State, or outside the Member States: `none`) the
    State to whose legislation the employed or self-employed person was last subject. -/
def maternityDesignated (entitledUnder : List MemberState) (confinement : Option MemberState)
    (lastSubject : MemberState) : MemberState :=
  match confinement with
  | some c => if c ∈ entitledUnder then c else lastSubject
  | none => lastSubject

/-- Art. 8(1): the Member State under whose legislation maternity benefits are granted
    exclusively. `entitledUnder` lists the States whose legislation, including the provisions of
    the Community Regulations, can in fact satisfy the claim for the period (Case 143/79 Walsh,
    points 2 and 4). `none` when Art. 8(1) does not apply: fewer than two legislations, or
    (assumption, after Walsh, point 4: Art. 8 applies only for the period for which benefits can
    be claimed under the legislation it specifies) the State designated is not one under whose
    legislation the claim can be satisfied. -/
def maternityState (entitledUnder : List MemberState) (confinement : Option MemberState)
    (lastSubject : MemberState) : Option MemberState :=
  if (dedup entitledUnder).length < 2 then none
  else if maternityDesignated entitledUnder confinement lastSubject ∈ entitledUnder then
    some (maternityDesignated entitledUnder confinement lastSubject)
  else none

/-- Art. 8(1): confinement in one of the Member States concerned designates that State, whatever
    the legislation last applicable. -/
theorem maternity_confinement (l : List MemberState) (c last : MemberState)
    (h2 : 2 ≤ (dedup l).length) (hc : c ∈ l) : maternityState l (some c) last = some c := by
  have : ¬ (dedup l).length < 2 := by omega
  simp [maternityState, maternityDesignated, this, hc]

/-- Art. 8(1): the benefits are granted under a single legislation, one of those concerned. -/
theorem maternity_single (l : List MemberState) (c : Option MemberState) (last s : MemberState)
    (h : maternityState l c last = some s) : s ∈ l := by
  unfold maternityState at h
  by_cases h1 : (dedup l).length < 2
  · simp [h1] at h
  · by_cases h2 : maternityDesignated l c last ∈ l
    · simp only [h1, h2, ↓reduceIte, Option.some.injEq] at h
      rw [← h]; exact h2
    · simp [h1, h2] at h

/-- Art. 8(2): the two Member States of the rule, one of which has no `MemberState` counterpart
    in this repository. -/
inductive IrelandOrUK where
  | ireland
  | unitedKingdom
  deriving DecidableEq, Repr

/-- Art. 8(2): sickness benefits claimable under the legislations of Ireland and of the United
    Kingdom for the same period of incapacity are granted exclusively under the legislation to
    which the person was last subject. -/
def art8_2 (lastSubject : IrelandOrUK) : IrelandOrUK := lastSubject

/-- Art. 8(3): the institution that bears benefits in kind for sickness or maternity under the
    double affiliation of Arts. 14c(b) and 14f of Regulation 1408/71
    (`OldApplicableLegislation.Designation.double`), when the person or a family member is
    entitled under both legislations: (a) where at least one of them provides for reimbursement,
    the institution of the Member State where the benefits were provided; (b) if they were
    provided in a third Member State, the institution of the Member State whose legislation
    applies by virtue of the paid employment. `none`: Art. 8(3) does not settle the case (benefits
    in kind provided in one of the two States, neither legislation reimbursing; or no double
    affiliation of Art. 14c(b)). Assumption: point (a) concerns benefits provided in one of the two
    Member States, point (b) those provided elsewhere, whatever the form. -/
def art8_3 (d : OldApplicableLegislation.Designation) (providedIn : MemberState)
    (reimbursement : Bool) : Option MemberState :=
  match d with
  | .double employed selfEmployed _ =>
    if providedIn = employed ∨ providedIn = selfEmployed then
      if reimbursement then some providedIn else none
    else some employed
  | _ => none

/-- Art. 8(3)(b): in a third Member State, the State of the paid employment bears the cost. -/
theorem art8_3_third_state (e s p : MemberState) (sc : OldApplicableLegislation.AnnexVIIScope)
    (r : Bool) (he : p ≠ e) (hs : p ≠ s) : art8_3 (.double e s sc) p r = some e := by
  simp [art8_3, he, hs]

/-- Art. 8a: sickness, accident at work or occupational disease benefits claimable for the same
    period under Greek legislation and that of one or more other Member States are granted
    exclusively under the legislation to which the person was last subject. `none`: no Greek
    entitlement overlapping with another one. -/
def art8a (entitledUnder : List MemberState) (lastSubject : MemberState) : Option MemberState :=
  if entitledUnder.contains .EL && entitledUnder.any (· != .EL) then some lastSubject else none

/-- Art. 9(1) to (3): the death grants kept, among the rights acquired under the legislations of
    `acquired`. Para. 3: under the double affiliation of Arts. 14c(b) and 14f of Regulation
    1408/71 every right is kept. Para. 1: death in a Member State under whose legislation a right
    was acquired keeps that right only. Para. 2: death in another Member State, or outside the
    Member States (`deathIn = none`), keeps only the right under the legislation to which the
    deceased was last subject. With a single right there is no overlapping and Art. 9 does not
    apply. Assumption (the literal reading of para. 2): if no right was acquired under the
    legislation last applicable, every right lapses (`all_lapse_literal`). -/
def deathGrantsKept (acquired : List MemberState) (deathIn : Option MemberState)
    (lastSubject : MemberState) (doubleAffiliation : Bool) : List MemberState :=
  if doubleAffiliation || (dedup acquired).length < 2 then acquired
  else
    match deathIn with
    | some s => if s ∈ acquired then [s] else if lastSubject ∈ acquired then [lastSubject] else []
    | none => if lastSubject ∈ acquired then [lastSubject] else []

/-- Art. 9(1) and (2): outside double affiliation, at most one death grant is kept. -/
theorem one_death_grant (a : List MemberState) (d : Option MemberState) (last : MemberState)
    (h2 : 2 ≤ (dedup a).length) : (deathGrantsKept a d last false).length ≤ 1 := by
  have : ¬ (dedup a).length < 2 := by omega
  unfold deathGrantsKept
  simp only [Bool.false_or, this, decide_false, Bool.false_eq_true, ↓reduceIte]
  split
  · split
    · simp
    · split <;> simp
  · split <;> simp

/-- Art. 9(2), literal reading: rights acquired in Belgium and France, death in Italy, the
    deceased last subject to Luxembourg legislation: no right is kept. -/
theorem all_lapse_literal : deathGrantsKept [.BE, .FR] (some .IT) .LU false = [] := by decide

/-- Art. 9a: an unemployed person entitled under Art. 69 of Regulation 1408/71 to the benefits of
    the State of last employment who goes to Greece, where he is also entitled by virtue of
    earlier Greek periods: the Greek right is suspended for the period of Art. 69(1)(c), from the
    day the person ceased to be available to the employment services of the State left until the
    end of the period (`OldUnemploymentBenefits.end69`). -/
def greekSuspended (j : OldUnemploymentBenefits.JobSearch69) (d : Date) : Bool :=
  decide (j.search.ceased ≤ d) && decide (d < OldUnemploymentBenefits.end69 j)

/-- Art. 9a: the Greek right is never suspended beyond three months (Art. 69(1)(c)). -/
theorem greek_suspension_le_three (j : OldUnemploymentBenefits.JobSearch69) :
    OldUnemploymentBenefits.retained69 j ≤ 3 := by
  unfold OldUnemploymentBenefits.retained69
  split
  · omega
  · have := Nat.min_le_left (min 3 j.search.remainingMonths) (j.seasonMonths.getD 3)
    have := Nat.min_le_left 3 j.search.remainingMonths
    omega

/-! ## Overlapping of family benefits (Art. 10) -/

/-- Art. 10(1): the kind of right due in the other Member State. -/
inductive Kind10 where
  /-- Family benefits due under the national legislation alone of the other State, or under
      Art. 73 or 74 of Regulation 1408/71 (points (a) and (b)(i)). -/
  | worker
  /-- Family benefits or family allowances due under the national legislation alone of the other
      State, or under Art. 77 or 78 of Regulation 1408/71 (points (a) and (b)(ii)). -/
  | pensionerOrOrphan
  deriving DecidableEq, Repr

/-- Art. 10(1): an overlap, for the same family member and period, between a right under the
    legislation of the Member State where the family member resides, not subject to conditions of
    insurance, employment or self-employment (the "first Member State", for example a right based
    on residence), and benefits due in another Member State. Amounts are for the family member and
    period, in cents; benefits of a different kind (Art. 10(1)(b)(ii): the benefits other than
    family allowances referred to in Arts. 77 and 78, such as increases of pensions or orphans'
    pensions) are left out of `otherAmount`, since Art. 10 does not suspend them (Case 115/77
    Laumann on Art. 79(3), benefits of the same kind only). -/
structure Overlap10 where
  residence : MemberState
  residenceAmount : Nat
  /-- Point (b): a professional or trade activity is carried out in the first Member State by the
      person entitled to the family benefits or the person to whom they are paid, in particular the
      spouse or partner who has the care of the children, whoever the legislation of that State
      designates as directly entitled (Cases 9/79 Koschniske, C-119/91 McMenamin, C-153/03 Weide,
      C-543/03 Dodl and Oberhollenzer). -/
  activityInResidence : Bool
  other : MemberState
  kind : Kind10
  otherAmount : Nat
  /-- The benefits are actually granted or paid in the other State: suspension applies whenever
      they were in fact granted, without examining whether the conditions of its legislation were
      met (Case 149/82 Robards, point 1), and not where they were not paid because a condition
      such as a prior application was not met (Case C-16/09 Schwemmer). -/
  due : Bool := true
  deriving DecidableEq, Repr

/-- What each Member State pays under Art. 10(1). -/
structure Payments10 where
  residencePays : Nat
  otherPays : Nat
  deriving DecidableEq, Repr

/-- The amount the family receives for the family member and period. -/
def Payments10.total (p : Payments10) : Nat := p.residencePays + p.otherPays

/-- Art. 10(1). Point (a): the right in the first Member State is suspended up to the amount of the
    benefits due in the other State (Case 104/84 Kromhout, point 2: only up to the amount of the
    overlap). Point (b)(i): where an activity is carried out in the first Member State, the benefits
    of a worker due in the other State are suspended up to the amount provided for by the
    legislation of the State of residence, which pays at its own cost (Case 104/80 Beeck, point 2,
    on the wording of Regulation 878/73, where the rule stood in point (a)). Point (b)(ii): in the
    same case, benefits for pensioners' children or orphans due in the other State "shall be
    suspended" and the State of residence pays its own family allowances; `s` is the reading of that
    suspension, the readings of Art. 79(3) of Regulation 1408/71 (`OldFamilyBenefits.Suspension79`).
    Without a right actually granted or paid in the other State nothing is suspended (Schwemmer). -/
def art10_1 (s : OldFamilyBenefits.Suspension79) (o : Overlap10) : Payments10 :=
  if !o.due then ⟨o.residenceAmount, 0⟩
  else if !o.activityInResidence then ⟨o.residenceAmount - o.otherAmount, o.otherAmount⟩
  else
    match o.kind with
    | .worker => ⟨o.residenceAmount, o.otherAmount - o.residenceAmount⟩
    | .pensionerOrOrphan =>
      ⟨o.residenceAmount, OldFamilyBenefits.chapter8Pays s o.otherAmount o.residenceAmount true⟩

/-- Case C-16/09 Schwemmer: a right in the State of residence is not suspended, even in part,
    because the other parent could claim benefits in the State of employment but has not applied
    for them. -/
theorem schwemmer (s : OldFamilyBenefits.Suspension79) (o : Overlap10) (h : o.due = false) :
    (art10_1 s o).residencePays = o.residenceAmount := by
  simp [art10_1, h]

/-- Art. 10(1), points (a) and (b)(i), and point (b)(ii) read as a suspension up to the amount
    paid in the State of residence: the family receives the higher of the two amounts, never less
    than either of them (Schwemmer, grounds, para. 58: Art. 10 cannot be read so as to lead to the
    grant of an amount lower than either benefit taken individually). -/
theorem art10_total (o : Overlap10) (h : o.due = true) :
    (art10_1 .upToOverlap o).total = max o.residenceAmount o.otherAmount := by
  unfold art10_1 Payments10.total
  cases ha : o.activityInResidence <;> cases hk : o.kind <;>
    simp [h, OldFamilyBenefits.chapter8Pays] <;> omega

/-- Art. 10(1)(b)(ii) read literally, as a suspension in full: a pensioner's child resident in
    Germany, where the other parent works, receiving 250 there, loses the 300 due in the
    Netherlands and the family receives less than the Netherlands amount alone. -/
theorem art10_b_ii_full_less :
    (art10_1 .full ⟨.DE, 250, true, .NL, .pensionerOrOrphan, 300, true⟩).total < 300 := by
  decide

/-- Art. 10(1)(b)(i) and Art. 76(1) of Regulation 1408/71 (`OldFamilyBenefits.art76`, a right of
    the State of residence based on an occupation, applied for there) share the payments in the
    same way: the State of residence pays its amount, the competent State the excess (Case
    C-543/03 Dodl and Oberhollenzer: the rule of Art. 76(1)). -/
theorem art10_b_i_eq_art76 (o : Overlap10) (u : Bool) (hd : o.due = true)
    (ha : o.activityInResidence = true) (hk : o.kind = .worker) :
    (OldFamilyBenefits.art76 ⟨o.residence, o.residenceAmount, true, true, o.other,
        o.otherAmount⟩ u).map (fun p => (p.residencePays, p.competentPays)) =
      some ((art10_1 .upToOverlap o).residencePays, (art10_1 .upToOverlap o).otherPays) := by
  simp [OldFamilyBenefits.art76, art10_1, hd, ha, hk]

/-- Art. 68(2) of Regulation 883/2004 before the reformed version, for a right based on an
    activity and a right based on residence in the State where the child resides: the family
    receives the higher amount. -/
theorem received_activity_residence (d birth : Date) (r : MemberState)
    (a b : FamilyBenefits.Entitlement) (hd : d < reformDate)
    (ha : a.basis ≠ .residence) (hb : b.state = r) (ha0 : a.childRaising = 0)
    (hb0 : b.childRaising = 0) :
    FamilyBenefits.received
        { date := d, birth := birth, childResidence := r, entitlements := [a, b] } =
      max a.other b.other := by
  have hv : FamilyBenefits.familyVersion d birth = .current :=
    FamilyBenefits.before_reform_current d birth hd
  have hcond : ∀ (pool : FamilyBenefits.Pool), ∀ e ∈ [a, b],
      FamilyBenefits.inFull (FamilyBenefits.familyVersion d birth) pool e = false ∧
        FamilyBenefits.exempt r e = false := by
    intro pool e he
    simp only [List.mem_cons, List.not_mem_nil, or_false] at he
    rcases he with rfl | rfl <;> simp [FamilyBenefits.inFull, FamilyBenefits.exempt, hv, ha, hb]
  unfold FamilyBenefits.received
  rw [FamilyBenefits.receivedIn_highest _ _ (hcond _),
    FamilyBenefits.receivedIn_highest _ _ (hcond _)]
  simp [FamilyBenefits.Overlap.version, hv, FamilyBenefits.effective_current,
    FamilyBenefits.highest, FamilyBenefits.Entitlement.inPool, FamilyBenefits.Entitlement.amount,
    ha0, hb0]

/-- The overlap of Art. 10(1)(a) seen under Art. 68 of Regulation 883/2004: a right based on an
    activity in the other State and a right based on residence in the State where the child
    resides. -/
def Overlap10.toOverlap (o : Overlap10) (d birth : Date) : FamilyBenefits.Overlap :=
  { date := d, birth := birth, childResidence := o.residence,
    entitlements := [{ state := o.other, basis := .activity, other := o.otherAmount },
      { state := o.residence, basis := .residence, other := o.residenceAmount }] }

/-- Art. 10(1) against Art. 68(1)(a) and (2) of Regulation 883/2004 (date and birth before
    2 November 2028): for a right in the State of employment and a right based on residence in the
    State of residence (the case of point (a)), the family receives the same amount; with point
    (b)(ii) read as a suspension up to the amount paid, so it does in the cases of point (b). -/
theorem art10_a_eq_art68 (o : Overlap10) (d birth : Date) (hd : d < reformDate)
    (hdue : o.due = true) :
    (art10_1 .upToOverlap o).total = FamilyBenefits.received (o.toOverlap d birth) := by
  rw [Overlap10.toOverlap,
    received_activity_residence d birth o.residence _ _ hd (by simp) rfl rfl rfl,
    art10_total o hdue]
  exact Nat.max_comm _ _

/-- Art. 10(2): a right to family allowances acquired by virtue of earlier Greek periods of
    insurance or employment is suspended, for the same family member and period, up to the amount
    of the family benefits due under Arts. 73 and 74 of Regulation 1408/71 in the Member State to
    whose legislation the employed person is subject. What Greece pays. -/
def art10_2 (greekAmount employmentStateAmount : Nat) : Nat :=
  greekAmount - employmentStateAmount

/-- Art. 10(3): two Member States owe family benefits under Arts. 73 and/or 74 of Regulation
    1408/71 for the same family member and period. -/
structure CostSharing where
  /-- The competent institution that pays the full amount. -/
  payer : MemberState
  paid : Nat
  /-- The State that reimburses, and the amount it reimburses. -/
  reimburser : MemberState
  reimbursed : Nat
  deriving DecidableEq, Repr

/-- Art. 10(3): the institution of the Member State whose legislation provides for the highest
    amount pays it in full and is reimbursed half of it by the other, up to the amount provided
    for by the legislation of the latter. Half is rounded down; equal amounts: the first State
    pays (assumption). The second sentence of Art. 58 of Regulation 987/2009 has the same wording,
    for the case of Art. 68(1)(b)(i) of 883/2004 where the children's residence does not settle
    the priority. -/
def art10_3 (a b : MemberState) (amountA amountB : Nat) : CostSharing :=
  if amountB ≤ amountA then ⟨a, amountA, b, min (amountA / 2) amountB⟩
  else ⟨b, amountB, a, min (amountB / 2) amountA⟩

/-- Art. 10(3): the family receives the higher amount; the reimbursing State never bears more than
    its own legislation provides, nor more than half. -/
theorem art10_3_bounds (a b : MemberState) (x y : Nat) :
    (art10_3 a b x y).paid = max x y ∧ (art10_3 a b x y).reimbursed ≤ min x y ∧
      2 * (art10_3 a b x y).reimbursed ≤ (art10_3 a b x y).paid := by
  unfold art10_3
  split <;> simp only [] <;> omega

/-! ## Change of legislation during a payment period (Art. 10a and Annex 8) -/

/-- Annex 8, part A(a): the pairs of Member States with a reference period of one calendar month,
    for employed and self-employed persons. The entries with the United Kingdom (13 pairs) have no
    `MemberState` counterpart and are left out. -/
def annex8Month : List (MemberState × MemberState) :=
  [(.BE, .BG), (.BE, .CZ), (.BE, .DE), (.BE, .EL), (.BE, .ES), (.BE, .FR), (.BE, .IE),
   (.BE, .LT), (.BE, .LU), (.BE, .AT), (.BE, .PL), (.BE, .PT), (.BE, .RO), (.BE, .SK),
   (.BE, .FI), (.BE, .SE), (.BG, .CZ), (.BG, .DE), (.BG, .EE), (.BG, .EL), (.BG, .ES),
   (.BG, .FR), (.BG, .IE), (.BG, .CY), (.BG, .LV), (.BG, .LT), (.BG, .LU), (.BG, .HU),
   (.BG, .MT), (.BG, .NL), (.BG, .AT), (.BG, .PL), (.BG, .PT), (.BG, .RO), (.BG, .SK),
   (.BG, .FI), (.BG, .SE), (.CZ, .DK), (.CZ, .DE), (.CZ, .EL), (.CZ, .ES), (.CZ, .FR),
   (.CZ, .IE), (.CZ, .LV), (.CZ, .LT), (.CZ, .LU), (.CZ, .HU), (.CZ, .MT), (.CZ, .NL),
   (.CZ, .AT), (.CZ, .PL), (.CZ, .PT), (.CZ, .RO), (.CZ, .SI), (.CZ, .SK), (.CZ, .FI),
   (.CZ, .SE), (.DK, .LT), (.DK, .PL), (.DK, .SK), (.DE, .EL), (.DE, .ES), (.DE, .FR),
   (.DE, .IE), (.DE, .LT), (.DE, .LU), (.DE, .AT), (.DE, .PL), (.DE, .RO), (.DE, .SK),
   (.DE, .FI), (.DE, .SE), (.EE, .RO), (.EL, .LT), (.EL, .PL), (.EL, .RO), (.EL, .SK),
   (.ES, .LT), (.ES, .AT), (.ES, .PL), (.ES, .RO), (.ES, .SI), (.ES, .SK), (.ES, .FI),
   (.ES, .SE), (.FR, .LT), (.FR, .LU), (.FR, .AT), (.FR, .PL), (.FR, .PT), (.FR, .RO),
   (.FR, .SI), (.FR, .SK), (.FR, .FI), (.FR, .SE), (.IE, .LT), (.IE, .AT), (.IE, .PL),
   (.IE, .PT), (.IE, .RO), (.IE, .SK), (.IE, .SE), (.LV, .LT), (.LV, .LU), (.LV, .HU),
   (.LV, .PL), (.LV, .RO), (.LV, .SI), (.LV, .SK), (.LV, .FI), (.LT, .LU), (.LT, .HU),
   (.LT, .NL), (.LT, .AT), (.LT, .PT), (.LT, .RO), (.LT, .SI), (.LT, .SK), (.LT, .FI),
   (.LT, .SE), (.LU, .AT), (.LU, .PL), (.LU, .PT), (.LU, .RO), (.LU, .SI), (.LU, .SK),
   (.LU, .FI), (.LU, .SE), (.HU, .AT), (.HU, .PL), (.HU, .RO), (.HU, .SI), (.HU, .SK),
   (.MT, .RO), (.MT, .SK), (.NL, .AT), (.NL, .PL), (.NL, .RO), (.NL, .SK), (.NL, .FI),
   (.NL, .SE), (.AT, .PL), (.AT, .PT), (.AT, .RO), (.AT, .SI), (.AT, .SK), (.AT, .FI),
   (.AT, .SE), (.PL, .PT), (.PL, .RO), (.PL, .SI), (.PL, .SK), (.PL, .FI), (.PL, .SE),
   (.PT, .RO), (.PT, .SI), (.PT, .SK), (.PT, .FI), (.PT, .SE), (.RO, .SI), (.RO, .SK),
   (.RO, .FI), (.RO, .SE), (.SI, .SK), (.SI, .FI), (.SK, .FI), (.SK, .SE), (.FI, .SE)]

/-- Annex 8, part A(b): the pairs with a reference period of a quarter of a calendar year, for
    employed and self-employed persons. -/
def annex8Quarter : List (MemberState × MemberState) :=
  [(.DK, .DE), (.NL, .DK), (.NL, .DE), (.NL, .FR), (.NL, .LU), (.NL, .PT)]

/-- The reference period of Annex 8. -/
inductive RefPeriod where
  | month
  | quarter
  deriving DecidableEq, Repr

/-- The pair appears in the list, in either order. -/
def pairListed (l : List (MemberState × MemberState)) (a b : MemberState) : Bool :=
  l.contains (a, b) || l.contains (b, a)

/-- Annex 8: whether Art. 10a(d) applies between two Member States, and with which reference
    period. Parts A(a) and A(b) cover employed and self-employed persons; between Belgium and the
    Netherlands, part B gives self-employed persons a quarter and part C employed persons a
    month. -/
def annex8 (a b : MemberState) (selfEmployed : Bool) : Option RefPeriod :=
  if pairListed annex8Month a b then some .month
  else if pairListed annex8Quarter a b then some .quarter
  else if pairListed [(.BE, .NL)] a b then some (if selfEmployed then .quarter else .month)
  else none

/-- Annex 8: Italy is in no pair. -/
theorem italy_not_in_annex8 (b : MemberState) (s : Bool) : annex8 .IT b s = none := by
  cases b <;> cases s <;> decide

set_option maxRecDepth 20000 in
/-- Annex 8 lists 168 pairs with a monthly reference period besides the United Kingdom, none
    twice. -/
theorem annex8Month_size : annex8Month.length = 168 ∧ annex8Month.Nodup := by decide

/-- A legislation under which family benefits are paid for a period (Art. 10a(a)). -/
structure FamilyLegislation where
  state : MemberState
  /-- The legislation provides for daily benefits, of this amount. -/
  daily : Option Nat := none
  /-- Otherwise: the amount for the period fixed by the legislation, and its length in days. -/
  periodAmount : Nat := 0
  periodDays : Nat := 30
  deriving DecidableEq, Repr

/-- Art. 10a(a): the family benefits due under a legislation for `days` days of the period: the
    number of daily benefits or, without daily benefits, the amount in proportion to the length of
    time subject to it in relation to the period fixed by the legislation (rounded down). -/
def share10a (l : FamilyLegislation) (days : Nat) : Nat :=
  match l.daily with
  | some d => d * days
  | none => l.periodAmount * days / l.periodDays

/-- A person subject successively to the legislations of two Member States between two payment
    dates. -/
structure Change10a where
  first : FamilyLegislation
  second : FamilyLegislation
  daysFirst : Nat
  daysSecond : Nat
  selfEmployed : Bool := false
  deriving DecidableEq, Repr

/-- Art. 10a(a) and (d): what each institution bears for the period. Between the Member States of
    Annex 8, the institution that bears the cost by reason of the first activity bears it for the
    whole current period (point (d)), here the amount of its legislation for all the days of the
    period; otherwise each legislation pays for its own days (point (a)). Point (c) converts the
    periods with Art. 15(3) (`OldPensionProcedure.convert574`); the days here are already
    converted. -/
def art10a (c : Change10a) : Nat × Nat :=
  match annex8 c.first.state c.second.state c.selfEmployed with
  | some _ => (share10a c.first (c.daysFirst + c.daysSecond), 0)
  | none => (share10a c.first c.daysFirst, share10a c.second c.daysSecond)

/-- Art. 10a(b): where an institution provided family benefits for a period in which another
    should have provided them, the accounts are adjusted between them: the amount the other
    institution owes. -/
def adjustment10a (paidByFirst dueFromFirst : Nat) : Nat := paidByFirst - dueFromFirst

/-- Art. 59(1) of Regulation 987/2009 for a change during a calendar month: the institution that
    paid at the beginning of the month continues until its end, irrespective of the payment dates;
    the other State pays from the following month. For a payment period of one calendar month. -/
def art59Month (c : Change10a) : Nat × Nat := (share10a c.first (c.daysFirst + c.daysSecond), 0)

/-- Art. 10a(d) with a monthly pair of Annex 8 gives the result of Art. 59(1) of Regulation
    987/2009 for a calendar month. -/
theorem annex8_month_eq_art59 (c : Change10a)
    (h : annex8 c.first.state c.second.state c.selfEmployed = some .month) :
    art10a c = art59Month c := by
  simp [art10a, art59Month, h]

/-- Art. 10a(a) against Art. 59(1) of Regulation 987/2009: between France and Italy, not in
    Annex 8, a change on the 11th day of a 30-day month splits the benefits pro rata (100 and
    200 for amounts of 300 per month), where Art. 59 leaves the whole month to France (300). -/
theorem pro_rata_differs_from_art59 :
    let c : Change10a := ⟨⟨.FR, none, 300, 30⟩, ⟨.IT, none, 300, 30⟩, 10, 20, false⟩
    art10a c = (100, 200) ∧ art59Month c = (300, 0) := by
  decide

/-! ## Title III: the person no longer active (Art. 10b) -/

/-- Art. 10b: for a person referred to in Art. 13(2)(f) of Regulation 1408/71, the date and the
    conditions on which the legislation of a Member State ceases to apply are those of that
    legislation (the input `ceasedOn` of `OldApplicableLegislation.residual`); the designated
    institution of the Member State whose legislation becomes applicable asks the designated
    institution of the former Member State for that date. The State asked; `none` when there is
    no former legislation or it is the same State. -/
def dateAskedOf (former : Option MemberState) (becomesApplicable : MemberState) :
    Option MemberState :=
  match former with
  | some f => if f = becomesApplicable then none else some f
  | none => none

/-- Art. 10b against Art. 20(2) of Regulation 987/2009: the same two institutions are in contact,
    but under 574/72 the date that matters is the end of the former legislation, fixed by that
    legislation and asked for by the new State, whereas under 987/2009 the new competent
    institution tells the previous one the date from which its own legislation applies
    (`ApplicableLegislationProcedure.informPrevious`). -/
theorem art10b_same_pair (former : Option MemberState) (m : MemberState) :
    dateAskedOf former m = ApplicableLegislationProcedure.informPrevious former m := by
  cases former <;> rfl

/-! ## Certificates on the applicable legislation (Arts. 10c to 12b, 13(3) and 14(2)) -/

/-- The cases in which Title III provides for a certificate (form E 101 or, for the options, a
    certificate of the same kind), by the provision of Regulation 1408/71 applied. -/
inductive CertCase where
  /-- Art. 10c: civil servants and persons treated as such (Art. 13(2)(d)). -/
  | civilServant
  /-- Art. 11(1)(a): posted employed persons (Arts. 14(1) and 14b(1)). -/
  | posting
  /-- Art. 11a(1)(a): self-employed persons working temporarily elsewhere (Arts. 14a(1) and
      14b(2)). -/
  | selfEmployedTemporary
  /-- Arts. 11(1)(b) and 11a(1)(b): an agreement under Art. 17. -/
  | agreement17
  /-- Art. 12a(1a): travelling or flying personnel (Art. 14(2)(a)). -/
  | transport
  /-- Art. 12a(2): activity in two or more Member States, partly in the State of residence
      (Art. 14(2)(b)(i), Art. 14a(2), first sentence). -/
  | multiStateResidence
  /-- Art. 12a(3): undertakings straddling a common frontier (Arts. 14(3) and 14a(3)). -/
  | frontierUndertaking
  /-- Art. 12a(4): employed in two or more Member States, residing in none of them
      (Art. 14(2)(b)(ii)). -/
  | multiStateSeat
  /-- Art. 12a(5)(c): self-employed in two or more Member States, no activity in the State of
      residence (Art. 14a(2), second sentence), after the common agreement. -/
  | multiStatePrincipal
  /-- Art. 12a(7): employed in one Member State and self-employed in another (Art. 14c(a)). -/
  | mixedActivity
  /-- Art. 13(3): option of the staff of diplomatic missions and consular posts (Art. 16(2)). -/
  | missionOption
  /-- Art. 14(2): option of the auxiliary staff of the Communities (Art. 16(3)). -/
  | auxiliaryOption
  deriving DecidableEq, Repr

/-- Who asks for the certificate. -/
inductive Requester where
  /-- Art. 11(1)(a): the employed person or the employer. -/
  | employedPersonOrEmployer
  /-- Art. 11a(1)(a): the self-employed person. -/
  | selfEmployedPerson
  /-- The certificate follows the notification or the option, without a request named by the
      text. -/
  | onNotification
  deriving DecidableEq, Repr

/-- Arts. 11(1) and 11a(1): who requests the certificate. -/
def requester : CertCase → Requester
  | .posting => .employedPersonOrEmployer
  | .selfEmployedTemporary => .selfEmployedPerson
  | _ => .onNotification

/-- Arts. 10c to 12a, 13(3) and 14(2): the certificate is always issued by the institution
    designated by the competent authority of the Member State whose legislation applies or
    remains applicable. -/
def issuer (_c : CertCase) (applicable : MemberState) : MemberState := applicable

/-- Arts. 11(2) and 11a(2): the consent of the host State to an extension (Arts. 14(1)(b),
    14a(1)(b), 14b(1) and (2) of Regulation 1408/71) is requested by the employer, or by the
    self-employed person. -/
def consentRequester (selfEmployed : Bool) : Requester :=
  if selfEmployed then .selfEmployedPerson else .employedPersonOrEmployer

/-- Art. 11(1)(a) against Art. 19(2) of Regulation 987/2009, under which the attestation is
    provided at the request of the person concerned or of the employer: the same requesters for a
    posting. -/
theorem posting_requesters : requester .posting = .employedPersonOrEmployer := rfl

/-- Art. 12a(2) to (4) and (7): the Member States whose designated institutions receive a copy
    of the certificate: those where the person pursues an activity, those where an employer has
    its registered office or place of business (employed persons) and the State of residence,
    other than the issuing State. -/
structure MultiStateCase where
  residence : MemberState
  activityStates : List MemberState
  employerSeats : List MemberState := []
  applicable : MemberState
  deriving DecidableEq, Repr

/-- Art. 12a(2) to (4) and (7): the States that receive a copy. -/
def copiesTo (c : MultiStateCase) : List MemberState :=
  (dedup (c.activityStates ++ c.employerSeats ++ [c.residence])).filter (· != c.applicable)

/-- Art. 12a(1): the person notifies the institution of the State of residence, which, if its
    legislation does not apply, notifies the institution of the State whose legislation applies.
    The institutions notified, in order. -/
def notified12a (residence applicable : MemberState) : List MemberState :=
  if applicable = residence then [residence] else [residence, applicable]

/-- Art. 12a(2) to (4) against Art. 16(2) of Regulation 987/2009: under 987/2009 the institution
    of the place of residence determines the legislation and informs the States of activity
    (`ApplicableLegislationProcedure.informedStates`); under 574/72 the institution of the State
    whose legislation applies issues the certificate, and the State of residence is then one of
    the States that receive a copy. A person residing in France, working in Belgium and Luxembourg
    for a Luxembourg employer, subject to Luxembourg legislation: Luxembourg issues, Belgium and
    France receive a copy. -/
theorem residence_gets_copy :
    copiesTo ⟨.FR, [.BE, .LU], [.LU], .LU⟩ = [.BE, .FR] := by
  decide

/-- Art. 12a(8), second subparagraph, and Art. 12b, second sentence: where several legislations
    apply at once (Art. 14c(b), employed in one Member State and self-employed in another, or
    Art. 14f, civil servant in several Member States), the designated institutions of the Member
    States whose legislation applies inform each other. The States concerned; none for a single
    legislation. Art. 12b, first sentence, applies points 1 to 4 of Art. 12a by analogy to
    Arts. 14e and 14f (`copiesTo`). -/
def informEachOther : OldApplicableLegislation.Designation → List MemberState
  | .double e s _ => dedup [e, s]
  | .each l => dedup l
  | _ => []

/-- Arts. 12a(8) and 12b: a single legislation calls for no mutual information. -/
theorem single_no_mutual_information (m : MemberState) :
    informEachOther (.single m) = [] := rfl

/-- Art. 12a(5)(b): the common agreement on the legislation of a self-employed person who pursues
    no activity in the State of residence (Art. 14a(2), second sentence) is reached within a period
    of not more than six months from the day the situation was notified to one of the
    institutions concerned. The day at whose end the period expires, under Regulation 1182/71
    (assumption: the implementing Regulation does not refer to it). -/
def agreementEnd (hol : List Date) (notified : Date) : Nat :=
  Reg1182_71.periodEnd hol notified (.months 6)

/-- Art. 12a(5)(b) against Art. 16(3) of Regulation 987/2009: the six months for a common
    agreement never end before the two months after which a provisional determination becomes
    definitive under 987/2009 (`ImplementingGeneralProvisions.monthsEnd`). Under 574/72 there is no
    provisional determination at all: the legislation is decided by agreement. -/
theorem agreement_six_months (hol : List Date) (e : Date) (he : e.Valid) :
    ImplementingGeneralProvisions.monthsEnd hol e 2 ≤ agreementEnd hol e :=
  RecoveryAndOffsetting.periodEnd_months_le hol he (by decide) (by decide)

/-- An activity of a self-employed person in a Member State, for Art. 12a(5)(d). -/
structure SelfActivity where
  state : MemberState
  /-- The fixed and permanent premises from which the person pursues the activities are there. -/
  fixedPremises : Bool
  deriving DecidableEq, Repr

/-- Art. 12a(5)(d): the principal activity (third sentence of Art. 14a(2) of Regulation 1408/71):
    first and foremost the locality of the fixed and permanent premises; failing this, criteria
    such as the usual nature or the duration of the activities, the number of services and the
    income (`otherCriteria`, an input). Assumption: premises in two or more States, or in none,
    count as "failing this". -/
def principalActivity (l : List SelfActivity) (otherCriteria : Option MemberState) :
    Option MemberState :=
  match dedup ((l.filter (·.fixedPremises)).map (·.state)) with
  | [s] => some s
  | _ => otherCriteria

/-- Art. 12a(5)(d) with Art. 14a(2) of Regulation 1408/71
    (`OldApplicableLegislation.art14a_2`): a self-employed person with no activity in the State of
    residence and fixed premises in a single State is subject to that State, whatever the other
    criteria give. Art. 14(9) of Regulation 987/2009 instead weighs the place of business among
    all the aspects of the activity, with the person's intention, without priority. -/
theorem premises_decide (r s : MemberState) (l : List SelfActivity) (o : Option MemberState)
    (selfs : List SelfEmployment) (hr : selfs.any (·.state == r) = false)
    (hp : dedup ((l.filter (·.fixedPremises)).map (·.state)) = [s]) :
    OldApplicableLegislation.art14a_2 r (principalActivity l o) selfs = s := by
  simp [OldApplicableLegislation.art14a_2, principalActivity, hp, hr]

/-- The field in which a national authority or court relies on the certificate. -/
inductive Field where
  | socialSecurity
  /-- For example labour law or the law on the posting of workers (Case C-17/19 Bouygues). -/
  | other
  deriving DecidableEq, Repr

/-- The binding effect of an E 101 certificate issued under Arts. 11, 11a or 12a, with the case
    law: it binds the institutions and courts of the other Member States as long as it is not
    withdrawn or declared invalid (Cases C-202/97 Fitzwilliam, point 3; C-178/97 Banks, point 2;
    C-2/05 Herbosch Kiere; C-620/15 A-Rosa), except for a court finding of fraud on the conditions
    of Cases C-359/16 Altun and C-370/17 Vueling (`ImplementingGeneralProvisions.bindsHostState`,
    reused); it does not bind where the worker comes within the scope of the Rhine boatmen
    Agreement and not of Regulation 1408/71 (Case C-72/14 X, point 1), and it binds only in the
    field of social security (Bouygues). -/
def e101Binds (c : ImplementingGeneralProvisions.Certificate) (withinRegulation : Bool)
    (f : Field) : Bool :=
  withinRegulation && f == .socialSecurity && ImplementingGeneralProvisions.bindsHostState c

/-- Case C-17/19 Bouygues decided the same for the E 101 certificate and for the A1 certificate
    under Art. 19(2) of Regulation 987/2009: within social security and the scope of the
    Regulation, both certificates bind on the same terms. -/
theorem e101_as_a1 (c : ImplementingGeneralProvisions.Certificate) :
    e101Binds c true .socialSecurity = ImplementingGeneralProvisions.bindsHostState c := by
  simp [e101Binds]

/-- Case C-72/14 X: a form E 101 used for a worker within the Rhine boatmen Agreement binds no
    one, even if it was never withdrawn. -/
theorem rhine_boatmen_not_binding (c : ImplementingGeneralProvisions.Certificate) (f : Field) :
    e101Binds c false f = false := rfl

/-! ## German legislation applied to persons employed by foreign employers (Arts. 12, 13(4) and
    14(4)) -/

/-- The place in Germany at which German legislation is applied. -/
inductive GermanPlace where
  /-- The person's place of residence in Germany. -/
  | residence
  /-- A place for which the Allgemeine Ortskrankenkasse Bonn is competent. -/
  | bonn
  /-- The place where the German Government has its seat (Arts. 13(4) and 14(4)). -/
  | governmentSeat
  deriving DecidableEq, Repr

/-- Art. 12: where German legislation applies under Arts. 13(2)(a), 14(1) and (2) or 14b(1) of
    Regulation 1408/71, or under an agreement of Art. 17, to a person employed by an undertaking
    or employer whose registered office or place of business is not in Germany and who has no
    fixed job in Germany, it applies as if the person were employed at the place of residence in
    Germany, or, without a residence there, at a place for which the AOK Bonn is competent. `none`:
    Art. 12 does not apply. -/
def art12Place (germanLegislation employerInGermany fixedJobInGermany residesInGermany : Bool) :
    Option GermanPlace :=
  if germanLegislation && !employerInGermany && !fixedJobInGermany then
    some (if residesInGermany then .residence else .bonn)
  else none

/-- Arts. 13(4) and 14(4): a person who opted for German legislation (staff of a diplomatic
    mission or consular post; auxiliary staff employed outside Germany) is treated as employed at
    the seat of the German Government. -/
def optionPlace : GermanPlace := .governmentSeat

/-! ## The options of Art. 16(2) and (3) of Regulation 1408/71 (Arts. 13 and 14) -/

/-- Art. 13(1): an option of a person employed by a diplomatic mission or consular post, or in
    the personal service of its agents, with the date of engagement (assumption: also the date of
    entry into employment) and the public holidays used to compute the time limit. -/
structure MissionOption where
  employment : OldApplicableLegislation.MissionEmployment
  engaged : Date
  holidays : List Date := []
  deriving DecidableEq, Repr

/-- Art. 13(1), first subparagraph: the right of option is exercised in the first instance within
    the three months following the date of engagement (Regulation 1182/71 for the period,
    assumption). A first option out of time is not valid (assumption: "must be exercised"). -/
def firstOptionInTime (o : MissionOption) : Bool :=
  match o.employment.optionOn with
  | some e => decide (e.toDays ≤ Reg1182_71.periodEnd o.holidays o.engaged (.months 3))
  | none => false

/-- Art. 13(1): the option covers a date: a valid first option takes effect on the date of entry
    into employment, for the rest of that calendar year; each renewal at the end of a calendar year
    takes effect on the first day of the next year (`renewedThroughYear`, as in
    `OldApplicableLegislation.MissionEmployment`). -/
def mission574Covers (o : MissionOption) (d : Date) : Bool :=
  o.employment.nationalOfSending && firstOptionInTime o && decide (o.engaged ≤ d) &&
    decide (d.year ≤ max o.engaged.year o.employment.renewedThroughYear)

/-- Art. 16(1) and (2) of Regulation 1408/71 with Art. 13(1): the legislation that applies. -/
def mission574 (o : MissionOption) (d : Date) : MemberState :=
  if mission574Covers o d then o.employment.sendingState else o.employment.employedIn

/-- Art. 13(2): the person who opts informs the designated institution of the Member State whose
    legislation he chose, notifying the employer at the same time; that institution forwards the
    information, where necessary, to the other institutions of its State. The Member State whose
    institution is informed. Art. 13(3): the same institution issues the certificate (`issuer`). -/
def optionInformed (o : MissionOption) : MemberState := o.employment.sendingState

/-- Art. 13(1) against the reading of Art. 16(2) in `OldApplicableLegislation.missionRule`, which
    gives the option no retroactive effect: an option exercised on 1 March 2005 by a person engaged
    on 3 January 2005 takes effect on 3 January under Art. 13(1); on 1 February 2005 the person is
    subject to the legislation of the sending State, not of the State of employment. -/
theorem mission_option_retroactive :
    let m : OldApplicableLegislation.MissionEmployment :=
      ⟨.BE, .IT, true, some ⟨2005, 3, 1⟩, 2005⟩
    mission574 ⟨m, ⟨2005, 1, 3⟩, []⟩ ⟨2005, 2, 1⟩ = .IT ∧
      OldApplicableLegislation.missionRule m ⟨2005, 2, 1⟩ = .BE := by
  decide

/-- Art. 13(1): an option exercised more than three months after engagement has no effect. -/
theorem late_first_option (o : MissionOption) (d : Date) (h : firstOptionInTime o = false) :
    mission574 o d = o.employment.employedIn := by
  simp [mission574, mission574Covers, h]

/-- Art. 14(1): the option of a member of the auxiliary staff of the Communities is exercised
    when the contract of employment is concluded (assumption: on that day), for the legislation of
    the State of employment, of the State last applicable or of a State of nationality
    (Art. 16(3) of Regulation 1408/71). The type of `ApplicableLegislationProcedure` is reused. -/
def art14Valid (c : ApplicableLegislationProcedure.ContractStaff) : Bool :=
  match c.option with
  | none => false
  | some (m, d) =>
    d == c.contractConcluded &&
      (decide (m = c.employedIn) || decide (some m = c.lastSubject) || decide (m ∈ c.nationalities))

/-- Art. 14(1) and Art. 17 of Regulation 987/2009 lay down the same timing and the same choices:
    the same answer. -/
theorem art14_eq_art17 (c : ApplicableLegislationProcedure.ContractStaff) :
    art14Valid c = ApplicableLegislationProcedure.validOption c := by
  unfold art14Valid ApplicableLegislationProcedure.validOption
    ApplicableLegislationProcedure.optionChoices
  cases c.option with
  | none => rfl
  | some p =>
    obtain ⟨m, d⟩ := p
    cases c.lastSubject <;> simp [Bool.or_assoc]

end EuLaw.Social.OldImplementingProvisions
