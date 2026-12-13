import EuLawLean.Social.Reimbursements
import EuLawLean.Social.OldSicknessBenefits
import EuLawLean.Social.OldPensionersSickness
import EuLawLean.Social.OldUnemploymentBenefits
import EuLawLean.Social.CoordinationCooperation

/-!
# Financial provisions of Regulation (EEC) No 574/72 (Title V, Arts. 93 to 107)

Source: Regulation (EEC) No 574/72 of the Council of 21 March 1972 laying down the procedure for
implementing Regulation (EEC) No 1408/71 (the implementing Regulation), OJ L 74, 27.3.1972,
p. 1, ELI <http://data.europa.eu/eli/reg/1972/574/oj>, CELEX 31972R0574. Version used: the last
consolidated text, `01972R0574-20090302`, retrieved from CELLAR on 13 December 2026, compared
with the French consolidated text of the same date, with the original text `31972R0574`, with
the codification of Regulation (EC) No 118/97 (`31997R0118`, Annex A, Part II and its Appendix)
and with the amending Regulations (EC) No 3095/95, No 1290/97, No 1223/98, No 1386/2001 and
No 629/2006, and (EEC) No 3427/89 and No 1249/92, all from CELLAR. "The Regulation" means
Regulation (EEC) No 1408/71 (`01971R1408-20080707`), modelled in the `Old...` modules.

Title V says how the institution that provided benefits on behalf of the institution of another
Member State is refunded (Arts. 36, 63 and 70 of the Regulation): on the actual amount shown in
its accounts (Arts. 93, 96 and 97) or by lump sums (Arts. 94 and 95), with the common rules on
administration costs, late claims, the statement of claims, the Audit Board, the refund
procedure, agreements between Member States and the costs of checks (Arts. 99 to 105), and the
conversion of currencies (Art. 107).

## When the Title applies

Regulation 574/72 was repealed by Art. 96 of Regulation (EC) No 987/2009 from 1 May 2010 and
still applies where Regulation 1408/71 does: `governs` reuses
`OldPensionCoordination.governing`.

## The consolidated text prints a spent Art. 95

The consolidated text reproduces the Art. 95 of the codification of Regulation 118/97 with its
footnote 3: "This Article shall continue to apply until 1 January 1998. However, in relations
with the French Republic, it shall continue to apply until 1 January 2002. See Appendix." The
Appendix is not reproduced. It is the Art. 95 substituted by Art. 2(2) of Regulation (EC)
No 3095/95, applicable from 1 January 1998 and, in relations with France, from 1 January 2002
(its Art. 3(2)), and amended by Art. 2(5) of Regulation (EC) No 1223/98 from the same dates (its
Art. 3(5)): the lump sum is based on the average cost "per capita" of pensioners and members of
their families taken together, and covers the members of the family of Art. 29(1) of the
Regulation, who until then were refunded on actual expenditure under Art. 93 (Art. 2(4) of
Regulation 1223/98 deleted them from Art. 93(1) and (2); the consolidated Art. 93(2) shows that
deletion, the printed Art. 95 does not show the addition). Both texts are modelled
(`Art95Text`); the reduction of 20 % is the same in both and already in the 1972 text.

## What is modelled

1. Which refunds are on actual expenditure and which on lump sums (`basis`, Arts. 93(1),
   94(1), 95(1), 96 and 97(1)), linked to the provisions of `OldSicknessBenefits`
   (`refundCase`) and `OldPensionersSickness` (`pensionerCase`); the institution treated as
   competent under Art. 93(2).
2. Art. 93: the actual amount shown in the accounts, the lump sum decided by the Administrative
   Commission where it is not shown (para. 3), the cap at the providing institution's own rates
   (para. 4), cash benefits of Art. 18(8) of the implementing Regulation (para. 5), agreements
   (para. 6). Art. 96: the same, by analogy, for accidents at work.
3. Arts. 94 and 95: the average annual cost and the lump sum reduced by 20 %, in both texts of
   Art. 95.
4. Art. 97: unemployment benefits of Art. 69 of the Regulation, on the accounts, with agreed
   methods or a waiver (`OldUnemploymentBenefits.Reimbursement70`, reused).
5. Art. 99: the agreed increase for administration costs.
6. Art. 100: the three-year limit for late claims (para. 1) and its starting point for lump sums
   (para. 2), in two readings.
7. Art. 101(1): the statement of claims for each calendar year. Art. 102(2) to (5): payment
   through the designated bodies without offsetting, the half-yearly rhythm of refunds on
   actual expenditure, the yearly lump sums and their advances, other time limits by agreement.
8. Art. 104: the agreements of Annex 5. Art. 105: the costs of administrative checks and
   medical examinations. Art. 106: the cash benefits paid abroad that are notified.
9. Art. 107: the reference period and the publication of the conversion rates (paras 1, 2 and
   5), the date fixed by the Administrative Commission (para. 4, an input), the official rate
   on the day of payment in every other case, refunds included (para. 6), and the entry of
   Art. 71(1)(a)(ii) of the Regulation in para. 1 from 1 June 1992.

Arithmetic: amounts are natural numbers in cents, rates and reductions in basis points. The lump
sum of Arts. 94 and 95 is computed once from the average cost and the number of person-months
and rounded down to the cent; the average cost is rounded down to the cent.

## Comparison with Regulation (EC) No 987/2009 (`Reimbursements`)

* Same result: Art. 93(1), (3) and (4) and Art. 96 give the amount of Art. 62 of 987/2009
  (`refund93_eq_art62`, `refund96_eq_art62`); for members of the family the reduction is 20 %
  in both (`family_reduction_same`); the annual lump sum on person-months agrees with the
  monthly fixed amounts of Art. 64 within one cent per person-month (`monthly_le_lump`,
  `lump_lt_monthly`); without offsetting, Art. 102(2) moves the same money as the former
  Art. 66(2) (`transfers_as_original`).
* Different result: lump sums apply to the categories of Arts. 94 and 95 whatever the creditor
  Member State, fixed amounts under Art. 63 of 987/2009 only to the Member States of its
  Annex 3 (`lump_for_every_creditor`); for pensioners the reduction under Art. 64(3) is 15 %
  where the debtor Member State is not in Annex IV of 883/2004 (`pensioner_reduction_differs`);
  a late claim under Art. 100 may be disregarded, under Art. 67(4) it "shall not be
  considered", and the two periods run from different events (tests); under Art. 102(3) a
  refund on actual expenditure is due before the period of Art. 67(1) for merely introducing
  the claim ends (`refund_before_introduction_end`), and Title V has no interest; the costs of
  checks are refunded under Art. 105 even where the institution uses the findings for its own
  benefits, not under Art. 87(6) of 987/2009 from 1 November 2026 (`checks_differ`).
  Art. 64(7) of 987/2009 allowed Member States to keep the method of Arts. 94 and 95 until
  1 May 2015 with the reductions of Art. 64(3) (`Reimbursements.oldMethodAllowed`).

