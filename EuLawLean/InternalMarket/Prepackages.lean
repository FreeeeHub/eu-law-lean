import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.Population2026

/-!
# Directive 76/211/EEC on the making-up of prepackages by weight or volume

Council Directive 76/211/EEC of 20 January 1976, OJ L 46, 21.2.1976, p. 1.
ELI <https://eur-lex.europa.eu/eli/dir/1976/211/oj>, CELEX 31976L0211.
Consolidation <https://eur-lex.europa.eu/eli/dir/1976/211/2019-07-26/eng>,
01976L0211-20190726, checked against EUR-Lex and CELLAR on 12 December 2026.
The amendments are Directive 78/891/EEC (the single error table and revised sampling),
Directive 2007/45/EC (removal of the Art. 1 exclusion) and Regulation (EU) 2019/1243
(delegated acts). No later amendment or outstanding proposal to change these rules was
identified. Case 96/84, ECLI:EU:C:1985:154, governs recognition of production checks.

## Reading the quantities

* All nominal quantities, actual contents and absolute measurement errors are in milligrams
  or microlitres, consistently within a batch. Convert the declared SI unit before use.
  This permits tests on either side of a tenth without rounding the contents themselves.
  Arithmetic on this input grid is exact. The percentage allowance alone is rounded up.
* Annex I, points 1.1 to 1.3, separates a population average, a proportion assessed through
  the prescribed tests and an individual bar on the EEC sign. There is no universal
  percentage of defectives in the text. A passed sample is evidence for point 1.2 and
  does not establish either of the other two conditions.
* Annex II, points 2.3.1 and 2.3.3: the introductory wording says "greater than", but the
  actual decision tables put equality in the acceptance column and reject strictly below.
  We apply those tables, including their printed coefficients, without reconstructing a
  Student quantile. The equal-fill example in the tests distinguishes the readings.
* For fewer than 100 units Annex II, point 2.1.3 requires full inspection if a
  non-destructive test is done. The tables start at 100. We report the census findings
  separately and do not invent an acceptance number or a standard deviation coefficient.

The sampling functions evaluate the reference method. Sampling design, correct preparation
of instruments, legal recognition, factual trade practices and the evidence of compliance
are inputs. The functions do not simulate random draws, derive operating characteristic
curves or decide national rules. Dates are valid civil dates and holiday lists are inputs.
-/

namespace EuLaw.InternalMarket.Prepackages

open EuLaw.Time EuLaw.Time.Reg1182_71 EuLaw.Institutions

/-! ## Scope and the tolerable negative error -/

/-- Art. 1, second indent, and Art. 4(1): the dimension of the declared quantity. -/
inductive Basis where
  | weight
  | volume
  deriving DecidableEq, Repr

/-- Arts. 1 and 2: one product together with its individual package. The value inside may
be predetermined without the packer having set the constant nominal quantity for sale. -/
structure Product where
  nominal : Nat
  basis : Basis
  liquid : Bool
  frozenOrDeepFrozen : Bool
  purchaserAbsent : Bool
  contentsPredetermined : Bool
  alterationRequiresOpeningOrPerceptibleChange : Bool
  forSaleInConstantUnits : Bool
  nominalSetByPacker : Bool
  deriving Repr

/-- Art. 2(1) and (2): an individual combination qualifies regardless of packaging material. -/
def Product.prepacked (p : Product) : Bool :=
  p.purchaserAbsent && p.contentsPredetermined && p.alterationRequiresOpeningOrPerceptibleChange

/-- Art. 1, last indent: 5 g or ml up to 10 kg or l, both ends included. -/
def inRange (q : Nat) : Bool := 5_000 ≤ q && q ≤ 10_000_000

/-- Art. 1 and Art. 2: weight or volume is enforced by the type of the declaration. -/
def Product.inScope (p : Product) : Bool :=
  p.prepacked && p.forSaleInConstantUnits && p.nominalSetByPacker && inRange p.nominal

/-- Annex I, point 2.4: unrounded error times 1 000, in the same units as the input.
The percentage rows use per mille. Each shared endpoint is assigned to the lower band.
Both adjacent formulae give exactly the same value at that endpoint. Apply within Art. 1. -/
def scaledError (q : Nat) : Nat :=
  if q ≤ 50_000 then 90 * q
  else if q ≤ 100_000 then 4_500_000
  else if q ≤ 200_000 then 45 * q
  else if q ≤ 300_000 then 9_000_000
  else if q ≤ 500_000 then 30 * q
  else if q ≤ 1_000_000 then 15_000_000
  else 15 * q

/-- Annex I, point 2.4, last sentence: a tenth of a gram or ml is 100 input units.
The three fixed allowances (4.5, 9 and 15) are already integral tenths. -/
def tolerance (q : Nat) : Nat := ((scaledError q + 99_999) / 100_000) * 100

/-- Art. 1 and Annex I, point 2.4: checked lookup for a nominal quantity alone. -/
def allowance (q : Nat) : Option Nat := if inRange q then some (tolerance q) else none

