import EuLawLean.Time.Reg1182_71
import EuLawLean.Health.Regime

/-!
# Marketing authorisation: procedure time limits, validity, renewal, sunset clause

## Centralised procedure time limits

* https://eur-lex.europa.eu/eli/reg/2004/726/2022-01-28/eng
* https://eur-lex.europa.eu/eli/reg/2026/2648/oj/eng (prospective)
* https://eur-lex.europa.eu/eli/reg/1971/1182/oj/eng

Old law, Regulation 726/2004 (consolidated 02004R0726-20220128):
* Art. 6(3): the CHMP opinion is given within 210 days after receipt of a valid application;
  the clock stops while the applicant answers questions or prepares explanations (Art. 7(c)).
  Art. 14(9): accelerated assessment, 150 days.
* Art. 9(2): re-examination: request within 15 days of receipt of the opinion, grounds within
  60 days, re-examination within 60 days of the grounds.
* Art. 9(3): the final opinion is sent to the Commission within 15 days of adoption.
* Art. 10(1): draft decision within 15 days of receipt of the opinion; Art. 10(3)(b): Member
  States have 22 days for written observations in the Standing Committee; Art. 10(2): final
  decision within 15 days of the Standing Committee's opinion. Total 15 + 15 + 22 + 15 =
  67 days from the opinion: this is the "67 days" usually quoted for the Commission phase.

New law, Regulation 2026/2648 (from 24 December 2028):
* Art. 7(6): CHMP opinion within 180 days of receipt of a valid application (150 days for
  accelerated assessment); Art. 11(2): termination if data are not mature within 90 days.
* Art. 13(2): re-examination request within 12 days, grounds within 60 days, re-examination
  within 60 days. Art. 13(3): transmission within 12 days.
* Art. 14(1) and (2): draft decision within 12 days, final decision within 12 days of the
  Standing Committee's opinion. The Regulation sets no fixed period for the Standing Committee
  (Art. 179 refers to the examination procedure of Regulation 182/2011): it is a parameter.

The calendar-day estimates assume immediate delivery and no referral or re-examination.
In particular, 67 days assumes the committee opinion is obtained at the close of the ordinary
observations window. Art. 10(3)(b) permits a shorter window and Art. 10(4) requires suspension
and referral if the Commission finds the specified new questions in the written observations.
The event-based deadlines below use Art. 3 of Regulation 1182/71 including non-working days.

## Validity and renewal

Old law: Dir 2001/83 Art. 24 and Reg 726/2004 Art. 14: an MA is valid for five years; it may
be renewed on a re-evaluation of the benefit-risk balance, with the renewal file submitted at
least 9 months before expiry; once renewed it is valid for an unlimited period, unless the
authority decides, on justified pharmacovigilance grounds, on one additional five-year renewal.

New law: Dir 2026/2649 Art. 49 and Reg 2026/2648 Art. 18: an MA is valid for an unlimited
period, unless limited to five years on safety grounds when granted (and, nationally, MAs under
exceptional circumstances, Dir Art. 48(1)); the renewal application is due at least nine months
before expiry; once renewed the MA is unlimited. Dir Art. 221(7) and Reg Art. 186(4): renewals of
older MAs expiring after 24 December 2028 follow these new procedures.

Not modelled: conditional MAs (one year renewable, Reg 726/2004 Art. 14-a; new Art. 20) and
temporary emergency MAs (new Arts. 31 to 39).

## Sunset clause

Old law: Dir 2001/83 Art. 24(4) and (5), Reg 726/2004 Art. 14(4) and (5): an MA ceases to be
valid if the product is not actually placed on the market within three years of the grant, or
if a product once placed on the market is no longer actually present for three consecutive
years. Art. 24(6) and Art. 14(6): exemptions may be granted in exceptional circumstances on
public health grounds.

