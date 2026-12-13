import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Social.SocialSecurity

/-!
# Regulation (EEC) No 620/82: special settlement of the claims by and on the INAM

Source: Council Regulation (EEC) No 620/82 of 16 March 1982 establishing, in the relations
between the Italian institutions and the institutions of the other Member States, special
measures for the reimbursement of sickness and maternity insurance benefits in kind, OJ L 75,
19.3.1982, p. 1, ELI <http://data.europa.eu/eli/reg/1982/620/oj>, CELEX 31982R0620.
Version used: the original English text `31982R0620`, retrieved from CELLAR on 13 December 2026
(<http://publications.europa.eu/resource/celex/31982R0620>), compared with the Italian and
German texts for Annex I, whose tables the plain text flattens (the English text lost the
pound figures of the United Kingdom table; they are taken from the Italian and German texts).
CELLAR records no consolidated version, no amending act and no repealing act; it gives the dates
of entry into force 1 March and 19 March 1982 and still flags the Regulation in force, with end
of validity 31 December 9999.

## The Regulation is spent

The establishment of the Italian national health service abolished the INAM ("Istituto
nazionale per l'assicurazione contro le malattie"), which was the liaison body and the competent
institution under Regulations (EEC) No 1408/71 and No 574/72 (recitals 3 and 4). The Regulation
settles once and for all the claims by and on the INAM for benefits in kind provided up to
31 December 1980 (Art. 1). Its last steps fell due in 1982: no request after 30 April 1982
(Art. 6(2)), the German lump sums calculated by 30 September 1982 and settled by 31 December 1982
(Annex II, point 1(d)), the balance outstanding paid on 31 December 1982 (Art. 5(3), third
indent). Nothing in it can apply to a later fact: **it is spent since 1 January 1983**
(`spentFrom`, `every_deadline_before_spent`), although CELLAR still flags it in force. Regulations
1408/71 and 574/72 themselves were replaced by Regulations 883/2004 and 987/2009; today's rules on
reimbursement of benefits in kind are in `Reimbursements.lean` (Arts. 62 to 69 of Regulation
987/2009).

## What is modelled

1. Art. 1: the claims within the special settlement (benefits in kind of sickness and maternity
   insurance provided up to 31 December 1980 by or on behalf of the INAM, not reimbursed), with the
   exclusion of the Bolzano sickness fund in relations with Germany; the derogation from Title V
   of Regulation 574/72.
2. Art. 2: the Art. 93 (actual expenditure) amounts: the claims on the INAM on 30 September 1981
   net of accepted rejects, the estimate as a ceiling on the documentary evidence posted by
   30 April 1982, the INAM claims up to 1976 and the projection for 1977 to 1980 with the German
   exception for 1977.
3. Art. 3: the Arts. 94 and 95 (lump-sum) amounts up to 1979 and the estimate for 1980, and, for
   Germany, the method of Annex II, point 1(a) to (c).
4. Art. 4: aggregation per Member State as at 31 December 1981, conversion into lire and the
   balance of the offsetting.
5. Art. 5: the balance expressed in the creditor's currency, the conversion at the rate of the
   day of payment and the three instalments of 31 March, 30 June and 31 December 1982.
6. Art. 6(1) and (2): the settlement includes the waiver agreements (Denmark and Ireland in
   Annex I); no request after 30 April 1982.
7. Art. 7: the lire figures of Annex I, with their totals, and the dates of Annex II.
8. Art. 8: entry into force on 19 March 1982, application from 1 March 1982.

Arithmetic: amounts are natural numbers in the smallest unit printed in Annex I (lire, francs,
marks, guilders, pence for the pound). Percentages are in basis points.

## Assumptions

* "Account being taken of the accepted rejects" (Art. 2, points 1 and 4, Art. 3, point 1): the
  accepted rejects are deducted from the sums claimed (`net`).
* Art. 2, point 3, "this estimate shall ... constitute a ceiling": read as the estimate of
  point 2, capping the documentary evidence for the sums of point 2; the sums of point 1 are
  "aggregated as such". The other reading (the ceiling is the total of points 1 and 2, applied to
  all the evidence) gives the same amount whenever the evidence includes the point 1 sums as
  aggregated (`ceiling_readings_agree`).
* Art. 2, point 3: evidence counts if its postmark is on or before 30 April 1982; this fixed
  date is not extended to the next working day.
* Art. 2, point 5, Art. 3, point 2, and Annex II, point 1(c): the text prescribes a projection
  from earlier years without a formula; the projected amounts and numbers are inputs. The
  estimate for 1980 under Art. 3, point 2, is the projected average number of families or
  pensioners times an annual lump sum per family or pensioner, also an input.
* Art. 4(2) and (3): conversion into lire rounds down to the lira. The rate (EMS official rate
  of 31 December 1981) is an input: it is not printed in the Regulation, and the conversions of
  Annex I are not reproduced exactly by any single rounding rule from the rates they imply.
* Art. 5(1): the lire balance due by Italy is expressed in the creditor's currency at the same
  rate of 31 December 1981, rounded down; the Regulation does not name the rate, and the Annex I
  figures for Belgium, France and the Netherlands agree with it to within a few units.
* Art. 5(3): the first instalment is any amount from 15 % to 20 % of the amount due; "50 % of
  the balance still due" is rounded down to the smallest unit, the remainder going into the last
  instalment.
* Art. 5(1) and (3): the three instalments are computed on one amount due. The first falls on
  31 March 1982, before the evidence of Art. 2, point 3, closes on 30 April 1982
  (`first_payment_before_evidence_closes`), so it can only be computed on the Annex I amount,
  which includes the point 2 estimate (the ceiling); how a lower amount resulting from the
  evidence ("taking account of point 3 of Article 2") is passed on to the later instalments is
  not stated and not modelled.
* Art. 6(1): Annex I gives no amount for Denmark and Ireland, only "WAIVER (Waiver agreement to
  be signed)"; nothing is offset or paid for them under this Regulation.
* The parties are the Member States of Annex I; Greece, a Member State in 1982, is not listed
  there and is not a party here.

## Not modelled

* Art. 6(3): the national measures by which each competent authority passes from the national
  balance to the accounts of its institutions.
* Annex II, points 2 and 3: the apportionment of the German debt between types of sickness fund
  (proportions of the settlements of 1973 to 1976, then members in 1980 excluding pensioners)
  and the funds that pay (the Allgemeine Ortskrankenkasse Bonn, except for the Bundesknappschaft
  and the agricultural funds).
* The attribution of each Annex I amount to an article line: the flattened table is ambiguous
  for some cells (Luxembourg, France); only the column totals, which add up, are encoded.
-/

namespace EuLaw.Social.ItalianReimbursements

open EuLaw.Time
open EuLaw.Social.SocialSecurity (total)

/-! ## Art. 8 and the dates of the settlement -/

/-- Publication in the Official Journal, OJ L 75, 19.3.1982. -/
def published : Date := ⟨1982, 3, 19⟩

/-- Art. 8, first paragraph: entry into force on the day of publication. -/
def entryIntoForce : Date :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce published (some .dayOfPublication)

/-- Art. 8, second paragraph: application from 1 March 1982. -/
def application : Date := ⟨1982, 3, 1⟩

/-- Art. 8: in force on 19 March 1982; it applies from 1 March 1982, before its entry into
    force (CELLAR records both dates). -/
theorem retroactive : entryIntoForce = ⟨1982, 3, 19⟩ ∧ application < entryIntoForce := by
  decide

/-- Art. 1: benefits in kind provided up to 31 December 1980. -/
def benefitsUpTo : Date := ⟨1980, 12, 31⟩

/-- Art. 2, point 1: the claims on the INAM as they stood on 30 September 1981. -/
def claimsStatement : Date := ⟨1981, 9, 30⟩

/-- Art. 4(1) and (3): aggregation and exchange rate as at 31 December 1981. -/
def accountsDate : Date := ⟨1981, 12, 31⟩

/-- Art. 2, point 3, and Art. 6(2): the last day for documentary evidence and requests. -/
def requestDeadline : Date := ⟨1982, 4, 30⟩

/-- Art. 5(3): the three dates of payment. -/
def firstPayment : Date := ⟨1982, 3, 31⟩
/-- Art. 5(3), second indent. -/
def secondPayment : Date := ⟨1982, 6, 30⟩
/-- Art. 5(3), third indent, and Annex II, point 1(d): the last settlement. -/
def finalPayment : Date := ⟨1982, 12, 31⟩

/-- Annex II, point 1(d), and Annex I, footnote (1): the German amounts calculated by
    30 September 1982. -/
def germanCalculation : Date := ⟨1982, 9, 30⟩

/-- Every date the Regulation sets for an act to be done (Arts. 2(3), 5(3), 6(2), Annex II). -/
def deadlines : List Date :=
  [firstPayment, requestDeadline, secondPayment, germanCalculation, finalPayment]

/-- The first day on which nothing remains to be done under the Regulation. -/
def spentFrom : Date := ⟨1983, 1, 1⟩

/-- Arts. 5(3), 6(2) and Annex II, point 1(d): the dates are in order, the last is
    31 December 1982, and every one falls before `spentFrom`. -/
theorem every_deadline_before_spent :
    deadlines.all (fun d => decide (application ≤ d ∧ d ≤ finalPayment ∧ d < spentFrom)) := by
  decide

/-- Arts. 2(3) and 5(3): the first instalment falls due before the evidence closes. -/
theorem first_payment_before_evidence_closes : firstPayment < requestDeadline := by decide

/-- Art. 5(3): the first instalment fell due twelve days after entry into force. -/
theorem first_payment_twelve_days : firstPayment.toDays = entryIntoForce.toDays + 12 := by
  decide

/-! ## Art. 1: the claims within the special settlement -/

/-- The Member States with which Annex I settles accounts. -/
inductive Partner where
  | BE | DK | DE | FR | IE | LU | NL | UK
  deriving DecidableEq, Repr

/-- Art. 1: which side provided the benefits on behalf of the other. -/
inductive Provider where
  /-- An institution of the other Member State, on behalf of the INAM. -/
  | partnerInstitution
  /-- The INAM, on behalf of an institution of the other Member State. -/
  | inam
  deriving DecidableEq, Repr

/-- A claim for reimbursement under Art. 36 of Regulation 1408/71. -/
structure Claim where
  partner : Partner
  provider : Provider
  /-- A benefit in kind of sickness or maternity insurance. -/
  sicknessMaternityInKind : Bool
  providedOn : Date
  /-- The reimbursement was effected before the abolition of the INAM. -/
  reimbursed : Bool
  /-- A claim or debt of the "Cassa mutua provinciale di malattia di Bolzano". -/
  bolzano : Bool
  deriving DecidableEq, Repr

/-- Art. 1, first paragraph: reimbursements of sickness and maternity benefits in kind provided
    up to 31 December 1980, in either direction, not effected, are determined and effected under
    this Regulation, by way of derogation from Title V of Regulation 574/72; second paragraph:
    in the relations between Germany and Italy, the claims and debts of the Bolzano fund are
    not covered. -/
def inScope (c : Claim) : Bool :=
  c.sicknessMaternityInKind && decide (c.providedOn ≤ benefitsUpTo) && !c.reimbursed &&
    !(c.bolzano && c.partner == .DE)

/-- Art. 1: no benefit provided from 1 January 1981 is within the settlement. -/
theorem later_benefits_out (c : Claim) (h : benefitsUpTo < c.providedOn) : inScope c = false := by
  have : ¬ c.providedOn ≤ benefitsUpTo := fun h' => Nat.lt_irrefl _ (Nat.lt_of_lt_of_le h h')
  simp [inScope, this]

