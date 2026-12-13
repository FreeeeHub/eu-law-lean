import EuLawLean.Statistics.ESSPROS

/-!
# Commission Regulation (EU) No 263/2011: launch of the ESSPROS net benefits module

ELI: https://eur-lex.europa.eu/eli/reg/2011/263/oj/eng
OJ L 71, 18 March 2011, p. 4. In force. The text used on 13 December 2026 is CELEX
32011R0263, retrieved from CELLAR: the act has never been amended and CELLAR has no
consolidated version of it (it only links the act to two EEA Joint Committee decisions,
CELEX 22011D0107 and 22023D0641, which cite it).

The act implements Arts. 5(2) and 7(3) of Regulation (EC) No 458/2007 (ESSPROS), modelled in
`EuLawLean/Statistics/ESSPROS.lean`. That module already holds the two figures of Art. 1
(`Series.firstYear .net = 2010` and `Series.transmission .net`, 31 December of year N+2), the
amounts form of the restricted approach (`BenefitAmounts.restricted`) and the launch conditions
of Art. 5(2) of the basic act (`launchConditions`, `launchPermitted`). This module reuses them
and their types (`Risk`, `BenefitForm`, `Intervention`, `Instrument`, `SpecificUser`,
`SchemeLevel`) and adds what the implementing act itself says.

## What is modelled

1. Art. 1: annual collection on the calendar year, the first full reference year 2010, the
   transmission of year N, with revisions of earlier years, by 31 December of year N+2; a
   function `due` saying for a reference year whether data are due and by when, its agreement
   with the basic module, the order of the yearly deadlines, the first deadline
   (31 December 2012), and the relation with the 2005 pilot and the conditions of Art. 5(2) of
   Regulation 458/2007.
2. Art. 2(1) and Annex I: the formula of the restricted approach with the two average itemised
   rates in basis points, its agreement with the amounts form when the rates are exact, the
   effect of rounding the rates, the weighted meaning of an average rate for a group of
   benefits, and which levies and which fiscal relief enter the calculation.
3. Art. 2(2) and Annex II: the nine rows of the classification by means test and form of
   payment, the eight functions, the rows an item enters, and the aggregation identities.
4. Art. 2(3) and Annex III: what Eurostat publishes (aggregated across schemes, with a minimum
   content), the scheme-level detail sent on demand to specific users, and when these users may
   publish by scheme.
5. Art. 3: entry into force.

## Assumptions

* Art. 1(1): the reference period is the calendar year, without the "according to national
  practices" of Annex I point 1.2 of Regulation 458/2007 for the core system.
* Art. 1(2): a revision sent with the data of year N may concern any earlier reference year and
  is timely if it is sent by the deadline of year N. Deadlines are calendar dates with no
  working-day adjustment, as in `ESSPROS.lean`.
* Art. 5(2) of Regulation 458/2007 says the launch takes place "no earlier than 2010" without
  saying of what year: the first reference year (2010), the adoption and entry into force of
  this act (2011) or the first transmission (2012). All three readings are met
  (`launch_year_readings`). That the pilot synthesis exists and that a very large majority of
  pilots were positive is taken from recitals 2 and 3, which record facts and are not
  operative.
* Annex I points 3.1 to 3.3: rates are transmitted in basis points; a rate that is not a whole
  number of basis points is rounded by the reporter, and the product with gross benefits is
  rounded down to the cent. The act sets no rounding rule. As in `ESSPROS.lean`, a zero gross
  amount (no rate can be computed) and rates summing to more than 100 % are rejected.
* Annex I point 3.1 deducts levies "paid on cash social benefits by their recipient": levies on
  benefits in kind, levies of another kind and levies paid by someone else are not deducted.
* Annex III point 1: Eurostat publishes by Member State only after aggregation across schemes,
  even if the Member State agrees to full dissemination (points 3 and 4 concern specific users
  only). Whether a benefit is liable to taxes or social contributions is an input: liable is
  not the same as bearing a positive levy.

## Not modelled

* The ESSPROS Manual (Annex I point 4), which holds the detailed definitions and the detailed
  classification of benefits below the first level, and the definitions incorporated by
  reference from Art. 2 of Regulation 458/2007 and point 1.3 of Annex I to Regulation (EC)
  No 10/2008 (Annex I points 1 and 2), except as the basic module models them.