/-- Annex I, point 2.4: upward rounding covers the full error, with strictly less than
one tenth in excess. In particular an exact tenth is never increased. -/
theorem round_up_exact (q : Nat) :
    scaledError q ≤ 1000 * tolerance q ∧
    1000 * tolerance q < scaledError q + 100_000 ∧ tolerance q % 100 = 0 := by
  unfold tolerance
  omega

/-- Annex I, point 2.4: all six changes of formula preserve monotonicity. -/
theorem scaledError_mono {q r : Nat} (h : q ≤ r) : scaledError q ≤ scaledError r := by
  unfold scaledError
  repeat' first | split | omega

/-- Annex I, point 2.4: increasing the nominal quantity cannot reduce the allowance. -/
theorem tolerance_mono {q r : Nat} (h : q ≤ r) : tolerance q ≤ tolerance r := by
  have := scaledError_mono h
  unfold tolerance
  omega

/-- Art. 1 and Annex I, points 1.3 and 2.4: even twice the rounded allowance is smaller
than the nominal quantity. Neither cutoff can be truncated to zero by subtraction. -/
theorem double_lt_nominal {q : Nat} (h : inRange q = true) : 2 * tolerance q < q := by
  simp only [inRange, Bool.and_eq_true, decide_eq_true_eq] at h
  have hb := (round_up_exact q).2.1
  unfold scaledError at hb
  repeat' first | split at hb | omega

/-- Annex I, points 2.1 to 2.3: overfilling gives zero negative error. -/
def shortfall (q x : Nat) : Nat := q - x

/-- Annex II, point 2.2: an item at the minimum acceptable contents is not defective. -/
def defective (q x : Nat) : Bool := x < q - tolerance q

/-- Annex I, point 1.2 and Annex II, point 2.2: the two tests for a defective item agree. -/
theorem defective_iff (q x : Nat) : defective q x = true ↔ tolerance q < shortfall q x := by
  simp only [defective, decide_eq_true_eq, shortfall]
  omega

/-- Art. 3(1), Annex I, point 1.3: the individual prohibition on bearing the EEC sign. -/
def signBarred (q x : Nat) : Bool := 2 * tolerance q < shortfall q x

/-- Annex I, points 1.2 and 1.3: the sign bar implies a defect, even though a single
defect need not cause the statistical check to fail. -/
theorem barred_defective {q x : Nat} (h : signBarred q x = true) : defective q x = true := by
  apply (defective_iff q x).2
  simp only [signBarred, decide_eq_true_eq] at h
  omega

/-- Annex I, points 1.2 and 1.3: throughout the scope, the exact double allowance is
a defect but does not trigger the individual prohibition. -/
theorem double_boundary {q : Nat} (h : inRange q = true) :
    defective q (q - 2 * tolerance q) = true ∧
    signBarred q (q - 2 * tolerance q) = false := by
  have hq := double_lt_nominal h
  have hp := tolerance_mono (q := 5_000) (r := q) (by
    simp only [inRange, Bool.and_eq_true, decide_eq_true_eq] at h
    exact h.1)
  have he : tolerance 5_000 = 500 := by decide
  constructor
  · rw [defective_iff]
    unfold shortfall
    omega
  · unfold signBarred shortfall
    exact decide_eq_false (by omega)

/-- Annex I, point 1.1: test the entire, nonempty population by comparing totals.
No division of the sum or rounding of its mean is needed. -/
def populationMeanOK (q : Nat) (xs : List Nat) : Bool :=
  !xs.isEmpty && xs.length * q ≤ xs.sum

/-- Annex II, point 2.3.2.2: sum of squared readings before correction for the mean. -/
def sumSquares (xs : List Nat) : Nat := (xs.map (fun x => x ^ 2)).sum

/-- Annex II, point 2.3.2.2: each pair contributes a nonnegative squared difference. -/
private theorem crossTerm (a b : Nat) : 2 * a * b ≤ a ^ 2 + b ^ 2 := by
  rcases Nat.le_total a b with h | h
  · obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_le h
    grind
  · obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_le h
    grind

/-- Annex II, point 2.3.2.2: sum the cross-term bound over the other readings. -/
private theorem crossSum (x : Nat) (xs : List Nat) :
    2 * x * xs.sum ≤ xs.length * x ^ 2 + sumSquares xs := by
  induction xs with
  | nil => simp [sumSquares]
  | cons y ys ih =>
    have := crossTerm x y
    simp only [List.sum_cons, List.length_cons, sumSquares, List.map_cons] at *
    grind

/-- Annex II, point 2.3.2.2: the corrected sum cannot be negative. Consequently the
natural subtraction in the comparison below never discards a negative result. -/
theorem correction_nonnegative (xs : List Nat) : xs.sum ^ 2 ≤ xs.length * sumSquares xs := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have := crossSum x xs
    simp only [List.sum_cons, List.length_cons, sumSquares, List.map_cons] at *
    grind