/-- Art. 1, second paragraph: the Bolzano exclusion is limited to the relations with Germany;
    a Bolzano claim on or by a French institution stays within the settlement. -/
theorem bolzano_only_germany (c : Claim) (h : c.partner ≠ .DE) :
    inScope { c with bolzano := true } = inScope { c with bolzano := false } := by
  simp [inScope, h]

/-! ## Art. 2: amounts under Art. 93 of Regulation 574/72 (actual expenditure) -/

/-- Art. 2, points 1 and 4, Art. 3, point 1: the sums claimed, account being taken of the
    accepted rejects. -/
def net (claimed acceptedRejects : Nat) : Nat := claimed - acceptedRejects

/-- A consignment of documentary evidence sent to the Italian Ministry of Health. -/
structure Evidence where
  postmark : Date
  amount : Nat
  deriving DecidableEq, Repr

/-- Art. 2, point 3: the evidence that counts, posted up to 30 April 1982, "the date of the
    postmark being recognized as the date of despatch". -/
def evidenceInTime (ev : List Evidence) : Nat :=
  total ((ev.filter (fun e => decide (e.postmark ≤ requestDeadline))).map (·.amount))

/-- The claims of the institutions of one Member State on the INAM (Italy as debtor). -/
structure ClaimsOnInam where
  /-- Art. 2, point 1: claimed on 30 September 1981 on documentary evidence. -/
  claimed : Nat
  acceptedRejects : Nat
  /-- Art. 2, point 2: estimate of the sums still claimable without documentary evidence. -/
  estimate : Nat
  /-- Art. 2, point 3: documentary evidence later sent for those sums. -/
  evidence : List Evidence
  deriving DecidableEq, Repr

