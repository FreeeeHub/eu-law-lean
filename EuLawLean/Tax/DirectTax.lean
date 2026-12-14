import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71
import EuLawLean.Tax.VAT.Basic

/-!
# Direct company taxation: Parent-Subsidiary, Interest and Royalties, Merger Directives

Sources (texts retrieved from CELLAR on 10 December 2026):

* Council Directive 2011/96/EU of 30 November 2011 (Parent-Subsidiary Directive, recast,
  "PSD"), OJ L 345, 29.12.2011, p. 8, consolidated version 02011L0096-20150217; amended by
  Directive 2013/13/EU (Croatia), Directive 2014/86/EU (hybrid loans, Art. 4(1)(a)) and
  Directive (EU) 2015/121 (anti-abuse rule, Art. 1(2) to (4)); both 2014 and 2015 amendments
  to be transposed by 31 December 2015. It repealed Directive 90/435/EEC (Art. 9).
* Council Directive 2003/49/EC of 3 June 2003 (Interest and Royalties Directive, "IRD"),
  OJ L 157, 26.6.2003, p. 49, consolidated version 02003L0049-20130701; amended by Directives
  2004/66/EC, 2004/76/EC (transitional rules, Art. 6), 2006/98/EC and 2013/13/EU.
* Council Directive 2009/133/EC of 19 October 2009 (Merger Directive, codified, "MD"),
  OJ L 310, 25.11.2009, p. 34, consolidated version 02009L0133-20130701; amended by Directive
  2013/13/EU only. It repealed Directive 90/434/EEC (Art. 17).

## Legal status (10 December 2026)

All three Directives are in force (CELLAR `resource_legal_in-force` true, SPARQL check of
10 December 2026; the amending acts listed above are the only ones CELLAR records).

* Pending: the tax Omnibus proposed by the Commission on 24 June 2026 (Art. 115 TFEU,
  unanimity) would remove the 10 % PSD and 25 % IRD holding thresholds and the two-year holding
  period options, extend the PSD to pension institutions, forbid advance verification, add
  refund time limits to the PSD, add a "taxed at least once" safeguard to the IRD and widen the
  MD to simplified mergers, divisions by separation and cross-border conversions. Transposition
  by 31 December 2028, application from 1 January 2029, threshold removal from 1 January 2037
  (as reported by the Commission and KPMG; not modelled, a proposal only).
* Directive (EU) 2025/50 (FASTER) on withholding tax relief procedures for dividends on
  publicly traded shares applies from 1 January 2030; it does not amend the three Directives.
* The 2021 "Unshell" proposal (ATAD 3) was withdrawn by the Commission in 2025.

## Case law shaping the rules

* C-283/94, C-291/94, C-292/94 Denkavit, VITIC, Voormeer (17 October 1996): the two-year
  holding period of Art. 3(2)(b) PSD need not be completed when the profits are distributed;
  the exemption must be granted to a holding still running, with security if the Member State
  wishes (`denkavit_running_not_refused`).
* C-48/07 Les Vergers du Vieux Tauves (22 December 2008): "holding in the capital" means legal
  ownership, not a usufruct (`Holding.legalOwnership`).
* C-6/16 Eqiom and Enka (7 September 2017), C-504/16 Deister Holding and C-613/16 Juhler
  Holding (20 December 2017): no general presumption of abuse, e.g. from control by non-EU
  persons; an individual examination is required (`no_general_presumption`).
* C-116/16 T Danmark and C-117/16 Y Denmark (PSD), C-115/16 N Luxembourg 1, C-118/16
  X Denmark, C-119/16 C Danmark I and C-299/16 Z Denmark (IRD), Grand Chamber,
  26 February 2019: Member States must refuse the benefits in cases of abuse even without a
  domestic anti-abuse provision; the beneficial owner is the entity that benefits economically
  from the payments and may freely determine their use; a conduit company passing on all or
  almost all of the income shortly after receiving it, with no significant economic activity,
  is an indication of an artificial arrangement (`IRD.Recipient`).
* C-397/09 Scheuten Solar (21 July 2011): the IRD concerns the taxation of the creditor;
  limits on the payer's deduction of interest are outside its scope.
* C-28/95 Leur-Bloem (17 July 1997), C-126/10 Foggia (10 November 2011), C-14/16 Euro Park
  Service (8 March 2017): Art. 15 MD requires a case-by-case examination; a general rule
  excluding categories of operations is precluded; the wish to use the losses of the
  transferring company alone is not a valid commercial reason.

## Units

Amounts are whole euros (`Nat`). Tax rates are per mille. Holdings are numbers of shares (or
votes) held out of a total, compared exactly: a holding of at least `p` % means
`100 * held ≥ p * total`. Tax amounts computed from a rate are rounded down. A period of years
runs under Art. 3 of Regulation 1182/71 (`Period.lastDay` for `.years n`), and a requirement to
hold "for an uninterrupted period of at least 2 years" is met from that last day on (assumption:
the holding started on its acquisition day and no working-day extension applies, since this is a
material condition, not a time limit for doing an act).
-/

namespace EuLaw.Tax.DirectTax

open EuLaw.Time
open EuLaw.Time.Reg1182_71
open EuLaw.Tax.VAT (MemberState)

/-! ## Common definitions -/

/-- Art. 2(a) PSD, Art. 3(a) IRD, Art. 3 MD: the three conditions for a "company of a Member
    State": a listed legal form (Annex I Part A PSD and MD, Annex IRD), tax residence in a
    Member State without treaty residence outside the Union, and liability to a listed
    corporation tax without option or exemption. -/
structure Entity where
  state : MemberState
  listedForm : Bool
  euTaxResident : Bool
  subjectToTaxNotExempt : Bool
  deriving DecidableEq, Repr

/-- A company of a Member State within the meaning of the three Directives. -/
def Entity.qualifies (e : Entity) : Bool :=
  e.listedForm && e.euTaxResident && e.subjectToTaxNotExempt

/-- A holding of `held` out of `total` shares (or votes), acquired on `start` and disposed of on
    `disposal`, if it has been. `legalOwnership` is false for a usufruct (C-48/07). -/
