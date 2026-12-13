import EuLawLean.Social.CoordinationPrinciples
import EuLawLean.Social.CoordinationCooperation
import EuLawLean.Social.AdministrativeCommission
import EuLawLean.Social.FamilyBenefits
import EuLawLean.Social.OldPensionCoordination
import EuLawLean.Social.OldAccidentsAtWork
import EuLawLean.Social.OldImplementingFinalProvisions

/-!
# Titles IV to VII of Regulation (EEC) No 1408/71 (Arts. 80 to 98)

Source: Regulation (EEC) No 1408/71 of the Council of 14 June 1971 on the application of social
security schemes to employed persons, to self-employed persons and to members of their families
moving within the Community, OJ L 149, 5.7.1971, p. 2, ELI
<http://data.europa.eu/eli/reg/1971/1408/oj>, CELEX 31971R1408. Version used: the last
consolidated text, `01971R1408-20080707`, retrieved from CELLAR on 13 December 2026, Titles IV
(Arts. 80 and 81), V (Arts. 82 and 83), VI (Arts. 84 to 93) and VII (Arts. 94 to 98). Art. 90
is shown as deleted (". . . . . .") and is not modelled. The text is that of Regulation (EC)
No 118/97 (base `B`), with Art. 81(d) and Art. 85(3) inserted by Regulation (EC) No 1290/97
(`M1`), Art. 95c by Regulation (EC) No 1606/98 (`M3`), Art. 95d by Regulation (EC) No 307/1999
(`M4`), Art. 95e by Regulation (EC) No 1399/1999 (`M5`), Art. 84a by Regulation (EC)
No 631/2004 (`M7`), Arts. 95f and 95g by Regulation (EC) No 647/2005 (`M8`) and the figure of
162 members in Art. 82(1) by Regulation (EC) No 1791/2006 (`M10`). "The Regulation" is
Regulation 1408/71; "883/2004" is Regulation (EC) No 883/2004 in its consolidated text
`02004R0883-20261101`.

The English consolidated text was compared with the French text of the same consolidation
(CELLAR, French expression). Three points are read as the French text, and one error is in the
French text only:
* Art. 93(1) says "an occurrence in the territory of another State"; the French text says
  "d'un autre État membre", as Art. 93(2) does in English. Read as another Member State.
* Art. 95(6), second subparagraph, says "4 October 1990"; Art. 95(7) and both subparagraphs of
  Art. 94 say 3 October 1990, and so does the French text of Art. 95(6). Read as 3 October 1990.
* Art. 95c(5), second sentence, "the other benefits referred to in Articles 78 and 79 insofar as
  it applies to Articles 78 and 79a": the French text says the benefits of Art. 78, of Art. 79 in
  so far as it concerns Art. 78, and of Art. 79a. Read so.
* Art. 95b(9): the French text says "antérieurement au 1er 1992"; the English text, followed
  here, gives 1 June 1992.

## When these provisions matter today

Regulation 1408/71 governs a relation only on the dates and in the frameworks given by
`OldPensionCoordination.governing` (between Member States until 30 April 2010, and later for the
purposes kept by Art. 90(1) of 883/2004). The transitional provisions of Title VII matter mostly
for rights determined under them before 2010, which Art. 87 of 883/2004 may review; the rules of
Art. 87 of 883/2004 follow the same pattern (`CoordinationPrinciples.effect`) and are compared
below.

## What is modelled

1. Art. 80: composition (government representatives vote; expert advisers and the representative
   of the Commission do not, reusing `AdministrativeCommission.Attendee`), rules by mutual
   agreement, decisions on interpretation by unanimity and their publicity, secretariat.
2. Art. 81: the tasks (a) to (g); decisions do not bind national courts (Case 98/80 Romano).
3. Art. 82: the Advisory Committee: 162 members, two per category and Member State (one
   government representative at least sitting on the Administrative Commission), one
   alternate per category and Member State, appointed by the Council, a two-year term with
   members remaining in office until replaced, a chair who does not vote, convening at the
   request of one third of the members, opinions by an absolute majority of the votes validly
   cast, rules of procedure by a majority of the members. Art. 83: who may seize it (reusing
   `AdministrativeCommission.advisoryMayAct`) and its tasks.
4. Art. 84: communications between authorities (para. 1), administrative assistance free of
   charge unless the competent authorities agree otherwise (para. 2), direct communication
   (para. 3), languages (para. 4), and the law governing personal data (para. 5, reusing
   `CoordinationCooperation.dataLaw`).
5. Art. 84a: duties of information, proportionate measures, and the referral to the
   Administrative Commission, the rules of Art. 76(4) to (6) of 883/2004 (reused).
6. Art. 85: exemption from fees and from authentication, electronic messages (reusing
   `CoordinationCooperation.certificateFee` and `ElectronicDocument`).
7. Art. 86: claims submitted in another Member State (para. 1, the rule of Art. 81 of 883/2004,
   reusing `CoordinationCooperation.Submission`) and the date of a claim for family benefits
   first made to a State not competent by priority right (para. 2).
8. Art. 87: medical examinations in another Member State, deemed carried out in the competent
   State. Art. 88: transfers of money. Art. 89: Annex VI, with point 1 of the Luxembourg heading
   (periods before 1 January 1946) as an exception to Art. 94(2).
9. Art. 91: no increased contributions for an employer established in another Member State.
   Art. 92: collection of contributions in another Member State. Art. 93: rights of institutions
   against liable third parties (reusing `CoordinationCooperation.Injury.recovery` and
   `WaiverCase`).
10. Arts. 94 and 95: no rights for a period before the date of application, periods and
    contingencies before it, award or resumption of benefits withheld for nationality or
    residence, review of pensions, the two-year time limit with its date of effect, and the
    territories that became part of Germany on 3 October 1990; Art. 94(8) (sclerogenic
    pneumoconiosis, reusing `OldAccidentsAtWork.art57Cost`), Art. 94(9) (French family
    allowances frozen on 15 November 1989) and Art. 94(10) (review after Art. 45(6)).
11. Arts. 95a to 95f: the same pattern for Regulations (EEC) No 1248/92 and No 1247/92, (EC)
    No 1606/98, students (Regulation (EC) No 307/1999), Regulation (EC) No 1399/1999 (orphans)
    and Annex II as amended by Regulation (EC) No 647/2005, with the paragraphs each article has
    or lacks; Art. 95b(8) to (11) (special non-contributory benefits); Art. 95g (Austrian care
    allowance).
12. Art. 96: agreements on reimbursement concluded before 1 July 1982 and the objection before
    1 October 1983. Art. 97: notifications. Art. 98: the implementing Regulation, Regulation
    (EEC) No 574/72.

## Differences from Regulation 883/2004, proved below or shown in the tests

* Art. 80(3): a decision on interpretation needs unanimity; under Art. 71(2) of 883/2004 a
  qualified majority suffices (`interpretation_unanimity_vs_qmv`).
* Art. 82(1): two members per category and Member State, against one under Art. 75(1) of
  883/2004 (`advisory_twice`).
* Art. 84(2): reimbursement of administrative assistance depends on an agreement between the
  competent authorities, not on limits set by the Administrative Commission
  (`refund84_needs_agreement`).
* Art. 84(4): any official language of another Member State is protected; Art. 76(7) of
  883/2004 protects it only if it is also an official language of the Union institutions
  (`language_wider`).
* Art. 86(2): the date of the first claim for family benefits is kept only if a new claim is
  made in the priority State within one year of the rejection or of the end of payment;
  Art. 68(3) of 883/2004 has the first institution forward the claim and keeps its date in every
  case (`art86_2_vs_68_3`).
* Art. 92 covers contributions only; Art. 84 of 883/2004 also covers benefits not due, and
  states the recognition of enforceable decisions and the rank in insolvency proceedings
  (`art92_narrower`). Under 1408/71 benefits not due were recovered by deduction under Art. 111
  of Regulation 574/72 (`OldImplementingFinalProvisions.art111Pension`).
* Art. 93(3) applies to agreements waiving reimbursement only; Art. 85(3) of 883/2004 also to a
  reimbursement that does not depend on the amount of benefits actually provided
  (`art93_3_vs_85_3`).
* Same result: Art. 84a and Art. 76(4) to (6) (`art84a_eq_art76`); Art. 84(5)(a) and Art. 77(1);
  Art. 85 and Arts. 78(3) and (4) and 80; Art. 86(1) and Art. 81; Art. 93(1) and (2) and
  Art. 85(1) and (2); Arts. 94, 95, 95c and 95f and Art. 87(1) to (7) for a person whose
  benefit was withheld for nationality or residence or whose pension is reviewed
  (`same_as_art87`), with the two-year time limit of `OldPensionCoordination.reviewEffect`
  (`review_eq_reviewEffect`).
* Arts. 95a, 95b, 95d and 95e lack paragraphs that Art. 87 of 883/2004 has: no award or
  resumption under Art. 95a (`art95a_no_award`), not for residence under Art. 95b(4)
  (`art95b_nationality_only`), no review under Art. 95d (`art95d_no_review`); Art. 95e runs on
  the date of the parent's death. Art. 95b(10) gives effect before 1 June 1992
  (`art95b10_before`), which Art. 87(1) of 883/2004 never does for its own date.

## Case law

Operative parts read on CELLAR on 13 December 2026:
* Case 98/80 Romano, 14 May 1981 (`61980CJ0098`), point 1: a decision of the Administrative
  Commission may help the institutions but does not require them to use certain methods or
  adopt certain interpretations, and does not bind national courts (Art. 81(a), original text).
* Case C-428/92 Deutsche Angestellten-Krankenkasse, 2 June 1994 (`61992CJ0428`), and Case
  C-397/96 Kordel, 21 September 1999 (`61996CJ0397`), on Art. 93(1) as codified by Regulation
  (EEC) No 2001/83: the conditions and extent of the institution's right follow the law of its
  own Member State; the victim's rights against the third party follow the law of the State of
  the injury, and the subrogation cannot exceed them (Kordel, points 1 and 2). The same wording
  is now Art. 85(1) of 883/2004; `CoordinationCooperation.Injury.recovery` models both.