/-- Art. 2, points 1 to 3: the point 1 sums as such, and for the point 2 sums the evidence
    posted in time, capped at the estimate. -/
def owedByItaly (c : ClaimsOnInam) : Nat :=
  net c.claimed c.acceptedRejects + min (evidenceInTime c.evidence) c.estimate

/-- Art. 2, point 3: the estimate is a ceiling. -/
theorem owedByItaly_le_ceiling (c : ClaimsOnInam) :
    owedByItaly c ≤ net c.claimed c.acceptedRejects + c.estimate := by
  simp only [owedByItaly]; omega

/-- Art. 2, point 3: below the ceiling, the evidenced amount is reimbursed. -/
theorem below_ceiling (c : ClaimsOnInam) (h : evidenceInTime c.evidence ≤ c.estimate) :
    owedByItaly c = net c.claimed c.acceptedRejects + evidenceInTime c.evidence := by
  simp only [owedByItaly]; omega

/-- Art. 2, point 3: the two readings of "this estimate" agree. Left, the first reading (the
    point 2 estimate caps the point 2 evidence); right, the second (the total of points 1 and 2
    caps all the evidence), written with the evidence made of the point 1 sums as aggregated,
    which were already claimed on documentary evidence (point 1), plus the point 2 evidence. -/
theorem ceiling_readings_agree (point1 estimate evidence2 : Nat) :
    point1 + min evidence2 estimate = min (point1 + evidence2) (point1 + estimate) := by
  omega

