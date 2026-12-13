import EuLawLean.Time.Reg1182_71

/-!
# Transparency Directive 89/105/EEC (pricing and reimbursement of medicinal products)

Council Directive 89/105/EEC of 21 December 1988 relating to the transparency of measures
regulating the pricing of medicinal products for human use and their inclusion in the scope of
national health insurance systems, ELI http://data.europa.eu/eli/dir/1989/105/oj.

Version used: the original text 31989L0105. The Directive was never amended and never
consolidated; CELLAR records no amending act or corrigendum.

## Checked figures and rules
* Art. 1(1): the Directive governs any national measure controlling the prices of medicinal
  products for human use or restricting the range of products covered by the national health
  insurance system. Art. 1(3): nothing in it permits marketing without a marketing authorisation.
* Art. 2(1): a price decision is adopted and communicated within 90 days of receipt of the
  application of the holder of a marketing authorisation. If the information is inadequate, the
  authorities notify the applicant forthwith and take their final decision within 90 days of
  receipt of the additional information (a new period, not a suspension). Without a decision in
  time, the applicant may market the product at the price proposed. Art. 2(2): a refusal states
  reasons based on objective and verifiable criteria and informs of remedies and time limits.
  Art. 2(3): a list of prices fixed is published at least once a year.
* Art. 3(1): the same 90 days (and 90 days from the additional information) for a price
  increase; in case of an exceptional number of applications the period may be extended once only
  for a further 60 days, notified before the expiry of the period; without a decision in time,
  the applicant may apply the increase in full. Art. 3(2): reasons and remedies for a refusal of
  the whole or part of the increase. Art. 3(3): annual list of increases granted.
* Art. 4(1): a price freeze on all products or on categories is reviewed at least once a year;
  within 90 days of the start of the review, the authorities announce increases or decreases.
  Art. 4(2): derogation from a freeze; reasoned decision within 90 days (90 days from additional
  information); one 60-day extension for an exceptional number of applications, notified before
  the expiry of the initial period; a granted derogation is published forthwith.
* Art. 5: profitability controls: method, range of target profit, criteria and maximum retention
  published and updated once a year or on significant changes; Arts. 2 to 4 apply to separate
  price controls on products excluded from the profit scheme, not to a price exceptionally fixed
  by the normal operation of the profit scheme.
* Art. 6(1): inclusion in a positive list decided and communicated within 90 days of receipt;
  extended for a further 90 days where the application may be made before the price is agreed
  under Art. 2 or where price and inclusion are decided in a single administrative procedure. If
  the information is inadequate, the time limit is suspended. Where an inclusion application may
  only be made after the price is agreed, the two procedures together may not exceed 180 days,
  extended in accordance with Art. 2 or suspended as above. Art. 6(2): reasons (with expert
  opinions if appropriate) and remedies for a non-inclusion. Art. 6(3): criteria published before
  the Art. 11(1) date. Art. 6(4): complete list with prices within one year of that date, updated
  at least once a year. Art. 6(5): exclusion of a product: reasons, communication with expert
  opinions, remedies. Art. 6(6): exclusion of a category: reasons and publication.
* Art. 7 (negative lists): Art. 7(1) category exclusion: reasons and publication; Art. 7(2)
  criteria before the Art. 11(1) date; Art. 7(3) individual exclusion: reasons, communication,
  remedies; Art. 7(4) list of excluded products within one year, updated at least every six months.
* Art. 8: criteria on therapeutic classification and on intra-group transfer prices communicated
  to the Commission before the Art. 11(1) date.
* Art. 11(1): transposition by 31 December 1989. Art. 11(2): national rules communicated before
  that date.

## Case law (operative parts read)
* C-245/03 Merck, Sharp & Dohme and C-296/03 GlaxoSmithKline (20 January 2005): the Art. 6(1)
  time limit is mandatory; the Directive does not impose automatic inclusion where it is exceeded
  (C-245/03, whose national law did provide it); a new
  decision after annulment is possible only within a reasonable time not exceeding the Art. 6(1)
  time limit (C-296/03).
* C-317/05 Pohl-Boskamp (26 October 2006): a manufacturer affected by a decision allowing
  coverage of certain products has a right to a reasoned decision mentioning remedies (Art. 6(2)).
* C-352/07 to C-356/07 etc. Menarini (2 April 2009): general price reductions are allowed under
  Art. 4(1), also more than once a year; Art. 4(2) derogations must be possible against freezes and
  reductions.
* C-471/07 AGIM (14 January 2010): the Member States set the review criteria; Art. 4(1) is not
  directly effective.
