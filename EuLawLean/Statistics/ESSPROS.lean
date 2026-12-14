import EuLawLean.Statistics.EuropeanStatistics

/-!
# Regulation (EC) No 458/2007 on integrated social protection statistics (ESSPROS)

ELI: https://eur-lex.europa.eu/eli/reg/2007/458/oj/eng
OJ L 113, 30 April 2007, pp. 3-8. In force. The text used on 11 December 2026 is
CELEX 32007R0458. CELLAR returned the original act, without a separate consolidation.
The proposed adaptation under 2016/0400B(COD) was withdrawn on 6 October 2025.

Art. 1 provides for common statistical definitions and reporting deadlines. The unit
of observation differs across the system. The core records financial flows by scheme.
The pension module counts people, including those paid by more than one scheme.
The net module adjusts gross amounts for levies and fiscal benefits.

The following implementing rules are used where they affect the calculation:
* Regulation 10/2008, Annexes 1 to 3 (counting, classification and dissemination),
  https://eur-lex.europa.eu/eli/reg/2008/10/oj/eng
* Regulation 1322/2007, Annex I point 2 (pension table and gender breakdown),
  https://eur-lex.europa.eu/eli/reg/2007/1322/oj/eng
* Regulation 263/2011, Art. 1 and Annex I (full collection and the restricted approach),
  https://eur-lex.europa.eu/eli/reg/2011/263/oj/eng

Scope and assumptions:
* A year is a calendar reference year. Deadlines below are fixed calendar dates, with
  no working-day adjustment. Timeliness tests check the upper bound only.
* A pension record describes receipt from a qualifying scheme over an inclusive interval.
  Classification, person linkage across schemes and the reporting gender are inputs.
  The resulting counts do not determine individual entitlements under national law.
* The examples use cents as the minor unit of national currency. File formats,
  quality reports under Regulations 1322/2007 and 110/2011, national confidentiality
  rules and the internal steps of committee proceedings are outside this model.
-/

namespace EuLaw.Statistics.ESSPROS

open EuLaw.Time

/- Art. 2(a) refers to Regulation 322/97. Under Art. 28(2) of Regulation 223/2009
   the reference is now read as one to that regulation. This model takes the status
   of the data as European statistics as given. -/

/-- Art. 9: the twentieth day following publication in OJ L 113. -/
def entryDate : Date :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce ⟨2007, 4, 30⟩ (some .twentiethDay)

/-- Art. 9: the fixed commencement date fell on a Sunday. -/
theorem entry_on_sunday :
    entryDate = ⟨2007, 5, 20⟩ ∧ entryDate.weekday = .sunday := by decide

/-- Art. 9: direct application throughout the Member States from entry into force. -/
def inForceOn (d : Date) : Bool := decide (d.Valid ∧ entryDate ≤ d)

/-! ## Scope of social protection and the core system -/

/-- Art. 2(b) and Annex I, point 1.1.1.1(a). The eight risks or needs are also the
    expenditure functions. The last covers social exclusion not elsewhere classified. -/
inductive Risk where
  | sicknessOrHealthCare | disability | oldAge | survivors | familyOrChildren
  | unemployment | housing | socialExclusionNEC
  deriving DecidableEq, Repr

/-- Art. 2(b). Both public and private bodies may provide social protection. -/
inductive Provider where
  | publicBody | privateBody | other
  deriving DecidableEq, Repr

/-- Art. 2(b). List only risks for which the intervention is intended to relieve a
    household or individual. An empty list includes interventions for other recipients. -/
structure Intervention where
  provider : Provider
  risks : List Risk
  simultaneousReciprocity : Bool
  individualArrangement : Bool
  deriving Repr

/-- Art. 2(b). At least one listed risk must be addressed and neither exclusion may apply. -/
def Intervention.isSocialProtection (i : Intervention) : Bool :=
  i.provider != .other && !i.risks.isEmpty &&
    !i.simultaneousReciprocity && !i.individualArrangement

/-- Art. 2(c). Facts about a body of rules and the institutional units supporting it. -/
structure Scheme where
  distinctRules : Bool
  institutionalUnits : Nat
  governsBenefits : Bool
  governsFinancing : Bool
  deriving Repr

/-- Art. 2(c). The same rules must govern provision and financing, with at least one unit. -/
def Scheme.qualifies (s : Scheme) : Bool :=
  s.distinctRules && s.institutionalUnits > 0 && s.governsBenefits && s.governsFinancing

/-- Art. 2(d) and Annex I, point 1.1.1.1(b). The two cash forms and benefits in kind. -/
inductive BenefitForm where
  | periodicCash | lumpSum | inKind
  deriving DecidableEq, Repr

/-- Art. 2(d),(e). A transfer specifies its providing scheme. For a tax break, supply the
    scheme that would govern the hypothetical cash payment and its two promotional aims. -/