* The transmission format, the variables to transmit and the quality reports, which are in
  Regulation (EU) No 110/2011.
* Annex III sets no publication date and no national dissemination rule: whether an
  aggregation complies with the rules of the Member State concerned is an input.
-/

namespace EuLaw.Statistics.ESSPROS.NetBenefitsLaunch

open EuLaw.Time EuLaw.Statistics.ESSPROS

/-! ## Entry into force (Art. 3) -/

/-- Art. 3: the twentieth day following publication in OJ L 71 of 18 March 2011. -/
def entryDate : Date :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce ⟨2011, 3, 18⟩ (some .twentiethDay)

/-- Art. 3: in force on Thursday 7 April 2011, after the basic Regulation (Regulation 458/2007,
    Art. 9), after the first full reference year 2010 had ended, and before the first data were
    due. -/
theorem entry_date :
    entryDate = ⟨2011, 4, 7⟩ ∧ entryDate.weekday = .thursday ∧
      ESSPROS.entryDate < entryDate ∧ yearEnd 2010 < entryDate ∧
      entryDate < Series.net.transmission 2010 := by
  decide

/-- Art. 3: binding in its entirety and directly applicable from entry into force. -/
def inForceOn (d : Date) : Bool := decide (d.Valid ∧ entryDate ≤ d)

/-! ## Annual collection (Art. 1) -/

/-- Art. 1(3): the first reference year for which full data are collected. -/
def firstReferenceYear : Nat := 2010

/-- Art. 1(3): the same year as in the basic module. -/
theorem firstReferenceYear_eq : firstReferenceYear = Series.net.firstYear := rfl

/-- Art. 1(1): the reference period of year N is the calendar year, from 1 January to
    31 December, whatever the national practice. -/
def referencePeriod (n : Nat) : Date × Date := (⟨n, 1, 1⟩, yearEnd n)

/-- Art. 1(2): data for year N, with any revision of earlier years, by 31 December of N+2. -/
def deadline (n : Nat) : Date := ⟨n + 2, 12, 31⟩

/-- Art. 1(2): the same deadline as in the basic module. -/
theorem deadline_eq (n : Nat) : deadline n = Series.net.transmission n := rfl

/-- Art. 1(1) to (3): whether data are due for reference year N and, if so, by when. -/
def due (n : Nat) : Option Date :=
  if firstReferenceYear ≤ n then some (deadline n) else none

/-- Art. 1(1) to (3): agrees with `Series.due` of the basic module for every year. -/
theorem due_eq (n : Nat) : due n = Series.net.due n := rfl

/-- Art. 1(2) and (3): the first transmission is due by 31 December 2012. -/
theorem first_transmission : due firstReferenceYear = some ⟨2012, 12, 31⟩ := rfl

/-- Art. 1(3): nothing is due under this act for 2005 to 2009, although the pilot of
    Art. 5(1) of Regulation 458/2007 concerned 2005. -/
theorem none_before_2010 (n : Nat) (h : n < 2010) : due n = none := by
  have : ¬ 2010 ≤ n := by omega
  simp [due, firstReferenceYear, this]

/-- Art. 1(1) and (2): one transmission a year, each deadline strictly after the previous one. -/
theorem deadline_lt_succ (n : Nat) : deadline n < deadline (n + 1) := by
  apply Date.toDays_lt_of_key_lt <;> simp [deadline, Date.Valid, daysInMonth, Date.key] <;> omega

/-- Art. 1(2): the deadlines follow the order of the reference years. -/
theorem deadline_mono {k n : Nat} (h : k ≤ n) : deadline k ≤ deadline n := by
  apply Date.toDays_le_of_key_le <;> simp [deadline, Date.Valid, daysInMonth, Date.key] <;> omega

/-- Arts. 1(2) and 3: although the first reference year precedes entry into force, every
    deadline falls after it. -/
theorem entry_before_deadline (n : Nat) (h : firstReferenceYear ≤ n) :
    entryDate < deadline n := by
  rw [entry_date.1]
  apply Date.toDays_lt_of_key_lt <;>
    simp [deadline, firstReferenceYear, Date.Valid, daysInMonth, Date.key] at h ⊢ <;> omega

/-- Art. 1(2) read with Regulation 458/2007, Annex I point 1.2: net benefits are derived from
    the gross benefits of the core system, which are due six months earlier, on 30 June. -/