* C-691/13 Les Laboratoires Servier (26 February 2015): Art. 6(2) applies to a reinstatement that
  limits reimbursement to a category of patients.
* C-271/14 LFB Biomédicaments (16 April 2015): Art. 6(5) applies to a decision restricting the
  conditions of reimbursement or reducing the level of coverage.
* C-20/22 Sanofi Belgium (22 December 2022): a measure controlling the prices of certain products
  on an individual basis is not a "price freeze" under Art. 4(1).

## Assumptions
* Periods of days run under Reg 1182/71 (`Reg1182_71.periodEnd`): the day of receipt does not
  count, and a period ending on a Saturday, Sunday or holiday ends on the next working day. The
  holidays are an input.
* Art. 6(1): the suspension runs from the notice of inadequacy to the receipt of the additional
  information; the suspended days are added to the period.
* Arts. 3(1) and 4(2): the 60-day extension extends the period running at the time (also the
  period from the receipt of additional information); it is valid if notified on or before the
  last day of that period. "Initial period" in Art. 4(2) is read in the same way.
* Art. 2(1), Art. 3(1): the tacit entitlement arises the day after the period ends if no decision
  was communicated by its end; a later decision does not remove it.
* Art. 6(1), second subparagraph: the overall time is the sum of the two procedures (receipt to
  decision in each); the gap between them is not counted. "Extended in accordance with Art. 2"
  adds the days from the price application to the receipt of the additional information.
* Art. 4(1): "at least once a year" means each review starts no later than 12 months after the
  start of the freeze or of the previous review (`Date.addMonths`).
* Arts. 6(3), 7(2), 8, 11(2): "before the date" is strictly before 31 December 1989; "within one
  year of" that date ends on 31 December 1990.
* C-296/03: the reasonable time for a new decision after annulment is counted from the annulment
  and is bounded by the Art. 6(1) period; whether a new decision is possible at all is national law.
* Statements of reasons, expert opinions, remedies and publication are Boolean inputs.

Arts. 9 and 10, the definition of Art. 1(2), the triggers of Arts. 5, 7 and 8 and the case law
on positive lists and remedies (C-424/99, C-229/00) are in `MedicinePricingProcedure`.
-/

namespace EuLaw.Health.MedicinePricing

open EuLaw.Time EuLaw.Time.Reg1182_71

/-! ## Art. 1: scope -/

/-- Art. 1(1): a national measure, laid down by law, regulation or administrative action. -/
structure NationalMeasure where
  /-- It concerns medicinal products for human use (Art. 1(1) and (2)). -/
  humanUse : Bool
  /-- It controls the prices of medicinal products. -/
  controlsPrices : Bool
  /-- It restricts the range of products covered by the national health insurance system. -/
  restrictsCoverage : Bool
  deriving DecidableEq, Repr

/-- Art. 1(1): the measure must comply with the Directive. -/
def inScope (m : NationalMeasure) : Bool :=
  m.humanUse && (m.controlsPrices || m.restrictsCoverage)

/-- Art. 1(3): the Directive never permits marketing without a marketing authorisation, whatever
    the price clearance (express or tacit under Art. 2(1)). -/
def mayMarket (hasMA priceCleared : Bool) : Bool := hasMA && priceCleared

/-- Art. 1(3): no marketing without an authorisation, even after a tacit price approval. -/
theorem no_marketing_without_MA (c : Bool) : mayMarket false c = false := rfl

/-! ## Arts. 2, 3, 4(2) and 6(1): time-limited procedures -/

/-- Arts. 2(1), 3(1), 4(2) and 6(1): the time-limited procedures of the Directive. -/
inductive Procedure where
  /-- Art. 2(1): approval of the price before marketing. -/
  | price
  /-- Art. 3(1): approval of a price increase. -/
  | increase
  /-- Art. 4(2): derogation from a price freeze. -/
  | derogation
  /-- Art. 6(1), first subparagraph, first sentence: inclusion in the positive list. -/
  | inclusion
  /-- Art. 6(1), first subparagraph, second sentence: inclusion applied for before the price is
      agreed, or price and inclusion decided in a single administrative procedure. -/
  | inclusionCombined
  deriving DecidableEq, Repr

/-- Arts. 2(1), 3(1), 4(2) and 6(1): days of the time limit before any extension (90, or
    90 + 90 for Art. 6(1), second sentence). -/
def Procedure.baseDays : Procedure → Nat
  | .inclusionCombined => 180
  | _ => 90