/-- Annex II, points 2.3.2 and 2.3.3: compare the sample mean with Qn minus k/1000 times
the estimated standard deviation. Write S for the sum, U for the sum of squares. Then
s² = (n U - S²) / (n (n - 1)). The nonnegative part D of n Qn - S is zero whenever
the sample already averages at least Qn. Otherwise square D/n ≤ (k/1000) s, clearing
the positive denominators. In particular we divide neither the readings nor the variance. -/
def sampleMeanOK (q k : Nat) (xs : List Nat) : Bool :=
  let n := xs.length
  let gap := n * q - xs.sum
  let correction := n * sumSquares xs - xs.sum ^ 2
  decide (2 ≤ n ∧ (1000 * gap) ^ 2 * (n - 1) ≤ k ^ 2 * n * correction)

/-- Annex II, point 2.3.3: a sample averaging at least nominal passes for any coefficient. -/
theorem nominal_passes {q : Nat} {xs : List Nat} (hn : 2 ≤ xs.length)
    (h : xs.length * q ≤ xs.sum) (k : Nat) : sampleMeanOK q k xs = true := by
  simp [sampleMeanOK, hn, Nat.sub_eq_zero_of_le h]

/-- Annex II, points 2.3.2.2 and 2.3.3: with no dispersion, even a small deficit fails. -/
theorem flat_sample_iff {xs : List Nat} (hn : 2 ≤ xs.length)
    (hz : xs.length * sumSquares xs = xs.sum ^ 2) (q k : Nat) :
    sampleMeanOK q k xs = true ↔ xs.length * q ≤ xs.sum := by
  have hp : xs.length - 1 ≠ 0 := by omega
  simp [sampleMeanOK, hz, hn, hp, Nat.mul_eq_zero, Nat.sub_eq_zero_iff_le]

/-! ## The two reference checks -/

/-- Art. 3(2), Annex II, point 2: opening or destroying a package is exceptional. -/
inductive Mode where
  | nonDestructive
  | destructive
  deriving DecidableEq, Repr

/-- Annex II, points 2.2 and 2.3.3: the size of one defect sample, first acceptance
and rejection numbers, cumulative acceptance number, mean sample size and coefficient
in thousandths. Adjacent first cutoffs give a single sampling plan. -/
structure Plan where
  countSize : Nat
  acceptFirst : Nat
  rejectFirst : Nat
  acceptTotal : Nat
  meanSize : Nat
  coefficient : Nat
  deriving DecidableEq, Repr

/-- Annex II, points 2.2.1, 2.2.2, 2.3.3.1 and 2.3.3.2. The second sample, when
needed, is as large as the first. The mean sample stays at 50 even above 3 200. -/
def plan (mode : Mode) (size : Nat) : Option Plan :=
  if size < 100 then none
  else match mode with
    | .destructive => some ⟨20, 1, 2, 1, 20, 640⟩
    | .nonDestructive =>
      if size ≤ 500 then some ⟨30, 1, 3, 4, 30, 503⟩
      else if size ≤ 3_200 then some ⟨50, 2, 5, 6, 50, 379⟩
      else some ⟨80, 3, 7, 8, 50, 379⟩

/-- Annex II, points 2.1.4 and 2.2: even a second draw fits in the batch, and all
the readings for the mean can be marked within the first draw. -/
theorem samples_fit {mode : Mode} {size : Nat} {r : Plan} (h : plan mode size = some r) :
    2 * r.countSize ≤ size ∧ 2 ≤ r.meanSize ∧ r.meanSize ≤ r.countSize := by
  cases mode <;> unfold plan at h <;> simp only at h
  all_goals
    repeat' first | split at h | contradiction | (cases h; simp; omega)

/-- Annex II, point 2.2: the second draw is pending only in the intermediate band.
A protocol error is distinct from a failed check. A census reports the number of defects
and the actual mean test of Annex I, point 1.1. -/
inductive Result where
  | invalid
  | census (defects : Nat) (meanOK : Bool)
  | needSecond
  | reject
  | accept
  deriving DecidableEq, Repr

/-- Annex II, points 2.2.1 and 2.2.2: the defect counts are computed from the samples
by `inspect`. A second draw cannot repair a first-stage rejection. -/
def Plan.countResult (r : Plan) (first : Nat) (second : Option Nat) : Result :=
  if first ≤ r.acceptFirst then .accept
  else if r.rejectFirst ≤ first then .reject
  else match second with
    | none => .needSecond
    | some more => if first + more ≤ r.acceptTotal then .accept else .reject

/-- Annex II, point 2.2.1: only counts strictly between the two first cutoffs
require a further sample, with endpoints settled at the first stage. -/
theorem needSecond_iff (r : Plan) (d : Nat) :
    r.countResult d none = .needSecond ↔ r.acceptFirst < d ∧ d < r.rejectFirst := by
  unfold Plan.countResult
  split <;> simp <;> omega

/-- Annex II, point 2.2.1: in the intermediate band the decisive count is cumulative. -/
theorem second_accept_iff {r : Plan} {d : Nat} (h : r.countResult d none = .needSecond)
    (more : Nat) : r.countResult d (some more) = .accept ↔ d + more ≤ r.acceptTotal := by
  obtain ⟨lo, hi⟩ := (needSecond_iff r d).1 h
  simp [Plan.countResult, Nat.not_le.mpr lo, Nat.not_le.mpr hi]