theorem core_before_net (n : Nat) : Series.core.transmission n < deadline n := by
  apply Date.toDays_lt_of_key_lt <;>
    simp [Series.transmission, deadline, Date.Valid, daysInMonth, Date.key] <;> omega

/-- Art. 1(1) and (2): one annual transmission, for reference year `year`, with the earlier
    reference years whose data it revises. -/
structure Transmission where
  year : Nat
  filed : Date
  revised : List Nat
  deriving Repr

/-- Art. 1(1) to (3): a valid filing date by the deadline of a year for which data are due;
    revisions concern earlier years only and travel with these data. -/
def Transmission.onTime (t : Transmission) : Bool :=
  (due t.year).any (fun d => decide (t.filed.Valid ∧ t.filed ≤ d)) &&
    t.revised.all (fun k => decide (k < t.year))

/-- Art. 1(2): a revision of year k is not late merely because the deadline of year k has
    passed; it shares the later deadline of the data it is sent with. -/
theorem revision_after_own_deadline (t : Transmission) (k : Nat) (h : t.onTime = true)
    (hk : k ∈ t.revised) : deadline k < deadline t.year := by
  simp only [Transmission.onTime, Bool.and_eq_true, List.all_eq_true, decide_eq_true_eq] at h
  have hlt : k < t.year := h.2 k hk
  apply Date.toDays_lt_of_key_lt <;> simp [deadline, Date.Valid, daysInMonth, Date.key] <;>
    omega

/-! ## Relation with the pilot and the launch conditions (Art. 5(2) of Regulation 458/2007) -/

/-- Art. 1(3) read with Art. 5(2) of Regulation 458/2007 and recitals 2 and 3: "no earlier than
    2010" is met whether it refers to the first reference year, to the year this act entered
    into force or to the year of the first transmission. -/
theorem launch_year_readings :
    launchConditions true true firstReferenceYear = true ∧
      launchConditions true true entryDate.year = true ∧
      launchConditions true true (deadline firstReferenceYear).year = true := by
  decide

/-- Art. 1(3) read with Arts. 5(2), 7(3) and 8(3) of Regulation 458/2007: the launch was
    adopted by the regulatory procedure with scrutiny (recital 6 records the opinion of the
    committee), which the basic module requires. -/
theorem launch_permitted :
    launchPermitted firstReferenceYear true true true .regulatoryWithScrutiny = true := by decide

/-- Art. 5(2) of Regulation 458/2007: an earlier first reference year would not have been
    permitted, however favourable the pilots. -/
theorem no_2009_launch : launchPermitted 2009 true true true .regulatoryWithScrutiny = false := by
  decide

/-! ## The restricted approach (Art. 2(1), Annex I) -/

/-- Annex I points 3.2 and 3.3: one hundred per cent in basis points. -/
def fullRate : Nat := 10000

/-- Annex I points 3.2 and 3.3: a rate in basis points is exact when it equals the levies paid
    on a benefit divided by the gross benefit received. -/
def ExactRate (levy gross rate : Nat) : Prop := levy * fullRate = rate * gross

/-- Annex I point 3.1: one benefit or group of benefits, with its gross amount in cents, the two
    average itemised rates in basis points and the residual fiscal benefit in cents.
    `residualInRates` records that the relief is already reflected in the rates. -/
structure RatedItem where
  gross : Nat
  aitr : Nat
  aiscr : Nat
  residual : Nat
  residualInRates : Bool
  deriving Repr

/-- Annex I point 3.1: net = gross x (1 - AITR - AISCR) + residual fiscal benefits, the residual
    added only if not already accounted for in the rates. The product is rounded down to the
    cent (assumption). A zero gross amount or rates above 100 % are rejected. -/
def RatedItem.net (i : RatedItem) : Option Nat :=
  if i.gross > 0 ∧ i.aitr + i.aiscr ≤ fullRate then
    some (i.gross * (fullRate - i.aitr - i.aiscr) / fullRate +
      if i.residualInRates then 0 else i.residual)
  else none

/-- Annex I point 3.1: the residual relief added by the formula. -/
def RatedItem.addedResidual (i : RatedItem) : Nat := if i.residualInRates then 0 else i.residual

