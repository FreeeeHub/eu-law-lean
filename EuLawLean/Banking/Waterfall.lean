/-!
# Bank resolution: the loss waterfall and the no creditor worse off principle

Regulation (EU) No 806/2014 (SRMR), Arts. 15(1)(a), (b), (f), (g), (h), 17, 20(16) to (18),
27(3); Directive 2014/59/EU (BRRD), Arts. 48(1) and (7), 108. Texts retrieved from CELLAR on
10 December 2026: consolidated SRMR 02014R0806-20260611 and BRRD 02014L0059-20260511, and the
CMDI amending acts (see `EuLaw.Banking.Resolution` for the legal status and the dates).

Sources: <https://eur-lex.europa.eu/eli/reg/2014/806/2026-06-11/eng> and
<https://eur-lex.europa.eu/eli/reg_del/2018/344/oj/eng> (Art. 3(c), individual comparison).

## The order of loss absorption

* SRMR Art. 15(1)(a), (b): shareholders bear first losses; creditors bear losses after the
  shareholders in accordance with the order of priority of their claims (Art. 17).
* BRRD Art. 48(1): write-down or conversion in the sequence (a) Common Equity Tier 1, (b)
  Additional Tier 1, (c) Tier 2, (d) subordinated debt that is not AT1 or T2, (e) the rest of the
  bail-inable liabilities in the order of the insolvency hierarchy. Art. 48(7): own funds items
  rank below any claim that does not result from an own funds item.
* BRRD Art. 108(2), (3) (as inserted by Directive (EU) 2017/2399): ordinary unsecured claims rank
  above "senior non-preferred" debt instruments (maturity at least one year, no embedded
  derivatives, lower ranking stated in the documentation), which rank above the instruments of
  Art. 48(1)(a) to (d).
* BRRD Art. 108(1), text in force on 10 December 2026: (a) the part of eligible deposits of natural
  persons and micro, small and medium-sized enterprises exceeding the coverage level (EUR 100 000,
  DGSD Art. 6), and such deposits made through non-EU branches, rank above ordinary unsecured
  claims; (b) covered deposits and the deposit guarantee scheme subrogated to them rank higher
  still. Other deposits (large corporates, financial institutions) are ordinary unsecured claims
  under the harmonised minimum.
* BRRD Art. 108(1) as replaced by Directive (EU) 2026/806 (national measures applied from
  12 May 2028): three tiers of deposits, all above ordinary unsecured claims (general depositor
  preference): (a) covered deposits and DGS claims; (b) the excess of eligible deposits of natural
  persons, SMEs and (new) public authorities, and such deposits through non-EU branches; (c) all
  other deposits (except the deposits listed in DGSD Art. 5(1)(b), (c), (f), (k), (l), which stay
  ordinary unsecured). New Art. 108(9): claims of the resolution financing arrangement rank above
  deposits (not modelled).
* SRMR Art. 27(3)(a), 15(1)(h): covered deposits are excluded from bail-in and fully protected;
  Art. 27(3)(b): secured liabilities are excluded (up to the value of the collateral, Art. 27(4)).
* SRMR Art. 15(1)(f): creditors of the same class are treated in an equitable manner (pro rata).

## No creditor worse off (NCWO)

* SRMR Art. 15(1)(g): no creditor shall incur greater losses than in normal insolvency
  proceedings.
* Art. 20(16) to (18): an independent ex post valuation compares the treatment that shareholders
  and creditors would have received in normal insolvency at the time of the resolution decision
  (ignoring the resolution action and any extraordinary public financial support) with the actual
  treatment in resolution. Art. 76(1)(e): the difference is paid by the Fund.

## Model and rounding