/-- Annex II, point 2.2.1: in every non-destructive band, reaching the first rejection
number rules out acceptance regardless of any second sample. -/
theorem first_rejection_final {size : Nat} {r : Plan}
    (h : plan .nonDestructive size = some r) {d : Nat} (hd : r.rejectFirst ≤ d)
    (more : Option Nat) : r.countResult d more = .reject := by
  have hr : r.acceptFirst < r.rejectFirst := by
    unfold plan at h
    simp only at h
    repeat' first | split at h | contradiction | (cases h; decide)
  have hn : ¬d ≤ r.acceptFirst := by omega
  simp [Plan.countResult, hd, hn]

/-- Annex II, point 2.2.2: the single destructive draw is conclusive regardless of
any proposed second count. -/
theorem destructive_single {size : Nat} {r : Plan} (h : plan .destructive size = some r)
    (d : Nat) (more : Option Nat) :
    r.countResult d more = if d ≤ 1 then .accept else .reject := by
  simp [plan] at h
  obtain ⟨_, rfl⟩ := h
  by_cases hd : d ≤ 1
  · simp [Plan.countResult, hd]
  · have h2 : 2 ≤ d := by omega
    simp [Plan.countResult, hd, h2]

/-- Annex II, point 1: a direct reading or, for liquids, weighing with density. -/
inductive Method where
  | weighing
  | volumetric
  | weightAndDensity
  deriving DecidableEq, Repr

/-- Annex II, point 1: match direct instruments to the quantity tested. For the
indirect route, weight divided by density yields the volume of a liquid. -/
def Method.matchesProduct (p : Product) : Method → Bool
  | .weighing => p.basis == .weight
  | .volumetric => p.basis == .volume
  | .weightAndDensity => p.liquid && p.basis == .volume

/-- Annex II, point 2.1: the count covers all units for inspection of the same type,
nominal quantity and production run packed in the same place. At line end supply the
maximum hourly output. Elsewhere leave it absent. -/
structure Batch where
  size : Nat
  homogeneous : Bool
  lineEndOutput : Option Nat
  deriving Repr

/-- Annex II, points 2.1.1 and 2.1.2: an end-of-line batch must equal the maximum
hourly output even when that exceeds the ordinary ceiling of 10 000. -/
def Batch.valid (b : Batch) : Bool :=
  b.homogeneous && 0 < b.size &&
    match b.lineEndOutput with
    | none => b.size ≤ 10_000
    | some hourly => b.size == hourly

/-- Annex I, point 2.2 and Annex II, points 1, 2 and 2.1.4: inspection evidence.
The absolute bound covers every reading.
The draw flag certifies random selection without replacement and, where required,
random selection and marking of the subsample before any measurement. -/
structure Inspection where
  mode : Mode
  nonDestructiveImpracticable : Bool
  method : Method
  maxAbsoluteError : Nat
  atOrCorrectedTo20C : Bool
  drawAndMarkOK : Bool
  deriving Repr

/-- Annex I, point 2.2 and Annex II, point 1: frozen and deep-frozen volumes are
exempt from the 20 degree rule. One fifth of the allowance is an inclusive bound. -/
def Inspection.readingsOK (i : Inspection) (p : Product) : Bool :=
  (p.basis == .weight || p.frozenOrDeepFrozen || i.atOrCorrectedTo20C) &&
  i.method.matchesProduct p &&
  5 * i.maxAbsoluteError ≤ tolerance p.nominal

/-- Annex II, points 2, 2.1.3 and 2.2.2: the destructive table expressly requires
at least 100 units as well as impracticability of a non-destructive test. -/
def Inspection.permitted (i : Inspection) (b : Batch) : Bool :=
  i.mode == .nonDestructive || (i.nonDestructiveImpracticable && 100 ≤ b.size)

/-- Annex II, point 2.2: count packages below the minimum, never units of shortfall. -/
def defects (q : Nat) (xs : List Nat) : Nat := xs.countP (defective q)

/-- Annex II, points 2.2.1 and 2.2.2: check the second draw only on referral. An
absent draw leaves a referral open. A supplied draw of the wrong size is invalid. -/
def Plan.contents (r : Plan) (q : Nat) (first : List Nat) (second : Option (List Nat)) :
    Result :=
  let d := defects q first
  match r.countResult d none, second with
  | .needSecond, some ys =>
    if ys.length = r.countSize then r.countResult d (some (defects q ys)) else .invalid
  | decision, _ => decision

/-- Art. 3(2), Annex II, points 2 and 2.1.4 to 2.3.3: `first` is in preassigned
random order with the marked mean sample first. An adverse mean settles the combined
test even if the count alone would need another draw. Neither the second draw nor
unmarked readings can improve that mean. -/
def Plan.check (r : Plan) (q : Nat) (first : List Nat) (second : Option (List Nat)) : Result :=
  if first.length ≠ r.countSize then .invalid
  else if sampleMeanOK q r.coefficient (first.take r.meanSize) then r.contents q first second
  else .reject

