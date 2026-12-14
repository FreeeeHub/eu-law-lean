import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.Population2026

/-!
# Union financial assistance to Member States and partners

Five Council or Parliament and Council acts of chapter 10 (Economic and monetary policy) of the
Directory of Union legislation in force, all about Union lending or grants financed by Union
borrowing:

* Regulation (EEC) No 907/73 establishing a European Monetary Cooperation Fund (EMCF), OJ L 89,
  5.4.1973, p. 2 (CELEX 31973R0907).
* Council Regulation (EC) No 332/2002 establishing a facility providing medium-term financial
  assistance for Member States' balances of payments, OJ L 53, 23.2.2002, p. 1 (CELEX 32002R0332),
  as amended by Regulations (EC) No 1360/2008 and No 431/2009 (consolidated 02002R0332-20090528).
* Council Regulation (EU) No 407/2010 establishing a European financial stabilisation mechanism
  (EFSM), OJ L 118, 12.5.2010, p. 1 (CELEX 32010R0407), as amended by Regulation (EU) 2015/1360
  (consolidated 02010R0407-20150808).
* Regulation (EU) 2021/241 establishing the Recovery and Resilience Facility (RRF), OJ L 57,
  18.2.2021, p. 17 (CELEX 32021R0241), as amended by Regulations (EU) 2023/435 (REPowerEU) and
  2024/795 (STEP) (consolidated 02021R0241-20240301).
* Regulation (EU) 2025/535 establishing the Reform and Growth Facility for the Republic of
  Moldova, OJ L, 2025/535, 21.3.2025 (CELEX 32025R0535), never amended.

Texts retrieved from CELLAR on 10 December 2026.

## Legal status on 10 December 2026

* Regulation 907/73 is spent although CELLAR flags it in force. The Treaty of Maastricht gave the
  European Monetary Institute, established at the start of the second stage of EMU on
  1 January 1994, the task to "take over the tasks of the European Monetary Cooperation Fund,
  which shall be dissolved" (Art. 109f(2), fifth indent, EC Treaty as amended at Maastricht; the
  modalities are in the Protocol on the Statute of the EMI). The ECB archives record the EMCF as
  dissolved on 1 January 1994. The EMI was itself replaced by the ECB in 1998. No act repeals
  907/73 expressly. The unit of account of Art. 5 of its Statutes (gold value) had already been
  replaced by the ECU (Regulation (EEC) No 3180/78) and the ECU by the euro at par (Regulation (EC)
  No 1103/97, Art. 2).
* Regulation 332/2002 is in force and applicable: the facility for Member States outside the
  euro area. Its ceiling went from EUR 12 billion (original text) to EUR 25 billion
  (Regulation 1360/2008, from 1 January 2009) and to EUR 50 billion (Regulation 431/2009, from
  28 May 2009). Not amended since 2009.
* Regulation 407/2010 is in force. Correction to the task brief: its text sets no
  EUR 60 billion ceiling. Art. 2(2) limits the outstanding amount to "the margin available under
  the own resources ceiling for payment appropriations". The EUR 60 billion figure is the political
  envelope announced by the Council (ECOFIN) on 9 and 10 May 2010; it is recorded here only as a
  constant that the legal test does not use. Regulation 2015/1360 added Art. 3(2a)
  (compensation of non-euro Member States) for the July 2015 bridge loan to Greece.
* Regulation 2021/241 is in force. Last amendment: Regulation 2024/795 (STEP), from 1 March 2024.
  No amendment in 2025 or 2026: the European Parliament asked in September 2025 for an 18-month
  extension, and the Commission refused to propose one (the deadlines are also tied to the Own
  Resources Decision and Regulation 2020/2094). On 10 December 2026 the deadline for milestones and
  targets (31 August 2026, Arts. 18(4)(i), 20(5)(d)) has passed and payments remain possible until
  31 December 2026 (Art. 24(1)). The ex post evaluation is due by 31 December 2028 (Art. 32(1)).
  The 30 September 2026 deadline for the last payment requests comes from the Commission's
  closure communication, not from the Regulation; it is not modelled as law.
* Regulation 2025/535 (identified: Reform and Growth Facility for the Republic of Moldova,
  2025-2027) is in force from 22 March 2025 and never amended.

## Corrections to the task brief (verified figures)

* RRF amounts: EUR 312 500 000 000 non-repayable and EUR 360 000 000 000 loans, both in 2018
  prices (Art. 6(1)). The EUR 385.8 billion figure is the loan amount in current prices, which the
  Regulation does not state. Annex IV gives the non-repayable maximum contributions in current
  prices: EUR 234 461 000 thousand (70 % part) plus EUR 103 508 000 thousand (30 % part, indicative)
  = EUR 337 969 000 thousand. Plus EUR 20 000 000 000 of REPowerEU ETS revenue (Art. 21a).
* 37 % climate, 20 % digital, loans at most 6.8 % of 2019 GNI (unless exceptional circumstances,
  Art. 14(6)), payments by 31 December 2026: confirmed. The "end 31 December 2026" is the payment
  deadline of Art. 24(1); the Regulation has no general expiry date.
* EFSM: no EUR 60 billion in the text (above).

## Arithmetic