structure Holding where
  held : Nat
  total : Nat
  start : Date
  disposal : Option Date := none
  legalOwnership : Bool := true
  deriving DecidableEq, Repr

/-- The holding is at least `pct` % of the total (exact comparison). -/
def Holding.atLeast (h : Holding) (pct : Nat) : Bool :=
  h.legalOwnership && h.total > 0 && decide (100 * h.held ≥ pct * h.total)

/-- Day number from which the holding has been maintained for an uninterrupted period of
    `years` years (Reg 1182/71 Art. 3(2)(c), last day of a period expressed in years). -/
def Holding.periodMetFrom (h : Holding) (years : Nat) : Nat :=
  Period.lastDay h.start (.years years)

/-- State of the minimum holding period on a given day. -/
inductive PeriodState where
  /-- The holding has been maintained for the whole period. -/
  | completed
  /-- The holding is still held and the period is still running. -/
  | running
  /-- The holding was disposed of before the end of the period. -/
  | failed
  deriving DecidableEq, Repr

/-- State of a minimum holding period of `years` years on day `asOf`. A disposal after `asOf`
    is not yet known and is ignored. -/
def Holding.periodState (h : Holding) (years : Nat) (asOf : Date) : PeriodState :=
  let goal := h.periodMetFrom years
  match h.disposal with
  | some e =>
      if e.toDays ≤ asOf.toDays then (if goal ≤ e.toDays then .completed else .failed)
      else if goal ≤ asOf.toDays then .completed else .running
  | none => if goal ≤ asOf.toDays then .completed else .running

/-- A higher share count gives a holding that still meets any threshold it met. -/
theorem Holding.atLeast_mono_held {h : Holding} {pct : Nat} (hh : h.atLeast pct = true)
    (n : Nat) (hn : h.held ≤ n) : ({ h with held := n }).atLeast pct = true := by
  simp only [Holding.atLeast, Bool.and_eq_true, decide_eq_true_eq] at *
  refine ⟨⟨hh.1.1, hh.1.2⟩, ?_⟩
  have := hh.2
  omega

/-- A holding meeting a threshold meets every lower threshold. -/
theorem Holding.atLeast_anti {h : Holding} {p q : Nat} (hpq : q ≤ p)
    (hh : h.atLeast p = true) : h.atLeast q = true := by
  simp only [Holding.atLeast, Bool.and_eq_true, decide_eq_true_eq] at *
  refine ⟨hh.1, ?_⟩
  have := Nat.mul_le_mul_right h.total hpq
  omega

/-- A usufruct never counts as a holding in the capital (C-48/07). -/
theorem Holding.usufruct_not_atLeast (h : Holding) (pct : Nat) (hu : h.legalOwnership = false) :
    h.atLeast pct = false := by
  simp [Holding.atLeast, hu]

/-- Anti-abuse test shared by Art. 1(2), (3) PSD, Art. 5(2) IRD (as read in the Danish cases)
    and Art. 15(1)(a) MD: an arrangement put in place for the main purpose, or one of the main
    purposes, of obtaining a tax advantage defeating the object of the Directive, which is not
    genuine, i.e. not put in place for valid commercial reasons reflecting economic reality. -/
structure Arrangement where
  mainPurposeTaxAdvantage : Bool
  defeatsObjectOrPurpose : Bool
  validCommercialReasons : Bool
  /-- Observable ownership feature used by some national rules: the company is directly or
      indirectly controlled by persons resident outside the Union. -/
  controlledFromOutsideEU : Bool := false
  deriving DecidableEq, Repr

/-- Art. 1(3) PSD: not genuine to the extent not put in place for valid commercial reasons. -/
def Arrangement.genuine (a : Arrangement) : Bool := a.validCommercialReasons

/-- Art. 1(2) PSD: the benefits are refused. -/
def Arrangement.abusive (a : Arrangement) : Bool :=
  a.mainPurposeTaxAdvantage && a.defeatsObjectOrPurpose && !a.genuine

/-- A genuine arrangement is never abusive. -/
theorem Arrangement.genuine_not_abusive (a : Arrangement) (h : a.genuine = true) :
    a.abusive = false := by
  simp [Arrangement.abusive, h]

/-- An arrangement without a tax-advantage purpose is never abusive, whatever its substance. -/
theorem Arrangement.no_purpose_not_abusive (a : Arrangement)
    (h : a.mainPurposeTaxAdvantage = false) : a.abusive = false := by
  simp [Arrangement.abusive, h]

/-- Eqiom (C-6/16), Deister and Juhler (C-504/16, C-613/16): no rule that looks only at control
    from outside the Union can coincide with abuse, since two arrangements with the same control
    can differ in abuse. Hence a general presumption based on it is precluded. -/
theorem no_general_presumption :
    ¬ ∃ rule : Bool → Bool, ∀ a : Arrangement, rule a.controlledFromOutsideEU = a.abusive := by
  rintro ⟨rule, h⟩
  have h1 := h ⟨true, true, false, true⟩
  have h2 := h ⟨false, true, false, true⟩
  simp [Arrangement.abusive, Arrangement.genuine] at h1 h2
  rw [h1] at h2
  exact Bool.noConfusion h2

/-- Tax at a per mille rate, rounded down. -/
def taxAt (rate amount : Nat) : Nat := amount * rate / 1000

theorem taxAt_mono {rate a b : Nat} (h : a ≤ b) : taxAt rate a ≤ taxAt rate b :=
  Nat.div_le_div_right (Nat.mul_le_mul_right rate h)

/-! ## Parent-Subsidiary Directive 2011/96/EU -/

namespace PSD

/-- Art. 3(1)(a): minimum holding of 10 % in the capital. -/
def threshold : Nat := 10

/-- Art. 3(1)(a) of Directive 90/435/EEC as amended by Directive 2003/123/EC: 25 % until
    31 December 2004, 20 % from 1 January 2005, 15 % from 1 January 2007, 10 % from
    1 January 2009 (carried into Directive 2011/96/EU). -/