/-- The INAM's claims on the institutions of one Member State (Italy as creditor). -/
structure InamClaims where
  /-- Art. 2, point 4: claims submitted for the financial years 1976 and earlier. -/
  submitted : Nat
  acceptedRejects : Nat
  /-- Art. 2, point 5: the amount for each financial year 1977 to 1980 projected from the
      amounts reimbursed to the INAM for 1973 to 1976 (an input). -/
  projected : Nat → Nat
  /-- Art. 2, point 5: for Germany, the 1977 amount based on the documentary evidence the
      Italian Ministry communicated to the German liaison body. -/
  documented1977 : Nat

/-- Art. 2, point 5: the amount retained for one financial year. -/
def yearAmount (p : Partner) (c : InamClaims) (y : Nat) : Nat :=
  if p = .DE ∧ y = 1977 then c.documented1977 else c.projected y

/-- Art. 2, points 4 and 5: the INAM's claims, the years up to 1976 as such and 1977 to 1980
    by projection. -/
def owedToItaly (p : Partner) (c : InamClaims) : Nat :=
  net c.submitted c.acceptedRejects + total ([1977, 1978, 1979, 1980].map (yearAmount p c))

/-- Art. 2, point 5: only the German 1977 amount departs from the projection. -/
theorem projection_except_germany_1977 (p : Partner) (c : InamClaims) (y : Nat)
    (h : p ≠ .DE ∨ y ≠ 1977) : yearAmount p c y = c.projected y := by
  unfold yearAmount
  split <;> simp_all

/-! ## Art. 3: amounts under Arts. 94 and 95 of Regulation 574/72 (lump sums) -/