/-- Annex I points 3.1 to 3.3: when the two rates are exact, the formula gives the same result
    as deducting the levies themselves (`BenefitAmounts.restricted` of the basic module), with
    the residual already in the rates treated as already reflected. -/
theorem net_eq_restricted (i : RatedItem) (taxes contributions : Nat)
    (ht : ExactRate taxes i.gross i.aitr) (hc : ExactRate contributions i.gross i.aiscr) :
    i.net = BenefitAmounts.restricted ⟨i.gross, taxes, contributions, i.residual⟩
      (if i.residualInRates then i.residual else 0) := by
  unfold ExactRate fullRate at ht hc
  have key : (taxes + contributions) * 10000 = (i.aitr + i.aiscr) * i.gross := by
    rw [Nat.add_mul, Nat.add_mul, ht, hc]
  simp only [RatedItem.net, BenefitAmounts.restricted, BenefitAmounts.net, fullRate]
  by_cases hg : i.gross > 0
  · have hiff : i.aitr + i.aiscr ≤ 10000 ↔ taxes + contributions ≤ i.gross := by
      constructor
      · intro hr
        have : (taxes + contributions) * 10000 ≤ i.gross * 10000 := by
          rw [key, Nat.mul_comm i.gross]; exact Nat.mul_le_mul_right _ hr
        exact Nat.le_of_mul_le_mul_right this (by decide)
      · intro hl
        have : (i.aitr + i.aiscr) * i.gross ≤ 10000 * i.gross := by
          rw [← key, Nat.mul_comm 10000]; exact Nat.mul_le_mul_right _ hl
        exact Nat.le_of_mul_le_mul_right this hg
    by_cases hr : i.aitr + i.aiscr ≤ 10000
    · have hl := hiff.mp hr
      have hprod : i.gross * (10000 - i.aitr - i.aiscr) =
          10000 * (i.gross - (taxes + contributions)) := by
        have h1 : i.gross * (10000 - i.aitr - i.aiscr) + i.gross * (i.aitr + i.aiscr) =
            i.gross * 10000 := by
          rw [← Nat.mul_add]; congr 1; omega
        have h2 : 10000 * (i.gross - (taxes + contributions)) + 10000 * (taxes + contributions) =
            10000 * i.gross := by
          rw [← Nat.mul_add]; congr 1; omega
        rw [Nat.mul_comm 10000 (taxes + contributions), key, Nat.mul_comm _ i.gross] at h2
        omega
      rw [hprod, Nat.mul_div_cancel_left _ (by decide)]
      cases hres : i.residualInRates <;> simp [hg, hr, hl]
    · have hl : ¬ taxes + contributions ≤ i.gross := fun h => hr (hiff.mpr h)
      cases hres : i.residualInRates <;> simp [hg, hr, hl]
  · cases hres : i.residualInRates <;> simp [hg]

/-- Annex I point 3.1: the result never exceeds gross benefits plus the residual relief. -/
theorem net_le (i : RatedItem) (n : Nat) (h : i.net = some n) :
    n ≤ i.gross + i.addedResidual := by
  unfold RatedItem.net at h
  split at h
  · have hn := (Option.some.inj h).symm
    have hd : i.gross * (fullRate - i.aitr - i.aiscr) / fullRate ≤ i.gross :=
      Nat.div_le_of_le_mul (by
        rw [Nat.mul_comm fullRate]; exact Nat.mul_le_mul_left _ (by simp [fullRate]; omega))
    simp only [RatedItem.addedResidual]
    omega
  · contradiction

/-- Annex I points 3.1 and 3.2: a higher average itemised tax rate never raises the result. -/
theorem net_antitone_aitr (i : RatedItem) (a : Nat) (n m : Nat) (ha : i.aitr ≤ a)
    (hn : i.net = some n) (hm : ({ i with aitr := a } : RatedItem).net = some m) : m ≤ n := by
  unfold RatedItem.net at hn hm
  split at hn
  · split at hm
    · have e1 := (Option.some.inj hn).symm
      have e2 := (Option.some.inj hm).symm
      simp only at e2
      have hd : i.gross * (fullRate - a - i.aiscr) / fullRate ≤
          i.gross * (fullRate - i.aitr - i.aiscr) / fullRate :=
        Nat.div_le_div_right (Nat.mul_le_mul_left _ (by omega))
      omega
    · contradiction
  · contradiction