Amounts are natural numbers (one unit = EUR 1 million in the tests). A balance sheet is a list of
liabilities, each with a rank, an amount and a flag for a discretionary exclusion from bail-in
(Art. 27(5)); secured liabilities are kept apart, outside the waterfall. Ranks map to levels
(0 = most junior); classes at the same level are pari passu. The loss to be imposed is allocated
level by level with `absorb`: each level absorbs `min amount remaining`. Within a level, the loss
is shared pro rata (`proRata`), rounded down, in favour of the creditor (so the shares may sum to
slightly less than the level's loss). The individual NCWO calculation keeps exact shares throughout;
the size and timing of any cash payment depend on the independent valuation and applicable rules.

Assumptions:
* A write-down and a conversion are both counted at face value as a contribution to loss
  absorption and recapitalisation (the value of the shares received on conversion is ignored).
* The insolvency counterfactual is represented by the losses each level would bear in insolvency,
  computed with the same hierarchy (in insolvency, covered deposits are paid by the DGS, which
  takes their rank, Art. 108(1)(b)); the size of the insolvency loss is an input (the valuer's
  estimate, Art. 20(9) and (16)).
* National insolvency law may already rank other deposits above ordinary unsecured claims before
  2028 (it is a minimum harmonisation); the model uses the harmonised minimum.
-/

namespace EuLaw.Banking

/-! ## Ranks and the insolvency hierarchy -/

/-- Classes of claims and own funds of a bank. -/
inductive Rank where
  /-- Common Equity Tier 1 (shares), BRRD Art. 48(1)(a). -/
  | cet1
  /-- Additional Tier 1 instruments, Art. 48(1)(b). -/
  | at1
  /-- Tier 2 instruments, Art. 48(1)(c). -/
  | t2
  /-- Subordinated debt that is not AT1 or T2, Art. 48(1)(d). -/
  | otherSubordinated
  /-- Senior non-preferred debt instruments, BRRD Art. 108(2), (3). -/
  | seniorNonPreferred
  /-- Ordinary senior unsecured claims (bonds, derivatives, interbank, trade). -/
  | seniorUnsecured
  /-- Deposits that are neither covered nor from natural persons or SMEs (large corporates,
      financial institutions): ordinary unsecured until 2028, Art. 108(1)(c) after CMDI. -/
  | otherDeposits
  /-- The part of eligible deposits of natural persons and SMEs (and, after CMDI, public
      authorities) above EUR 100 000: Art. 108(1)(a) now, 108(1)(b) after CMDI. -/
  | preferredDeposits
  /-- Covered deposits (up to EUR 100 000), and the DGS subrogated to them. -/
  | coveredDeposits
  deriving DecidableEq, Repr

/-- Which version of BRRD Art. 108 governs the national insolvency hierarchy. -/
inductive Regime where
  /-- Art. 108 as in force on 10 December 2026 (Directive 2017/2399 version). -/
  | current
  /-- Art. 108 as replaced by Directive (EU) 2026/806, national measures from 12 May 2028. -/
  | cmdi
  deriving DecidableEq, Repr

/-- The level of a rank in the insolvency hierarchy (0 = most junior). Under the current regime
    other deposits are ordinary unsecured claims, pari passu with senior unsecured debt; under
    CMDI they get their own tier above ordinary unsecured claims. -/
def Rank.level : Regime → Rank → Nat
  | _, .cet1 => 0
  | _, .at1 => 1
  | _, .t2 => 2
  | _, .otherSubordinated => 3
  | _, .seniorNonPreferred => 4
  | _, .seniorUnsecured => 5
  | .current, .otherDeposits => 5
  | .cmdi, .otherDeposits => 6
  | .current, .preferredDeposits => 6
  | .cmdi, .preferredDeposits => 7
  | .current, .coveredDeposits => 7
  | .cmdi, .coveredDeposits => 8

/-- The highest level of a regime (that of covered deposits). -/
def Regime.topLevel : Regime → Nat
  | .current => 7
  | .cmdi => 8

/-- All ranks, from junior to senior. -/
def Rank.all : List Rank :=
  [.cet1, .at1, .t2, .otherSubordinated, .seniorNonPreferred, .seniorUnsecured, .otherDeposits,
   .preferredDeposits, .coveredDeposits]

/-- BRRD Art. 48(7) and 108(1)(b): covered deposits rank above every other class, in both
    regimes. -/
theorem covered_most_senior (reg : Regime) (r : Rank) :
    r.level reg ≤ Rank.coveredDeposits.level reg := by
  cases reg <;> cases r <;> decide

/-- BRRD Art. 48(1), 108(2), (3): CET1 < AT1 < T2 < other subordinated < senior non-preferred
    < ordinary senior unsecured, in both regimes. -/
theorem capital_order (reg : Regime) :
    Rank.cet1.level reg < Rank.at1.level reg ∧ Rank.at1.level reg < Rank.t2.level reg ∧
    Rank.t2.level reg < Rank.otherSubordinated.level reg ∧
    Rank.otherSubordinated.level reg < Rank.seniorNonPreferred.level reg ∧
    Rank.seniorNonPreferred.level reg < Rank.seniorUnsecured.level reg := by
  cases reg <;> decide

/-- The list of ranks is ordered junior to senior (non-strictly) in both regimes. -/
theorem all_sorted (reg : Regime) :
    (Rank.all.zip Rank.all.tail).all (fun p => p.1.level reg ≤ p.2.level reg) = true := by
  cases reg <;> decide

/-- Current Art. 108(1): large corporate deposits are pari passu with senior unsecured debt. -/
theorem current_otherDeposits_pari_passu :
    Rank.otherDeposits.level .current = Rank.seniorUnsecured.level .current := rfl

/-- Art. 108(1) as replaced by Directive 2026/806: general depositor preference, every deposit
    ranks above ordinary unsecured claims, and the three deposit tiers are strictly ordered. -/
theorem cmdi_general_depositor_preference :
    Rank.seniorUnsecured.level .cmdi < Rank.otherDeposits.level .cmdi ∧
    Rank.otherDeposits.level .cmdi < Rank.preferredDeposits.level .cmdi ∧
    Rank.preferredDeposits.level .cmdi < Rank.coveredDeposits.level .cmdi := by decide

/-- Every level of a regime is at most its top level. -/
theorem level_le_top (reg : Regime) (r : Rank) : r.level reg ≤ reg.topLevel := by
  cases reg <;> cases r <;> decide

/-! ## The waterfall -/

/-- Allocate a loss `l` over tranches listed from junior to senior: each tranche absorbs as much
    as it can before the next one takes anything. Returns the loss of each tranche. -/
def absorb : List Nat → Nat → List Nat
  | [], _ => []
  | a :: as, l => min a l :: absorb as (l - min a l)

@[simp] theorem absorb_nil (l : Nat) : absorb [] l = [] := rfl
@[simp] theorem absorb_cons (a : Nat) (as : List Nat) (l : Nat) :
    absorb (a :: as) l = min a l :: absorb as (l - min a l) := rfl

/-- The allocation has one entry per tranche. -/
theorem length_absorb (as : List Nat) (l : Nat) : (absorb as l).length = as.length := by
  induction as generalizing l with
  | nil => rfl
  | cons a as ih => simp [ih]

/-- Totals are conserved: the losses allocated add up to the loss, or to the whole capacity if
    the loss exceeds it (nothing is created or lost). -/
theorem sum_absorb (as : List Nat) (l : Nat) : (absorb as l).sum = min l as.sum := by
  induction as generalizing l with
  | nil => simp
  | cons a as ih => simp only [absorb_cons, List.sum_cons, ih]; omega

/-- If the loss does not exceed the capacity, it is absorbed in full. -/
theorem sum_absorb_of_le {as : List Nat} {l : Nat} (h : l ≤ as.sum) : (absorb as l).sum = l := by
  rw [sum_absorb]; omega

/-- An element of a list of naturals is at most its sum. -/
theorem getD_le_sum (xs : List Nat) (j : Nat) : xs.getD j 0 ≤ xs.sum := by
  induction xs generalizing j with
  | nil => simp
  | cons x xs ih =>
    cases j with
    | zero => simp
    | succ j => have := ih j; simp only [List.getD_cons_succ, List.sum_cons]; omega

/-- No tranche loses more than its amount. -/
theorem absorb_le (as : List Nat) (l j : Nat) : (absorb as l).getD j 0 ≤ as.getD j 0 := by
  induction as generalizing l j with
  | nil => simp
  | cons a as ih =>
    cases j with
    | zero => simp; omega
    | succ j => simpa using ih (l - min a l) j

/-- The waterfall order (SRMR Art. 15(1)(a), (b), BRRD Art. 48(1)): if a more senior tranche `j`
    bears any loss, every more junior tranche `i < j` has absorbed losses fully. -/
theorem absorb_junior_full (as : List Nat) (l i j : Nat) (hij : i < j)
    (h : 0 < (absorb as l).getD j 0) : (absorb as l).getD i 0 = as.getD i 0 := by
  induction as generalizing l i j with
  | nil => simp at h
  | cons a as ih =>
    cases j with
    | zero => omega
    | succ j =>
      cases i with
      | zero =>
        simp only [absorb_cons, List.getD_cons_succ] at h
        have h1 := getD_le_sum (absorb as (l - min a l)) j
        rw [sum_absorb] at h1
        simp; omega
      | succ i =>
        simp only [absorb_cons, List.getD_cons_succ] at h ⊢
        exact ih _ i j (by omega) h

/-- Monotonicity: a larger total loss never reduces the loss of any tranche. -/
theorem absorb_mono (as : List Nat) {l₁ l₂ : Nat} (h : l₁ ≤ l₂) (j : Nat) :
    (absorb as l₁).getD j 0 ≤ (absorb as l₂).getD j 0 := by
  induction as generalizing l₁ l₂ j with
  | nil => simp
  | cons a as ih =>
    cases j with
    | zero => simp; omega
    | succ j =>
      simp only [absorb_cons, List.getD_cons_succ]
      exact ih (by omega) j

/-! ## Balance sheets -/

/-- One class of liabilities or own funds. `excluded` marks a discretionary exclusion from
    bail-in decided in the resolution scheme (SRMR Art. 27(5)). -/
structure Liability where
  rank : Rank
  amount : Nat
  excluded : Bool := false
  deriving DecidableEq, Repr

/-- A stylised balance sheet: unsecured liabilities and own funds by rank, plus secured
    liabilities (excluded from bail-in under Art. 27(3)(b) and outside the waterfall). -/
structure BalanceSheet where
  liabilities : List Liability
  secured : Nat
  deriving Repr

/-- Total liabilities including own funds ("TLOF", the base of Art. 27(7)). -/
def BalanceSheet.tlof (b : BalanceSheet) : Nat :=
  (b.liabilities.map (·.amount)).sum + b.secured

/-- SRMR Art. 27(3)(a), (5): a liability is bail-inable unless it is a covered deposit or it has
    been excluded by the resolution scheme. -/
def Liability.bailinable (x : Liability) : Bool :=
  x.rank != .coveredDeposits && !x.excluded

/-- The amount at level `k`: of all liabilities (insolvency) or of the bail-inable ones
    (resolution). -/
def levelAmount (reg : Regime) (ls : List Liability) (bailinOnly : Bool) (k : Nat) : Nat :=
  ((ls.filter fun x => x.rank.level reg == k && (!bailinOnly || x.bailinable)).map
    (·.amount)).sum

/-- Amounts per level, from level 0 to the top level of the regime. -/
def levelAmounts (reg : Regime) (ls : List Liability) (bailinOnly : Bool) : List Nat :=
  (List.range (reg.topLevel + 1)).map (levelAmount reg ls bailinOnly)

/-- Losses per level in resolution: the amount to be written down or converted (Art. 27(13):
    loss absorption plus recapitalisation) allocated over the bail-inable liabilities. -/
def resolutionLosses (reg : Regime) (b : BalanceSheet) (need : Nat) : List Nat :=
  absorb (levelAmounts reg b.liabilities true) need

/-- Losses per level in the insolvency counterfactual (Art. 20(17)(a)), for an estimated
    insolvency loss. Covered deposits take part (through the DGS). -/
def insolvencyLosses (reg : Regime) (b : BalanceSheet) (loss : Nat) : List Nat :=
  absorb (levelAmounts reg b.liabilities false) loss

/-- Total bail-in: what shareholders and creditors actually contribute. -/
def bailinTotal (reg : Regime) (b : BalanceSheet) (need : Nat) : Nat :=
  (resolutionLosses reg b need).sum

/-- Covered deposits never bear losses in resolution (Art. 15(1)(h), 27(3)(a)). -/
theorem levelAmount_covered_zero (reg : Regime) (ls : List Liability) :
    levelAmount reg ls true reg.topLevel = 0 := by
  unfold levelAmount
  induction ls with
  | nil => rfl
  | cons x xs ih =>
    cases reg <;> cases x with
    | mk r a e => cases r <;> cases e <;> simp_all [List.filter, Rank.level, Regime.topLevel,
        Liability.bailinable]

/-- Equitable treatment within a level (Art. 15(1)(f)): the share of `amount` in a level loss,
    pro rata to the level total, rounded down. -/
def proRata (levelLoss levelTotal amount : Nat) : Nat :=
  if levelTotal = 0 then 0 else levelLoss * amount / levelTotal

/-- A pro rata share never exceeds the class amount when the level loss does not exceed the
    level total. -/
theorem proRata_le (ll lt a : Nat) (h : ll ≤ lt) : proRata ll lt a ≤ a := by
  unfold proRata
  split
  · omega
  · apply Nat.div_le_of_le_mul
    rw [Nat.mul_comm lt a, Nat.mul_comm ll a]
    exact Nat.mul_le_mul_left a h

/-! ## No creditor worse off -/

/-- Arts. 15(1)(g), 20(16)-(18) and 76(1)(e). The two valuations of the same
shareholder's or creditor's position, measured as losses from a common baseline.
Supply the complete valuation, using the same identifier for the positions attributed
to a single claimant in the same legal capacity. The valuer can supply these figures directly, including the value of
instruments received in resolution. Amounts use exact rational monetary units. -/
structure ValuedPosition where
  claimant : Nat
  resolutionLoss : Rat
  insolvencyLoss : Rat
  deriving Repr

/-- Art. 20(17)(c) and Delegated Regulation 2018/344, Art. 3(c).
Compare the two treatments for this claimant across its matched positions. -/
def lossDifference (positions : List ValuedPosition) (claimant : Nat) : Rat :=
  ((positions.filter (fun p => p.claimant == claimant)).map
    (fun p => p.resolutionLoss - p.insolvencyLoss)).sum

/-- Art. 76(1)(e). An individual claimant receives the positive difference. A gain of
another claimant cannot reduce it. -/
def compensationFor (positions : List ValuedPosition) (claimant : Nat) : Rat :=
  let loss := lossDifference positions claimant
  if 0 ≤ loss then loss else 0

/-- Art. 20(17)(c). Each holder's outcome must be at least as good as in liquidation. -/
def ncwo (positions : List ValuedPosition) : Bool :=
  positions.all (fun p => decide (lossDifference positions p.claimant ≤ 0))

/-- Art. 76(1)(e). Return the payment for each distinct holder, in order of appearance. -/
def ncwoCompensation (positions : List ValuedPosition) : List (Nat × Rat) :=
  (positions.map (·.claimant)).eraseDups.map (fun id => (id, compensationFor positions id))

/-- Arts. 15(1)(f) and 20(17). For the stylised face-value waterfall, allocate the level's
loss exactly among participating positions, including any fractional monetary unit.
An excluded position takes no resolution loss. The insolvency comparator includes it.
One input entry identifies both valuations. The loss of value on a conversion is
approximated by the full face amount on this illustrative route. -/
def waterfallPositions (reg : Regime) (claims : List (Nat × Liability))
    (resolutionNeed insolvencyLoss : Nat) : List ValuedPosition :=
  let liabilities := claims.map Prod.snd
  let resTotals := levelAmounts reg liabilities true
  let insTotals := levelAmounts reg liabilities false
  let resLosses := absorb resTotals resolutionNeed
  let insLosses := absorb insTotals insolvencyLoss
  let share (levels losses : List Nat) (k amount : Nat) : Rat :=
    let total := levels.getD k 0
    if total = 0 then 0 else (losses.getD k 0 : Rat) * amount / total
  claims.map fun (id, x) =>
    let k := x.rank.level reg
    ⟨id, if x.bailinable then share resTotals resLosses k x.amount else 0,
      share insTotals insLosses k x.amount⟩

/-- Art. 76(1)(e). Introducing a valued position of a different creditor cannot
change this creditor's compensation, even at the same rank. -/
theorem compensation_independent (ps : List ValuedPosition) (p : ValuedPosition) (id : Nat)
    (other : p.claimant ≠ id) : compensationFor (p :: ps) id = compensationFor ps id := by
  have equal : lossDifference (p :: ps) id = lossDifference ps id := by
    simp [lossDifference, other]
  unfold compensationFor
  rw [equal]

/-- Art. 76(1)(e). When this creditor has suffered a greater loss, the payment equals
its exact difference in treatment. -/
theorem compensation_of_worse (ps : List ValuedPosition) (id : Nat)
    (h : 0 ≤ lossDifference ps id) : compensationFor ps id = lossDifference ps id := by
  simp [compensationFor, h]

/-- Arts. 20(17)(c), 76(1)(e). A claimant receives no compensation precisely when
its resolution losses are no greater than its counterfactual losses. -/
theorem compensation_zero_iff (ps : List ValuedPosition) (id : Nat) :
    compensationFor ps id = 0 ↔ lossDifference ps id ≤ 0 := by
  unfold compensationFor
  dsimp only
  split
  · next h =>
      constructor
      · intro same
        rw [same]
        exact Rat.le_refl
      · intro below
        exact Rat.le_antisymm below h
  · next h =>
      exact ⟨fun _ => Rat.le_of_lt (Rat.not_le.mp h), fun _ => rfl⟩

/-- Art. 15(1)(g). The safeguard holds exactly when no claimant in the complete
valuation is entitled to payment under Art. 76(1)(e). -/
theorem ncwo_iff_no_compensation (ps : List ValuedPosition) :
    ncwo ps = true ↔ ∀ p ∈ ps, compensationFor ps p.claimant = 0 := by
  simp only [ncwo, List.all_eq_true, decide_eq_true_eq, compensation_zero_iff]

/-- If the total imposed in resolution does not exceed the insolvency loss and the same hierarchy
    applies without exclusions, no creditor is worse off: each tranche loses at most what it
    would lose in insolvency. -/
theorem ncwo_of_le (as : List Nat) {need loss : Nat} (h : need ≤ loss) (j : Nat) :
    (absorb as need).getD j 0 ≤ (absorb as loss).getD j 0 :=
  absorb_mono as h j

/-- After the compensation is paid, no level is worse off than in insolvency. -/
theorem compensated_not_worse (r i : Nat) : r - (r - i) ≤ i := by omega

/-- Art. 132 of 32014L0059: the act is addressed to the Member States, which are bound by it;
    individuals are reached through the national measures. -/
def art132Addressees : List String := ["Member States"]

end EuLaw.Banking