New law: neither Directive 2026/2649 nor Regulation 2026/2648 contains a sunset clause; it is
replaced by supply obligations (Dir Art. 59, Reg Arts. 120 to 140).
-/

namespace EuLaw.Health.Authorisation

open EuLaw.Time EuLaw.Health

/-! ## Time limits -/

/-- Days for the CHMP opinion (old Art. 6(3) and 14(9); new Art. 7(6)). -/
def chmpDays : Regime → Bool → Nat
  | .old, false => 210
  | .old, true => 150
  | .new, false => 180
  | .new, true => 150

/-- Latest date of the CHMP opinion: valid application received on `start`, `clockStop` days
    of clock stop, accelerated assessment or not. -/
def chmpDeadline (r : Regime) (start : Date) (clockStop : Nat) (accelerated : Bool) : Date :=
  start.addDays (chmpDays r accelerated + clockStop)

/-- Commission phase, in days from the CHMP opinion: old law 15 + 15 + 22 + 15; new law
    12 + 12 + Standing Committee + 12. -/
def commissionDays : Regime → (standingCommittee : Nat) → Nat
  | .old, _ => 15 + 15 + 22 + 15
  | .new, sc => 12 + 12 + sc + 12

/-- Illustrative calendar-day timetable after the final CHMP opinion (Art. 9(3), Art. 10,
    new Art. 13(3), Art. 14). For a binding period use the actual event in Stage.due. -/
def standardDecisionEstimate (r : Regime) (opinion : Date) (standingCommittee : Nat) : Date :=
  opinion.addDays (commissionDays r standingCommittee)

/-- The "67 days" of the old Commission phase. -/
theorem commissionDays_old (sc : Nat) : commissionDays .old sc = 67 := rfl

/-- Art. 6(3), Art. 9(3), Art. 10. Standard timetable with the assumptions above. -/
theorem total_old (clockStop : Nat) :
    chmpDays .old false + clockStop + commissionDays .old 0 = 277 + clockStop := by
  simp [chmpDays, commissionDays]; omega

/-- Art. 6(3), Art. 9(3), Art. 10 and new Art. 7(6), Art. 13(3), Art. 14. The new
    estimate is shorter than the standard old estimate for fewer than 61 committee days. -/
theorem new_shorter (sc : Nat) (h : sc < 61) (acc : Bool) :
    chmpDays .new acc + commissionDays .new sc < chmpDays .old false + commissionDays .old 0 := by
  cases acc <;> simp [chmpDays, commissionDays] <;> omega

/-- Accelerated assessment never takes longer than the standard one. -/
theorem accelerated_le (r : Regime) : chmpDays r true ≤ chmpDays r false := by
  cases r <;> decide

/-! ## Deadlines triggered by an actual event -/

open EuLaw.Time.Reg1182_71

/-- Art. 9(2)-(3) and Art. 10(1)-(2) of Regulation 726/2004, Art. 13(2)-(3) and
    Art. 14(1)-(2) of Regulation 2026/2648. Notice, transmission, draft and final decision
    use the same number of days in each regime, each with its own starting event. -/
def proceduralDays : Regime → Nat
  | .old => 15
  | .new => 12

/-- Art. 9(2) and Art. 13(2). Both the written request and its grounds run from receipt
    of the initial opinion. The committee's own 60 days run from receipt of the grounds.
    Dates here record receipt, with same-day delivery assumed for the applicant's filings. -/
structure ReExamination where
  opinion : Date
  notice : Date
  grounds : Date
  deriving Repr

/-- Art. 9(2) and Art. 13(2). Check the order and both inclusive filing limits.
    The applicable public holidays are supplied by the caller (Regulation 1182/71, Art. 3). -/
def ReExamination.inTime (x : ReExamination) (r : Regime) (hol : List Date) : Bool :=
  decide (x.opinion ≤ x.notice ∧ x.notice ≤ x.grounds ∧
    x.notice.toDays ≤ periodEnd hol x.opinion (.days (proceduralDays r)) ∧
    x.grounds.toDays ≤ periodEnd hol x.opinion (.days 60))