/-- The lump sums owed in one direction. -/
structure LumpSums where
  /-- Art. 3, point 1: the lump sums determined for benefits up to 1979. -/
  determined : Nat
  acceptedRejects : Nat
  /-- Art. 3, point 2: the average numbers of families (Art. 94) and of pensioners (Art. 95)
      for 1980, projected from 1977, 1978 and 1979 (inputs). -/
  families1980 : Nat
  pensioners1980 : Nat
  /-- The annual lump sum per family and per pensioner for 1980 (inputs). -/
  perFamily : Nat
  perPensioner : Nat
  deriving DecidableEq, Repr

/-- Art. 3, points 1 and 2. -/
def lumpSumsOwed (l : LumpSums) : Nat :=
  net l.determined l.acceptedRejects + l.families1980 * l.perFamily +
    l.pensioners1980 * l.perPensioner

/-- Annex II, point 1, applied by Art. 3, point 3: lump sums under Art. 94 (families) or
    Art. 95 (pensioners) of Regulation 574/72. -/
inductive LumpArticle where
  | art94 | art95
  deriving DecidableEq, Repr

/-- Annex II, point 1: how a German-Italian lump sum is determined. -/
inductive GermanMethod where
  /-- Title V of Regulation 574/72 and the Agreement between Germany and Italy of
      5 November 1968. -/
  | titleVAndAgreement1968
  /-- Title V of Regulation 574/72. -/
  | titleV
  /-- Projection of the settlement for 1977, 1978 and 1979, account being taken of the
      pensioners' register of the Allgemeine Ortskrankenkasse Bonn for 1977 to 1980. -/
  | projection
  deriving DecidableEq, Repr

/-- Annex II, point 1(a) to (c), in dealings between Germany and Italy (Art. 3, point 3):
    the method for a lump sum, by article, creditor and year; `none` for a year the Annex does
    not reach. -/
def germanMethod : LumpArticle → (italyCreditor : Bool) → (year : Nat) → Option GermanMethod
  | .art94, _, y => if y ≤ 1980 then some .titleVAndAgreement1968 else none
  | .art95, true, y =>
    if y ≤ 1979 then some .titleV else if y = 1980 then some .projection else none
  | .art95, false, y => if y ≤ 1980 then some .titleV else none

/-- Annex II, point 1(b) and (c): projection is used only for the Italian Art. 95 claim for
    1980. -/