/-- Arts. 3(1) and 4(2), second subparagraphs: only these periods may be extended once by
    60 days for an exceptional number of applications. -/
def Procedure.mayExtend : Procedure → Bool
  | .increase | .derogation => true
  | _ => false

/-- Arts. 2(1), 3(1) and 4(2): with inadequate information the decision is due within 90 days of
    receipt of the additional information (`true`); Art. 6(1): the time limit is suspended
    (`false`). -/
def Procedure.restarts : Procedure → Bool
  | .price | .increase | .derogation => true
  | .inclusion | .inclusionCombined => false

/-- Arts. 2(1), 3(1), 4(2) and 6(1): the history of one application. -/
structure File where
  /-- Receipt of the application by the competent authorities. -/
  received : Date
  /-- Inadequate information: the date of the notice of the additional information required and
      the date of its receipt; `none` if the information was adequate. -/
  info : Option (Date × Date) := none
  /-- Arts. 3(1) and 4(2): the date the applicant was notified of a 60-day extension, if any. -/
  extensionNotice : Option Date := none
  deriving DecidableEq, Repr

/-- Helper for Arts. 2(1), 3(1), 4(2) and 6(1): day number at whose end a period of `n` days of
    procedure `p` expires for file `f` (Reg 1182/71 Art. 3). With a restart the period runs from
    the receipt of the additional information; with an Art. 6(1) suspension the days between the
    notice and the receipt are added. -/
def endWith (hol : List Date) (p : Procedure) (f : File) (n : Nat) : Nat :=
  match f.info with
  | none => periodEnd hol f.received (.days n)
  | some (asked, answered) =>
    if p.restarts then periodEnd hol answered (.days n)
    else periodEnd hol f.received (.days (n + (answered.toDays - asked.toDays)))

/-- Arts. 2(1), 3(1), 4(2) and 6(1): end of the period before any extension. -/
def baseEnd (hol : List Date) (p : Procedure) (f : File) : Nat :=
  endWith hol p f p.baseDays

/-- Arts. 3(1) and 4(2), second subparagraphs: 60 days if the procedure may be extended and the
    applicant was notified of the extension before the expiry of the period. -/
def extensionDays (hol : List Date) (p : Procedure) (f : File) : Nat :=
  if p.mayExtend then
    match f.extensionNotice with
    | some d => if d.toDays ≤ baseEnd hol p f then 60 else 0
    | none => 0
  else 0

/-- Arts. 2(1), 3(1), 4(2) and 6(1): day number by whose end the decision must be adopted and
    communicated to the applicant. -/
def deadline (hol : List Date) (p : Procedure) (f : File) : Nat :=
  endWith hol p f (p.baseDays + extensionDays hol p f)

/-- Arts. 2(1), 3(1), 4(2) and 6(1): the same, as a date. -/
def deadlineDate (hol : List Date) (p : Procedure) (f : File) : Date :=
  Date.ofDays (deadline hol p f)

/-- Arts. 2(1), 3(1), 4(2), 6(1): a decision communicated on `c` is in time. C-245/03 and
    C-296/03: the Art. 6(1) time limit is mandatory. -/
def timely (hol : List Date) (p : Procedure) (f : File) (c : Date) : Bool :=
  decide (c.toDays ≤ deadline hol p f)

/-- Art. 2(1) and Art. 3(1): what the applicant may do without a decision in time. -/
inductive SilenceEffect where
  /-- Art. 2(1), last sentence: market the product at the price proposed. -/
  | marketAtProposedPrice
  /-- Art. 3(1), third subparagraph: apply in full the price increase requested. -/
  | applyIncreaseInFull
  /-- Arts. 4(2) and 6(1): no tacit effect under the Directive (C-245/03: the Directive does not
      impose automatic inclusion; a national rule providing it is outside the model). -/
  | noTacitEffect
  deriving DecidableEq, Repr

/-- Arts. 2(1), 3(1), 4(2) and 6(1): the tacit effect attached to each procedure. -/
def Procedure.silenceEffect : Procedure → SilenceEffect
  | .price => .marketAtProposedPrice
  | .increase => .applyIncreaseInFull
  | _ => .noTacitEffect

/-- Art. 2(1), last sentence, and Art. 3(1), third subparagraph: the effect on day `asOf` of the
    absence of a decision within the period; `communicated` is the date of the decision, if any. -/
def silenceEffectOn (hol : List Date) (p : Procedure) (f : File) (communicated : Option Date)
    (asOf : Date) : SilenceEffect :=
  let missed := match communicated with
    | none => true
    | some c => !timely hol p f c
  if missed && decide (deadline hol p f < asOf.toDays) then p.silenceEffect else .noTacitEffect