/-- Art. 9(2) and Art. 13(2). No committee deadline is inferred from a late request. -/
def ReExamination.reviewDue (x : ReExamination) (r : Regime) (hol : List Date) : Option Date :=
  if x.inTime r hol then some (periodEndDate hol x.grounds (.days 60)) else none

/-- Art. 9(2) and Art. 13(2). A timely notice cannot restart the applicant's 60 days. -/
theorem late_grounds (x : ReExamination) (r : Regime) (hol : List Date)
    (late : periodEnd hol x.opinion (.days 60) < x.grounds.toDays) :
    x.reviewDue r hol = none := by
  simp [ReExamination.reviewDue, ReExamination.inTime, Nat.not_le.mpr late]

/-- Art. 9(2) and Art. 13(2). For the same receipts and holidays, meeting the new notice
    period also meets the old one. -/
theorem new_inTime_implies_old (x : ReExamination) (hol : List Date)
    (h : x.inTime .new hol = true) : x.inTime .old hol = true := by
  have hn : nextWorkingDay hol (x.opinion.toDays + 12) ≤
      nextWorkingDay hol (x.opinion.toDays + 15) := nextWorkingDay_mono hol (by omega)
  simp only [ReExamination.inTime, decide_eq_true_eq] at h ⊢
  refine ⟨h.1, h.2.1, Nat.le_trans h.2.2.1 ?_, h.2.2.2⟩
  change max (nextWorkingDay hol (x.opinion.toDays + 12)) (secondWorkingDay hol x.opinion) ≤
    max (nextWorkingDay hol (x.opinion.toDays + 15)) (secondWorkingDay hol x.opinion)
  omega

/-- Art. 10(3)(b) of Regulation 726/2004. The Chairman may shorten the 22-day window
    for an urgent decision. Only exceptional circumstances allow fewer than five days.
    This checks a proposed positive whole-day window, not the merits of the urgency. -/
def observationWindowAllowed (days : Nat) (urgent exceptional : Bool) : Bool :=
  days == 22 || (urgent && decide (0 < days ∧ days < 22) && (decide (5 ≤ days) || exceptional))

/-- Art. 10(3)(b). A sub-five-day window requires both urgency and exceptional circumstances. -/
theorem short_window_exceptional {days : Nat} {urgent exceptional : Bool}
    (h : observationWindowAllowed days urgent exceptional = true) (hs : days < 5) :
    urgent = true ∧ exceptional = true := by
  simp [observationWindowAllowed, Nat.not_le.mpr hs, Nat.ne_of_lt (show days < 22 by omega)] at h
  exact ⟨h.1.1, h.2⟩

/-- Art. 9(3), Art. 10(1)-(4) and new Art. 13(3), Art. 14(1)-(3).
    The event supplied must be the current one. A referral displaces any earlier timetable.
    Under new Art. 14(3) the Agency's reply starts a fresh draft stage. Under old Art. 10(4)
    the procedure is suspended pending reconsideration. No duration is assumed for that gap. -/
inductive Stage where
  | transmission (finalOpinionAdopted : Date)
  | draft (opinionReceived : Date)
  | beforeCommitteeOpinion
  | referred
  | decision (standingCommitteeOpinionObtained : Date)
  deriving Repr

/-- Art. 9(3), Art. 10(1)-(4) and new Art. 13(3), Art. 14(1)-(3). Next transmission,
    draft or final decision deadline. The written observations period does not by itself
    determine when the Standing Committee's opinion is obtained. -/
def Stage.due (s : Stage) (r : Regime) (hol : List Date) : Option Date :=
  match s with
  | .transmission d | .draft d | .decision d =>
    some (periodEndDate hol d (.days (proceduralDays r)))
  | .beforeCommitteeOpinion | .referred => none