## Case law

Operative parts read on CELLAR on 13 December 2026:
* Case 117/77 Pierik, 16 March 1978 (CELEX 61977CJ0117), point 5: benefits in kind provided on
  behalf of the competent institution under Art. 22 of the Regulation are fully refunded (the
  grounds cite Art. 93(1)).
* Case C-326/00 IKA v Ioannidis, 25 February 2003 (CELEX 62000CJ0326), point 3, on the version
  amended by Regulations 2001/83 and 3096/95: the provision and funding of benefits under
  Art. 31 of the Regulation take place under Arts. 31 and 36 of the Regulation and Arts. 31 and
  93 of the implementing Regulation (here: actual expenditure, the institution of residence
  treated as competent by Art. 93(2)).
* Case C-201/91 Grisvard and Kreitz, 1 October 1992 (CELEX 61991CJ0201), point 2: until
  Regulation (EEC) No 1249/92, the last remuneration of wholly unemployed frontier workers was
  converted at the official rate on the day of payment (Art. 107(6)); `para1Listed`.
* Case 238/81 van der Bunt-Craig, 5 May 1983 (CELEX 61981CJ0238), point 2: Art. 107 does not
  apply to benefits granted on analogous national rules without reference to the Regulation.
* Case C-250/13 Wagener, 30 April 2014 (CELEX 62013CJ0250), points 1 and 2, on the version
  amended by Regulation 1386/2001: family allowances are converted for the differential
  supplement of Art. 10(1)(a) at the official rate on the day they are paid (Art. 107(6)).
* Case 98/80 Romano, 14 May 1981 (CELEX 61980CJ0098), point 1: a decision of the Administrative
  Commission does not bind national courts; its methods are inputs here.
Grounds, not operative parts: Case C-156/01 van der Duin, 3 July 2003 (CELEX 62001CJ0156),
para. 44, and Case C-345/09 van Delft, 14 October 2010 (CELEX 62009CJ0345), paras 73 and 78:
the lump sum of Art. 95 is meant to cover all the benefits in kind of the persons concerned,
including care received in a Member State other than that of residence, and a person not
registered generates no refund. No judgment interpreting Arts. 94, 96, 97 and 99 to 106 was
found in the CELLAR metadata (Art. 94 and Art. 96 are only cited, in Cases C-208/07 and
182/78).

## Assumptions a reviewer should look at

* Art. 95: the text is selected by the calendar year of the lump sum, the old text for 1997 and
  earlier, the new one for 1998 and later; in relations with France, where France is creditor
  or debtor, for 2001 and earlier and 2002 and later. Members of the family of Art. 29(1) of
  the Regulation are refunded under Art. 93 for the earlier years and under Art. 95 for the
  later ones.