/-- Annex II, point 2: neither check can compensate for failure of the other. -/
theorem accepted_iff (r : Plan) (q : Nat) (xs : List Nat) (ys : Option (List Nat)) :
    r.check q xs ys = .accept ↔
      xs.length = r.countSize ∧
      sampleMeanOK q r.coefficient (xs.take r.meanSize) = true ∧
      r.contents q xs ys = .accept := by
  unfold Plan.check
  split <;> simp_all
  split <;> simp_all

/-- Art. 3(2), Annex I, point 5 and Annex II, points 1 and 2: reference inspection.
The census is mandatory in a non-destructive check below 100 and needs no random
subsample. This function takes measurements only for the draws actually requested. -/
def inspect (p : Product) (b : Batch) (i : Inspection) (first : List Nat)
    (second : Option (List Nat) := none) : Result :=
  if !(p.inScope && b.valid && i.readingsOK p && i.permitted b) then .invalid
  else match plan i.mode b.size with
    | none =>
      if first.length = b.size then
        .census (defects p.nominal first) (populationMeanOK p.nominal first)
      else .invalid
    | some r =>
      if i.drawAndMarkOK then r.check p.nominal first second else .invalid

/-- Art. 3(2), Annex II, points 1 and 2: excessive measurement error cannot support
even an apparently perfect sample. -/
theorem inaccurate_invalid (p : Product) (b : Batch) (i : Inspection) (xs : List Nat)
    (ys : Option (List Nat)) (h : tolerance p.nominal < 5 * i.maxAbsoluteError) :
    inspect p b i xs ys = .invalid := by
  simp [inspect, Inspection.readingsOK, Nat.not_le.mpr h]

/-- Annex I, points 1.1 to 1.3 and Annex II, point 2: evaluate a whole batch proposed
for marking using a reference check. Here the actual contents are known in random order
and taken as exact readings. Both samples come from this same list. This sufficient
evidence route is limited to batches with tabulated criteria. A census or a different
comparable national method must be assessed separately. -/
def referenceObjectives (p : Product) (b : Batch) (i : Inspection) (xs : List Nat) : Bool :=
  xs.length == b.size && populationMeanOK p.nominal xs &&
  xs.all (fun x => !signBarred p.nominal x) &&
    match plan i.mode b.size with
    | none => false
    | some r =>
      let first := xs.take r.countSize
      let second := (xs.drop r.countSize).take r.countSize
      decide (inspect p b i first (some second) = .accept)

/-- Annex I, point 1.3: an overfilled neighbour can offset a shortfall for the
population mean but cannot cure the individual bar. -/
theorem no_barred_member {p : Product} {b : Batch} {i : Inspection} {xs : List Nat}
    (h : referenceObjectives p b i xs = true) {x : Nat} (hx : x ∈ xs) :
    shortfall p.nominal x ≤ 2 * tolerance p.nominal := by
  simp only [referenceObjectives, Bool.and_eq_true, List.all_eq_true] at h
  have hh := h.1.2 x hx
  simpa [signBarred] using hh

/-! ## Marking and responsibility -/

/-- Art. 4(1) and Annex I, point 3.1: SI units allowed for the nominal indication. -/
inductive UnitMark where
  | kg | g | litre | cl | ml
  deriving DecidableEq, Repr

/-- Art. 4(1) and (2): classification of the permitted nominal indications. -/
def UnitMark.basis : UnitMark → Basis
  | .kg | .g => .weight
  | .litre | .cl | .ml => .volume

/-- Art. 4(2) and (3): a contrary Community rule takes precedence. Otherwise allow
a contrary uniform practice or national rule. If practices or national rules diverge,
read the destination information as an additional minimum under paragraph 3. -/
structure TradeRules where
  communityRule : Option Basis
  uniformException : Option Basis
  divergent : Bool
  deriving Repr

/-- Art. 4(2): liquids normally use volume, other products weight. A uniform
exception is unavailable when practice or rules differ across the Member States. -/
def requiredBasis (liquid : Bool) (rules : TradeRules) : Basis :=
  let usual := if liquid then Basis.volume else Basis.weight
  rules.communityRule.getD
    (if rules.divergent then usual else rules.uniformException.getD usual)

/-- Annex I, point 3.1: minimum nominal figure height in mm. Exactly 50, 200
and 1 000 g or ml belong to the smaller type size in each case. -/
def figureHeight (q : Nat) : Nat :=
  if q ≤ 50_000 then 2 else if q ≤ 200_000 then 3 else if q ≤ 1_000_000 then 4 else 6

/-- Art. 4(1) to (3) and Annex I, points 3 to 3.3: heights are in tenths of a mm.
The declared amount has already been converted from the indicated unit. Identification
covers the packer, the person commissioning packing or a Community-established importer.
The evidence on the sign includes the prescribed shape and the common field of vision. -/
structure Label where
  declared : Nat
  unitMark : UnitMark
  unitSymbolOrNameOK : Bool
  figureTenths : Nat
  permanentLegibleVisible : Bool
  identifiesResponsibleParty : Bool
  signTenths : Nat
  signFormAndPositionOK : Bool
  destinationInfo : Bool
  imperialNoLargerIfPresent : Bool
  deriving Repr