/-! ### Theorems on the periods -/

/-- Helper for Arts. 2(1) and 6(1): shape of a period of at least two days (Reg 1182/71 Art. 3(5)). -/
theorem periodEnd_days_two (hol : List Date) (e : Date) {n : Nat} (h : 2 ≤ n) :
    periodEnd hol e (.days n) =
      max (nextWorkingDay hol (e.toDays + n)) (secondWorkingDay hol e) := by
  have hc : (Period.days n).twoDaysOrMore = true := decide_eq_true h
  unfold periodEnd
  rw [hc]
  rfl

/-- Helper for Arts. 2(1) and 6(1): shape of a period shorter than two days. -/
theorem periodEnd_days_lt_two (hol : List Date) (e : Date) {n : Nat} (h : n < 2) :
    periodEnd hol e (.days n) = nextWorkingDay hol (e.toDays + n) := by
  have hc : (Period.days n).twoDaysOrMore = false := decide_eq_false (by omega)
  unfold periodEnd
  rw [hc]
  rfl

/-- Helper for Arts. 3(1), 4(2) and 6(1): a longer period never ends earlier. -/
theorem periodEnd_days_le (hol : List Date) (e : Date) {a b : Nat} (h : a ≤ b) :
    periodEnd hol e (.days a) ≤ periodEnd hol e (.days b) := by
  have h1 := nextWorkingDay_mono hol (show e.toDays + a ≤ e.toDays + b by omega)
  by_cases ha : 2 ≤ a
  · rw [periodEnd_days_two hol e ha, periodEnd_days_two hol e (by omega)]
    omega
  · rw [periodEnd_days_lt_two hol e (by omega)]
    by_cases hb : 2 ≤ b
    · rw [periodEnd_days_two hol e hb]
      omega
    · rw [periodEnd_days_lt_two hol e (by omega)]
      exact h1

/-- Helper for Arts. 2(1), 3(1), 4(2) and 6(1): with the same rule on inadequate information, more
    days never give an earlier end. -/
theorem endWith_le (hol : List Date) {p q : Procedure} (f : File) (hpq : p.restarts = q.restarts)
    {m n : Nat} (h : m ≤ n) : endWith hol p f m ≤ endWith hol q f n := by
  unfold endWith
  cases f.info with
  | none => exact periodEnd_days_le hol _ h
  | some x =>
    obtain ⟨a, b⟩ := x
    dsimp only
    rw [hpq]
    cases q.restarts
    · exact periodEnd_days_le hol _ (by omega)
    · exact periodEnd_days_le hol _ h

/-- Helper for Arts. 2(1) and 6(1): no extension for procedures that cannot be extended. -/
theorem extensionDays_eq_zero (hol : List Date) (p : Procedure) (f : File)
    (h : p.mayExtend = false) : extensionDays hol p f = 0 := by
  simp [extensionDays, h]

/-- Arts. 3(1) and 4(2): the extension is at most 60 days. -/
theorem extensionDays_le (hol : List Date) (p : Procedure) (f : File) :
    extensionDays hol p f ≤ 60 := by
  unfold extensionDays
  split
  · split
    · split <;> omega
    · omega
  · omega

/-- Arts. 3(1) and 4(2): an extension never shortens the period. -/
theorem baseEnd_le_deadline (hol : List Date) (p : Procedure) (f : File) :
    baseEnd hol p f ≤ deadline hol p f :=
  endWith_le hol f rfl (Nat.le_add_right _ _)

/-- Art. 6(1), first subparagraph: the 90 + 90 days of a combined procedure never end before the
    90 days of a stand-alone inclusion, for the same application and suspension. -/
theorem inclusion_le_combined (hol : List Date) (f : File) :
    deadline hol .inclusion f ≤ deadline hol .inclusionCombined f := by
  unfold deadline
  rw [extensionDays_eq_zero hol .inclusion f rfl, extensionDays_eq_zero hol .inclusionCombined f rfl]
  exact endWith_le hol f rfl (by decide)

/-- Arts. 2(1) and 6(1): with adequate information, the combined 180-day period never ends before
    the 90-day price period running from the same receipt. -/
theorem price_le_combined_of_adequate (hol : List Date) (f : File) (hf : f.info = none) :
    deadline hol .price f ≤ deadline hol .inclusionCombined f := by
  unfold deadline
  rw [extensionDays_eq_zero hol .price f rfl, extensionDays_eq_zero hol .inclusionCombined f rfl]
  unfold endWith
  rw [hf]
  exact periodEnd_days_le hol _ (by decide)