def thresholdOn (d : Date) : Nat :=
  if d.toDays < (Date.mk 2005 1 1).toDays then 25
  else if d.toDays < (Date.mk 2007 1 1).toDays then 20
  else if d.toDays < (Date.mk 2009 1 1).toDays then 15
  else 10

/-- The threshold only ever went down. -/
theorem thresholdOn_antitone {a b : Date} (h : a.toDays ≤ b.toDays) :
    thresholdOn b ≤ thresholdOn a := by
  unfold thresholdOn
  split <;> split <;> (try split) <;> (try split) <;> (try split) <;> (try split) <;> omega

/-- On 10 December 2026 the threshold is that of Art. 3(1)(a) of Directive 2011/96/EU. -/
theorem thresholdOn_today : thresholdOn ⟨2026, 12, 10⟩ = threshold := by decide

/-- Art. 3(2)(a): by bilateral agreement, voting rights may replace capital. -/
inductive Criterion where
  | capital
  | votingRights
  deriving DecidableEq, Repr

/-- Options exercised by the Member State applying the Directive. -/
structure Options where
  /-- Art. 3(2)(b): exclude holdings not maintained for an uninterrupted 2 years. -/
  twoYearHolding : Bool := false
  /-- Art. 4(1): exemption (a) or indirect credit (b). -/
  creditMethod : Bool := false
  /-- Art. 4(3): flat-rate non-deductible management costs, in % of the distribution. -/
  flatRateCostsPct : Nat := 0
  deriving DecidableEq, Repr

/-- The facts of a distribution of profits from `sub` to `parent`. `viaPE` is the Member State
    of a permanent establishment of the parent through which the holding is held, if any. -/
structure Distribution where
  parent : Entity
  sub : Entity
  holding : Holding
  /-- The holding counted under the bilateral criterion (capital or votes). -/
  criterion : Criterion := .capital
  viaPE : Option MemberState := none
  date : Date
  amount : Nat
  /-- Part of the distribution deductible by the subsidiary (hybrid loans, Art. 4(1)(a)). -/
  deductibleBySub : Nat := 0
  /-- Corporation tax paid by the subsidiary and lower tiers related to these profits. -/
  underlyingTax : Nat := 0
  subsidiaryLiquidated : Bool := false
  arrangement : Arrangement := ⟨false, false, true, false⟩
  deriving Repr

/-- Art. 1(1)(a) to (d) and Art. 3(1)(a)(ii): the situation is cross-border: parent and
    subsidiary in different Member States, or the holding is held by a permanent establishment
    in a Member State other than that of the subsidiary. -/
def Distribution.crossBorder (d : Distribution) : Bool :=
  d.parent.state != d.sub.state ||
    (match d.viaPE with | some pe => pe != d.sub.state | none => false)

/-- Art. 3(1): parent company status (holding of at least 10 %, both companies qualifying,
    cross-border situation). -/
def Distribution.parentStatus (d : Distribution) : Bool :=
  d.parent.qualifies && d.sub.qualifies && d.crossBorder && d.holding.atLeast threshold

/-- Art. 3(2)(b) as read in Denkavit (C-283/94): the option allows refusal only where the
    holding was in fact given up before two years; a holding still running is protected. -/
def holdingPeriodAllows (o : Options) (d : Distribution) : Bool :=
  !o.twoYearHolding || d.holding.periodState 2 d.date != .failed

/-- The Directive's benefits apply: parent status, holding period, Art. 1(2) anti-abuse rule. -/
def Distribution.benefits (o : Options) (d : Distribution) : Bool :=
  d.parentStatus && holdingPeriodAllows o d && !d.arrangement.abusive

/-- Arts. 5 and 6: withholding tax in the subsidiary's (and the parent's) Member State, given
    the domestic withholding rate: none when the Directive applies. -/
def withholdingTax (o : Options) (d : Distribution) (domesticRate : Nat) : Nat :=
  if d.benefits o then 0 else taxAt domesticRate d.amount

/-- Art. 4(3): a flat-rate amount of non-deductible management costs may not exceed 5 % of the
    profits distributed. -/
def flatRateLawful (o : Options) : Bool := o.flatRateCostsPct ≤ 5

/-- Art. 4(1)(a) as amended by Directive 2014/86/EU and Art. 4(3): taxable base at the parent
    under the exemption method: the part deductible by the subsidiary, plus the flat-rate
    management costs on the exempt part (capped at 5 %, rounded down). -/
def exemptionBase (o : Options) (d : Distribution) : Nat :=
  min d.deductibleBySub d.amount +
    (d.amount - min d.deductibleBySub d.amount) * min o.flatRateCostsPct 5 / 100

/-- Tax of the parent on the distribution under the Directive, given the parent's rate. When
    the subsidiary is liquidated, or the benefits do not apply, the distribution is fully taxed.
    Credit method (Art. 4(1)(b)): underlying tax credited up to the tax due. -/
def parentTax (o : Options) (d : Distribution) (rate : Nat) : Nat :=
  if d.subsidiaryLiquidated || !d.benefits o then taxAt rate d.amount
  else if o.creditMethod then taxAt rate d.amount - d.underlyingTax
  else taxAt rate (exemptionBase o d)

/-- Parent status is kept when the holding grows. -/
theorem parentStatus_mono_held (d : Distribution) (h : d.parentStatus = true) (n : Nat)
    (hn : d.holding.held ≤ n) :
    ({ d with holding := { d.holding with held := n } }).parentStatus = true := by
  simp only [Distribution.parentStatus, Distribution.crossBorder, Bool.and_eq_true] at *
  exact ⟨h.1, Holding.atLeast_mono_held h.2 n hn⟩

/-- Denkavit: a holding not yet given up is never refused for the holding period, even when
    the two years are not completed at the distribution date. -/
theorem denkavit_running_not_refused (o : Options) (d : Distribution)
    (h : d.holding.disposal = none) : holdingPeriodAllows o d = true := by
  simp only [holdingPeriodAllows, Holding.periodState, h]
  split <;> simp