/-- Art. 3(1), Art. 4(1) to (3) and Annex I, points 3.1 to 3.3: evaluate a proposed
marked label. Art. 4(4)'s historical option to require accompanying imperial equivalents
and its conversion factors are outside the model. -/
def Label.valid (l : Label) (p : Product) (rules : TradeRules) : Bool :=
  l.declared == p.nominal && l.unitMark.basis == p.basis &&
  p.basis == requiredBasis p.liquid rules && (!rules.divergent || l.destinationInfo) &&
  l.unitSymbolOrNameOK && l.permanentLegibleVisible && l.identifiesResponsibleParty &&
  10 * figureHeight p.nominal ≤ l.figureTenths && l.imperialNoLargerIfPresent &&
  30 ≤ l.signTenths && l.signFormAndPositionOK

/-- Annex I, point 4, Case 96/84, operative part 1: a general provision and an
individual decision are both means of recognition. -/
inductive Recognition where
  | general
  | individual
  deriving DecidableEq, Repr

/-- Annex I, point 4: alternative ways to discharge responsibility. The records flag
includes availability to officials and proper completion of indicated adjustments.
The container flag includes type and filling conditions under both directives. -/
inductive Production where
  | measureEach (legalSuitableInstrument : Bool)
  | check (legalSuitableInstrument : Bool) (recognition : Option Recognition)
      (recordsAndCorrections : Bool)
  | importer (thirdCountry guaranteesProved : Bool)
  | measuringContainer (prescribedConditions : Bool)
  deriving Repr

/-- Art. 3(1), Annex I, point 4 and Case 96/84, operative part 1: no prior
authorisation for individual measurement. A packer relying on checks uses recognised
procedures and keeps the supporting records. -/
def Production.sufficient (basis : Basis) : Production → Bool
  | .measureEach suitable => suitable
  | .check suitable recognition records => suitable && recognition.isSome && records
  | .importer outside guarantees => outside && guarantees
  | .measuringContainer prescribed => basis == .volume && prescribed

/-- Annex I, point 4, Case 96/84, paras 21 and 22 and operative part 2: a packer
can challenge refusal of recognition on objective proof of effective procedures. -/
def mayInvokeAgainstRefusal (refused effectiveChecksDemonstrated : Bool) : Bool :=
  refused && effectiveChecksDemonstrated

/-- Art. 3(1), Art. 4 and Annex I, points 1 to 4: a sufficient route for a batch
with a common proposed label. This uses a known population and the reference method.
It does not require the authorities to give prior clearance before the sign is used. -/
def markingByReference (p : Product) (rules : TradeRules) (l : Label) (production : Production)
    (b : Batch) (i : Inspection) (xs : List Nat) : Bool :=
  p.inScope && l.valid p rules && production.sufficient p.basis && referenceObjectives p b i xs

/-- Art. 3(1) and Annex I, point 4: perfect contents cannot substitute for recognition
of the packer's production checks under Case 96/84, operative part 1. -/
theorem unrecognised_check (p : Product) (rules : TradeRules) (l : Label)
    (suitable records : Bool) (b : Batch) (i : Inspection) (xs : List Nat) :
    markingByReference p rules l (.check suitable none records) b i xs = false := by
  simp [markingByReference, Production.sufficient]

/-- Art. 3(2) and Annex I, point 5: default to the packer's premises. -/
inductive Premises where
  | packer | importer | communityAgent
  deriving DecidableEq, Repr

/-- Annex I, point 5: the importer or Community-established agent is a fallback
only when checking at the packer's premises is impracticable. -/
def venueOK (packerPracticable : Bool) (place : Premises) : Bool :=
  if packerPracticable then place == .packer else place != .packer

/-- Art. 3(2) and Annex I, point 5: abscissae at acceptance probability 0.10.
For minimum contents use a common scale with positive reference value. For the
standardised mean (Qn - m) / s use signed thousandths. Both bounds are strict.
The caller supplies points on the curves of accepted inspection methods. -/
def comparable (refCount altCount : Nat) (refMean altMean : Int) : Bool :=
  0 < refCount &&
  100 * (refCount - altCount + (altCount - refCount)) < 15 * refCount &&
  (refMean - altMean).natAbs < 50

/-- Annex I, point 5: coincidence of the curves at the specified probability suffices. -/
theorem same_points_comparable {count : Nat} (h : 0 < count) (m : Int) :
    comparable count count m m = true := by
  simp [comparable, h]

/-- Art. 5: grounds invoked to refuse, prohibit or restrict placing on the market. -/
inductive Ground where
  | requiredMarkings | quantityDetermination | measuringOrChecking | other
  deriving DecidableEq, Repr

/-- Art. 5: protection is conditional on meeting the requirements and tests. A false
result leaves other law open. Annex I, point 6 still allows checks during marketing. -/
def restrictionBarred (requirementsMet testsPassed : Bool) (ground : Ground) : Bool :=
  requirementsMet && testsPassed && ground != .other