/-- Arts. 2(1) and 6(1): with inadequate information, the combined period (suspended) never ends
    before the price period (restarted), if the notice came within the first 90 days and the
    holidays leave a working day in the 88 days after the additional information arrives.
    The `lateNotice` test shows that the first condition is needed. -/
theorem price_le_combined (hol : List Date) (f : File) {asked answered : Date}
    (hf : f.info = some (asked, answered)) (hasked : asked.toDays ≤ f.received.toDays + 90)
    (hw : nextWorkingDay hol (answered.toDays + 1) + 1 ≤ answered.toDays + 90) :
    deadline hol .price f ≤ deadline hol .inclusionCombined f := by
  have e1 : deadline hol .price f = periodEnd hol answered (.days 90) := by
    rw [deadline, extensionDays_eq_zero hol .price f rfl]
    unfold endWith
    rw [hf]
    rfl
  have e2 : deadline hol .inclusionCombined f =
      periodEnd hol f.received (.days (180 + (answered.toDays - asked.toDays))) := by
    rw [deadline, extensionDays_eq_zero hol .inclusionCombined f rfl]
    unfold endWith
    rw [hf]
    rfl
  rw [e1, e2, periodEnd_days_two hol _ (by omega), periodEnd_days_two hol _ (by omega)]
  unfold secondWorkingDay
  have h1 := nextWorkingDay_mono hol
    (show answered.toDays + 90 ≤ f.received.toDays + (180 + (answered.toDays - asked.toDays)) by
      omega)
  have h2 := nextWorkingDay_mono hol hw
  omega

/-- Art. 6(1): the combined period is the sum of the price and inclusion periods. -/
theorem combined_eq_sum :
    Procedure.baseDays .inclusionCombined =
      Procedure.baseDays .price + Procedure.baseDays .inclusion := rfl

/-- Arts. 2(1) and 6(1): every period lasts at least the number of days of the time limit. -/
theorem received_add_le_deadline (hol : List Date) (p : Procedure) (f : File) (hf : f.info = none) :
    f.received.toDays + p.baseDays ≤ deadline hol p f := by
  have h := baseEnd_le_deadline hol p f
  unfold baseEnd endWith at h
  rw [hf] at h
  exact Nat.le_trans (days_le_periodEnd hol f.received p.baseDays) h

/-- Art. 6(1), C-245/03: the Directive attaches no automatic inclusion to exceeding the inclusion
    time limit (the Belgian law in that case did provide it; such national rules are not
    modelled). -/
theorem inclusion_no_tacit (hol : List Date) {p : Procedure} (f : File) (c : Option Date) (asOf : Date)
    (hp : p = .inclusion ∨ p = .inclusionCombined) :
    silenceEffectOn hol p f c asOf = .noTacitEffect := by
  rcases hp with rfl | rfl <;> simp [silenceEffectOn, Procedure.silenceEffect]

/-- Art. 2(1): a decision communicated in time leaves no tacit entitlement. -/
theorem timely_no_tacit (hol : List Date) (p : Procedure) (f : File) (c asOf : Date)
    (h : timely hol p f c = true) : silenceEffectOn hol p f (some c) asOf = .noTacitEffect := by
  simp [silenceEffectOn, h]

/-- Art. 2(1), last sentence: without any decision, the day after the period the applicant may
    market the product at the price proposed. -/
theorem price_tacit (hol : List Date) (f : File) (asOf : Date)
    (h : deadline hol .price f < asOf.toDays) :
    silenceEffectOn hol .price f none asOf = .marketAtProposedPrice := by
  simp [silenceEffectOn, h, Procedure.silenceEffect]

/-! ## Art. 6(1), second subparagraph: price first, then inclusion -/

/-- Art. 6(1), second subparagraph: the two successive procedures, where an inclusion application
    may be made only after the price is agreed under Art. 2. -/
structure Sequential where
  /-- The Art. 2 price procedure. -/
  price : File
  /-- Communication of the price decision. -/
  priceDecision : Date
  /-- The Art. 6 inclusion procedure. -/
  inclusion : File
  /-- Communication of the inclusion decision. -/
  inclusionDecision : Date
  deriving DecidableEq, Repr

/-- Art. 6(1), second subparagraph: days taken by one procedure. -/
def stageDays (f : File) (decision : Date) : Nat := decision.toDays - f.received.toDays