/-- Art. 5: when the benefits apply, no withholding tax. -/
theorem withholding_zero (o : Options) (d : Distribution) (r : Nat)
    (h : d.benefits o = true) : withholdingTax o d r = 0 := by
  simp [withholdingTax, h]

/-- Art. 1(2): an abusive arrangement loses the benefits, whatever the holding. -/
theorem abusive_no_benefits (o : Options) (d : Distribution)
    (h : d.arrangement.abusive = true) : d.benefits o = false := by
  simp [Distribution.benefits, h]

/-- Under the exemption, the parent's base never exceeds the distribution when the flat-rate
    costs and the deductible part do not together exceed it; in particular, with nothing
    deductible, the base is at most 5 % of the distribution. -/
theorem exemptionBase_le_five_pct (o : Options) (d : Distribution) (h : d.deductibleBySub = 0) :
    100 * exemptionBase o d ≤ 5 * d.amount := by
  simp only [exemptionBase, h, Nat.zero_min, Nat.zero_add, Nat.sub_zero]
  have h1 : d.amount * min o.flatRateCostsPct 5 ≤ d.amount * 5 :=
    Nat.mul_le_mul_left _ (Nat.min_le_right _ _)
  have h2 := Nat.div_mul_le_self (d.amount * min o.flatRateCostsPct 5) 100
  rw [Nat.mul_comm 100]
  omega

/-- Hybrid loan rule (Art. 4(1)(a)): with no flat-rate costs, the exempt parent is taxed exactly
    on the part the subsidiary deducted (so that part is taxed once). -/
theorem hybrid_taxed_once (o : Options) (d : Distribution) (h0 : o.flatRateCostsPct = 0)
    (hd : d.deductibleBySub ≤ d.amount) : exemptionBase o d = d.deductibleBySub := by
  simp [exemptionBase, h0, Nat.min_eq_left hd]

/-- Credit method: the parent never pays more than without relief, and the credit never
    produces a refund (it is capped at the tax due). -/
theorem credit_le_full (o : Options) (d : Distribution) (rate : Nat) :
    parentTax o d rate ≤ taxAt rate d.amount := by
  unfold parentTax
  split
  · exact Nat.le_refl _
  · split
    · exact Nat.sub_le _ _
    · apply taxAt_mono
      simp only [exemptionBase]
      have h1 : (d.amount - min d.deductibleBySub d.amount) * min o.flatRateCostsPct 5 / 100 ≤
          d.amount - min d.deductibleBySub d.amount := by
        apply Nat.div_le_of_le_mul
        have : min o.flatRateCostsPct 5 ≤ 100 := by omega
        rw [Nat.mul_comm 100]
        exact Nat.mul_le_mul_left _ this
      have h2 := Nat.min_le_right d.deductibleBySub d.amount
      omega

end PSD

/-! ## Interest and Royalties Directive 2003/49/EC -/

namespace IRD

/-- Art. 3(b): minimum direct holding of 25 % for association. -/
def threshold : Nat := 25

/-- Art. 3(b)(i) to (iii): `a` and `b` are associated if `a` holds at least 25 % of `b`, `b`
    holds at least 25 % of `a`, or a third company holds at least 25 % of both. Holdings are
    direct, and the third company must itself be resident in the Union (`commonQualifies`). -/
def associated (aInB bInA : Holding) (common : Option (Holding × Holding))
    (commonQualifies : Bool := true) : Bool :=
  aInB.atLeast threshold || bInA.atLeast threshold ||
    (match common with
     | some (c1, c2) => commonQualifies && c1.atLeast threshold && c2.atLeast threshold
     | none => false)

/-- Association is symmetric between payer and recipient. -/
theorem associated_symm (x y : Holding) (c : Option (Holding × Holding)) (q : Bool) :
    associated x y c q = associated y x (c.map Prod.swap) q := by
  cases c with
  | none => simp [associated, Bool.or_comm]
  | some p =>
      obtain ⟨c1, c2⟩ := p
      simp only [associated, Option.map_some, Prod.swap_prod_mk]
      cases x.atLeast threshold <;> cases y.atLeast threshold <;>
        cases c1.atLeast threshold <;> cases c2.atLeast threshold <;> simp

/-- A direct 25 % holding also confers parent status thresholds under the PSD (10 %). -/
theorem associated_direct_implies_psd_threshold (h : Holding) (ha : h.atLeast threshold = true) :
    h.atLeast PSD.threshold = true :=
  Holding.atLeast_anti (by decide) ha

/-- Art. 2: kind of payment. -/
inductive Kind where
  | interest
  | royalty
  deriving DecidableEq, Repr

/-- Art. 1(4) and the Danish cases (C-115/16 and others): facts about the recipient. -/
structure Recipient where
  entity : Entity
  /-- Receives the payment for its own benefit, not as agent, trustee or signatory. -/
  ownBenefit : Bool := true
  /-- Is free to determine the use of the payment (no legal or factual obligation to pass it
      on). -/
  freeToDetermineUse : Bool := true
  /-- Indication of a conduit: passes on all or almost all of the income shortly after. -/
  passesOnAlmostAllShortlyAfter : Bool := false
  /-- Carries on a significant economic activity (substance). -/
  economicActivity : Bool := true
  deriving DecidableEq, Repr

/-- Art. 1(4) as interpreted in N Luxembourg 1 (C-115/16): beneficial owner. -/
def Recipient.beneficialOwner (r : Recipient) : Bool := r.ownBenefit && r.freeToDetermineUse

/-- Danish cases: indications of an artificial (conduit) arrangement. -/
def Recipient.conduitIndications (r : Recipient) : Bool :=
  r.passesOnAlmostAllShortlyAfter && !r.economicActivity

/-- Art. 4(1): payments the source State need not exempt. -/
structure Claim where
  /-- (a) treated as distribution of profits or repayment of capital by the source State. -/
  treatedAsDistribution : Bool := false
  /-- (b) right to participate in the debtor's profits. -/
  profitParticipating : Bool := false
  /-- (c) right to exchange interest for a profit share. -/
  convertibleToProfitShare : Bool := false
  /-- (d) no provision for repayment of principal. -/
  noRepaymentProvision : Bool := false
  /-- (d) years between issue and repayment. -/
  yearsToRepayment : Nat := 0
  deriving DecidableEq, Repr