/-! ## Delegation and the original addressees -/

/-- Art. 6: what the Commission proposes to amend by a delegated act. -/
inductive Target where
  | annexI | annexII | bothAnnexes | operativeArticles
  deriving DecidableEq, Repr

/-- Art. 6 and Art. 6a(1), (4): subject matter, purpose and prior consultation.
The input on subsistence covers renewal and any revocation of the delegation. -/
def withinPower (target : Target) (technicalProgress powerInForce expertsConsulted : Bool) :
    Bool :=
  target != .operativeArticles && technicalProgress && powerInForce && expertsConsulted

/-- Art. 6a(2): successive five-year periods, indexed from zero assuming renewal.
This gives the anniversary opening a period, without assuming that renewal occurred. -/
def delegationStart (period : Nat) : Date := ⟨2019 + 5 * period, 7, 26⟩

/-- Art. 6a(3): revocation takes effect on the day following publication or on a
specified later date. A delegated act already in force retains its validity. -/
def revocationEffective (publication : Date) (later : Option Date) : Nat :=
  max (publication.toDays + 1) ((later.getD publication).toDays)

/-- Art. 6a(6): either institution can extend the three months by two months.
Count from common notification under Regulation 1182/71, Art. 3. -/
def objectionEnd (hol : List Date) (notified : Date) (parliamentExtends councilExtends : Bool) :
    Nat :=
  periodEnd hol notified (.months (if parliamentExtends || councilExtends then 5 else 3))

/-- Art. 6a(5) and (6): procedural clearance at the end of a day. Assume immediate,
simultaneous notification. The flags describe timely responses received by that day.
Both institutions must waive objections for early clearance. -/
def cleared (notified asOf : Date) (lastDay : Nat)
    (parliamentObjects councilObjects parliamentWaives councilWaives : Bool) : Bool :=
  notified.toDays ≤ asOf.toDays && !(parliamentObjects || councilObjects) &&
  (lastDay ≤ asOf.toDays || (parliamentWaives && councilWaives))

/-- Art. 6a(6): a single waiver cannot shorten the scrutiny period. -/
theorem one_waiver_insufficient {notified asOf : Date} {lastDay : Nat}
    (h : asOf.toDays < lastDay) :
    cleared notified asOf lastDay false false true false = false := by
  simp [cleared, Nat.not_le.mpr h]

/-- Art. 7(2) and Art. 8: distinguish the former Member State in the original text
from the repository's present membership type. -/
inductive State where
  | current (member : MemberState)
  | unitedKingdom
  deriving DecidableEq, Repr

/-- Art. 8: Member States at notification in January 1976, after the 1973 enlargement.
This historical predicate says nothing about later accessions. -/
def originalAddressee : State → Bool
  | .unitedKingdom => true
  | .current s =>
    [.belgium, .denmark, .france, .germany, .ireland, .italy, .luxembourg,
      .netherlands].contains s

/-- Art. 7(2): only these four original addressees could defer implementation. -/
def mayDefer : State → Bool
  | .unitedKingdom => true
  | .current s => [.belgium, .ireland, .netherlands].contains s

/-- Arts. 7(2) and 8: the deferral list is contained in the original addressees. -/
theorem deferral_addressee (s : State) (h : mayDefer s = true) :
    originalAddressee s = true := by
  cases s with
  | unitedKingdom => rfl
  | current m => cases m <;> first | rfl | contradiction

/-- Art. 7(1): the statutory 18 months as a function of notification under Regulation
1182/71, Art. 3. EUR-Lex metadata for 31976L0211 lists 23 January 1976 for notification
and 22 July 1977 for transposition. The latter is not the result of this calculation.
Keep the recorded historical date separate from the rule for counting periods. -/
def transpositionPeriodEnd (hol : List Date) (notified : Date) : Nat :=
  periodEnd hol notified (.months 18)

/-- Art. 7(1), (2) and Art. 8: recorded transposition date for an original addressee,
using the EUR-Lex transposition field and allowing the full express derogation. -/
def historicalDeadline (s : State) : Option Date :=
  if !originalAddressee s then none
  else if mayDefer s then some ⟨1979, 12, 31⟩ else some ⟨1977, 7, 22⟩

/-- Art. 7(4): during deferral an implementing State must accept on equal terms
a batch meeting Annex I, point 1 from a State benefiting from the derogation.
There is no sign condition here. -/
def transitionalAcceptance (origin : State)
    (usingDeferral destinationImplemented objectivesMet : Bool) : Bool :=
  mayDefer origin && usingDeferral && destinationImplemented && objectivesMet

/-! ## Imperial equivalents, delegated acts and transposition (Arts. 4(4), 6a and 7) -/

/-- Art. 4(4): conversion factors for the imperial equivalents that the United Kingdom or
    Ireland could require on their territory during the transitional period of Directive
    71/354/EEC, in millionths: 1 g = 0.0353 oz, 1 kg = 2.205 lb, 1 ml = 0.0352 fl oz,
    1 l = 1.760 pints or 0.220 gallons. -/