/-- Art. 10(2) and Art. 14(2). A later Standing Committee opinion cannot bring the
    final deadline forward, even with weekends and public holidays (Art. 3, 1182/71). -/
theorem decision_due_mono (r : Regime) (hol : List Date) {a b d₁ d₂ : Date} (h : a ≤ b)
    (ha : (Stage.decision a).due r hol = some d₁)
    (hb : (Stage.decision b).due r hol = some d₂) : d₁ ≤ d₂ := by
  simp only [Stage.due, Option.some.injEq] at ha hb
  rw [← ha, ← hb]
  change (Date.ofDays _).toDays ≤ (Date.ofDays _).toDays
  simpa only [Date.toDays_ofDays] using
    (periodEnd_days_mono h hol (proceduralDays r))

/-! ## Validity and renewal -/

/-- Outcome of a renewal decision. -/
inductive Renewal where
  /-- Valid for an unlimited period. -/
  | unlimited
  /-- Old law only: one additional five-year renewal on pharmacovigilance grounds. -/
  | fiveYears
  deriving DecidableEq, Repr

/-- Lifecycle facts of an MA. -/
structure MA where
  granted : Date
  /-- Regime of the grant decision. -/
  regime : Regime
  /-- New law: validity limited to five years when granted (Art. 18(2), Art. 49(1)). -/
  limitedToFive : Bool := false
  /-- Renewal decisions, in order, with the date the renewal application was submitted. -/
  renewals : List (Date × Renewal) := []
  deriving Repr

/-- The renewal application for a period ending on `expiry` is in time: at least nine months
    before (Dir Art. 24(2), Reg 726 Art. 14(2); new Dir Art. 49(2), Reg Art. 18(2)). -/
def renewalInTime (submitted expiry : Date) : Bool := decide (submitted.addMonths 9 ≤ expiry)

/-- Expiry of the MA after the renewals (`none`: unlimited validity), and whether the history is
    lawful (each application in time; at most one additional five-year renewal; no five-year
    renewal decided under the new law). -/