* Case C-297/96 Partridge, 11 June 1998 (`61996CJ0297`), on Art. 10a as amended by Regulation
  (EEC) No 1247/92: a person who satisfied the conditions for a special non-contributory benefit
  after 1 June 1992 is governed exclusively by Art. 10a. The grounds (paras 25 and 39) rely on
  Art. 2 of Regulation 1247/92, the maintenance of rights acquired or conditions satisfied
  before that date, which is the content of Art. 95b(8) and (9) (`partridge`).
* Case C-215/99 Jauch, 8 March 2001 (`61999CJ0215`), on Regulation 1408/71 as amended by
  Regulation (EC) No 118/97: Art. 19(1) and the corresponding provisions of Chapter 1 of Title III
  preclude a residence condition for the Austrian care allowance (Pflegegeld). Regulation (EC)
  No 647/2005 deleted its entry in Annex IIa; Art. 95g keeps Art. 10a(3) for applications made by
  the date of the judgment.
* Case C-28/00 Kauer, 7 February 2002 (`62000CJ0028`), Art. 94(2) as amended by Regulation 118/97:
  child-raising periods completed in another Member State or EEA State before the Regulation
  applied in the first State must be treated as such periods completed at home are, without the
  date limit and the condition of a domestic maternity allowance (`kauer`).
* Case C-290/00 Duchon, 18 April 2002 (`62000CJ0290`), point 2, Art. 94(3) as amended by
  Regulation 118/97: for an accident at work before the Regulation applied in the State
  concerned, an exception to the qualifying period may not be limited to persons insured under
  the legislation of that State at the time of the accident (`duchon`).

## Assumptions (also stated at each definition)

* Art. 80(3), "unanimous": no member votes against and at least one votes in favour, as
  `Institutions.Unanimity` (Art. 238(4) TFEU: abstentions do not prevent it). The stricter
  reading, every member in favour, is `AdministrativeCommission.mutualAgreement`, used for the
  rules (`unanimity_readings_differ`).
* Art. 82(7): an abstention is not a vote validly cast.
* Art. 86(2): a new application made late, or by a person not entitled under the legislation of
  the priority State, stands on its own date (the text says only when the first date counts).
* Arts. 94 to 95f: the time limits of two and five years run from the date given, under
  Regulation (EEC, Euratom) No 1182/71 (Art. 3), as in `CoordinationPrinciples.requestDeadline`.
  The date of application of Arts. 94 and 95 in a Member State, or a part of its territory, that
  applied them later, and in the territories that became part of Germany on 3 October 1990, is
  an input; for Arts. 95a to 95f the date given is used for every Member State.
* Arts. 94(6) and 95(6), second subparagraphs: in those territories, a request within two years
  of 1 June 1992 has effect from the date of application there; a later request from its date.
* Art. 94(9): "as long as their amount exceeds" is read as ending the protection the first time
  the frozen amount no longer exceeds the new one (`FrenchReading.ends`); the other reading, the
  higher of the two amounts each month, is `FrenchReading.monthly` (`french_readings_differ`).
* Art. 95b(10): "notwithstanding paragraph 1", the benefit is awarded or resumed from 1 June 1992
  with effect from the date on which it should have been awarded, or from the date of its
  suspension, so arrears from that earlier date are due (the French text and Art. 2(4) of
  Regulation 1247/92 read the same way).
* Art. 95e(1) and (3): the new rules apply where the parent died "after", the review where the
  parent died "before" 1 September 1999, in English and in French. Regulation 1399/1999 entered
  into force on 1 September 1999 (its Art. 3(1)); a death on that day is read as governed by the
  new rules (`DeathReading.inclusive`); the literal reading leaves it under neither paragraph
  (`art95e_gap`).
* Art. 92(1): the "guarantees and privileges applicable to the collection of contributions"
  include the rank of the claim in enforcement or insolvency proceedings; the text names
  contributions only, so interest, charges and benefits not due are outside it.
* Annex VI, Luxembourg, point 1: periods straddling the cut-off date are split by the input.

## Not modelled

The content of Annex VI beyond the headings and point 1 of the Luxembourg heading (the United
Kingdom entries have no `MemberState` counterpart); the cost sharing of Art. 94(9), second
subparagraph, and the detailed rules of Art. 95b(12) (decisions of the Administrative Commission
and agreements); the procedures of Regulation 574/72 to which Arts. 87, 92 and 98 refer, beyond
those modelled in the `Old...` modules on that Regulation; the content of the agreements of
Arts. 88 and 96; the internal rules of the Administrative Commission and of the Advisory
Committee; the agreements with the International Labour Organization (Arts. 80(2) and 82(6)).
-/

namespace EuLaw.Social.OldFinalProvisions

open EuLaw.Time
open EuLaw.Social.SocialSecurity (MemberState total)
open EuLaw.Institutions (Vote Ballot Unanimity)

/-! ## Title IV: the Administrative Commission (Arts. 80 and 81) -/

/-- Art. 80(1): only the government representatives of the Member States vote; expert advisers
    and the representative of the Commission (advisory capacity) do not. The persons attending are
    those of Art. 71(1) of 883/2004 (`AdministrativeCommission.Attendee`, reused). -/
def votes80 (a : AdministrativeCommission.Attendee) : Bool := a.votes

/-- Art. 80(1): the representative of the Commission attends in an advisory capacity only. -/
theorem commission_advisory : votes80 .commission = false := rfl

/-- Art. 80(3): what the Administrative Commission adopts under the text. -/
inductive Act80 where
  /-- Its rules, drawn up by mutual agreement among its members. -/
  | rules
  /-- A decision on a question of interpretation under Art. 81(a): unanimous. -/
  | interpretation
  deriving DecidableEq, Repr

/-- Art. 80(3): the two readings of "unanimous". -/
inductive UnanimityReading where
  /-- No member against, at least one in favour (`Institutions.Unanimity`); the default. -/
  | noneAgainst
  /-- Every member in favour. -/
  | allInFavour
  deriving DecidableEq, Repr

/-- Art. 80(3): whether the act is adopted, on the votes `v` of the members `ms` (Member States
    of the Union, with the population figures `pop`, which play no part). The rules need mutual
    agreement (every member in favour, the reading of `AdministrativeCommission.mutualAgreement`);
    a decision on interpretation needs unanimity. -/
def adopted80 (r : UnanimityReading) (a : Act80) (pop : Institutions.MemberState → Nat)
    (v : Institutions.MemberState → Vote) : Bool :=
  match a, r with
  | .rules, _ => AdministrativeCommission.mutualAgreement v
  | .interpretation, .noneAgainst => decide (Unanimity (AdministrativeCommission.ballot pop v))
  | .interpretation, .allInFavour => AdministrativeCommission.mutualAgreement v

/-- Art. 80(3) against Art. 71(2) of 883/2004: with the members of today's Council and one member
    (Malta) voting against, a decision is adopted by qualified majority under 883/2004 but a
    decision on interpretation fails under 1408/71, whatever the reading of "unanimous". -/
theorem interpretation_unanimity_vs_qmv :
    let v := Institutions.againstOnly [.malta]
    AdministrativeCommission.adopted .art16_4TEU .decision Institutions.population2026 v = true ∧
      adopted80 .noneAgainst .interpretation Institutions.population2026 v = false ∧
      adopted80 .allInFavour .interpretation Institutions.population2026 v = false := by
  decide

/-- Art. 80(3): the readings of "unanimous" differ on an abstention: with Malta abstaining and
    every other member in favour, the decision is adopted under the default reading only. -/
theorem unanimity_readings_differ :
    adopted80 .noneAgainst .interpretation Institutions.population2026
        AdministrativeCommission.maltaAbstains = true ∧
      adopted80 .allInFavour .interpretation Institutions.population2026
        AdministrativeCommission.maltaAbstains = false := by
  decide

/-- Art. 80(3), second sentence: decisions on interpretation are given the necessary publicity. -/
def publicityRequired (a : Act80) : Bool := a == .interpretation

/-- Art. 80(4): secretarial services are provided by the Commission; Art. 80(2): technical
    assistance by the International Labour Office. -/
inductive Support where
  | secretariat
  | technicalAssistance
  deriving DecidableEq, Repr

/-- Art. 80(2) and (4): who provides the support. -/
def supportBy : Support → String
  | .secretariat => "Commission"
  | .technicalAssistance => "International Labour Office"

/-- Art. 81: the tasks of the Administrative Commission. -/
inductive Task81 where
  /-- (a) administrative questions and questions of interpretation, without prejudice to the
      procedures and tribunals of the Member States, of the Regulation and of the Treaty. -/
  | a
  /-- (b) translations of documents, in particular of claims, at the request of authorities,
      institutions and tribunals (see Art. 84(4)). -/
  | b
  /-- (c) cooperation in social security matters, in particular health and social measures. -/
  | c
  /-- (d) modernising the exchange of information, telematic exchange (Regulation 1290/97). -/
  | d
  /-- (e) the factors for the accounts of the costs borne by institutions, and the annual
      accounts between them. -/
  | e
  /-- (f) any other function under the Regulations or agreements. -/
  | f
  /-- (g) proposals to the Commission for subsequent Regulations and revisions. -/
  | g
  deriving DecidableEq, Repr

/-- Art. 81: all seven tasks. -/
def tasks81 : List Task81 := [.a, .b, .c, .d, .e, .f, .g]

/-- Art. 81(a) and Romano (point 1): a decision of the Administrative Commission binds neither
    national courts nor, as to the methods and interpretations they adopt, the institutions; the
    same holds under 883/2004 (`AdministrativeCommission.bindsAsLaw`). Under 1408/71 no provision
    like Art. 75a(1) of 883/2004 (from 1 November 2026) requires the authorities to ensure that
    institutions apply the decisions. -/
def binding81 : AdministrativeCommission.Addressee → Bool := fun _ => false

/-- Romano: the same answer as under 883/2004, for courts and institutions. -/
theorem romano (a : AdministrativeCommission.Addressee) :
    binding81 a = AdministrativeCommission.bindsAsLaw a := by
  cases a <;> rfl

/-- Art. 75a(1) of 883/2004 has no counterpart in Art. 81: from 1 November 2026 the application
    of the decisions by institutions is ensured under 883/2004 only. -/