inductive ImperialUnit where
  | ouncePerGram | poundPerKilogram | fluidOuncePerMillilitre | pintPerLitre | gallonPerLitre
  deriving DecidableEq, Repr

def ImperialUnit.factorMillionths : ImperialUnit → Nat
  | .ouncePerGram => 35_300
  | .poundPerKilogram => 2_205_000
  | .fluidOuncePerMillilitre => 35_200
  | .pintPerLitre => 1_760_000
  | .gallonPerLitre => 220_000

/-- Art. 4(4): the imperial figure for a quantity, in millionths of the imperial unit. -/
def imperialEquivalent (u : ImperialUnit) (siQuantity : Nat) : Nat :=
  siQuantity * u.factorMillionths

/-- Art. 4(4): the option belonged to the United Kingdom and Ireland only, during the
    transitional period, and the SI indication remains mandatory. -/
def imperialRequirementLawful (state : String) (inTransitionalPeriod : Bool) : Bool :=
  (state == "UK" || state == "IE") && inTransitionalPeriod

/-- Art. 4(4): eight pints in a gallon, consistent with the two litre factors. -/
theorem pints_gallons : 8 * ImperialUnit.gallonPerLitre.factorMillionths =
    ImperialUnit.pintPerLitre.factorMillionths := rfl

/-- Art. 6a(2): the delegation runs for five years from 26 July 2019. -/
def art6aStart : Date := ⟨2019, 7, 26⟩

/-- Art. 6a(2): end of the `k`-th five-year period (k = 1 for the first), tacitly extended
    unless Parliament or the Council opposes. -/
def delegationPeriodEnd (k : Nat) : Date := art6aStart.addMonths (60 * k)

/-- The same day `n` months earlier (last day of the month if it does not exist). -/
def monthsBefore (d : Date) (n : Nat) : Date :=
  let idx := d.year * 12 + (d.month - 1) - n
  ⟨idx / 12, idx % 12 + 1, min d.day (daysInMonth (idx / 12) (idx % 12 + 1))⟩

/-- Art. 6a(2): the Commission's report, nine months before the end of the first period. -/
def delegationReportBy : Date := monthsBefore (delegationPeriodEnd 1) 9

/-- Art. 6a(2): opposition to the tacit extension must come three months before the end of the
    period at the latest. -/
def oppositionTimely (k : Nat) (opposedOn : Date) : Bool :=
  decide (opposedOn ≤ monthsBefore (delegationPeriodEnd k) 3)

/-- Art. 6a(3): a revocation takes effect the day after its publication or on a later date it
    states, and does not affect delegated acts already in force. -/
def revocationEffectiveDate (published : Date) (stated : Option Date) : Date :=
  match stated with
  | some d => if published.addDays 1 ≤ d then d else published.addDays 1
  | none => published.addDays 1

/-- Art. 6a(4) to (6): a delegated act enters into force if experts of each Member State were
    consulted, it was notified to both institutions, and no objection was raised within three
    months (five if extended), or both declared early they would not object. -/
def delegatedActEntersIntoForce (expertsConsulted notifiedToBoth objection extended
    bothWaivedEarly : Bool) (monthsElapsed : Nat) : Bool :=
  expertsConsulted && notifiedToBoth && !objection &&
    (bothWaivedEarly || decide ((if extended then 5 else 3) ≤ monthsElapsed))

/-- Art. 7(1): transposition within 18 months of notification of the Directive. -/
def transpositionDeadline (notified : Date) : Date := notified.addMonths 18

/-- Art. 7(2): Belgium, Ireland, the Netherlands and the United Kingdom could defer until
    31 December 1979. -/
def deferralStates : List String := ["BE", "IE", "NL", "UK"]
def deferralEnd : Date := ⟨1979, 12, 31⟩

/-- Art. 7(1) and (2): the latest lawful date of implementation for a State. -/
def implementationDeadline (state : String) (notified : Date) : Date :=
  if deferralStates.contains state then deferralEnd else transpositionDeadline notified

/-- Art. 7(3): a State not yet applying the Directive may not introduce stricter controls on
    prepackages from other Member States than those in force at adoption. -/
def standstillRespected (newControlStricterThanAtAdoption : Bool) : Bool :=
  !newControlStricterThanAtAdoption

/-- Art. 7(4): during the deferral, implementing States accept prepackages from a deferring
    State that comply with Annex I, section 1, without the EEC sign. -/
def mustAcceptWithoutSign (fromDeferringState compliesAnnexISection1 : Bool) : Bool :=
  fromDeferringState && compliesAnnexISection1

/-- Art. 7(5): checks on imports from third countries into a State not yet applying the
    Directive are made by the State of destination; Art. 7(6): communication of national
    provisions. -/
def importCheckBy (destinationNotYetApplying : Bool) : String :=
  if destinationNotYetApplying then "Member State of destination" else "Member State of import"

def art7_6Met (mainProvisionsCommunicated : Bool) : Bool := mainProvisionsCommunicated

end EuLaw.InternalMarket.Prepackages