/-- Art. 6(1), second subparagraph, "extended in accordance with Article 2": days from the price
    application to the receipt of the additional information. -/
def priceRestartDays (f : File) : Nat :=
  match f.info with
  | none => 0
  | some (_, answered) => answered.toDays - f.received.toDays

/-- Art. 6(1), first subparagraph, last sentence: days of suspension of the inclusion procedure. -/
def suspendedDays (f : File) : Nat :=
  match f.info with
  | none => 0
  | some (asked, answered) => answered.toDays - asked.toDays

/-- Art. 6(1), second subparagraph: the overall time allowed for the two procedures. -/
def overallAllowance (s : Sequential) : Nat :=
  180 + priceRestartDays s.price + suspendedDays s.inclusion

/-- Art. 6(1), second subparagraph: the two procedures together do not exceed the allowance. -/
def overallCompliant (s : Sequential) : Bool :=
  decide (stageDays s.price s.priceDecision + stageDays s.inclusion s.inclusionDecision ≤
    overallAllowance s)

/-- Art. 6(1), second subparagraph: the allowance is never below 180 days. -/
theorem allowance_ge (s : Sequential) : 180 ≤ overallAllowance s := by
  unfold overallAllowance
  omega

/-- Art. 6(1), second subparagraph: two procedures of at most 90 days each always comply. -/
theorem two_90_fit (s : Sequential) (h1 : stageDays s.price s.priceDecision ≤ 90)
    (h2 : stageDays s.inclusion s.inclusionDecision ≤ 90) : overallCompliant s = true := by
  have := allowance_ge s
  unfold overallCompliant
  exact decide_eq_true (by omega)

/-- Art. 6(1) as read in C-296/03, point 2: after annulment of a decision, a new decision may be
    adopted, where national law allows it, only within a reasonable time that does not exceed the
    Art. 6(1) time limit (counted from the annulment: assumption). -/
def readoptionPermitted (hol : List Date) (combined : Bool) (annulment newDecision : Date)
    (nationalLawAllows reasonable : Bool) : Bool :=
  nationalLawAllows && reasonable &&
    decide (newDecision.toDays ≤ periodEnd hol annulment (.days (if combined then 180 else 90)))

/-! ## Art. 4: price freezes -/

/-- Art. 4(1): the products covered by a general price measure. -/
inductive Coverage where
  /-- All medicinal products. -/
  | all
  /-- Certain categories of medicinal products. -/
  | categories
  /-- Certain products on an individual basis. -/
  | individual
  deriving DecidableEq, Repr

/-- Art. 4(1) as read in C-20/22: a measure controlling the prices of certain products on an
    individual basis is not a price freeze; C-352/07, point 1: general price reductions are also
    covered by Art. 4. -/
def art4Applies : Coverage → Bool
  | .individual => false
  | _ => true

/-- Art. 4(1): latest start of the next review, 12 months after the start of the freeze or of
    the previous review (assumption). -/
def reviewDue (previous : Date) : Date := previous.addMonths 12

/-- Art. 4(1): reviews `rs` (start dates, in order) after a freeze started on `start` are on time
    as of `asOf`. -/
def reviewsOnTime : Date → List Date → Date → Bool
  | prev, [], asOf => decide (asOf ≤ reviewDue prev)
  | prev, r :: rs, asOf =>
    decide (prev ≤ r) && decide (r ≤ reviewDue prev) && reviewsOnTime r rs asOf

/-- Art. 4(1): day number by whose end the price changes, if any, are announced (90 days from the
    start of the review). -/
def announcementDeadline (hol : List Date) (reviewStart : Date) : Nat :=
  periodEnd hol reviewStart (.days 90)

/-- Art. 4(2) as read in C-352/07, point 5: an undertaking concerned by a general freeze or
    reduction may always apply for a derogation. -/
def derogationAvailable (c : Coverage) : Bool := art4Applies c

/-! ## Art. 5: profitability controls -/

/-- Art. 5, first and second paragraphs: published information on a profit control system. -/
structure ProfitControlInfo where
  /-- Art. 5(a): method used to define profitability. -/
  method : Bool
  /-- Art. 5(b): range of target profit. -/
  range : Bool
  /-- Art. 5(c): criteria for target rates and retention above target. -/
  criteria : Bool
  /-- Art. 5(d): maximum percentage retained above target. -/
  maxRetention : Bool
  /-- Last update. -/
  lastUpdate : Date
  /-- A significant change occurred since the last update. -/
  changedSince : Bool
  deriving DecidableEq, Repr

/-- Art. 5, first and second paragraphs: points (a) to (d) published, updated once a year or on
    significant changes. -/