* Art. 93(2) for Art. 29(1) before 1998: the institution of the pensioner's place of residence
  is treated as competent, the institution that bore the cost under Art. 29(1)(a) of the
  Regulation in the version of Regulation 118/97 (the members' own institution provides).
* Arts. 94(3)(b) and 95(3)(b): the "average annual number" is the number of person-months on
  the list of para. 4 divided by 12; the person-months are an input (para. 5 leaves the method
  to the Administrative Commission). The average cost is that of the creditor Member State, the
  State of residence ("for each Member State").
* Art. 100(1): the French text ("antérieure de plus de trois années") is read as a period of
  three years running from the end of the calendar year in which the benefits were provided,
  counted under Regulation (EEC, Euratom) No 1182/71, which applies to Council acts (Art. 1):
  a claim submitted by 31 December of the third following year (extended under its Art. 3(4))
  may not be disregarded. The English text ("a calendar year three years or more previous to
  the date of submission"), read as comparing calendar years, would allow claims for 2005
  submitted at any date in 2008 to be disregarded, a year earlier (`LateReading.englishText`,
  `readings_year_apart`). Para. 2: the period for lump sums runs
  from the publication of the average costs.
* Art. 102(3): the half-year is that in which the benefits were provided. Art. 102(4): the
  advances for a year are paid on 1 January and 1 July of that year, and the balance after the
  lump sum is known is paid by whichever side owes it.
* Art. 104: an agreement in force on the day before the entry into force of the Regulation
  applies only if it is listed in Annex 5 (para. 1, a condition); for a later agreement the
  entry in Annex 5 is read as a duty, not a condition of validity (para. 2, Art. 105(2)).
* Art. 107(1): the list is that of the consolidated text (Regulation 1386/2001); the only
  earlier change modelled is the entry of Art. 71(1)(a)(ii) of the Regulation and of Art. 34(4)
  and (5) of the implementing Regulation by Art. 2, points 3 and 4(b), of Regulation 1249/92,
  in force from 1 June 1992 (its Art. 3(1)).

## Not modelled

* National law and the data of the Administrative Commission and of the Audit Board: amounts
  in the accounts, the lump sums of Art. 93(3), expenditure, numbers of persons, the lists of
  Arts. 94(4) and 95(4), the schemes of Annex 9, the dates and procedures of Arts. 101(3),
  102(1) and (2), 106 and 107(4), the conversion rates themselves. Agreements between Member
  States (Annex 5) are inputs.
* Art. 101(2) and (3) and Art. 102(1) (checks, the Audit Board's tasks); Art. 103 (the measures
  of the competent authorities). Art. 98 was deleted by Art. 2, point 7, of Regulation (EEC)
  No 3427/89 with effect from 15 January 1986.
* The lists of Art. 93(1) before Regulations 1386/2001 and 629/2006 (Arts. 22b, 22c and 34b of
  the Regulation); the wording of Art. 107(1) before Regulation 1386/2001 (rates of the European
  monetary system) and its former para. 3.
* Annex 5 lists agreements with the United Kingdom, which has no `MemberState` counterpart.
-/

namespace EuLaw.Social.OldReimbursements

open EuLaw.Time EuLaw.Time.Reg1182_71 EuLaw.Social.SocialSecurity
open EuLaw.Social

/-! ## When the Title applies -/

/-- Art. 96 of Regulation 987/2009 with Art. 90(1) of Regulation 883/2004, as modelled in
    `OldPensionCoordination.governing`: Regulation 574/72 applies where Regulation 1408/71
    governs the relation on the date. -/
def governs (f : OldPensionCoordination.Framework) (d : Date) : Bool :=
  OldPensionCoordination.governing f d == .reg1408

/-! ## The two texts of Art. 95 -/

/-- The text of Art. 95. -/
inductive Art95Text where
  /-- The text printed in the consolidation (Regulation 118/97): cost per pensioner. -/
  | perPensioner
  /-- Regulation 3095/95 as amended by Regulation 1223/98: cost per capita of pensioners and
      members of their families. -/
  | perCapita
  deriving DecidableEq, Repr

/-- Art. 3(2) of Regulation 3095/95 and Art. 3(5) of Regulation 1223/98: the first calendar year
    of the new text, 1998, or 2002 in relations with France. -/
def newTextFromYear (franceParty : Bool) : Nat := if franceParty then 2002 else 1998

/-- The text of Art. 95 for the lump sums of calendar year `year` (assumption: selected by the
    year of the lump sum). -/
def art95Text (franceParty : Bool) (year : Nat) : Art95Text :=
  if newTextFromYear franceParty ≤ year then .perCapita else .perPensioner

/-- Every year in which the new text applies in relations with France it applies in other
    relations too. -/
theorem france_later (y : Nat) (h : art95Text true y = .perCapita) :
    art95Text false y = .perCapita := by
  simp only [art95Text, newTextFromYear] at *
  split at h <;> simp_all <;> omega

/-! ## Actual expenditure or lump sums (Arts. 93(1), 94(1), 95(1), 96, 97(1)) -/

/-- The provision of the Regulation under which the benefits were provided. -/
inductive InKindCase where
  /-- Art. 19(1) and (2): the worker and members of the family residing in the same Member
      State. -/
  | art19SameState
  /-- Art. 19(2): members of the family not residing in the same Member State as the worker. -/
  | art19FamilyElsewhere
  /-- Art. 21(2): members of the family staying in the competent State. -/
  | art21_2
  | art22
  | art22a
  /-- Art. 25(1), (3) and (4): unemployed persons. -/
  | art25
  /-- Art. 26: pension claimants. -/
  | art26
  /-- Art. 28(1): pensioners without a right in the State of residence. -/
  | art28
  /-- Art. 28a: pensioners residing in a State with a residence-based scheme. -/
  | art28a
  /-- Art. 29(1): members of the family of a pensioner residing in another Member State. -/
  | art29_1
  /-- Art. 31: stays of pensioners and members of their families. -/
  | art31
  /-- Art. 34a: students. -/
  | art34a
  /-- Art. 93(5): cash benefits paid under Art. 18(8), second sentence, of the implementing
      Regulation. -/
  | cashArt18_8
  /-- Art. 96 with Art. 63 of the Regulation: benefits in kind for accidents at work and
      occupational diseases (Arts. 52 and 55(1)). -/
  | accidentAtWork
  /-- Art. 97 with Art. 70 of the Regulation: unemployment benefits under Art. 69. -/
  | unemployment
  deriving DecidableEq, Repr

/-- The basis of the refund. -/
inductive RefundBasis where
  /-- On the actual amount shown in the accounts (Arts. 93, 96 and 97). -/
  | actualAmount
  /-- Art. 94: lump sum per family. -/
  | familyLumpSum
  /-- Art. 95: lump sum per pensioner or per capita. -/
  | pensionerLumpSum
  deriving DecidableEq, Repr

/-- Arts. 93(1), 94(1), 95(1), 96 and 97(1): the basis of the refund for benefits provided in
    calendar year `year`, absent an agreement under Art. 93(6), 94(6), 95(6) or 97(2). The
    creditor Member State plays no part. -/
def basis (franceParty : Bool) (year : Nat) : InKindCase → RefundBasis
  | .art19FamilyElsewhere => .familyLumpSum
  | .art28 | .art28a => .pensionerLumpSum
  | .art29_1 =>
    if art95Text franceParty year = .perCapita then .pensionerLumpSum else .actualAmount
  | _ => .actualAmount

/-- Regulation 1223/98: from 1998 (2002 with France) the members of the family of Art. 29(1)
    pass from actual expenditure to the lump sum. -/
theorem art29_moved :
    basis false 1997 .art29_1 = .actualAmount ∧ basis false 1998 .art29_1 = .pensionerLumpSum ∧
      basis true 2001 .art29_1 = .actualAmount ∧ basis true 2002 .art29_1 = .pensionerLumpSum :=
  by decide

/-- Arts. 96 and 97: accidents at work and unemployment benefits are always refunded on the
    actual amount (lump sums only by agreement). -/
theorem accidents_unemployment_actual (f : Bool) (y : Nat) :
    basis f y .accidentAtWork = .actualAmount ∧ basis f y .unemployment = .actualAmount :=
  ⟨rfl, rfl⟩

/-- The basis of Art. 35 of 883/2004 for the same category of benefits, as
    `Reimbursements.BenefitCase`. -/
def to987 : InKindCase → Reimbursements.BenefitCase
  | .art19FamilyElsewhere => .familyMembersElsewhere
  | .art28 | .art28a | .art29_1 => .pensioners
  | .accidentAtWork => .accidentAtWork
  | _ => .otherSickness

/-- Arts. 94(1) and 95(1) against Art. 63 of 987/2009: the lump sum is the rule for every
    creditor Member State; fixed amounts only for the Member States of Annex 3. France, not in
    Annex 3, is refunded by lump sums under 574/72 and on actual expenditure under 987/2009. -/
theorem lump_for_every_creditor :
    basis false 2005 .art28 = .pensionerLumpSum ∧
      Reimbursements.basis .FR (to987 .art28) = .actualExpenditure ∧
      basis false 2005 .art19FamilyElsewhere = .familyLumpSum ∧
      Reimbursements.basis .FR (to987 .art19FamilyElsewhere) = .actualExpenditure := by decide

/-- Where the creditor Member State is in Annex 3 of 987/2009, both Regulations use lump sums
    for the categories of Arts. 94 and 95 (from 1998 for Art. 29(1)). -/
theorem annex3_both_lump (s : MemberState) (h : Reimbursements.claimsFixedAmounts s = true)
    (c : InKindCase) (f : Bool) (y : Nat) (hy : 2002 ≤ y) (hc : basis f y c ≠ .actualAmount) :
    Reimbursements.basis s (to987 c) = .fixedAmounts := by
  have h1998 : art95Text f y = .perCapita := by
    simp only [art95Text, newTextFromYear]; split <;> (try split) <;> simp_all <;> omega
  cases c <;> simp_all [basis, to987, Reimbursements.basis]

/-! ### The cases of the `Old` modules -/

/-- Arts. 93(1) and 94(1) for a provision of `OldSicknessBenefits`: no refund where the
    institution provides on its own behalf; Art. 94 for members of the family under Art. 19(2)
    not residing with the worker; Art. 34a for students; Art. 93 otherwise. -/
def refundCase (c : OldSicknessBenefits.Case) (p : OldSicknessBenefits.Provision) :
    Option InKindCase :=
  if p.provider == p.onBehalf then none
  else if c.category == .student then some .art34a
  else match p.ground with
    | .art19 =>
      some (if OldSicknessBenefits.separateFamily c then .art19FamilyElsewhere
        else .art19SameState)
    | .art21 => some .art21_2
    | .art22 => some (if c.category == .insuredNational then .art22a else .art22)
    | .art25 => some .art25
    | .art20 | .national => none

/-- Art. 93(2): for members of the family residing in a Member State other than the worker
    (second subparagraphs of Arts. 21(2) and 22(3) of the Regulation), the institution of their
    place of residence is treated as competent. `OldSicknessBenefits` already makes it the
    institution on whose behalf the benefits are provided. -/
theorem art93_2_family (c : OldSicknessBenefits.Case) (p : OldSicknessBenefits.Provision)
    (hc : c.category = .worker) (hs : OldSicknessBenefits.separateFamily c = true)
    (h : OldSicknessBenefits.benefitsInKind c = some p)
    (hg : p.ground = .art21 ∨ p.ground = .art22) : p.onBehalf = c.residence := by
  unfold OldSicknessBenefits.benefitsInKind at h
  split at h
  · simp at h
  · split at h
    · split at h
      · simp only [Option.some.injEq] at h; subst h; simp [OldSicknessBenefits.nationalIn] at hg
      · simp only [OldSicknessBenefits.art19] at h
        split at h <;> (try split at h) <;> (try simp only [Option.some.injEq] at h) <;>
          (try subst h) <;> simp_all [OldSicknessBenefits.nationalIn]
    · split at h
      · split at h
        · simp only [OldSicknessBenefits.art20] at h
          split at h
          · simp only [Option.some.injEq] at h; subst h; simp at hg
          · simp at h
        · simp only [OldSicknessBenefits.art21, OldSicknessBenefits.applies, hc, hs] at h
          simp only [ite_true, Option.some.injEq] at h; subst h; rfl
      · simp only [OldSicknessBenefits.art22] at h
        split at h
        · rename_i hcond
          simp only [hs, OldSicknessBenefits.applies, hc, Bool.and_self, ite_true,
            Option.some.injEq] at h
          subst h; rfl
        · simp at h

/-- Arts. 95(1) and 93: the refund case of a pensioner's benefits in kind in the State of
    residence (`OldPensionersSickness.Outcome1408`): Art. 95 for Arts. 28 and 28a; none where
    the State of residence bears the cost (Art. 27, own pensions). Stays (Art. 31) are refunded
    under Art. 93 by the institution of residence (`OldPensionersSickness.oldStayCharge`,
    `stay_charged_to_residence`, and Art. 93(2)). -/
def pensionerCase : OldPensionersSickness.Outcome1408 → Option InKindCase
  | .art28 _ => some .art28
  | .art28a _ => some .art28a
  | _ => none

/-- Art. 95(1): every outcome refunded by lump sum is one where another Member State than that
    of residence bears the cost under Art. 28(2). -/
theorem pensionerCase_lump (o : OldPensionersSickness.Outcome1408) (c : InKindCase)
    (h : pensionerCase o = some c) (f : Bool) (y : Nat) : basis f y c = .pensionerLumpSum := by
  cases o <;> simp [pensionerCase] at h <;> subst h <;> rfl

/-- Art. 93(2): the institution treated as competent for the refund on the actual amount. -/
inductive Art93Debtor where
  /-- The competent institution (Art. 93(1)). -/
  | competent
  /-- The institution of the place of residence of the member of the family or of the
      pensioner receiving the benefits (second subparagraphs of Arts. 21(2) and 22(3), Art. 31). -/
  | ownResidence
  /-- Art. 29(1) before Regulation 1223/98: the institution of the pensioner's place of
      residence (assumption, see the module docstring). -/
  | pensionerResidence
  deriving DecidableEq, Repr

/-- Art. 93(2): the debtor institution. `separate` says that a member of the family resides in a
    Member State other than the worker (Arts. 21(2) and 22(3), second subparagraphs). -/
def debtor93 (separate : Bool) : InKindCase → Art93Debtor
  | .art21_2 | .art22 => if separate then .ownResidence else .competent
  | .art31 => .ownResidence
  | .art29_1 => .pensionerResidence
  | _ => .competent

/-! ## Agreements between Member States (Arts. 93(6), 94(6), 95(6), 97(2), 104, 105(2)) -/

/-- An agreement under Arts. 36(3), 63(3) or 70(3) of the Regulation and Arts. 93(6), 94(6),
    95(6), 97(2) or 105(2) of the implementing Regulation. -/
inductive Agreement where
  /-- Another method of assessing the amount; the amount it gives, in cents. -/
  | otherMethod (amount : Nat)
  /-- All refunds waived between the institutions concerned. -/
  | waiver
  deriving DecidableEq, Repr

/-- Art. 104: an agreement with its standing under Annex 5. -/
structure Arrangement where
  agreement : Agreement
  /-- In force on the day preceding the entry into force of the Regulation (Art. 104(1)). -/
  preexisting : Bool
  inAnnex5 : Bool
  deriving DecidableEq, Repr

/-- Art. 104(1): an agreement in force before the Regulation continues to apply only if it is
    included in Annex 5. Art. 104(2) and Art. 105(2): a later agreement "shall be entered" in
    Annex 5, read as a duty and not a condition (assumption). -/
def applicable (a : Arrangement) : Bool := !a.preexisting || a.inAnnex5

/-- The agreement in effect, if any. -/
def inEffect : Option Arrangement → Option Agreement
  | some a => if applicable a then some a.agreement else none
  | none => none

/-- The amount refunded: the agreed amount, nothing under a waiver, the default otherwise. -/
def agreedOr (a : Option Agreement) (default : Nat) : Nat :=
  match a with
  | some (.otherMethod x) => x
  | some .waiver => 0
  | none => default

/-- Art. 104(1): an earlier agreement left out of Annex 5 has no effect; the default rule
    applies. -/
theorem unlisted_earlier_void (g : Agreement) (d : Nat) :
    agreedOr (inEffect (some ⟨g, true, false⟩)) d = d := by
  simp [inEffect, applicable, agreedOr]

/-! ## Refund on the actual amount (Arts. 93 and 96) -/

/-- Art. 93(1), (3), (4) and (6): the refund of one item: the agreed amount, or the actual
    amount in the accounts, or failing that the lump sum of the Administrative Commission
    (para. 3, only "where no agreement has been concluded under paragraph 6"), never at rates
    higher than the providing institution's own (para. 4). The item is that of Art. 62 of
    987/2009 (`Reimbursements.ActualItem`); as there, the cap is applied to the lump sum too. -/
def refund93 (i : Reimbursements.ActualItem) (a : Option Agreement) : Nat :=
  agreedOr a (Reimbursements.itemReimbursement i)

/-- Art. 93(1), (3) and (4) give the amount of Art. 62(1) to (3) of 987/2009. -/
theorem refund93_eq_art62 (i : Reimbursements.ActualItem) :
    refund93 i none = Reimbursements.itemReimbursement i := rfl

/-- Art. 93(4): without an agreement, never more than at the providing institution's rates. -/
theorem refund93_le_own_rates (i : Reimbursements.ActualItem) :
    refund93 i none ≤ i.atOwnRates := Nat.min_le_right _ _

/-- Art. 96: Art. 93 applied by analogy to benefits in kind for accidents at work (Art. 63(2) of
    the Regulation). Art. 63(2) speaks of "proof of actual expenditure"; through Art. 93(3) the
    lump sum still applies where the amount is not shown in the accounts. -/
def refund96 (i : Reimbursements.ActualItem) (a : Option Agreement) : Nat := refund93 i a

/-- Art. 96 gives the amount of Art. 62 of 987/2009, which applies to Art. 41 of 883/2004. -/
theorem refund96_eq_art62 (i : Reimbursements.ActualItem) :
    refund96 i none = Reimbursements.itemReimbursement i := rfl

/-! ## Unemployment benefits (Art. 97) -/

/-- Art. 97: the amount paid under Art. 69 of the Regulation, as shown in the accounts of the
    paying institution (para. 1), unless the Member States agreed another method or waived all
    refunds (para. 2). -/
def refund97 (shownInAccounts : Nat) (a : Option Agreement) : Nat := agreedOr a shownInAccounts

/-- The method of Art. 70 of the Regulation (`OldUnemploymentBenefits.Reimbursement70`) that an
    agreement gives. -/
def method70 : Option Agreement → OldUnemploymentBenefits.Reimbursement70
  | none => .actualExpenditure
  | some (.otherMethod x) => .otherMethod x
  | some .waiver => .waived

/-- Art. 97 gives the refund of Art. 70 of the Regulation as modelled in
    `OldUnemploymentBenefits.reimbursed70`. -/
theorem refund97_eq_art70 (s : OldUnemploymentBenefits.Stay70) (x : Nat) (a : Option Agreement)
    (h : s.method = method70 a) : refund97 x a = OldUnemploymentBenefits.reimbursed70 s x := by
  cases a with
  | none => simp [refund97, agreedOr, OldUnemploymentBenefits.reimbursed70, h, method70]
  | some g => cases g <;> simp [refund97, agreedOr, OldUnemploymentBenefits.reimbursed70, h,
      method70]

/-! ## Lump sums (Arts. 94 and 95) -/

/-- Arts. 94(2) and 95(2): the reduction of 20 %, in basis points (unchanged since 1972). -/
def reductionBp : Nat := 2000

/-- Arts. 94(2) and 95(2): the lump sum from the average annual cost `cost` (cents) and the
    number to be taken into account given in person-months `months` (the average annual number
    times 12): `cost * months / 12 * (1 - 20 %)`, rounded down once to the cent. -/
def lumpSum (cost months : Nat) : Nat := cost * months * (10000 - reductionBp) / 120000

/-- Art. 94(3)(a): the data of the creditor Member State for one calendar year. -/
structure FamilyData where
  /-- Annual expenditure on all the benefits in kind provided to the members of the families of
      workers subject to its legislation, under the schemes of Annex 9 (cents). -/
  expenditure : Nat
  /-- Average annual number of such workers with members of the family. -/
  workersWithFamily : Nat
  /-- Art. 94(3)(b) and (4): family-months on the list of the institution of residence. -/
  listedFamilyMonths : Nat
  deriving DecidableEq, Repr

/-- Art. 94(2) and (3): the lump sum per family. -/
def art94LumpSum (d : FamilyData) : Nat :=
  lumpSum (Reimbursements.annualAverageCost d.expenditure d.workersWithFamily) d.listedFamilyMonths

/-- Art. 95(3): the data of the creditor Member State for one calendar year. -/
structure PensionerData where
  /-- Annual expenditure on all the benefits in kind provided to its own pensioners and the
      members of their families, under the schemes of Annex 9 (cents). -/
  expenditure : Nat
  /-- Average annual number of its pensioners. -/
  pensioners : Nat
  /-- Average annual number of the members of their families. -/
  familyMembers : Nat
  /-- Art. 95(3)(b) and (4): person-months of the pensioners of Art. 28(2) on the list. -/
  listedPensionerMonths : Nat
  /-- Person-months of the members of their families on the list (with, from 1998, those of
      Art. 29(1)). -/
  listedFamilyMonths : Nat
  deriving DecidableEq, Repr

/-- Art. 95(2) and (3) in both texts: per pensioner (printed text) or per capita of pensioners
    and members of their families (Regulations 3095/95 and 1223/98). -/
def art95LumpSum : Art95Text → PensionerData → Nat
  | .perPensioner, d =>
    lumpSum (Reimbursements.annualAverageCost d.expenditure d.pensioners) d.listedPensionerMonths
  | .perCapita, d =>
    lumpSum (Reimbursements.annualAverageCost d.expenditure (d.pensioners + d.familyMembers))
      (d.listedPensionerMonths + d.listedFamilyMonths)

/-- Arts. 94(2) and 95(2): with the reduction, the lump sum never exceeds the average cost for
    the number to be taken into account, `cost * months / 12`, and stays below it once that
    amount reaches 5 euros. -/
theorem lumpSum_le_unreduced (cost months : Nat) : lumpSum cost months ≤ cost * months / 12 := by
  unfold lumpSum reductionBp
  generalize cost * months = a
  omega

theorem lumpSum_lt_unreduced (cost months : Nat) (h : 500 ≤ cost * months / 12) :
    lumpSum cost months < cost * months / 12 := by
  unfold lumpSum reductionBp at *
  generalize cost * months = a at *
  omega

/-- A higher average cost or more months never lower the lump sum. -/
theorem lumpSum_mono {c c' m m' : Nat} (hc : c ≤ c') (hm : m ≤ m') :
    lumpSum c m ≤ lumpSum c' m' :=
  Nat.div_le_div_right (Nat.mul_le_mul_right _ (Nat.mul_le_mul hc hm))

/-- Without members of the family, the two texts of Art. 95 give the same lump sum. -/
theorem texts_agree_without_family (d : PensionerData) (h1 : d.familyMembers = 0)
    (h2 : d.listedFamilyMonths = 0) :
    art95LumpSum .perPensioner d = art95LumpSum .perCapita d := by
  simp [art95LumpSum, h1, h2]

/-- Arts. 94(2) and 95(2) against Art. 64(3) of 987/2009: for members of the family the
    reduction is 20 % in both. -/
theorem family_reduction_same (b : Bool) :
    Reimbursements.reductionBp .familyMember b = reductionBp := by
  simp [Reimbursements.reductionBp, reductionBp]

/-- Art. 95(2) against Art. 64(3) of 987/2009: for pensioners the reduction is 20 % where the
    debtor Member State is in Annex IV of 883/2004, 15 % where it is not. -/
theorem pensioner_reduction_differs :
    Reimbursements.reductionBp .pensioner true = reductionBp ∧
      Reimbursements.reductionBp .pensioner false = 1500 ∧ reductionBp = 2000 := by decide

/-- Arts. 94 and 95 against Art. 64(1) and (4) of 987/2009 with the same reduction: the monthly
    fixed amount, rounded down first and multiplied by the person-months, never exceeds the
    lump sum on the same person-months. -/
theorem monthly_le_lump (cost months : Nat) :
    Reimbursements.monthlyFixed cost reductionBp * months ≤ lumpSum cost months := by
  unfold Reimbursements.monthlyFixed lumpSum
  rw [Nat.mul_right_comm cost months]
  generalize cost * (10000 - reductionBp) = a
  apply (Nat.le_div_iff_mul_le (by decide)).mpr
  rw [Nat.mul_right_comm]
  exact Nat.mul_le_mul_right months (Nat.div_mul_le_self a 120000)

/-- The lump sum exceeds the monthly fixed amounts on the same person-months by less than one
    cent per person-month. -/
theorem lump_lt_monthly (cost months : Nat) (hm : 0 < months) :
    lumpSum cost months < Reimbursements.monthlyFixed cost reductionBp * months + months := by
  unfold Reimbursements.monthlyFixed lumpSum
  rw [Nat.mul_right_comm cost months]
  generalize cost * (10000 - reductionBp) = a
  apply (Nat.div_lt_iff_lt_mul (by decide)).mpr
  have h1 : a < (a / 120000 + 1) * 120000 := by omega
  have h2 := Nat.mul_lt_mul_of_pos_right h1 hm
  rw [Nat.add_mul, Nat.one_mul, Nat.add_mul, Nat.mul_right_comm (a / 120000) 120000 months] at h2
  rw [Nat.add_mul, Nat.mul_comm months 120000]
  exact h2

/-! ## Administration costs (Art. 99) -/

/-- Art. 99: the amount of the benefits of Arts. 93 to 98 increased by the percentage agreed
    under the third sentence of Art. 84(2) of the Regulation (basis points, an input, which may
    vary with the benefits), rounded down. -/
def withAdministrationCosts (amount bp : Nat) : Nat := amount * (10000 + bp) / 10000

/-- Art. 99: the increase never lowers the amount, and without an agreement nothing changes. -/
theorem administration_ge (amount bp : Nat) : amount ≤ withAdministrationCosts amount bp := by
  unfold withAdministrationCosts
  apply (Nat.le_div_iff_mul_le (by decide)).mpr
  exact Nat.mul_le_mul_left amount (by omega)

theorem administration_zero (amount : Nat) : withAdministrationCosts amount 0 = amount := by
  simp [withAdministrationCosts]

/-! ## Late claims (Art. 100) -/

/-- Art. 100(1): the two readings. -/
inductive LateReading where
  /-- French text, "antérieure de plus de trois années": a period of three years from the end
      of the calendar year, counted under Art. 3 of Regulation 1182/71 (the reading of this
      module). -/
  | frenchText
  /-- English text, "a calendar year three years or more previous to the date of submission":
      the calendar year of provision is compared with that of the submission, so benefits of
      2005 may be disregarded on any claim submitted in 2008; for lump sums (para. 2), from the
      day three years after the publication. -/
  | englishText
  deriving DecidableEq, Repr

/-- Art. 100(1) and (2): the event from which the three years run: the end of the calendar year
    in which the benefits were provided, or for lump sums the publication of the average annual
    costs in the Official Journal. -/
def lateStart (lump : Bool) (providedYear : Nat) (published : Date) : Date :=
  if lump then published else ⟨providedYear, 12, 31⟩

/-- Art. 100: the debtor institution may disregard a claim submitted on `submitted` (to the
    liaison body or to the institution responsible for payment) for benefits provided in
    `providedYear`, or for lump sums (`lump`) whose average costs were published on
    `published`. -/
def mayDisregard (r : LateReading) (hol : List Date) (lump : Bool) (providedYear : Nat)
    (published submitted : Date) : Bool :=
  match r with
  | .frenchText =>
    periodEnd hol (lateStart lump providedYear published) (.years 3) < submitted.toDays
  | .englishText =>
    if lump then (Period.years 3).lastDay published ≤ submitted.toDays
    else providedYear + 3 ≤ submitted.year

/-- Art. 100: "may be disregarded": the claim is settled unless the debtor institution invokes
    the time limit (`invokes`). -/
def settled (r : LateReading) (hol : List Date) (lump : Bool) (providedYear : Nat)
    (published submitted : Date) (invokes : Bool) : Bool :=
  !(mayDisregard r hol lump providedYear published submitted && invokes)

/-- Art. 100: a late claim is still settled where the debtor institution does not invoke the time
    limit; under Art. 67(4) of 987/2009 it "shall not be considered". -/
theorem late_settled_if_not_invoked (r : LateReading) (hol : List Date) (l : Bool) (y : Nat)
    (p d : Date) : settled r hol l y p d false = true := by
  simp [settled]

/-- Under the French reading no claim submitted within three years of the start (extended under
    Art. 3(4) of Regulation 1182/71) may be disregarded. -/
theorem in_time_not_disregarded (hol : List Date) (l : Bool) (y : Nat) (p d : Date)
    (h : d.toDays ≤ (Period.years 3).lastDay (lateStart l y p)) :
    mayDisregard .frenchText hol l y p d = false := by
  have := lastDay_le_periodEnd hol (lateStart l y p) (.years 3)
  simp only [mayDisregard, decide_eq_false_iff_not, Nat.not_lt]
  omega

/-- For lump sums the English reading never protects more claims than the French one. -/
theorem english_le_french_lump (hol : List Date) (y : Nat) (p d : Date)
    (h : mayDisregard .frenchText hol true y p d = true) :
    mayDisregard .englishText hol true y p d = true := by
  have := lastDay_le_periodEnd hol p (.years 3)
  simp only [mayDisregard, lateStart, ite_true, decide_eq_true_eq] at *
  omega

/-- Para. 1: for benefits provided in 2005 and a claim submitted on 3 March 2008, the English
    reading lets the claim be disregarded, the French one does not: the readings are a year
    apart. -/
theorem readings_year_apart :
    mayDisregard .englishText [] false 2005 ⟨2000, 1, 1⟩ ⟨2008, 3, 3⟩ = true ∧
      mayDisregard .frenchText [] false 2005 ⟨2000, 1, 1⟩ ⟨2008, 3, 3⟩ = false := by
  decide

/-! ## Statement of claims and refund procedure (Arts. 101 and 102) -/

/-- Art. 101(1): a claim under Arts. 36, 63 or 70 of the Regulation for a calendar year. -/
structure YearClaim where
  year : Nat
  claim : Reimbursements.StatementClaim
  deriving DecidableEq, Repr

/-- Art. 101(1): the claims of the statement drawn up for calendar year `y`. -/
def statementOf (y : Nat) (cs : List YearClaim) : List Reimbursements.StatementClaim :=
  (cs.filter (·.year == y)).map (·.claim)

/-- Art. 102(2): the amount that all the competent institutions of `debtor` pay, through the
    designated body, to the creditor institutions of `creditor`. -/
def owed (debtor creditor : MemberState) (cs : List Reimbursements.StatementClaim) : Nat :=
  Reimbursements.sumWhere (fun c => c.debtor == debtor && c.creditor == creditor) cs

/-- Art. 102(2): the transfers between the designated bodies of two Member States owing each
    other `ab` and `ba`: each pays its debt; no offsetting is provided for. -/
def transfers (ab ba : Nat) : Nat × Nat := (ab, ba)

/-- Art. 102(2) moves the same money as the former Art. 66(2) of 987/2009, and as the new one
    without offsetting. -/
theorem transfers_as_original (w : Reimbursements.Wording) (ab ba : Nat) :
    transfers ab ba = Reimbursements.transfers .original true ab ba ∧
      transfers ab ba = Reimbursements.transfers w false ab ba := by
  cases w <;> simp [transfers, Reimbursements.transfers]

/-- Art. 102(3): refunds on the actual amount for the calendar half-year containing `d` (the
    date the benefits were provided, assumption) are made during the following half-year: from
    its first day ... -/
def refundStart (d : Date) : Date := (Reimbursements.halfYearEnd d).addDays 1

/-- ... to its last day. -/
def refundEnd (d : Date) : Date :=
  Reimbursements.endOfMonthAfter (Reimbursements.halfYearEnd d) 6

theorem halfYearEnd_year (d : Date) : (Reimbursements.halfYearEnd d).year = d.year := by
  unfold Reimbursements.halfYearEnd; split <;> rfl

/-- Art. 102(3) against Art. 67(1) of 987/2009: the refund for a half-year is due no later than
    the end of the 12 months that 987/2009 gives merely to introduce the claim. -/
theorem refund_before_introduction_end (d : Date) (hd : 1 ≤ d.year) :
    refundEnd d ≤ Reimbursements.actualClaimEnd d none :=
  Reimbursements.endOfMonthAfter_mono (by rw [halfYearEnd_year]; exact hd) (by decide)

/-- Art. 102(5): other time limits agreed between competent authorities replace that of
    para. 3. -/
def refundDeadline (agreed : Option Date) (d : Date) : Date := agreed.getD (refundEnd d)

/-- Art. 102(4): the advances on lump sums for calendar year `y`, paid on the first day of each
    calendar half-year. -/
def advanceDates (y : Nat) : List Date := [⟨y, 1, 1⟩, ⟨y, 7, 1⟩]

/-- Art. 102(4): the balance once the lump sum for the year is known: what the competent
    institution still owes, and what the creditor institution must return (assumption). -/
def lumpBalance (lump advances : Nat) : Nat × Nat := (lump - advances, advances - lump)

/-- Art. 102(4): advances and balance add up to the lump sum, and only one side pays. -/
theorem lumpBalance_sum (lump advances : Nat) :
    advances + (lumpBalance lump advances).1 - (lumpBalance lump advances).2 = lump ∧
      ((lumpBalance lump advances).1 = 0 ∨ (lumpBalance lump advances).2 = 0) := by
  simp only [lumpBalance]; omega

/-! ## Costs of administrative checks and medical examinations (Art. 105) -/

/-- Art. 105: the costs of checks and examinations necessary for the award, provision or review
    of benefits, refunded by the institution on whose behalf they were made on the basis of the
    charges applied by the institution responsible (para. 1), unless another method or a waiver
    was agreed (para. 2). -/
def refund105 (charges : Nat) (a : Option Agreement) : Nat := agreedOr a charges

/-- Art. 105 against Art. 87(6) of 987/2009 (`CoordinationCooperation.checkRefund`), where the
    charges equal the effective expenses: the same refund, except from 1 November 2026 where the
    institution also uses the findings for its own benefits. -/
theorem checks_same (d : Date) (cost : Nat) (u : Bool)
    (h : d < CoordinationCooperation.checkRefundAmendment ∨ u = false) :
    refund105 cost none = CoordinationCooperation.checkRefund d cost u := by
  rcases h with h | h
  · rw [CoordinationCooperation.checkRefund_before d cost u h]; rfl
  · simp [refund105, agreedOr, CoordinationCooperation.checkRefund, h]

theorem checks_differ :
    refund105 25000 none = 25000 ∧
      CoordinationCooperation.checkRefund ⟨2026, 12, 1⟩ 25000 true = 0 := by decide

/-! ## Cash benefits paid abroad (Art. 106) -/

/-- A payment of cash benefits by an institution of `paying` to a recipient residing or staying
    in `recipientIn`. -/
structure CashPayment where
  paying : MemberState
  recipientIn : MemberState
  amount : Nat
  deriving DecidableEq, Repr

/-- Art. 106: the amount the competent authority of `s` notifies: the cash benefits paid by its
    institutions to recipients residing or staying in another Member State. -/
def cashAbroad (s : MemberState) (ps : List CashPayment) : Nat :=
  total (ps.map fun p => if p.paying == s && p.recipientIn != s then p.amount else 0)

/-! ## Currency conversion (Art. 107) -/

/-- Art. 107(1): the provisions for which the quarterly rates apply. -/
inductive Para1Provision where
  /-- Regulation: Art. 12(2), (3) and (4). -/
  | art12
  | art14d_1
  | art19_1b
  | art22_1ii
  | art25_1b
  | art41_1cd
  | art46_4
  | art46a_3
  | art50
  | art52b
  | art55_1ii
  | art70_1
  /-- Regulation: Art. 71(1)(a)(ii), entered by Regulation 1249/92. -/
  | art71_1aii
  | art71_1bii
  /-- Implementing Regulation: Art. 34(1). -/
  | impl34_1
  /-- Implementing Regulation: Art. 34(4) and (5), entered by Regulation 1249/92. -/
  | impl34_4_5
  deriving DecidableEq, Repr

/-- Art. 3(1) of Regulation 1249/92: 1 June 1992. -/
def reg1249InForce : Date := ⟨1992, 6, 1⟩

/-- Art. 107(1) on date `d`: Art. 71(1)(a)(ii) of the Regulation and Art. 34(4) and (5) of the
    implementing Regulation are listed from 1 June 1992; the other entries as in the
    consolidated text (their earlier history is not modelled). -/
def para1Listed (p : Para1Provision) (d : Date) : Bool :=
  match p with
  | .art71_1aii | .impl34_4_5 => decide (reg1249InForce ≤ d)
  | _ => true

/-- The rate used for a conversion. -/
inductive RateSource where
  /-- Art. 107(1) and (2): the rate calculated by the Commission on the monthly average, in the
      reference month (year, month), of the reference rates of the European Central Bank. -/
  | quarterlyAverage (year month : Nat)
  /-- Art. 107(6): the official rate on the day of payment. -/
  | dayOfPayment (d : Date)
  /-- Art. 90 of 987/2009: the reference rate of the European Central Bank on the date fixed by
      the Administrative Commission. -/
  | referenceRateOn (d : Date)
  deriving DecidableEq, Repr

/-- The first month (1, 4, 7 or 10) of the calendar quarter of month `m`. -/
def quarterStart (m : Nat) : Nat := (m - 1) / 3 * 3 + 1

/-- Art. 107(2): the reference month of the rates applicable on `d`: January for the rates
    applicable from 1 April, April from 1 July, July from 1 October, October from 1 January
    following. -/
def referenceMonth (d : Date) : Nat × Nat :=
  if quarterStart d.month = 1 then (d.year - 1, 10) else (d.year, quarterStart d.month - 3)

/-- Art. 107(5): the rates are published "in the course of the last month but one preceding the
    month from the first day of which they are to apply". -/
def publicationMonth (d : Date) : Nat × Nat :=
  if quarterStart d.month = 1 then (d.year - 1, 11) else (d.year, quarterStart d.month - 2)

/-- The index of a month (year, month). -/
def monthIdx (ym : Nat × Nat) : Nat := ym.1 * 12 + ym.2

/-- Art. 107(2) and (5): the reference month comes one month before the publication, and the
    publication two months before the first month of application. -/
theorem reference_publication_application (d : Date) (hy : 1 ≤ d.year) (hm1 : 1 ≤ d.month)
    (hm2 : d.month ≤ 12) :
    monthIdx (publicationMonth d) = monthIdx (referenceMonth d) + 1 ∧
      monthIdx (d.year, quarterStart d.month) = monthIdx (publicationMonth d) + 2 := by
  unfold monthIdx publicationMonth referenceMonth
  by_cases hq : quarterStart d.month = 1
  · simp only [hq, ite_true, true_and]; omega
  · simp only [hq, ite_false]; unfold quarterStart at *; omega

/-- Art. 107(1), (4) and (6): the rate for a conversion: for a provision listed in para. 1 on
    the date `relevant` fixed by the Administrative Commission (para. 4, an input), the
    quarterly rate; in every other case, payments and refunds of Title V included, the official
    rate on the day of payment. -/
def rateSource (p : Option Para1Provision) (relevant payment : Date) : RateSource :=
  match p with
  | some q =>
    if para1Listed q relevant then
      .quarterlyAverage (referenceMonth relevant).1 (referenceMonth relevant).2
    else .dayOfPayment payment
  | none => .dayOfPayment payment

/-- Art. 90 of 987/2009: the reference rate on the date fixed by the Administrative Commission
    (an input), whatever the provision. -/
def rateSource987 (acDate : Date) : RateSource := .referenceRateOn acDate

/-- Art. 107(6): refunds between institutions (no provision of para. 1) are converted at the
    official rate on the day of payment. -/
theorem refunds_day_of_payment (r d : Date) : rateSource none r d = .dayOfPayment d := rfl

/-- Grisvard and Kreitz: before 1 June 1992 the remuneration of Art. 71(1)(a)(ii) was converted
    at the rate on the day of payment, afterwards at the quarterly rate. -/
theorem grisvard :
    rateSource (some .art71_1aii) ⟨1991, 3, 1⟩ ⟨1991, 3, 5⟩ = .dayOfPayment ⟨1991, 3, 5⟩ ∧
      rateSource (some .art71_1aii) ⟨1993, 3, 1⟩ ⟨1993, 3, 5⟩ = .quarterlyAverage 1992 10 := by
  decide

/-- The conversion of `amount` at `rate` units of the target currency for `per` units of the
    source currency, rounded down. -/
def convert (amount rate per : Nat) : Nat := amount * rate / per

theorem convert_mono {a b : Nat} (h : a ≤ b) (rate per : Nat) :
    convert a rate per ≤ convert b rate per :=
  Nat.div_le_div_right (Nat.mul_le_mul_right _ h)

end EuLaw.Social.OldReimbursements