inductive Instrument where
  | transfer (scheme : Scheme) (form : BenefitForm)
  | taxBreak (asCash : Scheme) (promotesProvision promotesPrivateInsurance : Bool)
  | other
  deriving Repr

/-- Art. 2(b) to (d). A benefit is an actual transfer by a qualifying scheme. -/
def Intervention.isBenefit (i : Intervention) : Instrument → Bool
  | .transfer s _ => i.isSocialProtection && s.qualifies
  | _ => false

/-- Art. 2(e). Apply the cash counterfactual only to non-promotional tax breaks.
    Either cash frequency gives the same answer under Art. 2(d). -/
def Intervention.isFiscalBenefit (i : Intervention) : Instrument → Bool
  | .taxBreak s false false => i.isBenefit (.transfer s .lumpSum)
  | _ => false

/-- Art. 2(d),(e). A fiscal benefit would qualify in cash but is not itself a transfer. -/
theorem fiscalBenefit_cash_test (i : Intervention) (x : Instrument)
    (h : i.isFiscalBenefit x = true) :
    i.isBenefit x = false ∧ ∃ s, i.isBenefit (.transfer s .periodicCash) = true := by
  cases x with
  | taxBreak s p q =>
    cases p <;> cases q <;> simp [Intervention.isFiscalBenefit] at h
    exact ⟨rfl, s, h⟩
  | _ => contradiction

/-- Art. 3(1) and Annex I, points 1.1.1.1 to 1.1.1.4. Every benefits cell specifies
    the function, means test and form of payment together. -/
inductive Expenditure where
  | benefit (risk : Risk) (meansTested : Bool) (form : BenefitForm)
  | administration | transfersToOtherSchemes | other
  deriving DecidableEq, Repr

/-- Art. 3(1) and Annex I, points 1.1.2.1 to 1.1.2.4. Incoming flows by source. -/
inductive Receipt where
  | socialContributions | generalGovernmentContributions | transfersFromOtherSchemes | other
  deriving DecidableEq, Repr

/-- Art. 3(1) and Annex I, point 2.1. Qualitative coverage is checked at subject level. -/
inductive Topic where
  | generalDescription | detailedBenefits | recentChangesAndReforms
  deriving DecidableEq, Repr

/-- Art. 3(1) and Annex I, points 1.1, 1.2, 2.1 and 2.2. One joint annual transmission
    per scheme. Total functions give cents for every aggregate cell, including zeros.
    Revision identifiers stand for corrections to earlier years sent with these data. -/
structure SchemeReturn where
  scheme : Scheme
  expenditure : Expenditure → Nat
  receipts : Receipt → Nat
  topics : List Topic
  revisions : List Nat

/-- Art. 3(1) and Annex I, point 1.1.1.1(b). Combine both cash forms within one
    function and means-test group, keeping benefits in kind separate. -/
def SchemeReturn.cash (r : SchemeReturn) (risk : Risk) (tested : Bool) : Nat :=
  r.expenditure (.benefit risk tested .periodicCash) +
    r.expenditure (.benefit risk tested .lumpSum)

/-- Art. 3(1) and Annex I, points 1.2, 2.1 and 2.2. Require every outstanding revision.
    Before the complete set has been supplied (`none`), require all subjects. Thereafter
    `some changes` lists the subjects affected, and only updates to these are due.
    The check concerns coverage, so ordering and repetition are immaterial. -/
def SchemeReturn.covers (r : SchemeReturn) (due : List Nat) (changes : Option (List Topic)) :
    Bool :=
  let required := changes.getD [.generalDescription, .detailedBenefits, .recentChangesAndReforms]
  r.scheme.qualifies && due.all (fun n => decide (n ∈ r.revisions)) &&
    required.all (fun t => decide (t ∈ r.topics)) && r.topics.all (fun t => decide (t ∈ required))

/-- Art. 3(1) and Annex I, point 2.2. A valid update covers exactly the changed subjects. -/
theorem update_topics_iff (r : SchemeReturn) (due : List Nat) (changes : List Topic)
    (h : r.covers due (some changes) = true) (t : Topic) : t ∈ r.topics ↔ t ∈ changes := by
  simp [SchemeReturn.covers, List.all_eq_true] at h
  exact ⟨h.2 t, h.1.2 t⟩

/-- Art. 3(1) and Annex I, point 1.2. An omitted revision defeats even a complete
    qualitative submission. -/
theorem missing_revision (r : SchemeReturn) (due : List Nat) (changes : Option (List Topic))
    (n : Nat) (hd : n ∈ due) (hm : n ∉ r.revisions) : r.covers due changes = false := by
  apply Bool.eq_false_iff.mpr
  intro h
  simp [SchemeReturn.covers, List.all_eq_true] at h
  exact hm (h.1.1.2 n hd)

/-! ## Beneficiaries at the end of the reference year -/