theorem projection_only_italian_1980 (a : LumpArticle) (i : Bool) (y : Nat)
    (h : germanMethod a i y = some .projection) : a = .art95 ∧ i = true ∧ y = 1980 := by
  cases a <;> cases i <;> simp only [germanMethod] at h <;>
    (repeat' split at h) <;> simp_all

/-! ## Art. 4: aggregation, conversion into lire and offsetting -/

/-- Art. 4(3): an exchange rate, `lire` lire for `per` units of the partner's currency. -/
structure Rate where
  lire : Nat
  per : Nat
  deriving DecidableEq, Repr

/-- Art. 4(2): conversion into lire, rounded down. -/
def toLire (r : Rate) (x : Nat) : Nat := x * r.lire / r.per

/-- Art. 5(1) and (2): conversion from lire, rounded down. -/
def fromLire (r : Rate) (l : Nat) : Nat := l * r.per / r.lire

/-- Art. 4(1): the totals for one Member State as at 31 December 1981. -/
structure Account where
  /-- The claims of its institutions on the INAM (Arts. 2 and 3), in its currency. -/
  partnerClaims : Nat
  /-- The INAM's claims on its institutions (Arts. 2 and 3), in lire. -/
  italianClaims : Nat
  /-- An earlier offsetting operation already deducted (Annex I, France, footnote (2)). -/
  earlierOffset : Nat := 0
  deriving DecidableEq, Repr

/-- Art. 4(2): the balance of the offsetting, in lire. -/
inductive Balance where
  | italyOwes (lire : Nat)
  | italyOwed (lire : Nat)
  | even
  deriving DecidableEq, Repr

/-- Art. 4(2) and (3): the partner's claims converted into lire at the rate of
    31 December 1981, offset against the Italian claims. -/
def balance (r : Rate) (a : Account) : Balance :=
  let p := toLire r a.partnerClaims
  let i := a.italianClaims - a.earlierOffset
  if i < p then .italyOwes (p - i) else if p < i then .italyOwed (i - p) else .even

private theorem italyOwes_eq (r : Rate) (a : Account) (l : Nat)
    (h : balance r a = .italyOwes l) :
    l = toLire r a.partnerClaims - (a.italianClaims - a.earlierOffset) := by
  simp only [balance] at h
  split at h
  · injection h with h; exact h.symm
  · split at h <;> simp at h

private theorem italyOwed_eq (r : Rate) (a : Account) (l : Nat)
    (h : balance r a = .italyOwed l) :
    l = (a.italianClaims - a.earlierOffset) - toLire r a.partnerClaims := by
  simp only [balance] at h
  split at h
  · simp at h
  · split at h
    · injection h with h; exact h.symm
    · simp at h

/-- Art. 4(2): what Italy pays never exceeds the partner's claims in lire, and what it receives
    never exceeds its own claims. -/
theorem balance_bounds (r : Rate) (a : Account) :
    (∀ x, balance r a = .italyOwes x → x ≤ toLire r a.partnerClaims) ∧
    (∀ x, balance r a = .italyOwed x → x ≤ a.italianClaims) := by
  constructor
  · intro x h; rw [italyOwes_eq r a x h]; omega
  · intro x h; rw [italyOwed_eq r a x h]; omega

/-! ## Arts. 5 and 6: payment of the balance -/

/-- Art. 6(1): the waiver agreements of Annex I ("Waiver agreement to be signed"). -/
def waiver : Partner → Bool
  | .DK | .IE => true
  | _ => false

/-- Art. 5(1): the payment, in the currency of the creditor country. -/
inductive Payment where
  /-- Italy pays the partner, in the partner's currency. -/
  | byItaly (amount : Nat)
  /-- The partner pays Italy, in lire. -/
  | toItaly (lire : Nat)
  | none
  deriving DecidableEq, Repr

/-- Arts. 5(1) and 6(1): the amount to be reimbursed, a lire balance due by Italy being
    expressed in the partner's currency at the rate of 31 December 1981. -/
def payment (p : Partner) (r : Rate) (a : Account) : Payment :=
  if waiver p then .none else
  match balance r a with
  | .italyOwes l => .byItaly (fromLire r l)
  | .italyOwed l => .toItaly l
  | .even => .none

private theorem fromLire_toLire_le (r : Rate) (x y : Nat) :
    fromLire r (toLire r x - y) ≤ x := by
  unfold fromLire toLire
  rcases Nat.eq_zero_or_pos r.lire with h | h
  · simp [h]
  · apply Nat.div_le_of_le_mul
    have h1 : (x * r.lire / r.per - y) * r.per ≤ x * r.lire / r.per * r.per :=
      Nat.mul_le_mul_right _ (Nat.sub_le _ _)
    have h2 : x * r.lire / r.per * r.per ≤ x * r.lire := Nat.div_mul_le_self _ _
    rw [Nat.mul_comm r.lire x]
    omega

/-- Art. 5(1): what Italy pays in the partner's currency never exceeds the partner's claims. -/
theorem payment_le_claims (p : Partner) (r : Rate) (a : Account) (x : Nat)
    (h : payment p r a = .byItaly x) : x ≤ a.partnerClaims := by
  unfold payment at h
  split at h
  · simp at h
  · cases hb : balance r a with
    | italyOwes l =>
      rw [hb] at h
      simp only [Payment.byItaly.injEq] at h
      rw [← h, italyOwes_eq r a l hb]
      exact fromLire_toLire_le _ _ _
    | italyOwed l => rw [hb] at h; simp at h
    | even => rw [hb] at h; simp at h

/-- Art. 6(1): nothing is paid where a waiver agreement settles the accounts. -/
theorem waiver_no_payment (p : Partner) (r : Rate) (a : Account) (h : waiver p = true) :
    payment p r a = .none := by
  simp [payment, h]

/-- Art. 5(2): the cost of a payment to the debtor, converted at the rate of the day of
    payment (Italy buys the creditor's currency; a partner buys lire). -/
def costToDebtor (rateOfDay : Rate) : Payment → Nat
  | .byItaly x => toLire rateOfDay x
  | .toItaly l => fromLire rateOfDay l
  | .none => 0

/-- Art. 5(3), first indent: the first instalment, 15 to 20 % of the amount due. -/
def firstInRange (due first : Nat) : Bool :=
  1500 * due ≤ 10000 * first && 10000 * first ≤ 2000 * due

/-- Art. 5(3), second indent: 50 % of the balance still due, rounded down. -/
def secondInstalment (due first : Nat) : Nat := (due - first) / 2

/-- Art. 5(3), third indent: the balance outstanding. -/
def thirdInstalment (due first : Nat) : Nat := due - first - secondInstalment due first

/-- Art. 5(3): the three instalments pay exactly the amount due. -/
theorem instalments_sum (due first : Nat) (h : firstInRange due first = true) :
    first + secondInstalment due first + thirdInstalment due first = due := by
  simp only [firstInRange, Bool.and_eq_true, decide_eq_true_eq] at h
  simp only [secondInstalment, thirdInstalment]
  omega

/-- Art. 5(3): by 30 June 1982 between 57.5 % and 60 % of the amount due is paid (less one unit
    of rounding at most). -/
theorem paid_by_june (due first : Nat) (h : firstInRange due first = true) :
    11500 * due ≤ 20000 * (first + secondInstalment due first) + 10000 ∧
      20000 * (first + secondInstalment due first) ≤ 12000 * due := by
  simp only [firstInRange, Bool.and_eq_true, decide_eq_true_eq] at h
  simp only [secondInstalment]
  omega

/-- Art. 5(3): the last instalment is never smaller than the second. -/
theorem second_le_third (due first : Nat) (h : firstInRange due first = true) :
    secondInstalment due first ≤ thirdInstalment due first := by
  simp only [firstInRange, Bool.and_eq_true, decide_eq_true_eq] at h
  simp only [secondInstalment, thirdInstalment]
  omega

/-- Art. 6(2): by way of derogation from Art. 100 of Regulation 574/72, no request for
    reimbursement may be submitted after 30 April 1982, the date that also closes the evidence
    of Art. 2, point 3. -/
def requestAdmissible (submitted : Date) : Bool := decide (submitted ≤ requestDeadline)

/-! ## Art. 7 and Annex I: the amounts of the settlement -/

/-- One table of Annex I, as printed. Partner amounts in the partner's currency (pence for the
    United Kingdom), Italian amounts in lire. -/
structure AnnexITable where
  /-- Art. 4(1): the amounts of the partner as creditor, and their printed total. -/
  partnerLines : List Nat
  partnerTotal : Nat
  /-- Art. 4(1): the amounts of Italy as creditor, and their printed total. -/
  italianLines : List Nat
  italianTotal : Nat
  earlierOffset : Nat
  /-- Art. 4(2): the partner's total in lire and the Italian figure offset against it. -/
  partnerInLire : Nat
  italianOffset : Nat
  /-- Art. 4(2): the printed balance. -/
  printed : Balance
  deriving DecidableEq, Repr

/-- The printed totals are the sums of their lines. -/
def AnnexITable.totalsAdd (t : AnnexITable) : Bool :=
  total t.partnerLines == t.partnerTotal && total t.italianLines == t.italianTotal

/-- The Italian figure offset is the Art. 4(1) total less any earlier offsetting. -/
def AnnexITable.offsetMatches (t : AnnexITable) : Bool :=
  t.italianOffset == t.italianTotal - t.earlierOffset

/-- Art. 4(2): the balance computed from the two lire figures. -/
def AnnexITable.computed (t : AnnexITable) : Balance :=
  balance ⟨1, 1⟩ { partnerClaims := t.partnerInLire, italianClaims := t.italianOffset }

/-- The printed balance is the computed one. -/
def AnnexITable.balanceMatches (t : AnnexITable) : Bool := t.printed == t.computed

/-- Annex I, A and B: Belgium (Bfrs). Art. 5(1): 566 589 570 Bfrs. -/
def belgium : AnnexITable :=
  { partnerLines := [747427908, 66190047, 483815, 249407807], partnerTotal := 1063509577,
    italianLines := [2381011627, 1011732004, 12123931379], italianTotal := 15516675010,
    earlierOffset := 0, partnerInLire := 33208831000, italianOffset := 15516675010,
    printed := .italyOwes 17692155990 }

/-- Annex I, E and F: Germany (DM), provisional: the amounts in brackets, the lump sums of
    Art. 3 to be determined by the German management bodies by 30 September 1982
    (footnote (1)). -/
def germany : AnnexITable :=
  { partnerLines := [43976412, 6023588], partnerTotal := 50000000,
    italianLines := [27831565224], italianTotal := 27831565224,
    earlierOffset := 0, partnerInLire := 26664850000, italianOffset := 27831565224,
    printed := .italyOwed 1166715224 }

/-- Annex I, G and H: France (FF), with an earlier offsetting of 808 895 630 Lit
    (footnote (2)). Art. 5(1): 568 183 900 FF. -/
def france : AnnexITable :=
  { partnerLines := [523004819, 81593356, 50330885], partnerTotal := 654929060,
    italianLines := [1299250076, 2754450000, 14988420084], italianTotal := 19042120160,
    earlierOffset := 808895630, partnerInLire := 137661503910, italianOffset := 18233224530,
    printed := .italyOwes 119428279380 }

/-- Annex I, K and L: Luxembourg (Lfrs). -/
def luxembourg : AnnexITable :=
  { partnerLines := [9057823, 7707530], partnerTotal := 16765353,
    italianLines := [171081660, 188287740, 431319035], italianTotal := 790688435,
    earlierOffset := 0, partnerInLire := 523509885, italianOffset := 790688435,
    printed := .italyOwed 267178550 }

/-- Annex I, M and N: the Netherlands (Fl). Art. 5(1): 3 489 660 Fl. -/
def netherlands : AnnexITable :=
  { partnerLines := [5150315, 28862, 104909], partnerTotal := 5284086,
    italianLines := [372447205, 238347410, 261020350], italianTotal := 871814965,
    earlierOffset := 0, partnerInLire := 2567257330, italianOffset := 871815965,
    printed := .italyOwes 1695441365 }

/-- Annex I, O and P: the United Kingdom (pounds, here in pence, from the Italian and German
    texts). -/
def unitedKingdom : AnnexITable :=
  { partnerLines := [52219766, 81087864, 27446741], partnerTotal := 160754371,
    italianLines := [801967351, 2222176221, 804568514], italianTotal := 3828712086,
    earlierOffset := 0, partnerInLire := 3698958077, italianOffset := 3828712086,
    printed := .italyOwed 129754000 }

/-- Annex I: every printed total adds up, and the balances of Belgium, Germany, France and
    Luxembourg follow from the lire figures. -/
theorem annexI_consistent :
    [belgium, germany, france, luxembourg, netherlands, unitedKingdom].all (·.totalsAdd) ∧
    [belgium, germany, france, luxembourg].all
      (fun t => t.offsetMatches && t.balanceMatches) := by
  decide

/-- Annex I, as published in all three languages read: the Netherlands table offsets
    871 815 965 Lit, 1 000 Lit more than its Art. 4(1) total, and the printed balance follows
    the offset figure. -/
theorem netherlands_discrepancy :
    netherlands.italianOffset = netherlands.italianTotal + 1000 ∧
    netherlands.balanceMatches = true := by
  decide

/-- Annex I, as published: the United Kingdom balance is printed as 129 754 000 Lit, while the
    lire figures give 129 754 009 Lit. -/
theorem uk_discrepancy :
    unitedKingdom.computed = .italyOwed 129754009 ∧
    unitedKingdom.balanceMatches = false := by
  decide

/-- Annex I, summary of the offsetting operations in lire: Italy as debtor (Belgium, France,
    the Netherlands) and as creditor (Germany, provisional, Luxembourg, the United Kingdom). -/
def italyDebts : List Nat := [17692155990, 119428279380, 1695441365]
/-- Annex I, summary, Italy as creditor. -/
def italyCredits : List Nat := [1166715224, 267178550, 129754000]

/-- Annex I, summary: the printed totals 138 815 876 735 Lit and (1 563 647 774) Lit, and
    "Total I - Total II", for which no figure is printed: 137 252 228 961 Lit due by Italy. -/
theorem summary_totals :
    total italyDebts = 138815876735 ∧ total italyCredits = 1563647774 ∧
    total italyDebts - total italyCredits = 137252228961 := by
  decide

end EuLaw.Social.ItalianReimbursements