/-- Annex I points 3.1 and 3.3: a higher average itemised contribution rate never raises the
    result. -/
theorem net_antitone_aiscr (i : RatedItem) (s : Nat) (n m : Nat) (hs : i.aiscr ≤ s)
    (hn : i.net = some n) (hm : ({ i with aiscr := s } : RatedItem).net = some m) : m ≤ n := by
  unfold RatedItem.net at hn hm
  split at hn
  · split at hm
    · have e1 := (Option.some.inj hn).symm
      have e2 := (Option.some.inj hm).symm
      simp only at e2
      have hd : i.gross * (fullRate - i.aitr - s) / fullRate ≤
          i.gross * (fullRate - i.aitr - i.aiscr) / fullRate :=
        Nat.div_le_div_right (Nat.mul_le_mul_left _ (by omega))
      omega
    · contradiction
  · contradiction

/-- Annex I point 3.1: relief already reflected in the rates is not added a second time, so the
    residual amount then has no effect on the result. -/
theorem residual_in_rates_ignored (i : RatedItem) (r : Nat) (h : i.residualInRates = true) :
    ({ i with residual := r } : RatedItem).net = i.net := by
  simp [RatedItem.net, h]

/-- Annex I points 3.1 and 3.2: rounding the rate changes the result. EUR 3,000 of gross
    benefits bearing EUR 1,000 of tax: the exact rate is 3333.33... basis points; with the rate
    rounded to 3333 the formula gives EUR 2,000.10 instead of EUR 2,000. -/
theorem rounding_counterexample :
    (RatedItem.net ⟨300000, 3333, 0, 0, false⟩ = some 200010) ∧
      BenefitAmounts.restricted ⟨300000, 100000, 0, 0⟩ 0 = some 200000 := by
  decide

/-- Annex I points 3.2 and 3.3: the levies and gross amounts of a group of benefits, one pair
    `(levy, gross)` per benefit. -/
def groupTotals (items : List (Nat × Nat)) : Nat × Nat :=
  ((items.map Prod.fst).sum, (items.map Prod.snd).sum)

/-- Annex I points 3.1 to 3.3: the average rate of a group is the sum of the levies divided by
    the sum of gross benefits. Gross benefits of the group less its levies equal the sum of the
    amounts net of levies of its benefits; with `net_eq_restricted`, the formula applied with the
    exact weighted group rate therefore gives the sum over the benefits. -/
theorem group_additive (items : List (Nat × Nat)) (h : ∀ p ∈ items, p.1 ≤ p.2) :
    (groupTotals items).2 - (groupTotals items).1 = (items.map (fun p => p.2 - p.1)).sum := by
  induction items with
  | nil => simp [groupTotals]
  | cons p ps ih =>
    have hp := h p (by simp)
    have hps : ∀ q ∈ ps, q.1 ≤ q.2 := fun q hq => h q (by simp [hq])
    have hle : (ps.map Prod.fst).sum ≤ (ps.map Prod.snd).sum := by
      clear ih h hp
      induction ps with
      | nil => simp
      | cons q qs ihq =>
        have := hps q (by simp)
        have := ihq (fun r hr => hps r (by simp [hr]))
        simp only [List.map_cons, List.sum_cons]
        omega
    have := ih hps
    simp only [groupTotals] at this ⊢
    simp only [List.map_cons, List.sum_cons]
    omega

/-- Annex I point 3.2: "average" means weighted by gross benefits. EUR 10 of gross benefits
    taxed at 10 % and EUR 30 untaxed: the group rate is 250 basis points and the net amount
    EUR 39. The unweighted mean of the two rates (500 basis points) would give EUR 38. -/
theorem weighted_counterexample :
    RatedItem.net ⟨4000, 250, 0, 0, false⟩ = some 3900 ∧
      RatedItem.net ⟨4000, (1000 + 0) / 2, 0, 0, false⟩ = some 3800 ∧
      (groupTotals [(100, 1000), (0, 3000)]).2 - (groupTotals [(100, 1000), (0, 3000)]).1 =
        3900 := by
  decide

/-! ## What enters the calculation (Annex I points 3.1 and 3.4) -/

/-- Annex I point 3.1: the kind of a levy on a benefit. -/
inductive LevyKind where
  | tax | socialContribution | other
  deriving DecidableEq, Repr