def expiryAux (expiry : Date) (extraUsed : Bool) : List (Date × Renewal) → Option Date × Bool
  | [] => (some expiry, true)
  | (sub, r) :: rest =>
    let ok := renewalInTime sub expiry
    match r with
    | .unlimited => (none, ok && rest.isEmpty)
    | .fiveYears =>
      let (e, ok') := expiryAux (expiry.addMonths 60) true rest
      (e, ok && !extraUsed && regimeOf expiry == .old && ok')

/-- Expiry of an MA (`none` for unlimited validity) and lawfulness of its renewal history. A
    renewal decided for a validity period ending on or after 24 December 2028 follows the new
    procedure (Dir Art. 221(7), Reg Art. 186(4)) and can only give unlimited validity. -/
def MA.expiry (m : MA) : Option Date × Bool :=
  match m.regime, m.limitedToFive with
  | .new, false => (none, m.renewals.isEmpty)
  | _, _ => expiryAux (m.granted.addMonths 60) false m.renewals

/-- Old law: an MA renewed once with unlimited validity never expires. -/
theorem renewed_unlimited (g sub : Date) :
    (MA.expiry { granted := g, regime := .old, renewals := [(sub, .unlimited)] }).1 = none := rfl

/-- Old law: two five-year renewals are never lawful (only "one additional five-year renewal"). -/
theorem two_fiveYear_renewals_unlawful (g s1 s2 : Date) (rest : List (Date × Renewal)) :
    (MA.expiry ⟨g, .old, false, (s1, .fiveYears) :: (s2, .fiveYears) :: rest⟩).2 = false := by
  simp [MA.expiry, expiryAux]

/-- New law: an MA not limited on safety grounds is valid for an unlimited period from the
    start. -/
theorem new_unlimited (g : Date) :
    (MA.expiry { granted := g, regime := .new }).1 = none := rfl

/-! ## Sunset clause (old law only) -/

/-- Marketing history of an MA in the authorising Member State (or, for a centralised MA, in the
    Union). -/
structure Marketing where
  /-- First actual placing on the market, if any. -/
  firstPlaced : Option Date
  /-- Periods of absence from the market after the first placing: start, and end if the product
      came back. -/
  absences : List (Date × Option Date) := []
  /-- Art. 24(6) / Art. 14(6): exemption on public health grounds. -/
  exempted : Bool := false
  deriving Repr

/-- The first absence of three consecutive years: the date the MA ceases to be valid. -/
def firstLongAbsence : List (Date × Option Date) → Option Date
  | [] => none
  | (s, e) :: rest =>
    let limit := s.addMonths 36
    match e with
    | none => some limit
    | some back => if limit < back then some limit else firstLongAbsence rest

/-- Date on which an MA granted on `granted` ceases to be valid under the sunset clause
    (Dir 2001/83 Art. 24(4) and (5), Reg 726/2004 Art. 14(4) and (5)), if it does; `none` under
    the new law, which has no sunset clause. -/
def sunset (r : Regime) (granted : Date) (m : Marketing) : Option Date :=
  match r with
  | .new => none
  | .old =>
    if m.exempted then none
    else
      let limit := granted.addMonths 36
      match m.firstPlaced with
      | none => some limit
      | some p => if limit < p then some limit else firstLongAbsence m.absences

/-- An MA never followed by placing on the market ceases to be valid exactly three years after
    the grant (old law, no exemption). -/
theorem never_placed (g : Date) : sunset .old g { firstPlaced := none } = some (g.addMonths 36) :=
  rfl

/-- Placing on the market on the last day of the three years is in time. -/
theorem placed_on_last_day (g : Date) :
    sunset .old g { firstPlaced := some (g.addMonths 36) } = none := by
  simp [sunset, firstLongAbsence]
  intro h; exact absurd h (Nat.lt_irrefl _)

/-- The lapse date found in a list of absences is three years after the start of one of them. -/
theorem firstLongAbsence_ge {g : Date} (hg : g.Valid) :
    ∀ (l : List (Date × Option Date)), (∀ x ∈ l, g ≤ x.1 ∧ x.1.Valid) →
      ∀ d, firstLongAbsence l = some d → g.addMonths 36 ≤ d
  | [], _, d, h => by simp [firstLongAbsence] at h
  | (s, e) :: rest, hl, d, h => by
    have hs := hl (s, e) (List.mem_cons_self ..)
    have key : g.addMonths 36 ≤ s.addMonths 36 := Date.addMonths_mono hg hs.2 hs.1 36
    have ih := firstLongAbsence_ge hg rest (fun y hy => hl y (List.mem_cons_of_mem _ hy))
    cases e with
    | none => simp [firstLongAbsence] at h; rw [← h]; exact key
    | some back =>
      simp only [firstLongAbsence] at h
      split at h
      · cases h; exact key
      · exact ih d h

/-- A sunset date, when there is one, is never earlier than three years after the grant: an MA
    cannot lapse within three years of its grant (absences start after the grant). -/
theorem sunset_not_before_three_years {g : Date} (hg : g.Valid) (m : Marketing)
    (ha : ∀ x ∈ m.absences, g ≤ x.1 ∧ x.1.Valid) (d : Date)
    (h : sunset .old g m = some d) : g.addMonths 36 ≤ d := by
  unfold sunset at h
  by_cases hx : m.exempted = true
  · simp [hx] at h
  · simp only [hx] at h
    cases hp : m.firstPlaced with
    | none => simp [hp] at h; rw [← h]; exact Nat.le_refl _
    | some p =>
      simp only [hp] at h
      by_cases hl : g.addMonths 36 < p
      · simp [hl] at h; rw [← h]; exact Nat.le_refl _
      · simp [hl] at h; exact firstLongAbsence_ge hg _ ha d h

end EuLaw.Health.Authorisation