/-- Art. 4(1)(d): repayment due more than 50 years after issue. -/
def maxRepaymentYears : Nat := 50

/-- Art. 4(1): the source State may refuse the benefits for this claim. -/
def Claim.excludable (c : Claim) : Bool :=
  c.treatedAsDistribution || c.profitParticipating || c.convertibleToProfitShare ||
    c.noRepaymentProvision || decide (c.yearsToRepayment > maxRepaymentYears)

/-- Options of the source State. -/
structure Options where
  /-- Art. 1(10): two-year holding requirement. -/
  twoYearHolding : Bool := false
  /-- Art. 4(1): applies the exclusions. -/
  appliesExclusions : Bool := true
  deriving DecidableEq, Repr

/-- A payment of interest or royalties from `payer` (source State) to `recipient`. -/
structure Payment where
  kind : Kind
  payer : Entity
  recipient : Recipient
  /-- Holding of the payer in the recipient, of the recipient in the payer, and of a common
      third company in both. -/
  payerInRecipient : Holding
  recipientInPayer : Holding
  common : Option (Holding × Holding) := none
  /-- The holding used for the Art. 1(10) holding period. -/
  qualifyingHolding : Holding
  date : Date
  amount : Nat
  /-- Arm's length amount (Art. 4(2)). -/
  armsLength : Nat
  claim : Claim := {}
  arrangement : Arrangement := ⟨false, false, true, false⟩
  deriving Repr

/-- Art. 1(1), (4), (7), Art. 3, Art. 1(10), Art. 4(1), Art. 5(2): the payment qualifies. -/
def Payment.qualifies (o : Options) (p : Payment) : Bool :=
  p.payer.qualifies && p.recipient.entity.qualifies &&
    p.payer.state != p.recipient.entity.state &&
    p.recipient.beneficialOwner &&
    associated p.payerInRecipient p.recipientInPayer p.common &&
    (!o.twoYearHolding || p.qualifyingHolding.periodState 2 p.date != .failed) &&
    !(o.appliesExclusions && p.claim.excludable) &&
    !p.arrangement.abusive

/-- Art. 4(2): only the arm's length amount is exempt. -/
def exemptAmount (o : Options) (p : Payment) : Nat :=
  if p.qualifies o then min p.amount p.armsLength else 0

/-- Source tax at the domestic rate on the part not exempt. -/
def sourceTax (o : Options) (p : Payment) (rate : Nat) : Nat :=
  taxAt rate (p.amount - exemptAmount o p)

/-- The exemption never exceeds the payment nor the arm's length amount. -/
theorem exempt_le (o : Options) (p : Payment) :
    exemptAmount o p ≤ p.amount ∧ exemptAmount o p ≤ p.armsLength := by
  unfold exemptAmount; split
  · exact ⟨Nat.min_le_left _ _, Nat.min_le_right _ _⟩
  · exact ⟨Nat.zero_le _, Nat.zero_le _⟩

/-- Art. 4(2): at arm's length, a qualifying payment bears no source tax. -/
theorem no_source_tax_at_arms_length (o : Options) (p : Payment) (r : Nat)
    (hq : p.qualifies o = true) (ha : p.amount ≤ p.armsLength) : sourceTax o p r = 0 := by
  simp [sourceTax, exemptAmount, hq, Nat.min_eq_left ha, taxAt]

/-- Art. 4(2): the excess over the arm's length amount may be taxed in full. -/
theorem excess_taxable (o : Options) (p : Payment) (r : Nat) (hq : p.qualifies o = true) :
    sourceTax o p r = taxAt r (p.amount - min p.amount p.armsLength) := by
  simp [sourceTax, exemptAmount, hq]

/-- Art. 1(4): an intermediary (agent, trustee, conduit bound to pass on) never qualifies. -/
theorem intermediary_not_qualifies (o : Options) (p : Payment)
    (h : p.recipient.beneficialOwner = false) : p.qualifies o = false := by
  simp [Payment.qualifies, h]

/-- Art. 4(1)(d): a loan repayable in 51 years may be excluded, one repayable in 50 may not. -/
theorem fifty_years : ({ yearsToRepayment := 51 } : Claim).excludable = true ∧
    ({ yearsToRepayment := 50 } : Claim).excludable = false := by decide

/-! ### Procedure (Art. 1(11) to (16)) -/

/-- Art. 1(12): decision on exemption within three months of the attestation; Art. 1(16):
    repayment within one year of the application. Day numbers (Reg 1182/71, no extension). -/
def decisionDeadline (attestation : Date) : Nat := Period.lastDay attestation (.months 3)

/-- Art. 1(16): the source State repays within one year of the due receipt of the application. -/
def refundDeadline (receipt : Date) : Nat := Period.lastDay receipt (.years 1)

/-- Art. 1(16): interest is due if the refund is made after the one-year period. -/
def interestDue (receipt refund : Date) : Bool := decide (refund.toDays > refundDeadline receipt)

/-- Art. 1(15): the national period for refund claims must last at least two years from payment. -/
def refundPeriodLawful (years : Nat) : Bool := years ≥ 2

/-- Art. 1(13): an attestation is valid for at least one year and at most three years. -/
def attestationValidityLawful (months : Nat) : Bool := 12 ≤ months && months ≤ 36

/-- Art. 1(12): a decision granting exemption is valid for at least one year. -/
def decisionValidityLawful (months : Nat) : Bool := months ≥ 12

/-- Paying within the year never triggers interest. -/
theorem no_interest_within_year (receipt refund : Date)
    (h : refund.toDays ≤ refundDeadline receipt) : interestDue receipt refund = false := by
  simp [interestDue]; omega

/-! ### Transitional rules (Art. 6, as replaced by Directives 2004/66 and 2004/76) -/

/-- Art. 17(2), (3) of Directive 2003/48/EC as fixed by Council Decision 2004/587/EC: the
    savings directive applied from 1 July 2005, start of the transitional periods. -/