def art5Compliant (i : ProfitControlInfo) (asOf : Date) : Bool :=
  i.method && i.range && i.criteria && i.maxRetention &&
    decide (asOf ≤ i.lastUpdate.addMonths 12) && !i.changedSince

/-- Art. 5, last paragraph: how the price of a product is set where profits are controlled. -/
inductive PriceSetting where
  /-- A separate price control of a product excluded from the profit scheme. -/
  | separatePriceControl
  /-- A price exceptionally fixed by the normal operation of the profit scheme. -/
  | fixedByProfitScheme
  deriving DecidableEq, Repr

/-- Art. 5, last paragraph: whether Arts. 2 to 4 apply. -/
def arts2to4Apply : PriceSetting → Bool
  | .separatePriceControl => true
  | .fixedByProfitScheme => false

/-! ## Statements of reasons, remedies and publication -/

/-- Arts. 2(2), 3(2), 4(2), 6(2), 6(5), 6(6), 7(1) and 7(3): the decisions with formal duties. -/
inductive Decision where
  /-- Art. 2(2): refusal of the price proposed. -/
  | priceRefused
  /-- Art. 3(2): refusal of the whole or part of an increase. -/
  | increaseRefused
  /-- Art. 4(2): decision on a derogation, granted or not. -/
  | derogation (granted : Bool)
  /-- Art. 6(2): decision not to include a product. -/
  | nonInclusion
  /-- Art. 6(5): exclusion of a product from a positive list. -/
  | exclusion
  /-- Art. 6(6): exclusion of a category from a positive list. -/
  | categoryExclusion
  /-- Art. 7(1): exclusion of a category under a negative list. -/
  | negativeCategory
  /-- Art. 7(3): exclusion of an individual product under a negative list. -/
  | negativeIndividual
  deriving DecidableEq, Repr

/-- Arts. 2(2) to 7(3): the formal duties attached to a decision. -/
structure Duties where
  /-- Statement of reasons (on objective and verifiable criteria; Art. 4(2): reasoned decision). -/
  reasons : Bool
  /-- Expert opinions or recommendations relied on, if appropriate. -/
  experts : Bool
  /-- Communication to the applicant or person responsible. -/
  communicated : Bool
  /-- Information on remedies and time limits. -/
  remedies : Bool
  /-- Publication in an appropriate publication. -/
  published : Bool
  deriving DecidableEq, Repr

/-- Arts. 2(2), 3(2), 4(2), 6(2), 6(5), 6(6), 7(1) and 7(3): the duties of each decision. -/
def duties : Decision → Duties
  | .priceRefused => ⟨true, false, true, true, false⟩
  | .increaseRefused => ⟨true, false, true, true, false⟩
  | .derogation g => ⟨true, false, true, false, g⟩
  | .nonInclusion => ⟨true, true, true, true, false⟩
  | .exclusion => ⟨true, true, true, true, false⟩
  | .categoryExclusion => ⟨true, false, false, false, true⟩
  | .negativeCategory => ⟨true, false, false, false, true⟩
  | .negativeIndividual => ⟨true, true, true, true, false⟩

/-- Arts. 2(2) to 7(3): what a decision actually contained. -/
structure Notice where
  /-- It stated reasons on objective and verifiable criteria. -/
  reasons : Bool
  /-- It relied on expert opinions or recommendations. -/
  reliedOnExperts : Bool
  /-- It included or communicated those opinions. -/
  experts : Bool
  /-- It was communicated to the person concerned. -/
  communicated : Bool
  /-- It informed of remedies and time limits. -/
  remedies : Bool
  /-- It was published. -/
  published : Bool
  deriving DecidableEq, Repr

/-- Arts. 2(2) to 7(3): the decision meets its formal duties. -/
def complies (d : Decision) (n : Notice) : Bool :=
  let r := duties d
  (!r.reasons || n.reasons) && (!r.experts || !n.reliedOnExperts || n.experts) &&
    (!r.communicated || n.communicated) && (!r.remedies || n.remedies) &&
    (!r.published || n.published)

/-- Arts. 2(2) to 7(3): every decision covered must be reasoned. -/
theorem reasons_always (d : Decision) : (duties d).reasons = true := by
  cases d <;> rfl

/-- Arts. 2(2) to 7(3): a decision without reasons never complies. -/
theorem no_reasons_fails (d : Decision) (n : Notice) (h : n.reasons = false) :
    complies d n = false := by
  cases d <;> simp [complies, duties, h]