/-- Annex I point 3.1: who pays the levy. -/
inductive Payer where
  | recipient | other
  deriving DecidableEq, Repr

/-- Annex I point 3.1: a levy, the form of the benefit it is levied on and its payer. -/
structure Levy where
  kind : LevyKind
  form : BenefitForm
  payer : Payer
  deriving Repr

/-- Annex I points 3.1 to 3.3: only taxes and social contributions paid on cash social benefits
    by their recipient are deducted. -/
def Levy.deducted (l : Levy) : Bool :=
  l.kind != .other && l.form != .inKind && l.payer == .recipient

/-- Annex I point 3.1: nothing is deducted from a benefit in kind. -/
theorem inKind_not_deducted (l : Levy) (h : l.form = .inKind) : l.deducted = false := by
  simp [Levy.deducted, h]

/-- Annex I point 3.4: the parts of the total value of a fiscal benefit, in cents. -/
structure FiscalParts where
  reliefOnBenefitLevies : Nat
  reliefOnOtherIncome : Nat
  deriving Repr

/-- Annex I points 3.1 and 3.4, read with Art. 2(e) of Regulation 458/2007: the residual fiscal
    benefit added to the result. The tax break must be a fiscal benefit (so not one promoting
    the provision of social protection or private insurance); only its part relating to relief
    on levies on social benefits counts, and only if not already in the rates. -/
def residualAdded (i : Intervention) (x : Instrument) (p : FiscalParts) (inRates : Bool) : Nat :=
  if i.isFiscalBenefit x && !inRates then p.reliefOnBenefitLevies else 0

/-- Annex I point 3.4: relief on levies on other forms of income never enters the calculation. -/
theorem otherIncome_irrelevant (i : Intervention) (x : Instrument) (p : FiscalParts) (b : Bool)
    (r : Nat) :
    residualAdded i x { p with reliefOnOtherIncome := r } b = residualAdded i x p b := rfl

/-- Annex I points 3.1 and 3.4 with Art. 2(e) of Regulation 458/2007: a tax break promoting
    private insurance adds nothing, whatever relief it gives on benefits. -/
theorem promotional_excluded (i : Intervention) (s : Scheme) (q : Bool) (p : FiscalParts)
    (b : Bool) : residualAdded i (.taxBreak s q true) p b = 0 := by
  cases q <;> simp [residualAdded, Intervention.isFiscalBenefit]

/-- Annex I point 3.1, recital 4: the restricted approach adds at most the residual part, so its
    result never exceeds the net benefits of Art. 2(f) of Regulation 458/2007, which add the
    whole fiscal benefit. -/
theorem restricted_le_broad (b : BenefitAmounts) (p : FiscalParts) (i : Intervention)
    (x : Instrument) (inRates : Bool) (n m : Nat)
    (hn : ({ b with fiscal := residualAdded i x p inRates } : BenefitAmounts).net = some n)
    (hm : ({ b with fiscal := p.reliefOnBenefitLevies + p.reliefOnOtherIncome } :
      BenefitAmounts).net = some m) : n ≤ m := by
  have hr : residualAdded i x p inRates ≤ p.reliefOnBenefitLevies + p.reliefOnOtherIncome := by
    unfold residualAdded; split <;> omega
  simp only [BenefitAmounts.net] at hn hm
  split at hn
  · split at hm
    · have e1 := (Option.some.inj hn).symm
      have e2 := (Option.some.inj hm).symm
      omega
    · contradiction
  · contradiction

/-! ## Classification (Art. 2(2), Annex II) -/

/-- Annex II point 1: the nine rows, by means test (`mt`) and form of payment. Benefits in kind
    have no row of their own; they appear only in the two means-test rows and the total. -/
inductive Row where
  | total
  | benefits (mt : Bool)
  | cash (mt : Bool)
  | periodic (mt : Bool)
  | lumpSum (mt : Bool)
  deriving DecidableEq, Repr

/-- Annex II point 1: the rows in the order of the text. -/
def Row.all : List Row :=
  [.total, .benefits false, .cash false, .periodic false, .lumpSum false,
   .benefits true, .cash true, .periodic true, .lumpSum true]