def savingsStart : Date := ⟨2005, 7, 1⟩

/-- Position of a source State on a date for a kind of payment. -/
inductive Transition where
  /-- Art. 1 not applied yet (only bilateral treaty rates). -/
  | notApplied
  /-- Source tax capped at this rate in % (Art. 6(1)). -/
  | cap (pct : Nat)
  /-- Full exemption under Art. 1. -/
  | exempt
  deriving DecidableEq, Repr

/-- Art. 6(1): transitional position. Greece, Latvia, Poland, Portugal: 10 % for four years and
    5 % for four years from 1 July 2005; Lithuania: royalties 10 % for six years, interest 10 %
    for four years then 5 % for two; Spain and the Czech Republic: royalties 10 % for six years;
    Slovakia: royalties not applied for two years from 1 May 2004. -/
def transition (m : MemberState) (k : Kind) (d : Date) : Transition :=
  let t := d.toDays
  let before (y mo dd : Nat) := t < (Date.mk y mo dd).toDays
  match m, k with
  | .EL, _ | .LV, _ | .PL, _ | .PT, _ =>
      if before 2005 7 1 then .notApplied
      else if before 2009 7 1 then .cap 10
      else if before 2013 7 1 then .cap 5 else .exempt
  | .LT, .royalty =>
      if before 2005 7 1 then .notApplied else if before 2011 7 1 then .cap 10 else .exempt
  | .LT, .interest =>
      if before 2005 7 1 then .notApplied
      else if before 2009 7 1 then .cap 10
      else if before 2011 7 1 then .cap 5 else .exempt
  | .ES, .royalty | .CZ, .royalty =>
      if before 2005 7 1 then .notApplied else if before 2011 7 1 then .cap 10 else .exempt
  | .SK, .royalty => if before 2006 5 1 then .notApplied else .exempt
  | _, _ => .exempt

/-- All the Art. 6 transitional periods are spent: on 10 December 2026 every Member State must
    exempt both kinds of payment. -/
theorem transitions_spent :
    MemberState.all.all (fun m => transition m .interest ⟨2026, 12, 10⟩ == .exempt &&
      transition m .royalty ⟨2026, 12, 10⟩ == .exempt) = true := by decide

/-- The last transitional period ended on 30 June 2013 (Greece, Latvia, Poland, Portugal). -/
theorem last_transition_day :
    transition .PT .interest ⟨2013, 6, 30⟩ = .cap 5 ∧
      transition .PT .interest ⟨2013, 7, 1⟩ = .exempt := by decide

/-- Art. 6(2), (3): the residence State's deduction for transitional source tax is at most the
    lower of the source tax and the domestic tax attributable to the payment. -/
def transitionalCredit (sourceTax domesticTax : Nat) : Nat := min sourceTax domesticTax

theorem transitionalCredit_le (s t : Nat) :
    transitionalCredit s t ≤ s ∧ transitionalCredit s t ≤ t :=
  ⟨Nat.min_le_left _ _, Nat.min_le_right _ _⟩

/-- Art. 7(1): transposition by 1 January 2004. -/
def transposition : Date := ⟨2004, 1, 1⟩

/-! ## Definitions, review and delimitation (Arts. 2, 8 and 9) -/

/-- Art. 2(a): the sources of interest. -/
inductive InterestSource where
  | debtClaim | security | bond | debenture | premiumOrPrize | latePaymentPenalty
  deriving DecidableEq, Repr

/-- Art. 2(a): "interest" is income from debt-claims of every kind, secured or not, with or
    without profit participation, including securities, bonds, debentures and their premiums
    and prizes; penalty charges for late payment are not interest. -/
def isInterest : InterestSource → Bool
  | .latePaymentPenalty => false
  | _ => true

/-- Art. 2(b): what a royalty is paid for. -/
inductive RoyaltyObject where
  | copyrightWork | film | software | patent | tradeMark | designOrModel | plan
  | secretFormulaOrProcess | knowHow | equipment | other
  deriving DecidableEq, Repr

/-- Art. 2(b): "royalties" are payments for the use of, or right to use, copyright works
    (films and software included), patents, trade marks, designs or models, plans, secret
    formulas or processes, information on industrial, commercial or scientific experience, and
    industrial, commercial or scientific equipment. -/
def isRoyalty : RoyaltyObject → Bool
  | .other => false
  | _ => true

/-- Art. 2: a payment's kind, if any. -/
def classify (interest : Option InterestSource) (royalty : Option RoyaltyObject) : Option Kind :=
  match interest, royalty with
  | some s, _ => if isInterest s then some .interest else none
  | none, some o => if isRoyalty o then some .royalty else none
  | none, none => none

/-- Art. 2(a): a late-payment penalty is never relieved as interest. -/
theorem penalty_not_interest : classify (some .latePaymentPenalty) none = none := rfl

/-- Art. 8: the Commission's report on the operation of the Directive was due by
    31 December 2006. -/
def reviewReportDue : Date := ⟨2006, 12, 31⟩

/-- Art. 9: domestic or treaty provisions going beyond the Directive to eliminate or mitigate
    double taxation of interest and royalties remain applicable. The relief granted is the more
    generous of the two, as a withholding tax rate in basis points. -/
def withholdingAfterDelimitation (directiveRate otherRate : Nat) (otherGoesBeyond : Bool) : Nat :=
  if otherGoesBeyond then min directiveRate otherRate else directiveRate

/-- Art. 9: the Directive never worsens a more favourable domestic or treaty rule. -/
theorem delimitation_never_worse (a b : Nat) :
    withholdingAfterDelimitation a b true ≤ b := by
  simp [withholdingAfterDelimitation]; omega

end IRD

/-! ## Merger Directive 2009/133/EC -/

namespace MD

/-- Art. 2: the operations covered. -/
inductive Operation where
  /-- Art. 2(a)(i), (ii): merger by acquisition or by formation of a new company. -/
  | merger
  /-- Art. 2(a)(iii): upstream merger into the company holding all the securities. -/
  | upstreamMerger
  /-- Art. 2(b). -/
  | division
  /-- Art. 2(c): at least one branch of activity left in the transferring company. -/
  | partialDivision
  /-- Art. 2(d). -/
  | transferOfAssets
  /-- Art. 2(e). -/
  | exchangeOfShares
  deriving DecidableEq, Repr