/-- Art. 4(1), Annex II point 1(a)-(g), in statutory order. -/
inductive Pension where
  | disability | reducedCapacity | oldAge | anticipatedOldAge | partialPension
  | survivors | labourMarket
  deriving DecidableEq, Repr

/-- Art. 4(1), Annex II points 1 and 3: one published total per category. -/
def Pension.all : List Pension :=
  [.disability, .reducedCapacity, .oldAge, .anticipatedOldAge, .partialPension,
   .survivors, .labourMarket]

/-- Art. 4(1), Annex II point 1: the publication list is exhaustive. -/
theorem Pension.mem_all (p : Pension) : p ∈ Pension.all := by cases p <;> decide

/-- Art. 4(1), Annex II point 3: seven distinct categories are reported. -/
theorem Pension.seven : Pension.all.length = 7 ∧ Pension.all.Nodup := by decide

/-- Art. 4(1), Annex II point 1, classified by Regulation 10/2008, Annex 2 point 2.1.
    The two forms of early retirement belong to different functions. -/
def Pension.risk : Pension → Risk
  | .disability | .reducedCapacity => .disability
  | .oldAge | .anticipatedOldAge | .partialPension => .oldAge
  | .survivors => .survivors
  | .labourMarket => .unemployment

/-- Art. 4(1), Annex II points 1 and 2: one benefit from a scheme. A missing category
    means a benefit outside the seven categories. An absent end date means ongoing receipt. -/
structure Payment where
  person : Nat
  scheme : Nat
  pension : Option Pension
  form : BenefitForm
  meansTested : Bool
  start : Date
  last : Option Date
  deriving Repr

/-- Art. 4(1), Annex II point 2: use a stock at year end, not everyone paid during the year. -/
def yearEnd (year : Nat) : Date := ⟨year, 12, 31⟩

/-- Art. 4(1), Annex II points 1 and 2: an in-scope periodic cash benefit in payment
    on the reference date. Input dates are assumed valid. -/
def Payment.inStock (p : Payment) (year : Nat) : Bool :=
  p.pension.isSome && p.form == .periodicCash && decide (p.start ≤ yearEnd year) &&
    p.last.all (fun d => decide (yearEnd year ≤ d))

/-- Art. 4(1), Annex II point 1: no lump sum can enter the pension stock. -/
theorem lumpSum_excluded (p : Payment) (year : Nat) (h : p.form = .lumpSum) :
    p.inStock year = false := by simp [Payment.inStock, h]

/-- Art. 4(1), Annex II point 2: a pension that ended before 31 December is absent. -/
theorem expired_excluded (p : Payment) (year : Nat) (d : Date) (he : p.last = some d)
    (hlt : d < yearEnd year) : p.inStock year = false := by
  have hn : ¬ yearEnd year ≤ d := Nat.not_le.mpr hlt
  simp [Payment.inStock, he, hn]

/-- Art. 4(1), Annex II points 1 to 3 and Regulation 10/2008, Annex 1 point 2.1.
    Each reporting cell selects payments *before* inserting distinct person identifiers.
    In particular, a second pension can belong to a different cell from the first. -/
def beneficiaries (year : Nat) (cell : Payment → Bool) : List Payment → List Nat
  | [] => []
  | p :: ps =>
    let rest := beneficiaries year cell ps
    if p.inStock year && cell p then rest.insert p.person else rest

/-- Art. 4(1), Annex II point 1: one qualifying payment in this cell is necessary and
    sufficient for membership, even if other payments to this person are out of scope. -/
theorem mem_beneficiaries (year : Nat) (cell : Payment → Bool) (ps : List Payment) (id : Nat) :
    id ∈ beneficiaries year cell ps ↔
      ∃ p ∈ ps, id = p.person ∧ p.inStock year = true ∧ cell p = true := by
  induction ps with
  | nil => simp [beneficiaries]
  | cons p ps ih =>
    by_cases h : p.inStock year && cell p
    · simp [beneficiaries, ih, (Bool.and_eq_true _ _).mp h]
    · simp [beneficiaries, h, ih, ← Bool.and_eq_true]

/-- Art. 4(1), Annex II point 1 and Regulation 10/2008, Annex 1 point 2.1:
    each person occurs at most once in any reporting cell. -/
theorem beneficiaries_nodup (year : Nat) (cell : Payment → Bool) (ps : List Payment) :
    (beneficiaries year cell ps).Nodup := by
  induction ps with
  | nil => simp [beneficiaries]
  | cons p ps ih =>
    simp only [beneficiaries, List.insert_eq]
    split
    · split
      · exact ih
      · exact List.nodup_cons.mpr ⟨by assumption, ih⟩
    · exact ih

/-- Art. 4(1), Annex II points 1 and 2: the cell's headcount. -/
def headcount (year : Nat) (ps : List Payment) (cell : Payment → Bool) : Nat :=
  (beneficiaries year cell ps).length