/-- Arts. 6(5) and 7(3): excluding a product carries the same duties under positive and negative
    lists; Arts. 6(6) and 7(1): likewise for categories. -/
theorem positive_negative_aligned :
    duties .exclusion = duties .negativeIndividual ∧
      duties .categoryExclusion = duties .negativeCategory := ⟨rfl, rfl⟩

/-- Art. 4(2): remedies information is not required for a derogation decision, unlike Art. 2(2). -/
theorem derogation_no_remedies (g : Bool) : (duties (.derogation g)).remedies = false := rfl

/-- Art. 6: changes to a positive list, as classified by the case law. -/
inductive ListChange where
  /-- Inclusion as applied for. -/
  | includeAsRequested
  /-- Inclusion or reinstatement limited to a category of patients (C-691/13). -/
  | includeRestricted
  /-- Refusal. -/
  | refuse
  /-- Removal of a product. -/
  | exclude
  /-- Restriction of the conditions of reimbursement or of the level of coverage (C-271/14). -/
  | restrictCoverage
  /-- Removal of a category. -/
  | excludeCategory
  /-- A decision allowing coverage of certain products, for a manufacturer affected by it
      (C-317/05, point 2). -/
  | coverageAffectingOthers
  deriving DecidableEq, Repr

/-- Art. 6(2), (5) and (6) as read in C-317/05, C-691/13 and C-271/14: the decision type, if any. -/
def classify : ListChange → Option Decision
  | .includeAsRequested => none
  | .includeRestricted => some .nonInclusion
  | .refuse => some .nonInclusion
  | .exclude => some .exclusion
  | .restrictCoverage => some .exclusion
  | .excludeCategory => some .categoryExclusion
  | .coverageAffectingOthers => some .nonInclusion

/-- Art. 6(2) and (5): every adverse change to an individual product requires remedies. -/
theorem adverse_individual_remedies (c : ListChange) (d : Decision) (h : classify c = some d)
    (hc : c ≠ .excludeCategory) : (duties d).remedies = true := by
  cases c <;> simp [classify] at h <;> first | (subst h; rfl) | exact absurd rfl hc

/-! ## Publication and communication duties -/

/-- Art. 11(1): transposition deadline, also "the date referred to in Article 11(1)". -/
def art11Date : Date := ⟨1989, 12, 31⟩

/-- Arts. 2(3), 3(3), 6(4) and 7(4): the periodic publications. -/
inductive Publication where
  /-- Art. 2(3): prices fixed. -/
  | pricesFixed
  /-- Art. 3(3): increases granted. -/
  | increasesGranted
  /-- Art. 6(4): complete positive list with prices. -/
  | positiveList
  /-- Art. 7(4): products excluded under a negative list. -/
  | negativeList
  deriving DecidableEq, Repr

/-- Arts. 2(3), 3(3), 6(4) and 7(4): maximum months between two publications. -/
def Publication.intervalMonths : Publication → Nat
  | .negativeList => 6
  | _ => 12

/-- Arts. 6(4) and 7(4): the first list is due within one year of the Art. 11(1) date. -/
def Publication.firstDue : Publication → Option Date
  | .positiveList | .negativeList => some (art11Date.addMonths 12)
  | _ => none

/-- Arts. 2(3), 3(3), 6(4) and 7(4): the publication is up to date on `asOf`. -/
def upToDate (p : Publication) (last asOf : Date) : Bool :=
  decide (asOf ≤ last.addMonths p.intervalMonths)

/-- Arts. 6(3), 7(2), 8(1), 8(2) and 11(2): the communications due before the Art. 11(1) date. -/
inductive Communication where
  /-- Art. 6(3): criteria for inclusion. -/
  | inclusionCriteria
  /-- Art. 7(2): criteria for exclusion. -/
  | exclusionCriteria
  /-- Art. 8(1): therapeutic classification criteria. -/
  | therapeuticClassification
  /-- Art. 8(2): criteria on intra-group transfer prices. -/
  | transferPricing
  /-- Art. 11(2): national laws on pricing, profitability and coverage. -/
  | nationalRules
  deriving DecidableEq, Repr

/-- Arts. 6(3), 7(2), 8 and 11(2): communicated in time (strictly before 31 December 1989). -/
def communicatedInTime (_c : Communication) (d : Date) : Bool := decide (d < art11Date)

/-- Art. 12 of 31989L0105: the act is addressed to the Member States, which are bound by it;
    individuals are reached through the national measures. -/
def art12Addressees : List String := ["Member States"]

end EuLaw.Health.MedicinePricing