/-- Art. 2(a), (b), (c), (e): cash payment limit, 10 % of the nominal value (or accounting par
    value) of the securities issued. -/
def cashLimitPct : Nat := 10

/-- Facts of an operation relevant to Art. 2. -/
structure Facts where
  op : Operation
  /-- Nominal (or accounting par) value of the securities issued in exchange. -/
  securitiesNominal : Nat
  cash : Nat := 0
  /-- Art. 2(c), (d), (j): the transfers concern branches of activity (independent businesses). -/
  branchesOfActivity : Bool := true
  /-- Art. 2(c): at least one branch left in the transferring company. -/
  branchLeft : Bool := true
  /-- Art. 2(e): after the exchange the acquiring company holds a majority of the voting rights. -/
  majorityAfter : Bool := true
  /-- Art. 2(a)(iii): the receiving company holds all the securities of the transferring one. -/
  wholeOwnership : Bool := false
  /-- Art. 1(a): companies from two or more Member States take part. -/
  crossBorder : Bool := true
  deriving DecidableEq, Repr

/-- The cash payment respects the 10 % limit. -/
def Facts.cashOk (f : Facts) : Bool := decide (100 * f.cash ≤ cashLimitPct * f.securitiesNominal)

/-- Art. 1(a) and Art. 2: the operation is covered by the Directive. -/
def Facts.covered (f : Facts) : Bool :=
  f.crossBorder &&
  match f.op with
  | .merger | .division => f.cashOk
  | .upstreamMerger => f.wholeOwnership
  | .partialDivision => f.cashOk && f.branchesOfActivity && f.branchLeft
  | .transferOfAssets => f.cash == 0 && f.branchesOfActivity
  | .exchangeOfShares => f.cashOk && f.majorityAfter

/-- Less cash never takes an operation out of the Directive. -/
theorem covered_cash_anti (f : Facts) (h : f.covered = true) (c : Nat) (hc : c ≤ f.cash) :
    ({ f with cash := c }).covered = true := by
  have key : 100 * f.cash ≤ cashLimitPct * f.securitiesNominal →
      100 * c ≤ cashLimitPct * f.securitiesNominal := fun h' => by
    have := Nat.mul_le_mul_left 100 hc; omega
  unfold Facts.covered Facts.cashOk at *
  simp only [Bool.and_eq_true] at *
  refine ⟨h.1, ?_⟩
  have h2 := h.2
  cases hop : f.op <;> simp only [hop] at h2 ⊢ <;>
    (try simp only [Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] at h2 ⊢)
  all_goals first
    | exact key h2
    | exact h2
    | exact ⟨⟨key h2.1.1, h2.1.2⟩, h2.2⟩
    | exact ⟨key h2.1, h2.2⟩
    | exact ⟨by omega, h2.2⟩

/-- A cash payment of exactly 10 % is allowed; one euro more is not. -/
theorem cash_boundary :
    ({ op := .merger, securitiesNominal := 1000, cash := 100 } : Facts).covered = true ∧
      ({ op := .merger, securitiesNominal := 1000, cash := 101 } : Facts).covered = false := by
  decide

/-- An asset or liability of the transferring company (Art. 4). -/
structure Asset where
  realValue : Nat
  taxValue : Nat
  /-- Art. 4(2)(b): remains effectively connected with a permanent establishment of the
      receiving company in the transferring company's Member State. -/
  connectedWithPE : Bool := true
  /-- Art. 4(5): the receiving company opted for a different (e.g. stepped-up) basis. -/
  optedForDifferentBasis : Bool := false
  deriving DecidableEq, Repr

/-- The latent gain on an asset. -/
def Asset.gain (a : Asset) : Nat := a.realValue - a.taxValue

/-- Art. 4(1), (4), (5): the asset is within the deferral. -/
def Asset.deferred (a : Asset) : Bool := a.connectedWithPE && !a.optedForDifferentBasis

/-- Capital gains taxable in the transferring company's Member State at the operation:
    only on assets outside the deferral (not kept in a local PE, or stepped up by option). -/
def taxableGainAtOperation (covered : Bool) (assets : List Asset) : Nat :=
  (assets.filter (fun a => !covered || !a.deferred)).foldr (fun a s => a.gain + s) 0

/-- Art. 4(4): values the receiving company takes over: the transferor's tax values for deferred
    assets, real values for those taxed at the operation. -/
def Asset.carriedValue (covered : Bool) (a : Asset) : Nat :=
  if covered && a.deferred then a.taxValue else a.realValue

/-- Tax neutrality (Art. 4(1)): a covered operation whose assets all stay in a local PE with
    carried-over values triggers no capital gains tax. -/
theorem neutrality (assets : List Asset) (h : ∀ a ∈ assets, a.deferred = true) :
    taxableGainAtOperation true assets = 0 := by
  unfold taxableGainAtOperation
  rw [List.filter_eq_nil_iff.mpr (by intro a ha; simp [h a ha])]
  rfl

/-- Deferral, not exemption: a later sale at price `p` by the receiving company yields the same
    gain as a sale by the transferring company without the operation (Art. 4(4)). -/
theorem gain_preserved (a : Asset) (h : a.deferred = true) (p : Nat) :
    p - a.carriedValue true = p - a.taxValue := by
  simp [Asset.carriedValue, h]

/-- Assets leaving the transferring State's taxing jurisdiction are not protected: the gain is
    taxable at the operation (exit taxation is governed by Art. 5 ATAD). -/
theorem exit_taxable (a : Asset) (h : a.connectedWithPE = false) :
    taxableGainAtOperation true [a] = a.gain := by
  simp [taxableGainAtOperation, Asset.deferred, h]

/-- Art. 7(2): from 1 January 2009 Member States may tax the cancellation gain only where the
    receiving company holds less than 10 % (15 % before). -/