/-- Art. 4(1), Annex II point 2: adding a payment for someone already counted cannot
    inflate this cell, even if a different scheme pays the additional pension. -/
theorem repeat_payment (year : Nat) (ps : List Payment) (cell : Payment → Bool) (p : Payment)
    (h : p.person ∈ beneficiaries year cell ps) :
    headcount year (p :: ps) cell = headcount year ps cell := by
  simp [headcount, beneficiaries, List.insert_of_mem h]

/-- Art. 4(1), Annex II points 2 and 3: widening the reporting scope can only increase
    the count or leave it unchanged. This covers categories, schemes and their aggregates. -/
theorem headcount_mono (year : Nat) (ps : List Payment) (a b : Payment → Bool)
    (h : ∀ p, a p = true → b p = true) :
    headcount year ps a ≤ headcount year ps b := by
  apply (beneficiaries_nodup year a ps).length_le_of_subset
  intro id hm
  obtain ⟨p, hp, hi, hs, ha⟩ := (mem_beneficiaries year a ps id).mp hm
  exact (mem_beneficiaries year b ps id).mpr ⟨p, hp, hi, hs, h p ha⟩

/-- Art. 4(1), Annex II points 2 and 3, Regulation 10/2008, Annex 2 point 2.1:
    adding the counts in two schemes or categories gives an upper bound on the
    combined count. A person paid in both explains why the inequality can be strict. -/
theorem combined_le_sum (year : Nat) (ps : List Payment) (a b : Payment → Bool) :
    headcount year ps (fun p => a p || b p) ≤
      headcount year ps a + headcount year ps b := by
  unfold headcount
  rw [← List.length_append]
  apply (beneficiaries_nodup year _ ps).length_le_of_subset
  intro id hm
  obtain ⟨p, hp, hi, hs, hab⟩ := (mem_beneficiaries _ _ _ _).mp hm
  rw [List.mem_append, mem_beneficiaries, mem_beneficiaries]
  rcases Bool.or_eq_true _ _ |>.mp hab with ha | hb
  · exact Or.inl ⟨p, hp, hi, hs, ha⟩
  · exact Or.inr ⟨p, hp, hi, hs, hb⟩

/-- Art. 4(1), Annex II points 1 and 2, Regulation 10/2008, Annex 2 point 2.1:
    the count is independent of payment order and the multiplicity of identical records. -/
theorem headcount_invariant (year : Nat) (cell : Payment → Bool) (xs ys : List Payment)
    (same : ∀ p, p ∈ xs ↔ p ∈ ys) : headcount year xs cell = headcount year ys cell := by
  have equivalent (id : Nat) :
      id ∈ beneficiaries year cell xs ↔ id ∈ beneficiaries year cell ys := by
    simp only [mem_beneficiaries, same]
  exact Nat.le_antisymm
    ((beneficiaries_nodup year cell xs).length_le_of_subset (fun id => (equivalent id).mp))
    ((beneficiaries_nodup year cell ys).length_le_of_subset (fun id => (equivalent id).mpr))

/-- Art. 4(1), Annex II points 1 to 3. Regulation 10/2008, Annex 2 point 2.1
    also calls for counts by function, a combined old-age and survivors count and
    the means-test split within categories. -/
inductive PensionRow where
  | total | category (c : Pension) | meansTest (c : Pension) (tested : Bool)
  | disability | oldAge | survivors | unemployment | oldAgeAndSurvivors
  deriving DecidableEq, Repr

/-- Art. 4(1), Annex II and Regulation 10/2008, Annex 2 point 2.1: select the
    underlying payments for a row before counting. Stock eligibility is separate. -/
def PensionRow.selects (row : PensionRow) (p : Payment) : Bool :=
  let risk := p.pension.map Pension.risk
  match row with
  | .total => true
  | .category c => p.pension == some c
  | .meansTest c tested => p.pension == some c && p.meansTested == tested
  | .disability => risk == some .disability
  | .oldAge => risk == some .oldAge
  | .survivors => risk == some .survivors
  | .unemployment => risk == some .unemployment
  | .oldAgeAndSurvivors => risk == some .oldAge || risk == some .survivors

/-- Art. 4(1), Annex II point 2 and Regulation 1322/2007, Annex I points 2.1 and 2.2:
    gender is compulsory across all schemes, not separately within each scheme. -/
inductive PensionColumn where
  | allSchemes | scheme (id : Nat) | gender (code : Nat)
  deriving DecidableEq, Repr

/-- Art. 4(1), Annex II point 2: one gender code per person across all payments.
    Codes are inputs from the reporting system. -/
def PensionColumn.selects (col : PensionColumn) (genderOf : Nat → Nat) (p : Payment) : Bool :=
  match col with
  | .allSchemes => true
  | .scheme s => p.scheme == s
  | .gender g => genderOf p.person == g

/-- Art. 4(1), Annex II points 2 and 3: a cell in the annual pension table.
    Art. 4(2) determines which reference years require a report. -/