Amounts are natural numbers of euros (Annex IV and IVa: thousands of euros, as printed). Shares
are tested without division (`100 * part ≥ 37 * total`); where a cap needs a division it rounds
down, which is the cautious side for a ceiling. Dates are `EuLaw.Time.Date`; time limits in
months use Reg. 1182/71 Art. 3(2)(c) via `Date.addMonths`, without the Art. 3(4) extension
(these are limits for the institutions' own acts, not for a party).
-/

namespace EuLaw.Economy.Assistance

open EuLaw.Time EuLaw.Time.Reg1182_71
open EuLaw.Institutions (MemberState)

/-! ## Common tools: TARGET2 and business days counted backwards -/

/-- The previous day (inclusive) that is a business day, searching at most `fuel` days back.
    Business days are those that are neither weekends nor in `hol` (for TARGET2: 1 January,
    Good Friday, Easter Monday, 1 May, 25 and 26 December). -/
def prevBusinessDay (hol : List Date) : Nat → Nat → Nat
  | 0, n => n
  | f + 1, n => if isWorkingDay hol n then n else prevBusinessDay hol f (n - 1)

theorem prevBusinessDay_le (hol : List Date) (f n : Nat) : prevBusinessDay hol f n ≤ n := by
  induction f generalizing n with
  | zero => simp [prevBusinessDay]
  | succ f ih =>
    simp only [prevBusinessDay]
    split
    · exact Nat.le_refl n
    · have := ih (n - 1); omega

/-- One business day back from day number `n`. -/
def stepBack (hol : List Date) (n : Nat) : Nat := prevBusinessDay hol 30 (n - 1)

/-- The day number `k` business days before the day number `due`: the date by which a payment
    "k business days prior to the due date" must be made. -/
def businessDaysBefore (hol : List Date) : Nat → Nat → Nat
  | 0, n => n
  | k + 1, n => businessDaysBefore hol k (stepBack hol n)

/-- Counting `k` business days back moves at least `k` calendar days back. -/
theorem businessDaysBefore_le (hol : List Date) (k n : Nat) :
    businessDaysBefore hol k n ≤ n - k := by
  induction k generalizing n with
  | zero => simp [businessDaysBefore]
  | succ k ih =>
    simp only [businessDaysBefore]
    have h1 := ih (stepBack hol n)
    have h2 : stepBack hol n ≤ n - 1 := prevBusinessDay_le hol 30 (n - 1)
    omega

/-- Counting `j + k` business days back is counting `k`, then `j`. -/
theorem businessDaysBefore_add (hol : List Date) (j k n : Nat) :
    businessDaysBefore hol (j + k) n = businessDaysBefore hol j (businessDaysBefore hol k n) := by
  induction k generalizing n with
  | zero => simp [businessDaysBefore]
  | succ k ih =>
    rw [← Nat.add_assoc]
    simp only [businessDaysBefore]
    exact ih _

/-- A longer notice in business days means an earlier (or equal) transfer date. -/
theorem businessDaysBefore_antitone (hol : List Date) {k m : Nat} (h : k ≤ m) (n : Nat) :
    businessDaysBefore hol m n ≤ businessDaysBefore hol k n := by
  have hm : m = (m - k) + k := by omega
  rw [hm, businessDaysBefore_add]
  have := businessDaysBefore_le hol (m - k) (businessDaysBefore hol k n)
  omega

/-- TARGET2 closing days in 2026 (weekends are closed anyway): New Year's Day, Good Friday
    (3 April), Easter Monday (6 April), Labour Day, Christmas Day and 26 December. -/
def target2Holidays2026 : List Date :=
  [⟨2026, 1, 1⟩, ⟨2026, 4, 3⟩, ⟨2026, 4, 6⟩, ⟨2026, 5, 1⟩, ⟨2026, 12, 25⟩, ⟨2026, 12, 26⟩]

/-- A ceiling on an outstanding amount: a new loan may be granted only if the outstanding amount
    stays within the ceiling. -/
def withinCeiling (ceiling outstanding new : Nat) : Bool := outstanding + new ≤ ceiling

/-- A higher ceiling never forbids a loan that a lower ceiling allows. -/
theorem withinCeiling_mono {c₁ c₂ : Nat} (h : c₁ ≤ c₂) (o n : Nat)
    (hw : withinCeiling c₁ o n = true) : withinCeiling c₂ o n = true := by
  simp [withinCeiling] at *; omega

/-- Euro area on 10 December 2026: 21 Member States (Bulgaria joined on 1 January 2026). Not
    in the euro area: Czechia, Denmark (opt-out), Hungary, Poland, Romania, Sweden. -/
def usesEuro2026 : MemberState → Bool
  | .czechia | .denmark | .hungary | .poland | .romania | .sweden => false
  | _ => true

/-! ## Regulation (EEC) No 907/73: European Monetary Cooperation Fund (spent) -/

namespace EMCF

/-- Adopted on 3 April 1973 (Luxembourg). -/
def adopted : Date := ⟨1973, 4, 3⟩
/-- Art. 6: entry into force on 6 April 1973. -/
def inForce : Date := ⟨1973, 4, 6⟩
/-- Dissolution of the Fund, its tasks taken over by the EMI: 1 January 1994, start of the
    second stage of EMU (Art. 109f(2) EC Treaty as amended at Maastricht). -/
def dissolved : Date := ⟨1994, 1, 1⟩

/-- The Fund exists (and the Regulation has an object) between entry into force and
    dissolution. -/
def exists_ (d : Date) : Bool := decide (inForce ≤ d) && decide (d < dissolved)

/-- The Regulation is spent on 10 December 2026. -/
theorem spent_2026 : exists_ ⟨2026, 12, 10⟩ = false := by decide

/-- The Fund operated for more than twenty years. -/
theorem lifetime : dissolved.toDays - inForce.toDays = 7575 := by decide

/-- Statutes, Art. 1: members of the Board of Governors: the governors of the central banks, a
    member of the Luxembourg currency authorities (votes only when Luxembourg's rights are not
    exercised by the National Bank of Belgium under the BLEU) and a non-voting member of the
    Commission. -/
inductive BoardMember where
  | centralBankGovernor
  | luxembourgAuthority
  | commission
  deriving DecidableEq, Repr

/-- Statutes, Art. 1: who takes part in decisions. `bleuRepresents` is true when the National
    Bank of Belgium exercises Luxembourg's rights. -/
def votes (bleuRepresents : Bool) : BoardMember → Bool
  | .centralBankGovernor => true
  | .luxembourgAuthority => !bleuRepresents
  | .commission => false

/-- Statutes, Art. 2: activity reports drawn up on 30 June and 31 December. -/
def reportDates (y : Nat) : List Date := [⟨y, 6, 30⟩, ⟨y, 12, 31⟩]

/-- Statutes, Art. 5: the European monetary unit of account is worth 0.788867088 grammes of fine
    gold, stored in nanogrammes. -/
def unitOfAccountNanogrammes : Nat := 788867088

/-- Direction of a parity change. -/
inductive Direction where
  | up
  | down
  deriving DecidableEq, Repr

/-- A change in the parity or central rate of one Member State's currency, announced on day
    number `day`, of `ppm` parts per million in direction `dir`. -/
structure ParityChange where
  dir : Direction
  ppm : Nat
  day : Nat
  deriving DecidableEq, Repr

/-- Minimum of a non-empty list given as head and tail. -/
def minOf (x : Nat) (xs : List Nat) : Nat := xs.foldr min x

theorem minOf_le_head (x : Nat) (xs : List Nat) : minOf x xs ≤ x := by
  induction xs with
  | nil => simp [minOf]
  | cons y ys ih => simp only [minOf, List.foldr] at *; omega

theorem minOf_le (x : Nat) (xs : List Nat) : ∀ y ∈ xs, minOf x xs ≤ y := by
  induction xs with
  | nil => simp
  | cons z zs ih =>
    intro y hy
    simp only [minOf, List.foldr] at *
    rcases List.mem_cons.mp hy with h | h
    · subst h; omega
    · have := ih y h; omega

/-- Statutes, Art. 5, second and third subparagraphs: when all Member States change their parity
    or central rate within three days of the first announcement, in the same direction, the unit
    of account changes automatically in that direction by the smallest of the changes (equal to
    the common change if all are equal). `allStates` says whether every Member State changed.
    `none`: no automatic change (any change then needs a unanimous Council decision, fourth
    subparagraph). The Council may decide a larger change within the three days; not modelled. -/
def automaticChange (allStates : Bool) : List ParityChange → Option (Direction × Nat)
  | [] => none
  | c :: cs =>
      if allStates && cs.all (fun x => x.dir == c.dir && x.day ≤ c.day + 3 && c.day ≤ x.day)
      then some (c.dir, minOf c.ppm (cs.map (·.ppm)))
      else none

/-- The automatic change never exceeds any single Member State's change. -/
theorem automaticChange_le (allStates : Bool) (c : ParityChange) (cs : List ParityChange)
    (d : Direction) (m : Nat) (h : automaticChange allStates (c :: cs) = some (d, m)) :
    m ≤ c.ppm ∧ ∀ x ∈ cs, m ≤ x.ppm := by
  simp only [automaticChange] at h
  split at h
  · simp only [Option.some.injEq, Prod.mk.injEq] at h
    obtain ⟨_, rfl⟩ := h
    exact ⟨minOf_le_head _ _, fun x hx => minOf_le _ _ _ (List.mem_map_of_mem hx)⟩
  · exact absurd h (by simp)

/-- No automatic change if not every Member State changed its parity. -/
theorem automaticChange_partial (cs : List ParityChange) : automaticChange false cs = none := by
  cases cs <;> simp [automaticChange]

end EMCF

/-! ## Regulation (EC) No 332/2002: balance-of-payments facility -/

namespace BoP

/-- Published in OJ L 53 of 23 February 2002; Art. 12: in force the following day. -/
def inForce : Date := ⟨2002, 2, 24⟩
/-- Regulation (EC) No 1360/2008 (OJ L 352, 31.12.2008): ceiling EUR 25 billion from
    1 January 2009. -/
def raise2009a : Date := ⟨2009, 1, 1⟩
/-- Regulation (EC) No 431/2009: ceiling EUR 50 billion from 28 May 2009. -/
def raise2009b : Date := ⟨2009, 5, 28⟩

/-- Art. 1(1), second subparagraph: ceiling on the outstanding principal of loans, by date
    (0 before entry into force). -/
def ceilingOn (d : Date) : Nat :=
  if d.toDays < inForce.toDays then 0
  else if d.toDays < raise2009a.toDays then 12000000000
  else if d.toDays < raise2009b.toDays then 25000000000
  else 50000000000

/-- The ceiling in force on 10 December 2026 is EUR 50 billion. -/
theorem ceiling_2026 : ceilingOn ⟨2026, 12, 10⟩ = 50000000000 := by decide

/-- The ceiling has only ever been raised. -/
theorem ceilingOn_mono {a b : Date} (h : a ≤ b) : ceilingOn a ≤ ceilingOn b := by
  have h' : a.toDays ≤ b.toDays := h
  have h1 : inForce.toDays < raise2009a.toDays := by decide
  have h2 : raise2009a.toDays < raise2009b.toDays := by decide
  unfold ceilingOn
  split <;> split <;> (try split) <;> (try split) <;> (try split) <;> (try split) <;> omega

/-- Art. 1(1): only Member States that have not adopted the euro may benefit, and only when
    experiencing or seriously threatened with difficulties in their balance of current payments or
    capital movements. -/
def eligible (usesEuro difficulties : Bool) : Bool := !usesEuro && difficulties

/-- A euro-area Member State is never eligible, whatever its difficulties. -/
theorem euro_not_eligible (d : Bool) : eligible true d = false := by simp [eligible]

/-- Eligible Member States on 10 December 2026, if in difficulty. -/
def eligible2026 (ms : MemberState) : Bool := eligible (usesEuro2026 ms) true

/-- Art. 3(1): who may take the initiative. -/
inductive Initiative where
  | commission
  | memberState
  deriving DecidableEq, Repr

/-- Art. 3(1)(a): a Commission initiative needs the agreement of the Member State seeking
    financing; Art. 3(1)(b): the Member State in difficulty may itself take the initiative. -/
def initiativeValid (who : Initiative) (msAgrees : Bool) : Bool :=
  match who with
  | .commission => msAgrees
  | .memberState => true

/-- Art. 2: before calling on financing from outside the Union subject to economic policy
    conditions (for example the IMF), a non-euro Member State must first consult the Commission
    and the other Member States within the Economic and Financial Committee. -/
def mayCallExternal (usesEuro conditional consultedFirst : Bool) : Bool :=
  usesEuro || !conditional || consultedFirst

/-- A loan request (Art. 3(2)) and its Council decision (Art. 3(2), Art. 8). -/
structure Decision where
  amount : Nat
  /-- Average duration in months. -/
  avgDurationMonths : Nat
  /-- Number of instalments: "as a rule" more than one. -/
  instalments : Nat
  /-- Memorandum of Understanding concluded with the Commission (Art. 3a). -/
  mou : Bool
  deriving DecidableEq, Repr

/-- Art. 1(1), 3, 3a: a loan may be granted on date `d` to an eligible Member State, within the
    ceiling, with an MoU, on a Council decision by qualified majority (Art. 8). -/
def mayGrant (d : Date) (elig qmv : Bool) (outstanding : Nat) (dec : Decision) : Bool :=
  elig && qmv && dec.mou && withinCeiling (ceilingOn d) outstanding dec.amount

/-- Art. 5: the next instalment is released by the Commission, after an opinion of the Economic
    and Financial Committee, only if the economic policy complies with the adjustment programme,
    the Council conditions and the MoU. -/
def releaseInstalment (efcOpinion complies : Bool) : Bool := efcOpinion && complies

/-- Art. 7(2): refinancing or restructuring may neither extend the average duration nor increase
    the capital outstanding at the date of the operation. -/
def refinancingAllowed (oldDuration newDuration oldCapital newCapital : Nat) : Bool :=
  newDuration ≤ oldDuration && newCapital ≤ oldCapital

/-- Art. 7(5): principal and interest are transferred to the ECB account seven TARGET2 business
    days before the due date. -/
def transferDay (hol : List Date) (due : Date) : Date :=
  Date.ofDays (businessDaysBefore hol 7 due.toDays)

/-- Art. 10: the Council reviews the facility every three years. -/
def reviewIntervalYears : Nat := 3

end BoP

/-! ## Regulation (EU) No 407/2010: European financial stabilisation mechanism -/

namespace EFSM

/-- Published in OJ L 118 of 12 May 2010; Art. 10: in force the following day. -/
def inForce : Date := ⟨2010, 5, 13⟩
/-- Regulation (EU) 2015/1360 (Art. 3(2a)) in force from 8 August 2015. -/
def amendment2015 : Date := ⟨2015, 8, 8⟩

/-- The EUR 60 billion envelope announced by ECOFIN on 9-10 May 2010. Not a legal ceiling: the
    Regulation's limit is `ceiling` below. -/
def politicalEnvelope : Nat := 60000000000

/-- Art. 2(2): outstanding loans and credit lines are limited to the margin available under the
    own resources ceiling for payment appropriations: the own resources ceiling minus the payment
    appropriations already used (both inputs, in euros). -/
def ceiling (ownResourcesCeiling paymentAppropriations : Nat) : Nat :=
  ownResourcesCeiling - paymentAppropriations

/-- Counterexample to the brief: the legal test may allow more than EUR 60 billion when the
    margin is larger. -/
theorem not_limited_to_60bn :
    withinCeiling (ceiling 1500000000000 1400000000000) 50000000000 20000000000 = true ∧
    50000000000 + 20000000000 > politicalEnvelope := by decide

/-- Art. 1: any Member State (euro area or not) experiencing or seriously threatened with a
    severe economic or financial disturbance caused by exceptional occurrences beyond its
    control. -/
def eligible (severeDisturbance exceptionalBeyondControl : Bool) : Bool :=
  severeDisturbance && exceptionalBeyondControl

/-- Unlike the balance-of-payments facility, the EFSM is open to euro-area Member States. -/
theorem euro_state_EFSM_not_BoP :
    eligible true true = true ∧ BoP.eligible true true = false := by decide

/-- Art. 2(1): a loan or a credit line. -/
inductive Form where
  | loan
  | creditLine
  deriving DecidableEq, Repr

/-- Art. 3(3) and 3(4): contents required of the Council decision. -/
structure Decision where
  form : Form
  amount : Nat
  /-- Loans: average maturity, pricing formula, maximum number of instalments, availability
      period (Art. 3(3)(a)). Credit lines: availability fee, pricing formula, availability period
      (Art. 3(4)(a)). Abstracted as one flag. -/
  financialTermsSet : Bool
  /-- Art. 3(3)(b), 3(4)(b): general economic policy conditions, defined by the Commission in
      consultation with the ECB. -/
  conditions : Bool
  /-- Art. 3(3)(c), 3(4)(c): approval of the adjustment programme. -/
  programmeApproved : Bool
  deriving DecidableEq, Repr

/-- Art. 3(2a), inserted by Regulation 2015/1360: for a euro-area beneficiary, legally binding
    provisions guaranteeing immediate and full compensation of the non-euro Member States, with a
    dedicated arrangement in place before disbursement. -/
def compensationOk (beneficiaryUsesEuro arrangementInPlace : Bool) : Bool :=
  !beneficiaryUsesEuro || arrangementInPlace

/-- Arts. 2 and 3: assistance may be granted on a qualified-majority Council decision (Art. 3(2))
    with complete contents, an MoU (Art. 3(5)), within the own resources margin, and, for a euro
    area beneficiary disbursed after 8 August 2015, the compensation arrangement. -/
def mayDisburse (d : Date) (elig qmv mou beneficiaryUsesEuro arrangement : Bool)
    (margin outstanding : Nat) (dec : Decision) : Bool :=
  elig && qmv && mou && dec.financialTermsSet && dec.conditions && dec.programmeApproved &&
  withinCeiling margin outstanding dec.amount &&
  (decide (d < amendment2015) || compensationOk beneficiaryUsesEuro arrangement)

/-- From 8 August 2015 a euro-area beneficiary cannot be paid without the compensation
    arrangement for non-euro Member States. -/
theorem no_disbursement_without_compensation (d : Date) (h : ¬ d < amendment2015)
    (elig qmv mou : Bool) (margin outstanding : Nat) (dec : Decision) :
    mayDisburse d elig qmv mou true false margin outstanding dec = false := by
  simp [mayDisburse, compensationOk, h]

/-- Art. 3(6): the Commission re-examines the conditions at least every six months. -/
def reexaminationDue (lastReview : Date) : Date := lastReview.addMonths 6

/-- Art. 9(1): first implementation report within six months of entry into force. -/
def firstReportDeadline : Date := inForce.addMonths 6

/-- Art. 4 (loans) and Art. 5 (credit lines): disbursement as a rule in instalments; for a credit
    line the beneficiary informs the Commission in advance of a drawdown; in both cases release
    follows a positive Commission verification of compliance. -/
def release (form : Form) (priorNotice complies : Bool) : Bool :=
  match form with
  | .loan => complies
  | .creditLine => priorNotice && complies

/-- Art. 8(2): transfer to the ECB fourteen TARGET2 business days before the due date. -/
def transferDay (hol : List Date) (due : Date) : Date :=
  Date.ofDays (businessDaysBefore hol 14 due.toDays)

/-- The EFSM transfer (14 business days) is never later than the balance-of-payments transfer
    (7 business days) for the same due date. -/
theorem efsm_transfer_earlier (hol : List Date) (due : Date) :
    businessDaysBefore hol 14 due.toDays ≤ businessDaysBefore hol 7 due.toDays :=
  businessDaysBefore_antitone hol (by decide) _

end EFSM

/-! ## Regulation (EU) 2021/241: Recovery and Resilience Facility -/

namespace RRF

/-- Published in OJ L 57 of 18 February 2021; Art. 36: in force the following day (also the date
    of the delegation, Art. 33(2)). -/
def inForce : Date := ⟨2021, 2, 19⟩
/-- Art. 17(2): measures started from 1 February 2020 are eligible. -/
def eligibleFrom : Date := ⟨2020, 2, 1⟩
/-- Art. 17(2), 21c(1): new REPowerEU reforms and investments only if started from
    1 February 2022. -/
def repowerEligibleFrom : Date := ⟨2022, 2, 1⟩
/-- Art. 18(4)(i), 20(5)(d): milestones and targets to be completed by 31 August 2026. -/
def milestoneDeadline : Date := ⟨2026, 8, 31⟩
/-- Art. 24(1): payments made by 31 December 2026. -/
def paymentDeadline : Date := ⟨2026, 12, 31⟩
/-- Art. 14(1): loans may be granted until 31 December 2023; Art. 14(2): requested until
    31 August 2023. -/
def loanGrantDeadline : Date := ⟨2023, 12, 31⟩
def loanRequestDeadline : Date := ⟨2023, 8, 31⟩
/-- Art. 21c(6)(d): oil and gas measures exempted from DNSH must be in operation by
    31 December 2026. -/
def dnshDerogationOperation : Date := ⟨2026, 12, 31⟩
/-- Art. 32(1): mid-term evaluation by 20 February 2024; ex post evaluation by
    31 December 2028. -/
def evaluationDeadline : Date := ⟨2024, 2, 20⟩
def expostDeadline : Date := ⟨2028, 12, 31⟩

/-- Art. 6(1)(a): non-repayable support, EUR, 2018 prices. -/
def grants2018 : Nat := 312500000000
/-- Art. 6(1)(b): loan support, EUR, 2018 prices. -/
def loans2018 : Nat := 360000000000
/-- Art. 21a(1): REPowerEU ETS revenue, EUR, current prices. -/
def repowerRevenue : Nat := 20000000000

/-- NextGenerationEU amount of the Facility in 2018 prices: EUR 672.5 billion. -/
theorem total2018 : grants2018 + loans2018 = 672500000000 := by decide

/-- Arts. 11(1), 12(2) and 12(3): the non-repayable amount is split 70 % (allocated until
    31 December 2022) and 30 % (allocated in 2023); in 2018 prices, EUR 218.75 billion and
    EUR 93.75 billion. -/
theorem split_70_30 :
    grants2018 * 70 / 100 = 218750000000 ∧ grants2018 * 30 / 100 = 93750000000 ∧
    grants2018 * 70 / 100 + grants2018 * 30 / 100 = grants2018 := by decide

/-! ### Phases on a given date -/

/-- What can still happen under the Facility on a date. -/
inductive Phase where
  | notInForce
  /-- Milestones and targets may still be fulfilled and payments made. -/
  | implementation
  /-- After 31 August 2026: no milestone counts any more; payments still possible. -/
  | paymentsOnly
  /-- After 31 December 2026: no payment; evaluation, audits and recoveries only. -/
  | closure
  deriving DecidableEq, Repr

def phase (d : Date) : Phase :=
  if d < inForce then .notInForce
  else if d ≤ milestoneDeadline then .implementation
  else if d ≤ paymentDeadline then .paymentsOnly
  else .closure

/-- On 10 December 2026 only payments for milestones already fulfilled remain possible. -/
theorem phase_2026_12_10 : phase ⟨2026, 12, 10⟩ = .paymentsOnly := by decide

/-- A milestone can count only if completed by 31 August 2026 (Art. 20(5)(d)). -/
def milestoneCounts (completed : Date) : Bool := decide (completed ≤ milestoneDeadline)

/-- A payment can be made only by 31 December 2026 (Art. 24(1)). -/
def paymentPossible (d : Date) : Bool := decide (d ≤ paymentDeadline)

/-- A measure is eligible if started from 1 February 2020, or, for new REPowerEU measures, from
    1 February 2022 (Art. 17(2)). -/
def measureEligible (newRepower : Bool) (start : Date) : Bool :=
  if newRepower then decide (repowerEligibleFrom ≤ start) else decide (eligibleFrom ≤ start)

/-! ### Maximum financial contribution (Art. 11, Annexes I to IV) -/

/-- Annex I: allocation key `ν = 0.7 κ + 0.3 α`, keys in parts per million; maximum financial
    contribution `MFC = ν × FS`, rounded down. -/
def mfc (fs kappa alpha : Nat) : Nat := fs * (7 * kappa + 3 * alpha) / 10000000

/-- Annex I: the inverse of GDP per capita is capped at 150 % of the Union average (both as
    per-mille ratios to the Union average). -/
def cappedInverseGdp (ratioPermille : Nat) : Nat := min ratioPermille 1500

/-- Annex I: the deviation of the unemployment rate from the Union average is capped at 150 %,
    and at 75 % for Member States with GNI per capita above the Union average. -/
def cappedUnemployment (aboveAverageGni : Bool) (ratioPermille : Nat) : Nat :=
  min ratioPermille (if aboveAverageGni then 750 else 1500)

/-- The cap for wealthier Member States is the stricter one. -/
theorem wealthier_cap_stricter (r : Nat) :
    cappedUnemployment true r ≤ cappedUnemployment false r := by
  simp [cappedUnemployment]; omega

/-- One row of Annex IV: share of the 70 % part (in hundredths of a percent), amount (EUR
    thousand, current prices), share and amount of the 30 % part (indicative, Autumn 2020
    forecasts), and total. -/
structure AnnexIVRow where
  share70 : Nat
  amount70 : Nat
  share30 : Nat
  amount30 : Nat
  total : Nat
  deriving DecidableEq, Repr

/-- Annex IV, as printed (EUR thousand). -/
def annexIV : MemberState → AnnexIVRow
  | .belgium => ⟨156, 3646437, 220, 2278834, 5925271⟩
  | .bulgaria => ⟨198, 4637074, 158, 1631632, 6268706⟩
  | .czechia => ⟨151, 3538166, 341, 3533509, 7071676⟩
  | .denmark => ⟨56, 1303142, 24, 248604, 1551746⟩
  | .germany => ⟨695, 16294947, 901, 9324228, 25619175⟩
  | .estonia => ⟨32, 759715, 20, 209800, 969515⟩
  | .ireland => ⟨39, 914572, 7, 74615, 989186⟩
  | .greece => ⟨577, 13518285, 411, 4255610, 17773895⟩
  | .spain => ⟨1988, 46603232, 2215, 22924818, 69528050⟩
  | .france => ⟨1038, 24328797, 1454, 15048278, 39377074⟩
  | .croatia => ⟨198, 4632793, 161, 1664039, 6296831⟩
  | .italy => ⟨2045, 47935755, 2025, 20960078, 68895833⟩
  | .cyprus => ⟨35, 818396, 18, 187774, 1006170⟩
  | .latvia => ⟨70, 1641145, 31, 321944, 1963088⟩
  | .lithuania => ⟨89, 2092239, 13, 132450, 2224690⟩
  | .luxembourg => ⟨3, 76643, 2, 16883, 93526⟩
  | .hungary => ⟨198, 4640462, 245, 2535376, 7175838⟩
  | .malta => ⟨7, 171103, 14, 145371, 316474⟩
  | .netherlands => ⟨168, 3930283, 196, 2032041, 5962324⟩
  | .austria => ⟨95, 2231230, 119, 1230938, 3462169⟩
  | .poland => ⟨865, 20275293, 346, 3581694, 23856987⟩
  | .portugal => ⟨416, 9760675, 401, 4149713, 13910387⟩
  | .romania => ⟨436, 10213809, 390, 4034211, 14248020⟩
  | .slovenia => ⟨55, 1280399, 48, 496924, 1777322⟩
  | .slovakia => ⟨198, 4643840, 163, 1686154, 6329994⟩
  | .finland => ⟨71, 1661113, 41, 424692, 2085805⟩
  | .sweden => ⟨124, 2911455, 36, 377792, 3289248⟩

/-- Sum of a field of Annex IV over the 27 Member States. -/
def annexIVSum (f : AnnexIVRow → Nat) : Nat :=
  (EuLaw.Institutions.allStates.map (fun ms => f (annexIV ms))).foldl (· + ·) 0

/-- Annex IV, EU27 row: EUR 234 461 000 thousand (70 %), 103 508 000 thousand (30 %),
    337 969 000 thousand in total. The country totals add up exactly to the EU27 total, and the
    70 % column exactly to its EU27 figure. -/
theorem annexIV_totals :
    annexIVSum (·.total) = 337969000 ∧ annexIVSum (·.amount70) = 234461000 := by decide

/-- Rounding in the printed Annex IV: the 30 % column adds up to EUR 2 thousand more than its
    EU27 figure (103 508 000), and the 70 % shares to 100.03 %. -/
theorem annexIV_rounding :
    annexIVSum (·.amount30) = 103508002 ∧ annexIVSum (·.share70) = 10003 ∧
    annexIVSum (·.share30) = 10000 := by decide

/-- The largest maximum contributions in Annex IV: Spain, then Italy. -/
theorem annexIV_spain_largest :
    ∀ ms ∈ EuLaw.Institutions.allStates, (annexIV ms).total ≤ (annexIV .spain).total := by
  decide

/-- Annex IVa: REPowerEU share (hundredths of a percent) and amount (EUR thousand). -/
def annexIVa : MemberState → Nat × Nat
  | .belgium => (141, 282139)
  | .bulgaria => (240, 480047)
  | .czechia => (341, 681565)
  | .denmark => (65, 130911)
  | .germany => (1045, 2089555)
  | .estonia => (42, 83423)
  | .ireland => (45, 89598)
  | .greece => (385, 769222)
  | .spain => (1293, 2586147)
  | .france => (1160, 2320955)
  | .croatia => (135, 269441)
  | .italy => (1380, 2760000)
  | .cyprus => (26, 52487)
  | .latvia => (62, 123983)
  | .lithuania => (97, 194020)
  | .luxembourg => (15, 30000)
  | .hungary => (351, 701565)
  | .malta => (15, 30000)
  | .netherlands => (228, 455042)
  | .austria => (105, 210620)
  | .poland => (1380, 2760000)
  | .portugal => (352, 704420)
  | .romania => (700, 1399326)
  | .slovenia => (58, 116910)
  | .slovakia => (183, 366959)
  | .finland => (56, 112936)
  | .sweden => (99, 198727)

/-- Annex IVa: every share lies between the floor of 0.15 % and the cap of 13.80 %; the floor
    and the cap are exactly 0.15 % and 13.80 % of EUR 20 billion. -/
theorem annexIVa_bounds :
    (∀ ms ∈ EuLaw.Institutions.allStates, 15 ≤ (annexIVa ms).1 ∧ (annexIVa ms).1 ≤ 1380) ∧
    20000000 * 15 / 10000 = 30000 ∧ 20000000 * 1380 / 10000 = 2760000 := by decide

/-- Annex IVa rounding: the printed amounts add up to EUR 19 999 998 thousand (EUR 2 thousand
    short of the EUR 20 billion of Art. 21a(1)), the shares to 99.99 %. -/
theorem annexIVa_rounding :
    (EuLaw.Institutions.allStates.map (fun ms => (annexIVa ms).2)).foldl (· + ·) 0 = 19999998 ∧
    (EuLaw.Institutions.allStates.map (fun ms => (annexIVa ms).1)).foldl (· + ·) 0 = 9999 := by
  decide

/-! ### Assessment (Art. 19, Annex V) and financial contribution (Art. 20(4)) -/

/-- Annex V ratings. -/
inductive Rating where
  | A
  | B
  | C
  deriving DecidableEq, Repr

/-- Annex V, point 2: ratings of the key criteria 2.2, 2.3, 2.5, 2.6 and 2.12 (2.12 only for a
    plan with a REPowerEU chapter) and of the other criteria (2.1, 2.4, 2.7 to 2.11, 2.13).
    Criteria 2.4 (DNSH) and 2.10 (control systems) can only be rated A or C. -/
structure Assessment where
  key : List Rating
  others : List Rating
  deriving DecidableEq, Repr

def countR (r : Rating) (l : List Rating) : Nat := (l.filter (· == r)).length

/-- Annex V, after point 3: the plan complies satisfactorily if it has an A for each key
    criterion and, for the other criteria, all As or no majority of Bs over As and no C.
    The negative branch of Annex V is read as the complement of this one. -/
def satisfactory (a : Assessment) : Bool :=
  a.key.all (· == .A) &&
  (a.others.all (· == .A) ||
    (decide (countR .B a.others ≤ countR .A a.others) && !a.others.contains .C))

/-- All As: satisfactory. -/
theorem allA_satisfactory (a : Assessment) (hk : a.key.all (· == .A) = true)
    (ho : a.others.all (· == .A) = true) : satisfactory a = true := by
  simp [satisfactory, hk, ho]

/-- A single C among the other criteria makes the plan unsatisfactory. -/
theorem C_fails (a : Assessment) (h : a.others.contains .C = true) : satisfactory a = false := by
  have hn : a.others.all (· == .A) = false := by
    rw [List.all_eq_false]
    exact ⟨.C, by simpa using h, by decide⟩
  have hc : Rating.C ∈ a.others := by simpa using h
  simp [satisfactory, hn, hc]

/-- A B on a key criterion makes the plan unsatisfactory. -/
theorem keyB_fails (a : Assessment) (h : a.key.contains .B = true) : satisfactory a = false := by
  have hn : a.key.all (· == .A) = false := by
    rw [List.all_eq_false]
    exact ⟨.B, by simpa using h, by decide⟩
  simp only [satisfactory, hn, Bool.false_and]

/-- Art. 20(4) and Annex V point 3: the allocated contribution is `MFC` if the estimated costs
    reach it (a), the costs if lower (b), nothing if the plan is not satisfactory (c). -/
def contribution (sat : Bool) (costs maxContribution : Nat) : Nat :=
  if sat then min costs maxContribution else 0

/-- The contribution never exceeds the maximum financial contribution, nor the costs. -/
theorem contribution_le (sat : Bool) (c m : Nat) :
    contribution sat c m ≤ m ∧ contribution sat c m ≤ c := by
  cases sat <;> simp [contribution] <;> omega

/-- Higher estimated costs never lower the contribution. -/
theorem contribution_mono (sat : Bool) {c₁ c₂ : Nat} (h : c₁ ≤ c₂) (m : Nat) :
    contribution sat c₁ m ≤ contribution sat c₂ m := by
  cases sat <;> simp [contribution] <;> omega

/-! ### Earmarking and caps -/

/-- "At least `pct` % of `total`", tested without division. -/
def atLeastPct (pct part total : Nat) : Bool := pct * total ≤ 100 * part

/-- Art. 18(4)(e), 19(3)(e): climate at least 37 % of the plan's total allocation, counting the
    increase of coefficients for accompanying reforms only up to 3 % of the allocation. -/
def climateOk (tracked bonus allocation : Nat) : Bool :=
  atLeastPct 37 (tracked + min bonus (3 * allocation / 100)) allocation

/-- Art. 18(4)(f), 19(3)(f): digital at least 20 % of the plan's total allocation. -/
def digitalOk (tracked allocation : Nat) : Bool := atLeastPct 20 tracked allocation

/-- Below 34 % of tracked climate expenditure, no bonus can reach the 37 % target. -/
theorem climate_bonus_limited (tracked bonus allocation : Nat)
    (h : 100 * tracked < 34 * allocation) : climateOk tracked bonus allocation = false := by
  simp only [climateOk, atLeastPct, decide_eq_false_iff_not]
  omega

/-- Art. 21c(5): REPowerEU costs do not count in the allocation for the digital test; the
    REPowerEU chapter has its own 37 % climate test on its costs (Art. 18(4)(e)). -/
def repowerClimateOk (tracked chapterCosts : Nat) : Bool := atLeastPct 37 tracked chapterCosts

/-- Art. 21c(9): measures exempted from DNSH (gas and oil security of supply) at most 30 % of the
    REPowerEU chapter costs. -/
def dnshDerogationOk (exempted chapterCosts : Nat) : Bool := 100 * exempted ≤ 30 * chapterCosts

/-- Art. 7(2): technical support and InvestEU contributions at most 4 % of the allocation;
    Art. 7(3) (STEP, Regulation 2024/795): InvestEU contributions for STEP at most 6 %. -/
def investEUOk (tsi step allocation : Nat) : Bool :=
  100 * tsi ≤ 4 * allocation && 100 * step ≤ 6 * allocation

/-- Art. 13(1): pre-financing at most 13 % of the financial contribution (and of the loan). -/
def preFinancingOk (pre contrib : Nat) : Bool := 100 * pre ≤ 13 * contrib

/-- Art. 21d(1): REPowerEU pre-financing at most 20 % of the additional funding requested, in at
    most two payments; Art. 21d(2): for resources transferred under Art. 26 CPR, each of the two
    sets at most EUR 1 billion. -/
def repowerPreFinancingOk (payments : List Nat) (additional : Nat) (transferred : Bool) : Bool :=
  decide (payments.length ≤ 2) && 100 * payments.foldl (· + ·) 0 ≤ 20 * additional &&
  (!transferred || payments.all (· ≤ 1000000000))

/-! ### Loans (Arts. 14 and 15) -/

/-- Art. 14(4), (5), (6): loan support at most the plan's costs minus the maximum financial
    contribution (with REPowerEU revenue and transferred resources), and at most 6.8 % of 2019
    GNI unless exceptional circumstances (Art. 14(6)). -/
def loanCap (costs maxContribution otherResources gni2019 : Nat) (exceptional : Bool) : Nat :=
  let gap := costs - (maxContribution + otherResources)
  if exceptional then gap else min gap (68 * gni2019 / 1000)

/-- Without exceptional circumstances, the loan never exceeds 6.8 % of 2019 GNI. -/
theorem loanCap_gni (c m o g : Nat) : 1000 * loanCap c m o g false ≤ 68 * g := by
  simp only [loanCap, Bool.false_eq_true, ite_false]
  omega

/-- A loan may be requested by 31 August 2023 (Art. 14(2)) and granted by
    31 December 2023 (Art. 14(1)). -/
def loanTimely (request grant : Date) : Bool :=
  decide (request ≤ loanRequestDeadline) && decide (grant ≤ loanGrantDeadline)

/-- Art. 15(5): principal and interest transferred twenty business days before the due date. -/
def loanTransferDay (hol : List Date) (due : Date) : Date :=
  Date.ofDays (businessDaysBefore hol 20 due.toDays)

/-! ### Macroeconomic conditionality (Art. 10) -/

/-- Art. 10(1), (2): grounds for suspension. -/
inductive Ground where
  /-- Art. 10(1): no effective action under Art. 126(8) or (11) TFEU (mandatory proposal). -/
  | excessiveDeficit
  /-- Art. 10(2)(a): two successive insufficient corrective action plans (MIP). -/
  | insufficientCAP
  /-- Art. 10(2)(b): two successive non-compliance decisions (MIP). -/
  | mipNonCompliance
  /-- Art. 10(2)(c): Regulation 332/2002 measures not taken. -/
  | bopNonCompliance
  /-- Art. 10(2)(d): macroeconomic adjustment programme not complied with. -/
  | adjustmentProgramme
  deriving DecidableEq, Repr

/-- Art. 10(1): the Commission must propose a suspension for an excessive deficit unless a
    severe economic downturn of the Union as a whole exists; for the other grounds it may. -/
def proposalMandatory (g : Ground) (severeDownturn : Bool) : Bool :=
  g == .excessiveDeficit && !severeDownturn

/-- Art. 10(5): in a first case of non-compliance (and always for MIP non-compliance with the
    recommended action), the suspension of commitments is at most 25 % of commitments or 0.25 %
    of nominal GDP, whichever is lower; for persistent non-compliance there is no maximum
    (`none`). -/
def suspensionCap (g : Ground) (firstCase : Bool) (commitments gdp : Nat) : Option Nat :=
  if firstCase || g == .mipNonCompliance then some (min (commitments / 4) (gdp / 400)) else none

/-- Art. 10(3): reverse qualified majority: a proposal to suspend commitments is deemed adopted
    unless the Council rejects it within one month of submission. -/
def rejectionDeadline (submitted : Date) : Date := submitted.addMonths 1

/-- Art. 10(3): a suspension of commitments applies from 1 January of the following year. -/
def suspensionEffective (adopted : Date) : Date := ⟨adopted.year + 1, 1, 1⟩

/-! ### Payments (Art. 24) -/

/-- Art. 24(2): at most two payment requests a year. -/
def requestsOk (requestsThisYear : Nat) : Bool := requestsThisYear ≤ 2

/-- Art. 24(3): preliminary assessment within two months of the request. -/
def assessmentDeadline (request : Date) : Date := request.addMonths 2

/-- Art. 24(6): observations within one month of the communication of the assessment. -/
def observationsDeadline (communicated : Date) : Date := communicated.addMonths 1

/-- Art. 24(8): if the necessary measures are not taken within six months of the suspension, the
    contribution is reduced proportionately. -/
def reductionDate (suspended : Date) : Date := suspended.addMonths 6

/-- Art. 24(9): termination if there is no tangible progress within 18 months of the Council
    implementing decision. -/
def terminationDate (cid : Date) : Date := cid.addMonths 18

/-- Art. 24(10): authorisation may be postponed by up to three months in exceptional
    circumstances. -/
def latestAuthorisation (normal : Date) : Date := normal.addMonths 3

/-- Art. 24(8): proportionate reduction: the share of the instalment linked to the unfulfilled
    milestones (`unfulfilled` of `total` milestones) is cut, rounded down. -/
def reducedInstalment (instalment unfulfilled total : Nat) : Nat :=
  instalment - instalment * unfulfilled / total

theorem reducedInstalment_le (i u t : Nat) : reducedInstalment i u t ≤ i := by
  simp [reducedInstalment]

/-- A payment is due on `d` only if the milestones were fulfilled by 31 August 2026, the
    Commission authorised the disbursement, and `d` is not after 31 December 2026. -/
def payable (fulfilled d : Date) (authorised : Bool) : Bool :=
  milestoneCounts fulfilled && authorised && paymentPossible d

theorem not_payable_2027 (f : Date) (a : Bool) : payable f ⟨2027, 1, 4⟩ a = false := by
  have h : ¬ (⟨2027, 1, 4⟩ : Date) ≤ paymentDeadline := by decide
  simp [payable, paymentPossible, h]

/-- Art. 18(3): plans submitted as a rule by 30 April; drafts from 15 October of the preceding
    year. -/
def planWindow (year : Nat) : Date × Date := (⟨year - 1, 10, 15⟩, ⟨year, 4, 30⟩)

/-- Art. 19(1): Commission assessment within two months of official submission; Art. 20(7):
    Council decision as a rule within four weeks of the Commission proposal. -/
def commissionAssessment (submitted : Date) : Date := submitted.addMonths 2
def councilDecision (proposal : Date) : Date := proposal.addDays 28

/-- Art. 25a(1), (4): the 100 largest final recipients are published, updated twice a year;
    personal data removed two years after the end of the financial year of payment. -/
def recipientDataRemoval (paid : Date) : Date := ⟨paid.year + 2, 12, 31⟩

end RRF

/-! ## Regulation (EU) 2025/535: Reform and Growth Facility for Moldova -/

namespace Moldova

/-- Published on 21 March 2025; Art. 30: in force the following day. -/
def inForce : Date := ⟨2025, 3, 22⟩
/-- Art. 1(1), 6(2): period 2025-2027. -/
def periodStart : Date := ⟨2025, 1, 1⟩
def periodEnd : Date := ⟨2027, 12, 31⟩
/-- Art. 9(7): Reform Agenda to be submitted by 24 June 2025. -/
def agendaDeadline : Date := ⟨2025, 6, 24⟩
/-- Art. 11(1)(i): payment conditions planned to be implemented by 31 December 2027. -/
def stepsDeadline : Date := ⟨2027, 12, 31⟩
/-- Art. 14(4): an amendment may extend payment conditions until 31 December 2028;
    Art. 19(6): unfulfilled by then, the amounts are decommitted or cancelled. -/
def extendedDeadline : Date := ⟨2028, 12, 31⟩
/-- Art. 6(2): decisions releasing loan funds adopted from 1 January 2025 to 30 June 2029. -/
def loanDecisionEnd : Date := ⟨2029, 6, 30⟩
/-- Art. 25(1): ex post evaluation after 31 December 2027 and by 31 December 2031. -/
def expostDeadline : Date := ⟨2031, 12, 31⟩

/-- Art. 6(1): EUR 520 million non-repayable support. -/
def grants : Nat := 520000000
/-- Art. 6(1): up to EUR 1 500 million loans. -/
def loans : Nat := 1500000000
/-- Art. 6(2): provisioning for loans, EUR 135 million. -/
def provisioning : Nat := 135000000

/-- Art. 16(1): provisioning at 9 % of the loans gives exactly the EUR 135 million of Art. 6(2). -/
theorem provisioning_nine_percent : loans * 9 / 100 = provisioning := by decide

/-- Total under Art. 6(1): EUR 2 020 million. -/
theorem total_support : grants + loans = 2020000000 := by decide

/-- Art. 6(5): complementary support at least 20 % of the non-repayable support (at least
    EUR 104 million); Art. 6(6): technical and administrative assistance at most 1 %
    (at most EUR 5.2 million). -/
def complementaryOk (complementary : Nat) : Bool := 100 * complementary ≥ 20 * grants
def technicalOk (technical : Nat) : Bool := 100 * technical ≤ grants

theorem complementary_min : complementaryOk 104000000 = true ∧
    complementaryOk 103999999 = false := by decide

/-- Art. 6(4): at least 25 % of the loan released goes to investment projects approved under the
    Neighbourhood Investment Platform. -/
def nipShareOk (toNip released : Nat) : Bool := 100 * toNip ≥ 25 * released

/-- Art. 4(6): at least 37 % of the non-repayable support to NIP investment projects is
    attributed to climate objectives. -/
def climateOk (climate nipGrants : Nat) : Bool := 100 * climate ≥ 37 * nipGrants

/-- Art. 17(1): pre-financing up to 18 % of the total under Art. 6(1), after deducting
    complementary support and provisioning. -/
def preFinancingCap (complementary : Nat) : Nat :=
  18 * (grants + loans - complementary - provisioning) / 100

/-- With the minimum complementary support, pre-financing is at most EUR 320.58 million. -/
theorem preFinancing_max : preFinancingCap 104000000 = 320580000 := by decide

/-- More complementary support leaves less room for pre-financing. -/
theorem preFinancingCap_antitone {a b : Nat} (h : a ≤ b) :
    preFinancingCap b ≤ preFinancingCap a := by
  unfold preFinancingCap
  exact Nat.div_le_div_right (Nat.mul_le_mul_left _ (by omega))

/-- Art. 15(2): loans have a maximum duration of 40 years from signature. -/
def loanMaturityOk (signature finalRepayment : Date) : Bool :=
  decide (finalRepayment ≤ signature.addMonths (12 * 40))

/-- Art. 16(3): the provisioning rate is reviewed at least every three years from entry into
    force. -/
def provisioningReviews : List Date := [inForce.addMonths 36, inForce.addMonths 72]

/-- Art. 7(1): who may take part in procurement and grant procedures. -/
inductive Origin where
  | memberState
  | moldova
  | candidateCountry
  | eeaParty
  /-- Art. 7(1)(b): a country giving comparable support with reciprocal access established by
      the Commission. -/
  | reciprocal (established : Bool)
  | other
  deriving DecidableEq, Repr

/-- Art. 7(1), (7), (8): eligibility, subject to the urgency or unavailability exception and to
    the exclusion of entities under Union restrictive measures (and those they own or control). -/
def participantEligible (o : Origin) (exception sanctioned : Bool) : Bool :=
  !sanctioned &&
  (exception ||
    match o with
    | .memberState | .moldova | .candidateCountry | .eeaParty => true
    | .reciprocal e => e
    | .other => false)

/-- A sanctioned entity is never eligible, even with the urgency exception. -/
theorem sanctioned_excluded (o : Origin) (e : Bool) : participantEligible o e true = false := by
  simp [participantEligible]

/-- Art. 5, 10(3), 19(2), (3): funds are released only if the preconditions (democracy, rule of
    law, human rights) are met, the general conditions (macro-financial stability, public finance
    management, budget transparency) are fulfilled, the payment conditions are satisfactorily
    fulfilled, and any step under negotiation Chapter 32 is assessed positively. -/
def releaseAllowed (preconditions general paymentConditions chapter32Ok : Bool) : Bool :=
  preconditions && general && paymentConditions && chapter32Ok

/-- Art. 5(3): unmet preconditions block release irrespective of the payment conditions. -/
theorem preconditions_block (g p c : Bool) : releaseAllowed false g p c = false := by
  simp [releaseAllowed]

/-- Art. 10(2): release in proportion to the degree of completion of the payment conditions
    (completion in percent, capped at 100). -/
def releasedAmount (scheduled completionPct : Nat) : Nat :=
  scheduled * min completionPct 100 / 100

theorem releasedAmount_le (s c : Nat) : releasedAmount s c ≤ s := by
  unfold releasedAmount
  have : s * min c 100 ≤ s * 100 := Nat.mul_le_mul_left _ (Nat.min_le_right _ _)
  have := Nat.div_le_div_right (c := 100) this
  simpa using this

/-- Art. 19(1): request for release at the latest two months after the timeline of the
    implementing decision. -/
def requestDeadline (timeline : Date) : Date := timeline.addMonths 2

/-- Art. 19(5): if Moldova has not taken the necessary measures within 12 months of the initial
    negative assessment (24 months during the first year of implementation), the support is
    reduced proportionately. `implStart` is the start of implementation (an input). -/
def reductionDate (implStart negative : Date) : Date :=
  if negative < implStart.addMonths 12 then negative.addMonths 24 else negative.addMonths 12

/-- Art. 19(5): observations within two months of the communication of the conclusions. -/
def observationsDeadline (communicated : Date) : Date := communicated.addMonths 2

/-- Art. 19(6): a payment condition counts only if fulfilled by 31 December 2028. -/
def conditionCounts (fulfilled : Date) : Bool := decide (fulfilled ≤ extendedDeadline)

/-- Art. 13 and 14(4): the deadline for payment conditions is 31 December 2027, or up to
    31 December 2028 if an amendment so accepts. -/
def stepDeadline (amendedTo2028 : Bool) : Date :=
  if amendedTo2028 then extendedDeadline else stepsDeadline

/-- Art. 20(1): recipients are published if they received more than EUR 50 000 cumulatively over
    three years. -/
def mustPublish (cumulativeThreeYears : Nat) : Bool := cumulativeThreeYears > 50000

/-- Art. 28(3): if the committee delivers no opinion on the implementing decisions of
    Arts. 13(1) and 14(2), the Commission does not adopt them. -/
inductive Opinion where
  | positive
  | negative
  | noOpinion
  deriving DecidableEq, Repr

def mayAdoptImplementing (o : Opinion) : Bool := o == .positive

/-- Art. 6(2): a loan release decision is timely between 1 January 2025 and 30 June 2029. -/
def loanDecisionTimely (d : Date) : Bool := decide (periodStart ≤ d) && decide (d ≤ loanDecisionEnd)

end Moldova

/-! ### Art. 35 of 32021R0241: committee procedure -/

/-- Art. 35(1) of 32021R0241: the Commission is assisted by a committee, a committee within the
    meaning of Regulation (EU) No 182/2011. -/
def art35Committee : String := "a committee"

/-- Art. 35(2) of 32021R0241: where reference is made to that paragraph, Art. 5 of Regulation (EU)
    No 182/2011 applies, that is the examination procedure. -/
def art35ExaminationProcedure : Bool := true

/-- Art. 35(2) of 32021R0241: no provision that a missing opinion bars adoption. -/
def art35NoOpinionBars : Bool := false

/-! ### Art. 11 of 32002R0332: repeal -/

/-- Art. 11 of 32002R0332: Regulation (EEC) No 1969/88 is repealed. -/
def art11Repealed : String := "Regulation (EEC) No 1969/88"

namespace EFSM

/-! ### Operations, costs, administration and review (Arts. 6 to 9) -/

/-- Art. 6(1): borrowing and lending are in euro. -/
def operationCurrency : String := "EUR"

/-- Art. 6(3): funds raised but not yet disbursed. -/
structure UndisbursedFunds where
  /-- Kept on a dedicated cash or securities account handled under off-budget rules. -/
  dedicatedAccount : Bool
  /-- Used for nothing but EFSM assistance. -/
  onlyForAssistance : Bool
  deriving DecidableEq, Repr

/-- Art. 6(3): the Commission may borrow only once the Council has decided the loan, and must
    keep undisbursed funds apart. -/
def borrowingLawful (councilDecided : Bool) (f : UndisbursedFunds) : Bool :=
  councilDecided && f.dedicatedAccount && f.onlyForAssistance

/-- Art. 6(5) and (6): refinancing or restructuring at the beneficiary's request where the
    interest rate can be improved; the Economic and Financial Committee is kept informed. -/
def refinancingAllowed (requestedByBeneficiary rateImprovable efcInformed : Bool) : Bool :=
  requestedByBeneficiary && rateImprovable && efcInformed

/-- Art. 6(2) and (4): instalment characteristics are negotiated between the beneficiary and
    the Commission; an early repayment option exercised is executed by the Commission. -/
def instalmentTermsSetBy : String := "beneficiary Member State and Commission"

/-- Art. 7: the beneficiary bears the Union's costs of concluding and carrying out each
    operation: the amount it repays for an operation. -/
def amountDue (principal interest unionCosts : Nat) : Nat := principal + interest + unionCosts

/-- Art. 8(1) to (3): administration of the loan. -/
structure Administration where
  /-- Art. 8(1): Commission arrangements with the ECB. -/
  ecbArrangements : Bool
  /-- Art. 8(2): special account with the national central bank. -/
  ncbSpecialAccount : Bool
  /-- Art. 8(3): Court of Auditors and Commission (OLAF) audits allowed in the beneficiary. -/
  auditsAllowed : Bool
  deriving DecidableEq, Repr

def Administration.ok (a : Administration) : Bool :=
  a.ecbArrangements && a.ncbSpecialAccount && a.auditsAllowed

/-- Art. 8(2): the transfer is on time if made on or before the fourteenth TARGET2 business day
    before the due date. -/
def transferOnTime (hol : List Date) (due made : Date) : Bool :=
  decide (made ≤ transferDay hol due)

/-- Art. 9(1): reports every six months after the first, where appropriate (`k = 0` first). -/
def reportDeadline (k : Nat) : Date := inForce.addMonths (6 * (k + 1))

/-- Art. 9(2): an amending proposal leaves decisions already adopted valid. -/
def decisionStillValid (adoptedBeforeAmendment : Bool) : Bool := adoptedBeforeAmendment

theorem reportDeadline_zero : reportDeadline 0 = firstReportDeadline := rfl

end EFSM

end EuLaw.Economy.Assistance