/-- Annex II point 1: nine distinct rows, every row listed. -/
theorem Row.nine : Row.all.length = 9 ∧ Row.all.Nodup ∧ ∀ r : Row, r ∈ Row.all := by
  refine ⟨by decide, by decide, ?_⟩
  intro r
  cases r with
  | total => decide
  | benefits m => cases m <;> decide
  | cash m => cases m <;> decide
  | periodic m => cases m <;> decide
  | lumpSum m => cases m <;> decide

/-- Annex II point 1: whether a benefit, means-tested or not and of a given form, enters a row. -/
def Row.selects : Row → Bool → BenefitForm → Bool
  | .total, _, _ => true
  | .benefits m, mt, _ => mt == m
  | .cash m, mt, f => mt == m && f != .inKind
  | .periodic m, mt, f => mt == m && f == .periodicCash
  | .lumpSum m, mt, f => mt == m && f == .lumpSum

/-- Annex II point 1: the rows a benefit enters. -/
def rowsOf (mt : Bool) (f : BenefitForm) : List Row := Row.all.filter (fun r => r.selects mt f)

/-- Annex II point 1: a cash benefit enters four rows, a benefit in kind two. -/
theorem rowsOf_count (mt : Bool) :
    (rowsOf mt .periodicCash).length = 4 ∧ (rowsOf mt .lumpSum).length = 4 ∧
      (rowsOf mt .inKind).length = 2 := by
  cases mt <;> decide

/-- Annex II point 2: the eight functions at the first level of the classification, in the
    order of the text (the risks of Art. 2(b) of Regulation 458/2007). -/
def functions : List Risk :=
  [.sicknessOrHealthCare, .disability, .oldAge, .survivors, .familyOrChildren, .unemployment,
   .housing, .socialExclusionNEC]

/-- Annex II point 2: eight distinct functions, every risk listed. -/
theorem functions_eight : functions.length = 8 ∧ functions.Nodup ∧ ∀ r : Risk, r ∈ functions := by
  refine ⟨by decide, by decide, ?_⟩
  intro r; cases r <;> decide

/-- Annex II points 1 and 2: net amounts in cents by function, means test and form. -/
abbrev Amounts := Risk → Bool → BenefitForm → Nat

/-- Annex II point 1: the value of a row for one function. -/
def Row.value (a : Amounts) (r : Risk) : Row → Nat
  | .total => a r false .periodicCash + a r false .lumpSum + a r false .inKind +
      (a r true .periodicCash + a r true .lumpSum + a r true .inKind)
  | .benefits m => a r m .periodicCash + a r m .lumpSum + a r m .inKind
  | .cash m => a r m .periodicCash + a r m .lumpSum
  | .periodic m => a r m .periodicCash
  | .lumpSum m => a r m .lumpSum

/-- Annex II point 2: the value of a row over all functions. -/
def Row.allFunctions (a : Amounts) (row : Row) : Nat :=
  (functions.map (fun r => row.value a r)).sum

/-- Annex II point 1: the periodic and lump sum rows add up to the cash row, and the two
    means-test rows to the total, for each function. -/
theorem rows_add (a : Amounts) (r : Risk) (m : Bool) :
    Row.value a r (.cash m) = Row.value a r (.periodic m) + Row.value a r (.lumpSum m) ∧
      Row.value a r .total = Row.value a r (.benefits false) + Row.value a r (.benefits true) :=
  ⟨rfl, rfl⟩

/-- Annex II point 1: the cash row falls short of the benefits row by exactly the benefits in
    kind, which have no row of their own. -/
theorem inKind_residual_row (a : Amounts) (r : Risk) (m : Bool) :
    Row.value a r (.benefits m) = Row.value a r (.cash m) + a r m .inKind := rfl

/-! ## Dissemination (Art. 2(3), Annex III) -/

/-- Annex III point 1: what Eurostat publishes by Member State. -/
inductive Output where
  | totalNet | liableShare | byFunction | meansTestSplit | other (code : Nat)
  deriving DecidableEq, Repr

/-- Annex III point 1: the minimum content ("at least"). -/
def minimumOutputs : List Output := [.totalNet, .liableShare, .byFunction, .meansTestSplit]

/-- Annex III point 1: a Eurostat publication for a Member State covers the four minimum
    outputs, and every output is aggregated across schemes. -/
def eurostatPublicationValid (outputs : List (Output × SchemeLevel)) : Bool :=
  minimumOutputs.all (fun o => outputs.any (fun p => p.1 == o)) &&
    outputs.all (fun p => p.2 == .group)