def pensionReport (year : Nat) (ps : List Payment) (genderOf : Nat → Nat)
    (row : PensionRow) (col : PensionColumn) : Nat :=
  headcount year ps (fun p => row.selects p && col.selects genderOf p)

/-- Art. 4(1), Annex II point 2: no scheme or gender subtotal can exceed the
    all-schemes count in its row. -/
theorem cell_le_row (year : Nat) (ps : List Payment) (genderOf : Nat → Nat)
    (row : PensionRow) (col : PensionColumn) :
    pensionReport year ps genderOf row col ≤ pensionReport year ps genderOf row .allSchemes := by
  apply headcount_mono
  intro p h
  exact (Bool.and_eq_true _ _).mpr ⟨((Bool.and_eq_true _ _).mp h).1, rfl⟩

/-- Art. 4(1), Annex II point 3: no row exceeds the total for the same column. -/
theorem row_le_total (year : Nat) (ps : List Payment) (genderOf : Nat → Nat)
    (row : PensionRow) (col : PensionColumn) :
    pensionReport year ps genderOf row col ≤ pensionReport year ps genderOf .total col := by
  apply headcount_mono
  intro p h
  exact (Bool.and_eq_true _ _).mpr ⟨rfl, ((Bool.and_eq_true _ _).mp h).2⟩

/-! ## Net social protection benefits -/

/-- Art. 2(f): amounts in cents. Levies are those paid by recipients on benefits.
    The fiscal component consists of relief qualifying under Art. 2(e). -/
structure BenefitAmounts where
  gross : Nat
  incomeTax : Nat
  socialContributions : Nat
  fiscal : Nat
  deriving Repr

/-- Art. 2(f): deduct the two levies, then add fiscal benefits. Rejecting levies above
    gross is an input convention to prevent truncated subtraction, not a legal cap. -/
def BenefitAmounts.net (b : BenefitAmounts) : Option Nat :=
  let levies := b.incomeTax + b.socialContributions
  if levies ≤ b.gross then some (b.gross - levies + b.fiscal) else none

/-- Art. 2(f): the net amount plus the two levies reconciles with gross plus relief. -/
theorem net_reconciles (b : BenefitAmounts) (n : Nat) (h : b.net = some n) :
    n + b.incomeTax + b.socialContributions = b.gross + b.fiscal := by
  simp only [BenefitAmounts.net] at h
  split at h
  · have := Option.some.inj h
    omega
  · contradiction

/-- Art. 5(2) and Regulation 263/2011, Annex I points 3.1 to 3.4. For the restricted
    approach, use actual levies on a positive gross cash benefit, avoiding rounding
    the two average rates. Only residual relief on levies on benefits is relevant.
    The amount already reflected in those levies is supplied in the same units.
    Inconsistent relief data and a zero denominator are rejected by convention. -/
def BenefitAmounts.restricted (b : BenefitAmounts) (alreadyReflected : Nat) : Option Nat :=
  if b.gross > 0 ∧ alreadyReflected ≤ b.fiscal then
    { b with fiscal := b.fiscal - alreadyReflected }.net
  else none

/-- Art. 5(2), Regulation 263/2011, Annex I point 3.1: when relief is already in the
    rates, changing the residual field cannot add the relief a second time. -/
theorem no_double_relief (b : BenefitAmounts) (r : Nat) :
    ({ b with fiscal := r } : BenefitAmounts).restricted r = b.restricted b.fiscal := by
  simp [BenefitAmounts.restricted]

/-- Art. 5(2), Regulation 263/2011, Annex I point 3.1: on the restricted basis,
    only the uncredited portion of fiscal relief increases the result. -/
theorem restricted_reconciles (b : BenefitAmounts) (credited n : Nat)
    (h : b.restricted credited = some n) :
    n + b.incomeTax + b.socialContributions + credited = b.gross + b.fiscal := by
  unfold BenefitAmounts.restricted at h
  split at h
  · have eq := net_reconciles _ n h
    simp only at eq
    omega
  · contradiction

/-- Art. 5(1), Annex III point 2: subdivision by homogeneously taxed scheme groups is
    preferred, not mandatory. In difficult cases suitable groups of benefits may be used. -/
inductive PilotBreakdown where
  | cashType | cashTypeAndTaxGroup | benefitGroup
  deriving DecidableEq, Repr

/-- Art. 5(1), Annex III points 1 and 2: one Member State's pilot. Fiscal items are
    valued separately using revenue forgone. The two fractions concern personal income
    tax and social contributions attributable to the cash benefits. -/
structure Pilot where
  year : Nat
  submitted : Date
  breakdown : PilotBreakdown
  difficultCase : Bool
  taxFractionReported : Bool
  contributionFractionReported : Bool
  revenueForgonePerItem : Bool
  deriving Repr