theorem no_art75a (day : Date) (h : AdministrativeCommission.nov2026 ≤ day) :
    binding81 .institution = false ∧
      AdministrativeCommission.applicationEnsured day .institution = true := by
  simp [binding81, AdministrativeCommission.applicationEnsured, h]

/-! ## Title V: the Advisory Committee (Arts. 82 and 83) -/

/-- Art. 82(1): 162 members, as amended by Regulation (EC) No 1791/2006. -/
def advisoryMembersFixed : Nat := 162

/-- Art. 82(1): the full members for `n` Member States: two per category (government, trade
    unions, employers' organisations). -/
def advisoryMembers82 (n : Nat) : List (Nat × AdministrativeCommission.Category) :=
  (List.range n).flatMap fun s =>
    [(s, .government), (s, .government), (s, .tradeUnions), (s, .tradeUnions),
      (s, .employers), (s, .employers)]

/-- Art. 82(1)(a): of the two government representatives of a Member State, at least one is a
    member of the Administrative Commission. -/
def governmentRepresentativesValid (firstInCommission secondInCommission : Bool) : Bool :=
  firstInCommission || secondInCommission

/-- Art. 82(1): an alternate member for each category and each Member State. -/
def advisoryAlternates82 (n : Nat) : Nat := 3 * n

theorem advisoryMembers82_length (n : Nat) : (advisoryMembers82 n).length = 6 * n := by
  induction n with
  | zero => simp [advisoryMembers82]
  | succ n ih =>
    simp only [advisoryMembers82, List.range_succ, List.flatMap_append, List.length_append] at ih ⊢
    rw [ih]
    simp
    omega

/-- Art. 82(1): the figure of 162 members is six per Member State for the 27 Member States of
    2007 (Regulation 1791/2006 adapted it on the accession of Bulgaria and Romania). -/
theorem members_162 : (advisoryMembers82 27).length = advisoryMembersFixed := by
  rw [advisoryMembers82_length]; rfl

/-- Art. 82(1) against Art. 75(1) of 883/2004: twice as many full members per Member State, and
    the same number of alternates (one per category). -/
theorem advisory_twice (n : Nat) :
    (advisoryMembers82 n).length = 2 * (AdministrativeCommission.advisoryMembers n).length ∧
      advisoryAlternates82 n = 3 * n := by
  refine ⟨?_, rfl⟩
  rw [advisoryMembers82_length]
  have : (AdministrativeCommission.advisoryMembers n).length = 3 * n := by
    induction n with
    | zero => simp [AdministrativeCommission.advisoryMembers]
    | succ n ih =>
      simp only [AdministrativeCommission.advisoryMembers, List.range_succ,
        List.flatMap_append, List.length_append] at ih ⊢
      rw [ih]
      simp
      omega
  omega

/-- Art. 82(2) and (3): a member is in office from the appointment by the Council for a term of
    two years, renewable, and remains in office after the term until replaced or reappointed. -/
def inOffice (appointed : Date) (replaced : Option Date) (day : Date) : Bool :=
  decide (appointed ≤ day) &&
    match replaced with
    | some r => decide (day < r)
    | none => true

/-- Art. 82(3): the end of the two-year term (a duration, not a time limit for an act). -/
def termEnd (appointed : Date) : Date := appointed.addMonths 24

/-- Art. 82(3): the expiry of the term alone does not end the office. -/
theorem stays_after_term (a d : Date) (h : a ≤ d) : inOffice a none d = true := by
  simp [inOffice, h]

/-- Art. 82(4): the chairman, a representative of the Commission, does not vote. Art. 82(7):
    an opinion or proposal is delivered by an absolute majority of the votes validly cast
    (assumption: abstentions are not votes validly cast). -/
def opinionDelivered (inFavour against : Nat) : Bool := decide (against < inFavour)

/-- Art. 82(7), second subparagraph: the rules of procedure are drawn up by a majority of the
    members (then approved by the Council after the opinion of the Commission). -/
def rulesDrawnUp (inFavour members : Nat) : Bool := decide (members < 2 * inFavour)

/-- Art. 82(5): the Committee meets at least once a year; its chairman convenes it on his own
    initiative or on a written application by at least one third of the members, with concrete
    proposals for the agenda. -/
def mustConvene (applicants members : Nat) (withProposals : Bool) : Bool :=
  withProposals && decide (members ≤ 3 * applicants)

/-- Art. 82(7): a majority of the votes cast may be far from a majority of the members: with 162
    members, 40 votes for and 39 against deliver an opinion, but would not adopt the rules. -/
theorem votes_cast_not_members :
    opinionDelivered 40 39 = true ∧ rulesDrawnUp 40 advisoryMembersFixed = false := by
  decide

/-- Art. 83: at the request of the Commission, of the Administrative Commission or on its own
    initiative, as under Art. 75(2) of 883/2004 (`AdministrativeCommission.advisoryMayAct`,
    reused): (a) examine general questions and problems of implementation of the Regulations
    adopted under Art. 51 of the Treaty; (b) formulate opinions for the Administrative Commission
    and proposals for revision. -/
def advisoryMayAct83 (r : AdministrativeCommission.Requester) : Bool :=
  AdministrativeCommission.advisoryMayAct r

/-- Art. 83: a Member State acting alone cannot seize the Advisory Committee. -/
theorem memberState_cannot_seize : advisoryMayAct83 .memberState = false := rfl

/-! ## Cooperation (Art. 84) -/

/-- Art. 84(1): what the competent authorities communicate to each other: (a) measures taken to
    implement the Regulation, (b) changes in their legislation likely to affect it. -/
inductive Communicated where
  | implementingMeasure
  | legislativeChange (affectsImplementation : Bool)
  | other
  deriving DecidableEq, Repr

/-- Art. 84(1): the communication is due. -/
def mustCommunicate : Communicated → Bool
  | .implementingMeasure => true
  | .legislativeChange a => a
  | .other => false

/-- Art. 84(2): administrative assistance is, as a rule, free of charge; the competent authorities
    may agree to certain expenses being reimbursed. The amount reimbursed for an expense. -/
def refund84 (agreedReimbursable : Bool) (amount : Nat) : Nat :=
  if agreedReimbursable then amount else 0

/-- Art. 84(2) against Art. 76(2) of 883/2004: without an agreement between the competent
    authorities nothing is reimbursed, even for an expense that the Administrative Commission
    would have classed as reimbursable above its limit under 883/2004. -/
theorem refund84_needs_agreement :
    refund84 false 5000 = 0 ∧
      CoordinationCooperation.assistanceRefund ⟨5000, true, 1000⟩ = 5000 := by
  decide

/-- Art. 84(3): authorities and institutions may communicate directly with one another and with
    the persons concerned or their representatives. -/
def mayCommunicateDirectly (_ : CoordinationCooperation.Actor) : Bool := true

/-- Art. 84(4): a claim or document may be rejected for its language only if it is not in an
    official language of another Member State (the institutions then use Art. 81(b),
    translations). -/
def mayRejectForLanguage84 (l : CoordinationCooperation.Language) : Bool :=
  !l.officialInAnotherState

/-- Art. 84(4) against Art. 76(7) of 883/2004: a document in an official language of another
    Member State that is not an official language of the Union institutions may not be rejected
    under 1408/71, but may be under 883/2004
    (`CoordinationCooperation.regional_language_unprotected`). -/
theorem language_wider :
    mayRejectForLanguage84 ⟨true, false⟩ = false ∧
      CoordinationCooperation.mayRejectForLanguage ⟨true, false⟩ = true := by
  decide

/-- Art. 84(4): whatever the language, 1408/71 never allows a rejection that 883/2004 forbids. -/
theorem language84_le (l : CoordinationCooperation.Language)
    (h : mayRejectForLanguage84 l = true) :
    CoordinationCooperation.mayRejectForLanguage l = true := by
  cases l with
  | mk o u => simp_all [mayRejectForLanguage84, CoordinationCooperation.mayRejectForLanguage]

/-- Art. 84(5)(a): the communication of personal data follows the data protection law of the
    Member State providing them; any subsequent transmission, storage, alteration and destruction
    that of the receiving Member State. The same rule as Art. 77(1) of 883/2004
    (`CoordinationCooperation.dataLaw`, reused). -/
def dataLaw84 (providing receiving : MemberState) : CoordinationCooperation.DataStage →
    MemberState :=
  CoordinationCooperation.dataLaw providing receiving

/-- Art. 84(5)(a): after the transmission, the receiving State's law governs. -/
theorem dataLaw84_receiving (p r : MemberState) :
    dataLaw84 p r .storage = r ∧ dataLaw84 p r .transmission = p := ⟨rfl, rfl⟩

/-- Art. 84(5)(b): personal data may be used for purposes other than social security only with
    the approval of the person concerned or under the other guarantees of national legislation.
    Art. 77 of 883/2004 has no such sentence (its para. 2 refers to Union data protection law). -/
def otherUseAllowed (socialSecurityPurpose consent nationalGuarantee : Bool) : Bool :=
  socialSecurityPurpose || consent || nationalGuarantee

/-! ## Relations between institutions and persons (Art. 84a) -/

/-- Art. 84a(1), first and second subparagraphs: the duties of the institutions (mutual
    information and cooperation, replies within a reasonable period with the information needed
    to exercise the rights). The reasonable period is not fixed by the text (input). -/
def institutionDutyMet (repliedWithinReasonablePeriod informationGiven : Bool) : Bool :=
  repliedWithinReasonablePeriod && informationGiven

/-- Art. 84a(1), third subparagraph, and (2): a measure for a person's failure to inform the
    institutions of the competent State and of the State of residence of a change in personal or
    family situation is allowed only if proportionate, equivalent to the domestic measure and
    not making the exercise of rights impossible or excessively difficult. The words are those of
    Art. 76(4), third subparagraph, and (5) of 883/2004; the rule and its assumption ("equivalent"
    read as no more severe) are reused (`CoordinationCooperation.measureAllowed`). -/
def measureAllowed84a (m : CoordinationCooperation.InformationMeasure) : Bool :=
  CoordinationCooperation.measureAllowed m

/-- Art. 84a(3): in difficulties that could jeopardise a person's rights, the institution of the
    competent State or of the State of residence contacts the institutions concerned; failing a
    solution within a reasonable period, the authorities concerned may call on the Administrative
    Commission. The words of Art. 76(6) of 883/2004 (`CoordinationCooperation.mayCallOnCommission`,
    reused). -/
def mayCallOnCommission84a (a : CoordinationCooperation.Actor)
    (d : CoordinationCooperation.Difficulty) : Bool :=
  CoordinationCooperation.mayCallOnCommission a d

/-- Art. 84a against Art. 76(4) to (6) of 883/2004: the same answers. -/
theorem art84a_eq_art76 (m : CoordinationCooperation.InformationMeasure)
    (a : CoordinationCooperation.Actor) (d : CoordinationCooperation.Difficulty) :
    measureAllowed84a m = CoordinationCooperation.measureAllowed m ∧
      mayCallOnCommission84a a d = CoordinationCooperation.mayCallOnCommission a d := ⟨rfl, rfl⟩

/-- Art. 84a(2): a measure harsher than the domestic one is never allowed. -/
theorem art84a_harsher (m : CoordinationCooperation.InformationMeasure)
    (h : m.domesticSeverity < m.severity) : measureAllowed84a m = false :=
  CoordinationCooperation.harsher_than_domestic m h

/-- Art. 84a(3): the person concerned does not call on the Administrative Commission. -/
theorem art84a_person (d : CoordinationCooperation.Difficulty) :
    mayCallOnCommission84a .person d = false := rfl

/-! ## Exemptions and electronic messages (Art. 85) -/

/-- Art. 85(1): the exemption or reduction of taxes, stamp duty, notarial or registration fees for
    documents required by a Member State's own legislation extends to similar documents required
    by another Member State's legislation or by the Regulation. The rule of Art. 80(1) of
    883/2004 (`CoordinationCooperation.certificateFee`, reused). -/
def fee85 (r : CoordinationCooperation.RequiredUnder) (ordinaryFee domesticFee : Nat) : Nat :=
  CoordinationCooperation.certificateFee r ordinaryFee domesticFee

/-- Art. 85(1): never more than for the domestic document. -/
theorem fee85_le_domestic (r : CoordinationCooperation.RequiredUnder) (o d : Nat) :
    fee85 r o d ≤ d := by
  simp only [fee85, CoordinationCooperation.certificateFee]
  exact Nat.min_le_right o d

/-- Art. 85(2): no authentication by diplomatic or consular authorities, as under Art. 80(2) of
    883/2004. -/
def authentication85 (r : CoordinationCooperation.RequiredUnder) : Bool :=
  CoordinationCooperation.consularAuthenticationRequired r

/-- Art. 85(3): an electronic message sent in conformity with the Regulation and the implementing
    Regulation may not be rejected for having been received electronically once the receiving
    institution has declared that it can receive such messages; it is valid if the system has the
    safeguards and the information can be reproduced legibly; its reproduction is presumed
    accurate unless proved otherwise. The rules of Art. 78(3) and (4) of 883/2004
    (`CoordinationCooperation.ElectronicDocument`, reused). -/
def mayRejectElectronic85 (d : CoordinationCooperation.ElectronicDocument) : Bool :=
  d.mayRejectAsElectronic

/-- Art. 85(3): a conforming message to an institution that has declared its ability may not be
    rejected as electronic. -/
theorem electronic_accepted (d : CoordinationCooperation.ElectronicDocument)
    (hc : d.inConformity = true) (hd : d.receiverDeclared = true) :
    mayRejectElectronic85 d = false := by
  simp [mayRejectElectronic85, CoordinationCooperation.ElectronicDocument.mayRejectAsElectronic,
    hc, hd]

/-! ## Claims submitted in another Member State (Art. 86) -/

/-- Art. 86(1): a claim, declaration or appeal submitted within the period to a corresponding
    body of another Member State is admissible, forwarded without delay, and its date at that body
    is its date of submission. The words of Art. 81 of 883/2004
    (`CoordinationCooperation.Submission`, reused); the period is set by the legislation of the
    first Member State (input). -/
def admissible86 (s : CoordinationCooperation.Submission) : Bool := s.admissible

/-- Art. 86(1): submitted in time abroad, admissible however late it is forwarded. -/
theorem art86_in_time (s : CoordinationCooperation.Submission) (hc : s.corresponding = true)
    (h : s.submitted ≤ s.deadline) (d : Date) :
    admissible86 { s with forwarded := d } = true :=
  CoordinationCooperation.in_time_abroad _ hc h

/-- Art. 86(2): a claim for family benefits made, by a person entitled to do so, in a Member State
    that is not competent by priority right. -/
structure FamilyClaim where
  /-- The date of the first application. -/
  firstSubmitted : Date
  /-- The date of notification of the rejection of the first application, or of the cessation of
      payment of benefits in the first Member State. -/
  rejectionOrCessation : Date
  /-- The date of the new application in the Member State competent by priority right, if any. -/
  secondSubmitted : Option Date
  /-- The new application is made by a person entitled to do so under the legislation of that
      State. -/
  secondByEntitled : Bool := true
  deriving DecidableEq, Repr

/-- Art. 86(2): the end of the one-year period for the new application (Regulation 1182/71,
    Art. 3, with the public holidays `hol`). -/
def secondDeadline (hol : List Date) (c : FamilyClaim) : Date :=
  Reg1182_71.periodEndDate hol c.rejectionOrCessation (.years 1)

/-- Art. 86(2): the date of the claim to the institution competent by priority right: the date of
    the first application if the new application is made in time by an entitled person,
    otherwise the date of the new application (reading: the text says only when the first date
    counts); `none` without a new application. -/
def claimDate86 (hol : List Date) (c : FamilyClaim) : Option Date :=
  match c.secondSubmitted with
  | none => none
  | some s =>
    if c.secondByEntitled && decide (s ≤ secondDeadline hol c) then some c.firstSubmitted
    else some s

/-- Art. 86(2): a new application in time keeps the date of the first. -/
theorem first_date_kept (hol : List Date) (c : FamilyClaim) (s : Date)
    (hs : c.secondSubmitted = some s) (he : c.secondByEntitled = true)
    (ht : s ≤ secondDeadline hol c) : claimDate86 hol c = some c.firstSubmitted := by
  simp [claimDate86, hs, he, ht]

/-- Art. 86(2) against Art. 68(3) of 883/2004: under 883/2004 the first institution forwards the
    application and its date is always the date of the claim to the institution with priority
    (`FamilyBenefits.claimDate_preserved`); under 1408/71 the date is lost if the new application
    comes 13 months after the rejection, and there is no claim at all without a new
    application. -/
theorem art86_2_vs_68_3 :
    claimDate86 [] ⟨⟨2005, 1, 10⟩, ⟨2005, 3, 1⟩, some ⟨2006, 4, 3⟩, true⟩ = some ⟨2006, 4, 3⟩ ∧
      claimDate86 [] ⟨⟨2005, 1, 10⟩, ⟨2005, 3, 1⟩, none, true⟩ = none ∧
      ∀ (o : FamilyBenefits.Overlap) (a : FamilyBenefits.Application) (h : FamilyBenefits.Handling),
        FamilyBenefits.handle o a = some h → h.claimDate = a.submitted :=
  ⟨by decide, by decide, FamilyBenefits.claimDate_preserved⟩

/-! ## Medical examinations, transfers, Annex VI (Arts. 87 to 89) -/

/-- Art. 87(1): a medical examination provided for by the legislation of the competent State may
    be carried out, at its institution's request, by the institution of the place of stay or
    residence (the procedure of Art. 115 of Regulation 574/72 is in
    `OldImplementingFinalProvisions.art115`). Art. 87(2): it is considered as carried out in the
    territory of the competent State. The State where the examination counts as made. -/
def examinationDeemedIn (competent _placeOfStayOrResidence : MemberState) : MemberState :=
  competent

/-- Art. 87(2): a requirement of the competent legislation that the examination take place on its
    territory is met by an examination abroad. Art. 82 of 883/2004 does not repeat this
    paragraph. -/
theorem deemed_competent (c s : MemberState) : examinationDeemedIn c s = c := rfl

/-- Art. 88: the basis of a transfer of money between two Member States. -/
inductive TransferBasis where
  /-- The relevant agreements in force between them at the time of transfer. -/
  | agreement
  /-- Failing agreements: the measures fixed by mutual agreement of their competent authorities
      or of the authorities responsible for international payments. -/
  | mutualAgreement
  deriving DecidableEq, Repr

/-- Art. 88: the agreements in force at the time of the transfer govern; otherwise the measures
    agreed by the authorities. -/
def transferBasis (agreementInForceAtTransfer : Bool) : TransferBasis :=
  if agreementInForceAtTransfer then .agreement else .mutualAgreement

/-- Art. 89: whether a State has a heading in Annex VI (special procedures for applying the
    legislations of certain Member States) in the consolidated text: every Member State of 2008
    (headings A. Belgium to Z. Sweden, and AA. United Kingdom, which has no `MemberState`
    counterpart). Croatia joined in 2013; Iceland, Liechtenstein, Norway and Switzerland are not
    Member States, and their adaptations under the EEA and Swiss Agreements are not in the
    text. The content of each heading is an input, except Luxembourg, point 1. -/
def annexVIHeading : MemberState → Bool
  | .HR | .IS | .LI | .NO | .CH => false
  | _ => true

/-- Art. 89: 26 of the States of the model have a heading. -/
theorem annexVI_headings :
    ([MemberState.AT, .BE, .BG, .HR, .CY, .CZ, .DK, .EE, .FI, .FR, .DE, .EL, .HU, .IE, .IT, .LV,
      .LT, .LU, .MT, .NL, .PL, .PT, .RO, .SK, .SI, .ES, .SE, .IS, .LI, .NO, .CH].filter
        annexVIHeading).length = 26 := by
  decide

/-- Annex VI, Luxembourg, point 1: 1 January 1946. -/
def luxembourg1946 : Date := ⟨1946, 1, 1⟩

/-- Annex VI, Luxembourg, point 1: the cut-off date: 1 January 1946, or an earlier date stipulated
    by a bilateral convention, the earliest where several conventions apply. -/
def luxembourgCutoff : List Date → Date
  | [] => luxembourg1946
  | d :: ds => let c := luxembourgCutoff ds; if d < c then d else c

/-- Annex VI, Luxembourg, point 1 (an exception to Art. 94(2), "notwithstanding"): periods of
    insurance under Luxembourg pensions legislation before the cut-off are taken into account only
    if the person has completed six months of insurance under the Luxembourg scheme after that
    date; periods completed under the legislation of other Member States are not affected.
    Periods are split at the cut-off by the input. The months counted. Annex XI of 883/2004 (text
    `02004R0883-20261101`) has no Luxembourg heading, so the rule has no counterpart there. -/
def luxembourgMonths (cutoff : Date) (ps : List CoordinationPrinciples.DatedPeriod)
    (monthsAfterCutoff : Nat) : Nat :=
  total (ps.map fun p =>
    if p.state != .LU || cutoff ≤ p.start || decide (6 ≤ monthsAfterCutoff) then p.months
    else 0)

/-- Annex VI, Luxembourg, point 1: never more than Art. 94(2) counts. -/
theorem luxembourgMonths_le (c : Date) (ps : List CoordinationPrinciples.DatedPeriod) (m : Nat) :
    luxembourgMonths c ps m ≤ CoordinationPrinciples.countedMonths ps := by
  induction ps with
  | nil => simp [luxembourgMonths, total, CoordinationPrinciples.countedMonths]
  | cons p ps ih =>
    simp only [luxembourgMonths, List.map_cons, total, CoordinationPrinciples.countedMonths] at ih ⊢
    split <;> omega

/-- Annex VI, Luxembourg, point 1: with six months of insurance after the cut-off, every period
    counts, as under Art. 94(2). -/
theorem luxembourg_six_months (c : Date) (ps : List CoordinationPrinciples.DatedPeriod) (m : Nat)
    (h : 6 ≤ m) : luxembourgMonths c ps m = CoordinationPrinciples.countedMonths ps := by
  induction ps with
  | nil => simp [luxembourgMonths, total, CoordinationPrinciples.countedMonths]
  | cons p ps ih =>
    simp only [luxembourgMonths, List.map_cons, total, CoordinationPrinciples.countedMonths] at ih ⊢
    rw [ih]
    simp [h]

/-! ## Contributions and third parties (Arts. 91 to 93) -/

/-- Art. 91: the contribution rate (or amount) an employer is bound to pay, where its place of
    business or registered office is in another Member State than the competent State:
    `foreignRate` is what the national rule would require, `domesticRate` what an employer
    established in the competent State pays. The employer is not bound to pay more. -/
def contribution91 (domesticRate foreignRate : Nat) : Nat := min domesticRate foreignRate

/-- Art. 91: never more than a domestic employer. -/
theorem contribution91_le (d f : Nat) : contribution91 d f ≤ d := Nat.min_le_left d f

/-- Art. 92(1): the kinds of claim that may be collected in another Member State with the
    procedure, guarantees and privileges of that State: contributions only. -/
def covered92 : CoordinationCooperation.ClaimKind → Bool
  | .contributions => true
  | .charges | .undueBenefits => false

/-- Art. 92(1): whether a claim of an institution of another Member State has the privileges of
    the same claim of the host State's own institution (`hp`, input): `some` for contributions;
    `none` where the Regulation says nothing and national law decides (assumption: the
    "guarantees and privileges applicable to the collection" include the rank in enforcement or
    insolvency proceedings). -/
def privilege92 (hp : CoordinationCooperation.ClaimKind → Bool)
    (k : CoordinationCooperation.ClaimKind) : Option Bool :=
  if covered92 k then some (hp k) else none

/-- Art. 92 against Art. 84 of 883/2004: for contributions both give the host State's privileges;
    for benefits not due, Art. 84(3) of 883/2004 does (`CoordinationCooperation.privileged`), Art.
    92 of 1408/71 gives nothing. -/
theorem art92_narrower (hp : CoordinationCooperation.ClaimKind → Bool) (s : MemberState)
    (a : Nat) :
    privilege92 hp .contributions =
        some (CoordinationCooperation.privileged hp ⟨.foreignInstitution s, .contributions, a⟩) ∧
      privilege92 hp .undueBenefits = none ∧
      CoordinationCooperation.privileged hp ⟨.foreignInstitution s, .undueBenefits, a⟩ =
        hp .undueBenefits :=
  ⟨rfl, rfl, rfl⟩

/-- Art. 92(2): the procedure is governed by the implementing Regulation or by agreements between
    Member States, which may cover enforcement. Whether an enforceable decision of another Member
    State is enforced therefore depends on them (`provided`, input); Art. 84(2) of 883/2004
    requires it (`CoordinationCooperation.enforceable`). -/
def enforced92 (provided : Bool) : Bool := provided

/-- Art. 93(1) and (2): what the institution responsible for benefits recovers from a liable third
    party for an injury resulting from events in another Member State. The words are those of
    Art. 85(1) and (2) of 883/2004, and DAK and Kordel interpret Art. 93(1) itself; the rule is
    reused (`CoordinationCooperation.Injury.recovery`). -/
def recovery93 (i : CoordinationCooperation.Injury) : Option Nat := i.recovery

/-- Art. 93(1), Kordel point 2: never more than the victim could claim under the law of the State
    of the injury. -/
theorem recovery93_le (i : CoordinationCooperation.Injury) (r : Nat) (h : recovery93 i = some r) :
    r ≤ i.liability :=
  CoordinationCooperation.recovery_le_liability i r h

/-- Art. 93(3): an injury in a relation where reimbursement between institutions may be waived. -/
structure Waiver93 where
  competent : MemberState
  residenceOrStay : MemberState
  injuryState : MemberState
  /-- An agreement to waive reimbursement under Art. 36(3) and/or Art. 63(3). -/
  waiverAgreement : Bool
  /-- Reimbursement does not depend on the amount of benefits actually provided (for example lump
      sums); relevant under Art. 85(3) of 883/2004 only. -/
  fixedReimbursement : Bool
  /-- The benefit is covered by the waiver (or by the fixed reimbursement). -/
  covered : Bool
  /-- The institution of the place of stay or residence awarded the benefit. -/
  accordedByResidence : Bool
  deriving DecidableEq, Repr

/-- The case of Art. 85(3) of 883/2004, with or without the fixed reimbursement. -/
def Waiver93.toCase (w : Waiver93) (fixedCounts : Bool) : CoordinationCooperation.WaiverCase :=
  { competent := w.competent, residenceOrStay := w.residenceOrStay, injuryState := w.injuryState,
    waiverOrFixed := w.waiverAgreement || (fixedCounts && w.fixedReimbursement),
    covered := w.covered, accordedByResidence := w.accordedByResidence }

/-- Art. 93(3): the Member State whose institution exercises the right against the third party:
    the institution of stay or residence for benefits it awarded, covered by a waiver agreement,
    for an injury in its territory (deemed insurer and debtor institution); otherwise the competent
    institution (para. 3(c) and paras 1 and 2). The rule of Art. 85(3) of 883/2004 restricted to
    waiver agreements (`CoordinationCooperation.WaiverCase.rightHolder`, reused). -/
def rightHolder93 (w : Waiver93) : MemberState := (w.toCase false).rightHolder

/-- Art. 85(3) of 883/2004 for the same case. -/
def rightHolder85 (w : Waiver93) : MemberState := (w.toCase true).rightHolder

/-- Art. 93(3) against Art. 85(3) of 883/2004: with a lump-sum reimbursement and no waiver
    agreement, the institution of residence acts under 883/2004, the competent institution under
    1408/71. -/
theorem art93_3_vs_85_3 :
    let w : Waiver93 := ⟨.DE, .FR, .FR, false, true, true, true⟩
    rightHolder93 w = .DE ∧ rightHolder85 w = .FR := by
  decide

/-- Art. 93(3): with a waiver agreement both Regulations give the same holder. -/
theorem art93_3_waiver (w : Waiver93) (h : w.waiverAgreement = true) :
    rightHolder93 w = rightHolder85 w := by
  simp [rightHolder93, rightHolder85, Waiver93.toCase, h]

/-! ## Transitional provisions: the common engine (Arts. 94 to 95f) -/

/-- The transitional articles that follow the pattern "no right before, periods and contingencies
    before count, award or review on application, two years". -/
inductive Transitional where
  /-- Art. 94: employed persons. -/
  | art94
  /-- Art. 95: self-employed persons (Regulation (EEC) No 1390/81). -/
  | art95
  /-- Art. 95a: Regulation (EEC) No 1248/92. -/
  | art95a
  /-- Art. 95b: Regulation (EEC) No 1247/92 (special non-contributory benefits). -/
  | art95b
  /-- Art. 95c: Regulation (EC) No 1606/98 (special schemes for civil servants). -/
  | art95c
  /-- Art. 95d: students (Regulation (EC) No 307/1999). -/
  | art95d
  /-- Art. 95e: Regulation (EC) No 1399/1999 (orphans). -/
  | art95e
  /-- Art. 95f: Annex II, section I, Germany and Austria, as amended by Regulation (EC)
      No 647/2005. -/
  | art95f
  deriving DecidableEq, Repr

/-- The date each article names: Art. 94: 1 October 1972; Art. 95: 1 July 1982; Arts. 95a and
    95b: 1 June 1992; Art. 95c: 25 October 1998; Art. 95d: 1 May 1999; Art. 95e: 1 September
    1999; Art. 95f: 1 January 2005. -/
def baseDate : Transitional → Date
  | .art94 => ⟨1972, 10, 1⟩
  | .art95 => ⟨1982, 7, 1⟩
  | .art95a | .art95b => ⟨1992, 6, 1⟩
  | .art95c => ⟨1998, 10, 25⟩
  | .art95d => ⟨1999, 5, 1⟩
  | .art95e => ⟨1999, 9, 1⟩
  | .art95f => ⟨2005, 1, 1⟩

/-- Arts. 94 and 95 name the dates of Arts. 118 and 119 of Regulation 574/72. -/
theorem baseDates_574 :
    baseDate .art94 = OldImplementingFinalProvisions.employedDate ∧
      baseDate .art95 = OldImplementingFinalProvisions.selfEmployedDate := ⟨rfl, rfl⟩

/-- Where Arts. 94 and 95 are applied. -/
inductive Territory where
  /-- A Member State to which the date of the article applies. -/
  | original
  /-- A Member State, or part of its territory, where the Regulation applied from a later date
      (input: accessions are not modelled). -/
  | later (application : Date)
  /-- Arts. 94(6) and (7) and 95(6) and (7), second subparagraphs: the territories that became
      part of Germany on 3 October 1990, with the date of application there (input). -/
  | newLaender (application : Date)
  deriving DecidableEq, Repr

/-- 1 June 1992, the date from which the two years run in the territories that became part of
    Germany on 3 October 1990. -/
def june1992 : Date := ⟨1992, 6, 1⟩

/-- The date of application in the territory: for Arts. 94 and 95, the later date where there is
    one; for Arts. 95a to 95f, the date of the article (assumption). -/
def applicationDate (t : Transitional) (terr : Territory) : Date :=
  match t, terr with
  | .art94, .later a | .art94, .newLaender a | .art95, .later a | .art95, .newLaender a => a
  | t, _ => baseDate t

/-- The date from which the two years run: 1 June 1992 in the territories that became part of
    Germany on 3 October 1990, otherwise the date of application. -/
def deadlineStart (t : Transitional) (terr : Territory) : Date :=
  match t, terr with
  | .art94, .newLaender _ | .art95, .newLaender _ => june1992
  | t, terr => applicationDate t terr

/-- Arts. 94(1) and (3), 95(1) and (3), 95a(1) and (3), 95b(1) and (3), 95c(1) and (3), 95d(1)
    and (3), 95f(1) and (3): no right for a period before the date of application, but a right
    even for a contingency before it: the date from which the right exists
    (`CoordinationPrinciples.rightsFrom`, the rule of Art. 87(1) and (3) of 883/2004). -/
def rightsFrom (t : Transitional) (terr : Territory) (contingency : Date) : Date :=
  CoordinationPrinciples.rightsFrom (applicationDate t terr) contingency

/-- Arts. 94(3) and 95(3): a contingency before the date gives a right from the date. -/
theorem contingency_before (t : Transitional) (terr : Territory) (c : Date)
    (h : c < applicationDate t terr) : rightsFrom t terr c = applicationDate t terr :=
  CoordinationPrinciples.contingency_before _ _ h

/-- Arts. 94(1) and 95(1): never a right for a period before the date. -/
theorem rightsFrom_ge (t : Transitional) (terr : Territory) (c : Date) :
    applicationDate t terr ≤ rightsFrom t terr c :=
  CoordinationPrinciples.rightsFrom_ge _ _

/-- Arts. 94(4), 95(4), 95b(4), 95c(4), 95d(4) and 95f(4): the ground on which a benefit was not
    awarded or was suspended. -/
inductive Ground where
  | nationality
  | residence
  deriving DecidableEq, Repr

/-- What a request under the transitional articles concerns. -/
inductive Prior where
  /-- Para. 4: a benefit not awarded on the ground given. -/
  | notAwarded (g : Ground)
  /-- Para. 4: a benefit suspended on the ground given. -/
  | suspended (g : Ground)
  /-- Arts. 94(5), 95(5), 95a(4), 95b(5), 95c(5) and 95f(5): a pension awarded before the date,
      to be reviewed. -/
  | pensionAwarded
  /-- Arts. 94(5), 95(5), 95c(5) and 95f(5): the other benefits of Art. 78 (pensioners'
      children and orphans), to be reviewed. -/
  | art78Benefit
  /-- Art. 95c(5): the benefits of Art. 79a (orphans, special schemes for civil servants). -/
  | art79aBenefit
  /-- Art. 95e(3): the rights of an orphan whose parent died before 1 September 1999. -/
  | orphanParentDiedBefore
  | other
  deriving DecidableEq, Repr

/-- A request by the person concerned. -/
structure Request where
  prior : Prior
  /-- Para. 4: the rights previously determined gave rise to a lump-sum payment. -/
  lumpSum : Bool := false
  /-- The date of the request. -/
  lodged : Date
  /-- An earlier date of effect under more favourable provisions of the legislation of a Member
      State (Arts. 94(7) and 95(7) and the parallel paragraphs). -/
  nationalEarlier : Option Date := none
  deriving DecidableEq, Repr

/-- Para. 4: whether the article provides for the award or resumption of a benefit withheld on
    the ground given: Arts. 94, 95, 95c, 95d and 95f for nationality and residence; Art. 95b(4)
    for nationality only (residence is dealt with by Art. 95b(9) and (10)); Arts. 95a and 95e
    have no such paragraph. -/
def opensAward : Transitional → Ground → Bool
  | .art94, _ | .art95, _ | .art95c, _ | .art95d, _ | .art95f, _ => true
  | .art95b, g => g == .nationality
  | .art95a, _ | .art95e, _ => false

/-- The review paragraphs: Arts. 94(5), 95(5), 95a(4), 95b(5), 95c(5) and 95f(5) for pensions,
    with the benefits of Art. 78 under Arts. 94, 95, 95c and 95f, and those of Art. 79a under
    Art. 95c; Art. 95e(3) for orphans; Art. 95d has none. -/
def opensReview : Transitional → Prior → Bool
  | .art94, .pensionAwarded | .art95, .pensionAwarded | .art95a, .pensionAwarded
  | .art95b, .pensionAwarded | .art95c, .pensionAwarded | .art95f, .pensionAwarded => true
  | .art94, .art78Benefit | .art95, .art78Benefit | .art95c, .art78Benefit
  | .art95f, .art78Benefit => true
  | .art95c, .art79aBenefit => true
  | .art95e, .orphanParentDiedBefore => true
  | _, _ => false

/-- Whether the request opens an award, a resumption or a review under the article. -/
def Request.eligible (t : Transitional) (r : Request) : Bool :=
  match r.prior with
  | .notAwarded g | .suspended g => opensAward t g && !r.lumpSum
  | p => opensReview t p

/-- The request in the terms of Art. 87(4) to (7) of 883/2004. -/
def Request.toArt87 (r : Request) : CoordinationPrinciples.Request :=
  { prior := match r.prior with
      | .notAwarded _ => .notAwarded
      | .suspended _ => .suspended
      | .pensionAwarded => .pensionProvided
      | _ => .other,
    lumpSum := r.lumpSum, lodged := r.lodged, nationalEarlier := r.nationalEarlier }

/-- Arts. 94(6) and (7), 95(6) and (7), 95a(5) and (6), 95b(6) and (7), 95c(6) and (7), 95d(5)
    and (6), 95e(4) and (5), 95f(6) and (7): the effect of a request. Within two years of the
    date (Regulation 1182/71): from the date of application, without forfeiture or limitation;
    later: from the date of the request, or an earlier date under more favourable national
    provisions, never before the date of application, rights forfeited or time-barred being
    lost. `none`: the request opens nothing under the article. -/
def effect (hol : List Date) (t : Transitional) (terr : Territory) (r : Request) :
    Option CoordinationPrinciples.Effect :=
  if !r.eligible t then none
  else if decide (r.lodged.toDays ≤
      (CoordinationPrinciples.requestDeadline hol (deadlineStart t terr)).toDays) then
    some ⟨applicationDate t terr, false⟩
  else some ⟨CoordinationPrinciples.lateFrom (applicationDate t terr) r.toArt87, true⟩

/-- The articles whose paragraphs 4 to 7 are those of Art. 87(4) to (7) of 883/2004. -/
def Transitional.likeArt87 : Transitional → Bool
  | .art94 | .art95 | .art95c | .art95f => true
  | _ => false

/-- The requests that Art. 87(4) and (5) of 883/2004 also knows. -/
def Prior.inArt87 : Prior → Bool
  | .notAwarded _ | .suspended _ | .pensionAwarded => true
  | _ => false

/-- The territory is not one of those that became part of Germany on 3 October 1990. -/
def Territory.usual : Territory → Bool
  | .newLaender _ => false
  | _ => true

/-- Arts. 94, 95, 95c and 95f against Art. 87(4) to (7) of 883/2004: for a benefit withheld for
    nationality or residence or a pension to be reviewed, outside the territories that became part
    of Germany in 1990, the same effect with the date of application of the article in place of
    that of 883/2004. -/
theorem same_as_art87 (hol : List Date) (t : Transitional) (terr : Territory) (r : Request)
    (ht : t.likeArt87 = true) (hterr : terr.usual = true) (hp : r.prior.inArt87 = true) :
    effect hol t terr r = CoordinationPrinciples.effect hol (applicationDate t terr) r.toArt87 := by
  have hd : deadlineStart t terr = applicationDate t terr := by
    cases t <;> cases terr <;> simp_all [Transitional.likeArt87, Territory.usual, deadlineStart]
  have he : r.eligible t = r.toArt87.eligible := by
    obtain ⟨p, l, d, n⟩ := r
    cases t <;> cases p <;> simp_all [Transitional.likeArt87, Prior.inArt87, Request.eligible,
      Request.toArt87, CoordinationPrinciples.Request.eligible, opensAward, opensReview]
  simp only [effect, CoordinationPrinciples.effect, CoordinationPrinciples.Request.timely, hd, he]
  rfl

/-- The review of a pension under Arts. 94(5) to (7), 95(5) to (7), 95c(5) to (7) and 95f(5) to
    (7) gives the date of effect and the forfeiture rule of `OldPensionCoordination.reviewEffect`
    (Art. 87(5) to (7) of 883/2004 as modelled with Regulation 1408/71), with the date of the
    article. -/
theorem review_eq_reviewEffect (hol : List Date) (t : Transitional) (terr : Territory)
    (r : Request) (ht : t.likeArt87 = true) (hterr : terr.usual = true)
    (hp : r.prior = .pensionAwarded) :
    (effect hol t terr r).map (fun e => (e.from_, e.forfeitureMayApply)) =
      (OldPensionCoordination.reviewEffect hol (applicationDate t terr)
        ⟨true, r.lodged, r.nationalEarlier⟩).map (fun e => (e.acquiredFrom, e.forfeitureMayApply))
    := by
  rw [same_as_art87 hol t terr r ht hterr (by simp [hp, Prior.inArt87])]
  obtain ⟨p, l, d, n⟩ := r
  simp only at hp
  subst hp
  simp only [CoordinationPrinciples.effect, CoordinationPrinciples.Request.eligible,
    Request.toArt87, OldPensionCoordination.reviewEffect, CoordinationPrinciples.Request.timely,
    CoordinationPrinciples.requestDeadline, OldPensionCoordination.reviewDeadline]
  by_cases h : d.toDays ≤ (Reg1182_71.periodEndDate hol (applicationDate t terr) (.years 2)).toDays
  · simp [h]
  · simp only [h, Bool.not_true, Bool.false_eq_true, ↓reduceIte, decide_false, Option.map_some]
    unfold CoordinationPrinciples.lateFrom OldPensionCoordination.lateReviewFrom
      CoordinationPrinciples.rightsFrom
    cases n with
    | none => rfl
    | some e => simp only

/-- An eligible request always has an effect. -/
theorem effect_isSome (hol : List Date) (t : Transitional) (terr : Territory) (r : Request)
    (h : r.eligible t = true) : (effect hol t terr r).isSome = true := by
  simp only [effect, h, Bool.not_true, Bool.false_eq_true, ↓reduceIte]
  split <;> rfl

/-- The same under Art. 87 of 883/2004. -/
theorem art87_isSome (hol : List Date) (a : Date) (r : CoordinationPrinciples.Request)
    (h : r.eligible = true) : (CoordinationPrinciples.effect hol a r).isSome = true := by
  simp only [CoordinationPrinciples.effect, h, Bool.not_true, Bool.false_eq_true, ↓reduceIte]
  split <;> rfl

/-- Art. 95a: no award or resumption paragraph. A benefit suspended for residence, for which
    Art. 87 of 883/2004 (and Art. 94) open a request, opens nothing under Art. 95a. -/
theorem art95a_no_award (hol : List Date) :
    let r : Request := ⟨.suspended .residence, false, ⟨1993, 3, 1⟩, none⟩
    effect hol .art95a .original r = none ∧ (effect hol .art94 .original r).isSome = true ∧
      (CoordinationPrinciples.effect hol (baseDate .art95a) r.toArt87).isSome = true :=
  ⟨by simp [effect, Request.eligible, opensAward],
    effect_isSome _ _ _ _ (by decide), art87_isSome _ _ _ (by decide)⟩

/-- Art. 95b(4): a special non-contributory benefit withheld for residence is not awarded under
    para. 4 (only nationality is named there); for nationality it is. -/
theorem art95b_nationality_only (hol : List Date) (d : Date) :
    effect hol .art95b .original ⟨.notAwarded .residence, false, d, none⟩ = none ∧
      (effect hol .art95b .original ⟨.notAwarded .nationality, false, d, none⟩).isSome = true :=
  ⟨by simp [effect, Request.eligible, opensAward], effect_isSome _ _ _ _ (by rfl)⟩

/-- Art. 95d: no review paragraph; a pension review opens nothing, unlike Art. 87(5) of
    883/2004. -/
theorem art95d_no_review (hol : List Date) (d : Date) :
    effect hol .art95d .original ⟨.pensionAwarded, false, d, none⟩ = none ∧
      (CoordinationPrinciples.effect hol (baseDate .art95d)
        (Request.toArt87 ⟨.pensionAwarded, false, d, none⟩)).isSome = true :=
  ⟨by simp [effect, Request.eligible, opensReview], art87_isSome _ _ _ rfl⟩

/-- Para. 4 of each article: a lump-sum payment of the earlier rights excludes the award or
    resumption. -/
theorem lumpSum_excluded (hol : List Date) (t : Transitional) (terr : Territory) (g : Ground)
    (d : Date) (n : Option Date) :
    effect hol t terr ⟨.notAwarded g, true, d, n⟩ = none := by
  simp [effect, Request.eligible]

/-- The two-year time limit of each article: a request within two years has effect from the date
    of application, without forfeiture or limitation. -/
theorem timely (hol : List Date) (t : Transitional) (terr : Territory) (r : Request)
    (he : r.eligible t = true)
    (h : r.lodged.toDays ≤
      (CoordinationPrinciples.requestDeadline hol (deadlineStart t terr)).toDays) :
    effect hol t terr r = some ⟨applicationDate t terr, false⟩ := by
  simp [effect, he, h]

/-- Arts. 94(6) and 95(6), second subparagraphs: in the territories that became part of Germany
    on 3 October 1990, a request on 1 March 1994 is in time (two years from 1 June 1992), and the
    rights have effect from the date of application there; the same request would be late with
    two years from the date of application of the Regulation (here an illustrative 1 January
    1991). -/
theorem newLaender_from_1992 :
    let r : Request := ⟨.pensionAwarded, false, ⟨1994, 3, 1⟩, none⟩
    effect [] .art94 (.newLaender ⟨1991, 1, 1⟩) r = some ⟨⟨1991, 1, 1⟩, false⟩ ∧
      effect [] .art94 (.later ⟨1991, 1, 1⟩) r = some ⟨⟨1994, 3, 1⟩, true⟩ ∧
      deadlineStart .art95 (.newLaender ⟨1991, 1, 1⟩) = june1992 := by
  decide

/-- Art. 94(2) with Kauer: periods completed in another Member State before the date of
    application count as periods completed at home do. A rule counting only the periods from the
    date of application for the foreign periods (`CoordinationPrinciples.monthsFrom`) never counts
    more, and counts less for a period before it. -/
def kauerRestricted (home : MemberState) (application : Date)
    (ps : List CoordinationPrinciples.DatedPeriod) : Nat :=
  CoordinationPrinciples.countedMonths (ps.filter (·.state == home)) +
    CoordinationPrinciples.monthsFrom application (ps.filter (·.state != home))

/-- Kauer: 48 months of child-raising in Belgium before 1 January 1994 (the date from which the
    Regulation applied to Austria under the EEA Agreement, para. 3 of the judgment) and 24 months
    in Austria afterwards: Art. 94(2) counts the 72 months, the restricted rule only 24. -/
theorem kauer :
    let ps : List CoordinationPrinciples.DatedPeriod :=
      [⟨.BE, ⟨1985, 1, 1⟩, 48⟩, ⟨.AT, ⟨1994, 1, 1⟩, 24⟩]
    CoordinationPrinciples.countedMonths ps = 72 ∧ kauerRestricted .AT ⟨1994, 1, 1⟩ ps = 24 := by
  decide

/-- Art. 94(3) with Duchon (point 2): for a contingency before the date of application, a
    condition of insurance at the time of the accident is met by insurance under the legislation
    of any Member State (`insuredStates`), not only of the State concerned. -/
def insuredAtAccident (insuredStates : List MemberState) : Bool := !insuredStates.isEmpty

/-- Duchon: a person insured in Germany only at the time of an accident before 1 January 1994
    (the entry into force of the Regulation in Austria, para. 3 of the judgment) satisfies the
    condition for the Austrian pension; a rule asking for Austrian insurance does not, and the
    right runs from the date of application (Art. 94(3)). -/
theorem duchon :
    insuredAtAccident [.DE] = true ∧ [MemberState.DE].contains .AT = false ∧
      rightsFrom .art94 (.later ⟨1994, 1, 1⟩) ⟨1980, 5, 1⟩ = ⟨1994, 1, 1⟩ := by
  decide

/-! ## Art. 94(8) to (10) -/

/-- Art. 94(8): for sclerogenic pneumoconiosis, Art. 57(5) (division of the cost among the States
    of exposure) applies to the cash benefits whose cost could not be divided before 1 October
    1972 for lack of agreement between the institutions. The division, reusing
    `OldAccidentsAtWork.art57Cost`; `none` if the cost was divided before that date. -/
def art94_8Cost (dividedBefore1972 : Bool) (designated : MemberState) (cost : Nat)
    (ps : List OldAccidentsAtWork.OldAgePeriods) : Option (List (MemberState × Nat)) :=
  if dividedBefore1972 then none
  else some (OldAccidentsAtWork.art57Cost .sclerogenicPneumoconiosis designated cost ps)

/-- Art. 94(9): one month of the French family allowances frozen on 15 November 1989. -/
structure FrenchMonth where
  /-- The allowances at the rates, within the limits and under the procedures of 15 November
      1989. -/
  frozen : Nat
  /-- The benefits due from 16 November 1989. -/
  current : Nat
  /-- The person is still subject to French legislation (interruptions of less than one month
      and periods of unemployment or sickness benefit are not counted: `interruptionCounts`). -/
  subject : Bool := true
  deriving DecidableEq, Repr

/-- Art. 94(9): an interruption of the subjection to French legislation counts only if it lasts
    one month or more and is not a period during which unemployment or sickness benefit is
    drawn. -/
def interruptionCounts (start end_ : Date) (benefitDrawn : Bool) : Bool :=
  !benefitDrawn && decide (start.addMonths 1 ≤ end_)

/-- Art. 94(9), "as long as": the two readings. -/
inductive FrenchReading where
  /-- The protection ends the first month the frozen amount no longer exceeds the current one or
      the person is no longer subject to French legislation (the default). -/
  | ends
  /-- Each month, the higher of the two amounts while subject to French legislation. -/
  | monthly
  deriving DecidableEq, Repr

/-- Art. 94(9): the amounts paid month by month, `kept` saying whether the protection still
    runs. -/
def frenchPaid (r : FrenchReading) : Bool → List FrenchMonth → List Nat
  | _, [] => []
  | kept, m :: ms =>
    let protectedNow := (kept || r == .monthly) && m.subject && decide (m.current < m.frozen)
    (if protectedNow then m.frozen else m.current) :: frenchPaid r protectedNow ms

/-- Art. 94(9): each month the person receives at least the benefits due from 16 November
    1989. -/
theorem frenchPaid_ge (r : FrenchReading) (k : Bool) (ms : List FrenchMonth) :
    ∀ x ∈ ms.zip (frenchPaid r k ms), x.1.current ≤ x.2 := by
  induction ms generalizing k with
  | nil => simp [frenchPaid]
  | cons m ms ih =>
    intro x hx
    simp only [frenchPaid, List.zip_cons_cons, List.mem_cons] at hx
    rcases hx with hx | hx
    · subst hx
      simp only
      split
      · rename_i hp
        simp only [Bool.and_eq_true, decide_eq_true_eq] at hp
        omega
      · exact Nat.le_refl _
    · exact ih _ x hx

/-- Art. 94(9): the two readings differ once the current amount has overtaken the frozen one and
    falls back. -/
theorem french_readings_differ :
    let ms : List FrenchMonth := [⟨100, 90, true⟩, ⟨100, 110, true⟩, ⟨100, 95, true⟩]
    frenchPaid .ends true ms = [100, 110, 95] ∧ frenchPaid .monthly true ms = [100, 110, 100] := by
  decide

/-- Art. 94(10), with Art. 3 of Regulation (EEC) No 2195/91 (OJ L 206, 29.7.1991): the provision
    inserted by that Regulation as Art. 45(8), numbered Art. 45(6) in the codified text of
    Regulation (EC) No 118/97 and in the consolidated text, entered into force on 29 July 1991,
    the day of publication. -/
def art45_6InForce : Date := ⟨1991, 7, 29⟩

/-- Art. 94(10): a pension awarded before that date may be reviewed at the request of the person
    concerned, subject to Art. 45(6). No time limit and no date of effect are set. -/
def review94_10 (awarded : Date) : Bool := decide (awarded < art45_6InForce)

/-! ## Art. 95b(8) to (11), Art. 95e and Art. 95g -/

/-- Art. 95b(8) and (9) with Partridge: a special non-contributory benefit remains payable to a
    person residing in another Member State than the competent State where it was awarded before
    1 June 1992 under Title III with Art. 10 (para. 8), or where it is a supplement to a pension
    whose conditions the person satisfied before 1 June 1992 and the application is made within
    five years from that date (para. 9). Otherwise Art. 10a governs exclusively, and the benefit
    is provided only in the State of residence. -/
structure SpecialBenefitCase where
  /-- Awarded before 1 June 1992 under Title III, Art. 10 applying (para. 8). -/
  awardedBefore1992 : Bool
  /-- A supplement to a pension (para. 9). -/
  supplementToPension : Bool
  /-- The date on which the person satisfied the conditions for the benefit. -/
  conditionsMet : Date
  /-- The date of the application. -/
  applied : Date
  deriving DecidableEq, Repr

/-- Art. 95b(9): the end of the five years from 1 June 1992 (Regulation 1182/71). -/
def fiveYears95b (hol : List Date) : Date := Reg1182_71.periodEndDate hol june1992 (.years 5)

/-- Art. 95b(8) and (9): the benefit is kept, or awarded, despite residence in another Member
    State. -/
def keptAbroad (hol : List Date) (c : SpecialBenefitCase) : Bool :=
  c.awardedBefore1992 ||
    (c.supplementToPension && decide (c.conditionsMet < june1992) &&
      decide (c.applied ≤ fiveYears95b hol))

/-- Partridge: a person who satisfied the conditions after 1 June 1992 cannot rely on the
    transitional provisions. -/
theorem partridge (hol : List Date) (c : SpecialBenefitCase) (ha : c.awardedBefore1992 = false)
    (hc : june1992 ≤ c.conditionsMet) : keptAbroad hol c = false := by
  have : ¬ c.conditionsMet < june1992 := fun h => absurd hc (Nat.not_le.mpr h)
  simp [keptAbroad, ha, this]

/-- Art. 95b(10): a supplement to a pension not awarded, or suspended, for residence in another
    Member State: the date of effect, notwithstanding para. 1: the date on which it should have
    been awarded, or the date of the suspension (`earlier`). The benefit is awarded or resumed
    from 1 June 1992 with that effect (assumption: arrears from that date are due). -/
def effect95b10 (earlier : Date) : Date := earlier

/-- Art. 95b(10): the effect may be before 1 June 1992, which paras 1 and 6 never allow
    (`rightsFrom` is never earlier than the date). -/
theorem art95b10_before :
    effect95b10 ⟨1990, 3, 1⟩ < june1992 ∧
      june1992 ≤ rightsFrom .art95b .original ⟨1990, 3, 1⟩ := by
  decide

/-- Art. 95b(11): where the State of residence grants a special non-contributory benefit under
    Art. 10a (`residence`) and another State under Art. 95b(1) to (10) (`transitional`), for the
    same period and person, the total is capped at the highest amount the person could claim
    under one of the legislations (`highest`). The division between the institutions is left to
    the Administrative Commission (para. 12, not modelled). -/
def aggregate95b (residence transitional highest : Nat) : Nat :=
  min (residence + transitional) highest

/-- Art. 95b(11): never more than the highest amount, and never less than the larger benefit when
    each is within its legislation's amount. -/
theorem aggregate95b_bounds (a b fa fb : Nat) (ha : a ≤ fa) (hb : b ≤ fb) :
    aggregate95b a b (max fa fb) ≤ max fa fb ∧ max a b ≤ aggregate95b a b (max fa fb) := by
  simp only [aggregate95b]
  constructor
  · exact Nat.min_le_right _ _
  · simp only [Nat.le_min, Nat.max_le]
    omega

/-- Art. 95e: the readings of "after" and "before" 1 September 1999. -/
inductive DeathReading where
  /-- A death on 1 September 1999 is under the new rules (the default). -/
  | inclusive
  /-- The literal text: neither para. 1 nor para. 3. -/
  | literal
  deriving DecidableEq, Repr

/-- Art. 95e(1) and (3): what governs an orphan's rights. -/
inductive OrphanRule where
  /-- Para. 1: Regulation 1399/1999 applies. -/
  | newRules
  /-- Para. 3: the rights may be reviewed on request (paras 4 and 5 for the effect). -/
  | reviewOnRequest
  /-- Neither paragraph. -/
  | neither
  deriving DecidableEq, Repr

/-- Art. 95e(1) and (3), by the date of death of the parent from whom the orphan derives rights. -/
def orphanRule (r : DeathReading) (death : Date) : OrphanRule :=
  if baseDate .art95e < death then .newRules
  else if death < baseDate .art95e then .reviewOnRequest
  else if r == .inclusive then .newRules else .neither

/-- Art. 95e: the two readings differ on 1 September 1999 only. -/
theorem art95e_gap :
    orphanRule .literal ⟨1999, 9, 1⟩ = .neither ∧ orphanRule .inclusive ⟨1999, 9, 1⟩ = .newRules ∧
      orphanRule .literal ⟨1999, 9, 2⟩ = .newRules ∧
      orphanRule .literal ⟨1999, 8, 31⟩ = .reviewOnRequest := by
  decide

/-- Art. 95g: 8 March 2001, the date of the judgment in Jauch. -/
def jauchDate : Date := ⟨2001, 3, 8⟩

/-- Art. 95g: for an application for the Austrian care allowance made not later than 8 March 2001
    on the basis of Art. 10a(3), Art. 10a(3) continues to apply as long as the beneficiary
    continues to reside in Austria after that date. -/
def art10a3Kept (applied : Date) (stillResidesInAustria : Bool) : Bool :=
  decide (applied ≤ jauchDate) && stillResidesInAustria

/-- Art. 95g: an application on the day of the judgment is covered; one on the next day is not;
    moving out of Austria ends the protection. -/
theorem art95g_dates :
    art10a3Kept ⟨2001, 3, 8⟩ true = true ∧ art10a3Kept ⟨2001, 3, 9⟩ true = false ∧
      art10a3Kept ⟨2000, 6, 1⟩ false = false := by
  decide

/-! ## Final provisions (Arts. 96 to 98) -/

/-- Art. 96: the date of extension of the Regulation to self-employed persons. -/
def july1982 : Date := ⟨1982, 7, 1⟩

/-- Art. 96: the date before which an objection must be communicated. -/
def october1983 : Date := ⟨1983, 10, 1⟩

/-- Art. 96: an agreement concluded under Arts. 36(3), 63(3) or 70(3) before 1 July 1982 applies
    likewise to the persons to whom the Regulation was extended on that date, unless a contracting
    Member State objected by informing the other State or States in writing before 1 October 1983
    (a copy going to the Administrative Commission). -/
def agreementExtended (concluded : Date) (objection : Option Date) : Bool :=
  decide (concluded < july1982) &&
    match objection with
    | some o => !decide (o < october1983)
    | none => true

/-- Art. 96: an objection on 1 October 1983 is too late; one on 30 September 1983 is in time. -/
theorem objection_deadline :
    agreementExtended ⟨1980, 1, 1⟩ (some ⟨1983, 10, 1⟩) = true ∧
      agreementExtended ⟨1980, 1, 1⟩ (some ⟨1983, 9, 30⟩) = false := by
  decide

/-- Art. 97(1): the provisions under which notifications are made. -/
inductive NotifiedUnder where
  /-- Art. 1(j): declarations extending the Regulation to schemes. -/
  | art1j
  /-- Art. 5: declarations of legislation and schemes. -/
  | art5
  /-- Art. 8(2): conventions concluded between Member States. -/
  | art8_2
  deriving DecidableEq, Repr

/-- Art. 97: a notification. -/
structure Notification where
  under : NotifiedUnder
  /-- Addressed to the President of the Council. -/
  toCouncilPresident : Bool
  /-- It indicates the date of entry into force of the laws and schemes, or, for Art. 1(j), the
      date from which the Regulation applies to the schemes declared. -/
  indicatesDate : Bool
  deriving DecidableEq, Repr

/-- Art. 97(1): the notification is made as required. Art. 97(2): it is then published in the
    Official Journal. -/
def Notification.proper (n : Notification) : Bool := n.toCouncilPresident && n.indicatesDate

/-- Art. 97(2): a notification received in accordance with para. 1 is published in the Official
    Journal. -/
def Notification.published (n : Notification) : Bool := n.proper

/-- Art. 98: the further Regulation laying down the procedure for implementing the Regulation:
    Regulation (EEC) No 574/72 (CELEX 31972R0574), modelled in the `Old...` modules on that
    Regulation, and kept by Art. 96 of Regulation (EC) No 987/2009 for the same purposes as
    Regulation 1408/71. -/
def implementingRegulation : String := "31972R0574"

end EuLaw.Social.OldFinalProvisions