/-- Annex III point 1: one output by scheme makes the publication invalid. -/
theorem eurostat_no_scheme (outputs : List (Output × SchemeLevel)) (o : Output)
    (h : (o, SchemeLevel.single) ∈ outputs) : eurostatPublicationValid outputs = false := by
  apply Bool.eq_false_iff.mpr
  intro hv
  simp only [eurostatPublicationValid, Bool.and_eq_true, List.all_eq_true] at hv
  have := hv.2 _ h
  simp at this

/-- Annex III point 1: the proportion of benefits liable to taxes or social contributions, in
    basis points of gross benefits, rounded down. One pair `(gross, liable)` per benefit;
    liability is an input. No proportion exists for zero gross benefits. -/
def liableShareBp (items : List (Nat × Bool)) : Option Nat :=
  let total := (items.map Prod.fst).sum
  let liable := ((items.filter (·.2)).map Prod.fst).sum
  if total > 0 then some (liable * fullRate / total) else none

/-- Annex III point 1: liable benefits are part of all benefits. -/
theorem liable_le_total (items : List (Nat × Bool)) :
    ((items.filter (·.2)).map Prod.fst).sum ≤ (items.map Prod.fst).sum := by
  induction items with
  | nil => simp
  | cons p ps ih =>
    cases hp : p.2 <;> simp [hp] <;> omega

/-- Annex III point 1: the proportion never exceeds 100 %. -/
theorem liableShare_le (items : List (Nat × Bool)) (s : Nat) (h : liableShareBp items = some s) :
    s ≤ fullRate := by
  have hle := liable_le_total items
  unfold liableShareBp at h
  simp only at h
  split at h
  · have hs := (Option.some.inj h).symm
    rw [hs]
    exact Nat.div_le_of_le_mul (Nat.mul_le_mul_right _ hle)
  · contradiction

/-- Annex III point 2: who may ask Eurostat for detailed data by scheme and Member State. -/
inductive Requester where
  | specificUser (u : SpecificUser)
  | other
  deriving DecidableEq, Repr

/-- Annex III point 2: detail by scheme is disseminated on demand, and only to the three classes
    of specific users (national authorities compiling ESSPROS data, Commission departments and
    international institutions). -/
def detailSent (r : Requester) (requested : Bool) : Bool :=
  requested && r != .other

/-- Annex III points 1, 3 and 4: who publishes. -/
inductive Publisher where
  | eurostat
  | specificUser (u : SpecificUser)
  deriving DecidableEq, Repr

/-- Annex III points 1, 3 and 4: whether a publisher may publish at a level, given whether the
    Member State agreed to full dissemination and whether the aggregation complies with its
    dissemination rules. Eurostat publishes aggregated across schemes only (assumption: even
    with consent). Specific users publish by scheme only with consent; without it, only
    aggregations complying with the national rules. -/
def mayPublish : Publisher → SchemeLevel → (consent complies : Bool) → Bool
  | .eurostat, level, _, _ => level == .group
  | .specificUser _, .single, consent, _ => consent
  | .specificUser _, .group, consent, complies => consent || complies

/-- Annex III points 3 and 4: publication by scheme requires the Member State's agreement. -/
theorem scheme_needs_consent (u : SpecificUser) (c : Bool) :
    mayPublish (.specificUser u) .single false c = false := rfl

/-- Annex III points 3 and 4, compared with Regulation 458/2007, Annex I point 1.3: the specific
    users get more than the basic rule (`basicRepublication`) only with consent; without it they
    get at most the basic rule, and less if the aggregation breaks the national rules. -/
theorem widens_only_by_consent (u : SpecificUser) (level : SchemeLevel) (c : Bool) :
    mayPublish (.specificUser u) level false c = (basicRepublication level && c) := by
  cases level <;> cases c <;> rfl

/-- Annex III point 1: Eurostat never publishes by scheme, even when the Member State agrees,
    whereas a specific user then may. -/
theorem eurostat_vs_users (u : SpecificUser) (c : Bool) :
    mayPublish .eurostat .single true c = false ∧
      mayPublish (.specificUser u) .single true c = true := ⟨rfl, rfl⟩

end EuLaw.Statistics.ESSPROS.NetBenefitsLaunch