/-- Art. 5(1), Annex III: every Member State reports 2005 data by the end of 2008. -/
def Pilot.complies (p : Pilot) : Bool :=
  p.year == 2005 && decide (p.submitted.Valid ∧ p.submitted ≤ yearEnd 2008) &&
    (p.breakdown != .benefitGroup || p.difficultCase) &&
    p.taxFractionReported && p.contributionFractionReported && p.revenueForgonePerItem

/-- Art. 5(1), Annex III point 2: grouped benefit reporting requires a difficult case. -/
theorem grouped_pilot (p : Pilot) (h : p.complies = true) (hg : p.breakdown = .benefitGroup) :
    p.difficultCase = true := by
  simp [Pilot.complies, hg] at h
  exact h.1.1.1.2

/-- Art. 5(2): conditions for full collection. The assessment of a very large majority
    is supplied externally. The act does not give a numerical percentage. The route
    for the measure is fixed by Art. 8(3) below. -/
def launchConditions (synthesisAvailable veryLargeMajorityPositive : Bool) (year : Nat) : Bool :=
  synthesisAvailable && veryLargeMajorityPositive && decide (2010 ≤ year)

/-- Art. 5(2): even a favourable synthesis cannot advance the launch before 2010. -/
theorem no_early_launch (s v : Bool) (year : Nat) (h : year < 2010) :
    launchConditions s v year = false := by
  simp [launchConditions, Nat.not_le.mpr h]

/-! ## Annual calendar and dissemination -/

/-- Arts. 3(1)-(2), 4 and 5: the core system and the two supplementary modules. -/
inductive Series where
  | core | pensions | net
  deriving DecidableEq, Repr

/-- Arts. 3(1), 4(2) and 5(2). Regulation 263/2011, Art. 1(3), fixes the first full
    reference year for net benefits. Its recital 3 records the positive pilot outcome. -/
def Series.firstYear : Series → Nat
  | .core | .pensions => 2008
  | .net => 2010

/-- Art. 5(2): the actual first full reference year meets the basic act's lower bound. -/
theorem launch_after_pilot : launchConditions true true Series.net.firstYear = true := by decide

/-- Arts. 3(1), 4(1) and 5(2), Annex I points 1.2 and 2.2, Annex II point 2 and
    Regulation 263/2011, Art. 1(1)-(2). For the core, qualitative updates accompany the
    quantitative return. For core and net benefits the deadline includes revisions. -/
def Series.transmission (s : Series) (year : Nat) : Date :=
  match s with
  | .pensions => ⟨year + 2, 5, 31⟩
  | .core => ⟨year + 2, 6, 30⟩
  | .net => yearEnd (year + 2)

/-- Arts. 3 to 5: no annual return under this act before the series starts.
    The separate 2005 pilot has its own schedule. -/
def Series.due (s : Series) (year : Nat) : Option Date :=
  if s.firstYear ≤ year then some (s.transmission year) else none

/-- Arts. 3 to 5, Annex I point 1.2 and Annex II point 2: a valid filing date at or
    before the applicable deadline. An out-of-scope year has no timely annual filing. -/
def Series.onTime (s : Series) (year : Nat) (filed : Date) : Bool :=
  (s.due year).any (fun d => decide (filed.Valid ∧ filed ≤ d))

/-- Arts. 3(1) and 4(1), Annex I points 1.3 and 2.3 and Annex II point 3:
    the October publication deadline is shared by the core and pension series. -/
def publicationLimit (year : Nat) : Date := ⟨year + 2, 10, 31⟩

/-- Arts. 3 and 4: a core return submitted exactly on its deadline would be late
    for the pension module. Both deadlines precede the common publication limit. -/
theorem annual_order (n : Nat) :
    Series.pensions.transmission n < Series.core.transmission n ∧
    Series.core.transmission n < publicationLimit n := by
  constructor <;> apply Date.toDays_lt_of_key_lt <;>
    simp [Series.transmission, publicationLimit, Date.Valid, daysInMonth, Date.key] <;> omega

/-- Arts. 3(1) and 4(1), Annex I point 1.2 and Annex II point 2:
    meeting the pension deadline suffices for the timing of the core return. -/
theorem pension_in_time_for_core (n : Nat) (d : Date)
    (h : Series.pensions.onTime n d = true) : Series.core.onTime n d = true := by
  by_cases hn : 2008 ≤ n
  · simp [Series.onTime, Series.due, Series.firstYear, hn] at h ⊢
    exact ⟨h.1, Nat.le_trans h.2 (Nat.le_of_lt (annual_order n).1)⟩
  · simp [Series.onTime, Series.due, Series.firstYear, hn] at h

/-- Arts. 3(1) and 4(1), Annex I point 1.3 and Annex II point 3: recipients of
    scheme-level detail at the time Eurostat publishes the corresponding aggregate. -/
inductive SpecificUser where
  | nationalCompiler | commissionDepartment | internationalInstitution
  deriving DecidableEq, Repr