def cancellationThresholdOn (d : Date) : Nat :=
  if d.toDays < (Date.mk 2009 1 1).toDays then 15 else 10

/-- Art. 7: the gain on cancellation of the receiving company's holding may be taxed. -/
def cancellationGainTaxable (d : Date) (holding : Holding) : Bool :=
  !holding.atLeast (cancellationThresholdOn d)

/-- With a holding of at least 10 %, the cancellation gain is exempt today. -/
theorem cancellation_exempt_today (h : Holding) (hh : h.atLeast 10 = true) :
    cancellationGainTaxable ⟨2026, 12, 10⟩ h = false := by
  have : cancellationThresholdOn ⟨2026, 12, 10⟩ = 10 := by decide
  simp [cancellationGainTaxable, this, hh]

/-- Art. 8: a shareholder exchanging securities. -/
structure Shareholder where
  oldTaxValue : Nat
  /-- Value for tax purposes attributed to the securities received. -/
  newTaxValue : Nat
  realValueReceived : Nat
  cash : Nat := 0
  /-- Art. 8(8): opted for a different treatment. -/
  optedOut : Bool := false
  deriving DecidableEq, Repr

/-- Art. 8(1), (4), (8), (9): maximum amount taxable on the shareholder at the exchange. With
    carry-over of the old tax value, only the cash may be taken into account (capped at the
    total gain); otherwise the whole gain is outside the protection. -/
def Shareholder.maxTaxableNow (covered : Bool) (s : Shareholder) : Nat :=
  let gain := s.realValueReceived + s.cash - s.oldTaxValue
  if covered && !s.optedOut && s.newTaxValue ≤ s.oldTaxValue then min s.cash gain else gain

/-- Art. 8(1): without cash and with carry-over, the exchange is tax-free for the shareholder. -/
theorem shareholder_neutral (s : Shareholder) (h0 : s.cash = 0) (ho : s.optedOut = false)
    (hv : s.newTaxValue ≤ s.oldTaxValue) : s.maxTaxableNow true = 0 := by
  simp [Shareholder.maxTaxableNow, h0, ho, hv]

/-- Art. 8(9): what is taxable at the exchange never exceeds the cash received. -/
theorem shareholder_le_cash (s : Shareholder) (ho : s.optedOut = false)
    (hv : s.newTaxValue ≤ s.oldTaxValue) : s.maxTaxableNow true ≤ s.cash := by
  simp [Shareholder.maxTaxableNow, ho, hv, Nat.min_le_left]

/-- Art. 6: the receiving company's PE takes over unexhausted losses to the extent a domestic
    operation would allow; the result is the losses so allowed. -/
def lossesTakenOver (domesticWouldAllow : Bool) (losses : Nat) : Nat :=
  if domesticWouldAllow then losses else 0

/-- Art. 10(1), (2): a permanent establishment in a third Member State. The transferring State
    renounces its taxing right (but may reinstate past losses of the PE) unless it taxes
    worldwide profits, in which case it may tax the PE gain with a credit for the notional tax
    of the PE State. Result: tax charged by the transferring State. -/
def peTransferTax (worldwide : Bool) (peGain recapturedLosses rate notionalPEtax : Nat) : Nat :=
  if worldwide then taxAt rate (peGain + recapturedLosses) - notionalPEtax
  else taxAt rate recapturedLosses

/-- Without a worldwide system, the PE gain itself is never taxed by the transferring State. -/
theorem pe_gain_renounced (g r rate n : Nat) :
    peTransferTax false g r rate n = peTransferTax false 0 r rate n := rfl

/-- Art. 15(1): grounds for refusing or withdrawing the benefits. -/
structure Art15 where
  arrangement : Arrangement
  /-- Art. 15(1)(b): employee representation on company organs lost. -/
  employeeRepresentationLost : Bool := false
  /-- Art. 15(2): Union rules equivalent on employee representation apply. -/
  unionRulesOnRepresentation : Bool := false
  deriving DecidableEq, Repr

/-- Art. 15(1)(a), as read in Leur-Bloem and Euro Park Service: tax evasion or avoidance as a
    principal objective, established case by case (the absence of valid commercial reasons is a
    rebuttable indication); Art. 15(1)(b), (2): loss of employee representation. -/
def Art15.mayRefuse (x : Art15) : Bool :=
  x.arrangement.abusive ||
    (x.employeeRepresentationLost && !x.unionRulesOnRepresentation)

/-- An operation with valid commercial reasons, keeping employee representation, cannot be
    refused. -/
theorem genuine_operation_protected (x : Art15) (hg : x.arrangement.genuine = true)
    (he : x.employeeRepresentationLost = false) : x.mayRefuse = false := by
  simp [Art15.mayRefuse, Arrangement.genuine_not_abusive _ hg, he]

/-- Foggia (C-126/10): an operation whose only aim is to use the transferring company's losses
    lacks valid commercial reasons and, with a tax-advantage purpose, may be refused. -/
theorem losses_only_refusable :
    (Art15.mk ⟨true, true, false, false⟩ false false).mayRefuse = true := by decide

/-- Arts. 12 and 13: transfer of the registered office of an SE or SCE: same deferral for the
    assets remaining connected with a PE in the State of departure. -/
def seTransferTaxableGain (assets : List Asset) : Nat := taxableGainAtOperation true assets

/-- Art. 14(1): the shareholders of an SE or SCE are not taxed on the transfer itself. -/
def seShareholderTaxable : Nat := 0

end MD

/-! ### Art. 10 of 32003L0049: entry into force -/

/-- Art. 10 of 32003L0049: publication in the Official Journal on 26 June 2003. -/
def art10Publication : EuLaw.Time.Date := ⟨2003, 6, 26⟩

/-- Art. 10 of 32003L0049: entry into force on the day of its publication, that is 26 June 2003. -/
def art10EntryIntoForce : EuLaw.Time.Date := ⟨2003, 6, 26⟩

/-- Art. 11 of 32003L0049: the act is addressed to the Member States, which are bound by it;
    individuals are reached through the national measures. -/
def art11Addressees : List String := ["Member States"]



end EuLaw.Tax.DirectTax