/-- Arts. 3(1) and 4(1), Annexes I and II: dates are supplied for each required
    output. The detailed releases cover all specific users. For the pension module
    the seven totals must be both published and sent to specific users. -/
structure Release where
  aggregate : Date
  detail : SpecificUser → Date

/-- Annex I point 1.3 and Annex II point 3 require simultaneous dissemination, not
    merely four releases before the same cut-off. -/
def Release.timely (r : Release) (year : Nat) : Bool :=
  decide (r.aggregate.Valid ∧ r.aggregate ≤ publicationLimit year) &&
    [SpecificUser.nationalCompiler, .commissionDepartment, .internationalInstitution].all
      (fun u => r.detail u == r.aggregate)

/-- Art. 3(1), Annex I points 1.3 and 2.3: total social protection expenditure and
    its detail are released together. Qualitative information by scheme may follow
    separately up to the October deadline. -/
def coreRelease (year : Nat) (expenditure : Release) (qualitative : Date) : Bool :=
  decide (Series.core.firstYear ≤ year) && expenditure.timely year &&
    decide (qualitative.Valid ∧ qualitative ≤ publicationLimit year)

/-- Art. 4(1), Annex II point 3: category totals share the October deadline but
    need not be released on the very day the overall total is published. -/
def pensionRelease (year : Nat) (overall : Release) (categories : Pension → Release) : Bool :=
  decide (Series.pensions.firstYear ≤ year) && overall.timely year &&
    Pension.all.all (fun c =>
      let r := categories c
      let within := fun d : Date => decide (d.Valid ∧ d ≤ publicationLimit year)
      within r.aggregate && within (r.detail .nationalCompiler) &&
        within (r.detail .commissionDepartment) && within (r.detail .internationalInstitution))

/-- Art. 4(1), Annex II point 3: even one unpublished category at the cut-off
    defeats timely dissemination, independently of the overall total. -/
theorem each_category_due (n : Nat) (overall : Release) (cats : Pension → Release)
    (h : pensionRelease n overall cats = true) (c : Pension) :
    (cats c).aggregate ≤ publicationLimit n := by
  simp only [pensionRelease, Bool.and_eq_true, List.all_eq_true, decide_eq_true_eq] at h
  exact (h.2 c c.mem_all).1.1.1.2

/-- Arts. 3(1) and 4(1), Annex I point 1.3 and Annex II point 3: the basic text
    limits republication by specific users to groups of schemes. Whether a grouping
    meets the applicable national rules is a separate input. -/
inductive SchemeLevel where
  | single | group
  deriving DecidableEq, Repr

/-- Arts. 3(1) and 4(1), Annex I point 1.3 and Annex II point 3. This is the basic
    act's rule alone. See Regulation 10/2008, Annex 3 points 1.1.2 and 2.2, for
    subsequent scheme-level dissemination provisions. -/
def basicRepublication (level : SchemeLevel) : Bool := level == .group

/-- Art. 4(1), Annex II point 3, as supplemented by Regulation 10/2008, Annex 3
    point 2.1. The specific users may publish the seven categories, aggregates
    conforming to the classification and the means-test breakdown. These permissions
    concern classification, independently of any scheme-level restrictions. -/
inductive PensionPublication where
  | category (p : Pension)
  | aggregate (followsClassification : Bool)
  | meansTestBreakdown
  deriving DecidableEq, Repr

/-- Art. 4(1), Annex II point 3, Regulation 10/2008, Annex 3 point 2.1. -/
def PensionPublication.permitted : PensionPublication → Bool
  | .category _ | .meansTestBreakdown => true
  | .aggregate conforms => conforms

/-! ## Data sources and implementing powers -/

/-- Art. 6(a)-(c): registers are included among administrative sources. -/
inductive Source where
  | administrative | survey | estimate
  deriving DecidableEq, Repr

/-- Art. 6: choose a nonempty selection from sources available in the Member State
    and usable under national laws and practices. No priority order is imposed here. -/
def validSources (available permitted : Source → Bool) (chosen : List Source) : Bool :=
  !chosen.isEmpty && chosen.all (fun s => available s && permitted s)

/-- Art. 6: national availability cannot cure a restriction on use. -/
theorem source_must_be_permitted (available permitted : Source → Bool) (xs : List Source)
    (h : validSources available permitted xs = true) (s : Source) (hs : s ∈ xs) :
    permitted s = true := by
  simp [validSources, List.all_eq_true] at h
  exact (h.2 s hs).2

/-- Art. 7(2)-(3) and Art. 5(2): types of implementing measure. -/
inductive Measure where
  | transmissionFormat | results | qualityCriteria
  | launchNetModule | firstFullYear | classification | definitions | disseminationUpdate
  deriving DecidableEq, Repr

/-- Art. 8(2)-(3) as read today. Regulation 182/2011, Arts. 12 and 13(1)(c), replaces
    the former regulatory procedure with examination (no adoption on a no-opinion
    outcome at that stage), while preserving regulatory procedure with scrutiny. -/
inductive Route where
  | examination | regulatoryWithScrutiny
  deriving DecidableEq, Repr

/-- Arts. 5(2), 7(2)-(3) and 8(2)-(3): the route depends on the subject matter. -/
def Measure.route : Measure → Route
  | .transmissionFormat | .results | .qualityCriteria => .examination
  | .launchNetModule | .firstFullYear | .classification | .definitions
  | .disseminationUpdate => .regulatoryWithScrutiny

/-- Art. 7(1)-(3): the analysis must be taken into account for the core and both
    modules. The powers in paragraph 3 do not extend to changes to essential elements.
    This checks the route and limits, not the conduct of proceedings. -/
def Measure.withinMandate (m : Measure) (procedure : Route)
    (analysisConsidered changesEssentialElements : Bool) : Bool :=
  analysisConsidered && !changesEssentialElements && procedure == m.route

/-- Arts. 5(2), 7 and 8(3): both the pilot assessment and the procedural route matter
    to a proposal to launch full collection. -/
def launchPermitted (year : Nat) (synthesis veryLargeMajority analysis : Bool)
    (procedure : Route) : Bool :=
  launchConditions synthesis veryLargeMajority year &&
    Measure.launchNetModule.withinMandate procedure analysis false

/-- Art. 5(2): even a favourable assessment cannot substitute examination alone for
    the regulatory procedure with scrutiny. -/
theorem launch_requires_scrutiny (year : Nat) (s v a : Bool) :
    launchPermitted year s v a .examination = false := by
  simp [launchPermitted, Measure.withinMandate, Measure.route]

/-- Art. 8(1), read with Art. 28(3) of Regulation 223/2009: the former Statistical
    Programme Committee reference now designates the European Statistical System Committee. -/
theorem ess_committee :
    EuropeanStatistics.OldCommittee.statisticalProgramme.construedAsESSCommittee = true := rfl

/-- Art. 8(2): the three months in the original reference to Decision 1999/468/EC,
    Art. 5(6), are historical. The replacement examination route has no such referral
    to the Council (Regulation 182/2011, Art. 13(1)(c)). -/
def originalCouncilMonths : Nat := 3

/-! ## Subject matter, Art. 2(a), the core classification and the procedures (Arts. 1 to 3, 8) -/

/-- Art. 1: ESSPROS provides (a) a methodological framework of common standards, definitions,
    classifications and accounting rules, and (b) time limits for transmission. -/
inductive Provision where
  | methodologicalFramework | transmissionTimeLimits
  deriving DecidableEq, Repr

/-- Art. 1(a): the four elements of the framework. -/
inductive FrameworkElement where
  | standards | definitions | classifications | accountingRules
  deriving DecidableEq, Repr

/-- Art. 2(a): "Community statistics" as in Art. 2 of Regulation 322/97, now "European
    statistics" under Art. 3(1) and Art. 28(2) of Regulation 223/2009: statistics developed,
    produced and disseminated within the European Statistical System. -/
def isEuropeanStatistics (producedWithinESS : Bool) : Bool := producedWithinESS

/-- Art. 3(1): the core system covers expenditure and receipts at scheme level, following the
    ESSPROS classification (the classification itself is Annex I and manual data). -/
inductive Flow where
  | expenditure | receipts
  deriving DecidableEq, Repr

/-- Art. 3(1): a core transmission is complete when, for every scheme, both flows are given in
    detail. -/
def coreComplete (schemes : List Nat) (provided : Nat → Flow → Bool) : Bool :=
  schemes.all (fun s => provided s .expenditure && provided s .receipts)

/-- Art. 3(1): data are collected from reference year 2008. Art. 3(2): two modules, pension
    beneficiaries and net social protection benefits, are added to the core. -/
def firstCoreYear : Nat := 2008

inductive Module where
  | pensionBeneficiaries | netBenefits
  deriving DecidableEq, Repr

/-- Art. 8(3): regulatory procedure with scrutiny (Art. 5a(1) to (4) of Decision 1999/468/EC):
    with a favourable committee opinion, Parliament (by a majority of its members) or the Council
    (by qualified majority) may oppose within three months; without it, the Council decides and
    Parliament may still oppose. The measure is adopted when no institution opposes. -/
def scrutinyAdopted (committeeFavourable parliamentOpposes councilOpposes
    councilApprovesWithoutOpinion : Bool) : Bool :=
  if committeeFavourable then !parliamentOpposes && !councilOpposes
  else councilApprovesWithoutOpinion && !parliamentOpposes

theorem parliament_veto (c a : Bool) : scrutinyAdopted c true false a = false := by
  cases c <;> cases a <;> rfl

end EuLaw.Statistics.ESSPROS
