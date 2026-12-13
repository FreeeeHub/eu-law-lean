import EuLawLean.Social.SocialSecurity

/-!
# Unemployment benefits: Title III, Chapter 6 of Regulation (EC) No 883/2004

Aggregation of periods, competence, reference salary, waiving of residence rules and export of
unemployment benefits.

Source: Regulation (EC) No 883/2004 on the coordination of social security systems,
<https://eur-lex.europa.eu/eli/reg/2004/883/oj>, Art. 60a and Title III, Chapter 6 (Arts. 61 to
65), in the consolidated text `02004R0883-20261101` retrieved from CELLAR on 12 December 2026,
compared with the previous consolidated text `02004R0883-20190731`, and Regulation (EU)
2026/2359 of 7 October 2026 (OJ L, 2026/2359, 27.10.2026), Art. 1, points (24) to (29), (36)
and (39).

## Which text applies

Regulation (EU) 2026/2359 inserted Arts. 60a and 64a, replaced Arts. 61 to 63 and Art. 64(1)(c)
and (3), replaced Art. 65 and deleted Art. 65a. Under Art. 91, third paragraph, point (2)(k) to
(m), all of these apply from 2 November 2028. Art. 87b(6) keeps Title III, Chapter 6, in the
version in force before 1 November 2026, for unemployment benefits claimed before that date, so
the version is selected by the date of the claim (`chapterVersion`), not by the date of the
situation. On 12 December 2026 the previous text applies to every claim. The Luxembourg rule of
Art. 91, fourth and fifth paragraphs, names Arts. 65, 65a and 86 only; it is applied by
`art65Version` in `EuLawLean/Social/SocialSecurity.lean`. Whether it also keeps the previous
Arts. 61 to 64 is a reading (see the first assumption below). Art. 87b(1) to (3) (no rights
acquired before the date of application, periods completed before it taken into account)
belongs to the general provisions and is not modelled here.

## What is modelled

1. Aggregation: the previous Art. 61(1) (all periods of the other Member States, but periods of
   employment or self-employment only if they would have been periods of insurance where the
   legislation requires insurance) and the new Art. 60a (only periods that count for unemployment
   benefits under the legislation where they were completed).
2. Art. 61: the previous condition of having most recently completed periods under the
   legislation under which benefits are claimed (para. 2), and the new rules: the one-month
   condition (para. 1), competence of the previous Member State (para. 2) and of the Member State
   of the most recent period (para. 3); entitlement with and without aggregation.
3. Art. 62: the salary of the last activity under the legislation of the paying institution
   (paras 1 and 2), and the salary of the Member State of last activity for unemployed persons
   paid by the Member State of residence under Art. 65 (para. 3).
4. Art. 63: Art. 7 applies only in the cases of Arts. 64, 64a and 65 (previously 64, 65 and 65a).
5. Art. 64: the four weeks before departure (para. 1(a)), registration within seven days
   (para. 1(b)), the period of retention (para. 1(c), through `exportMonths` and
   `exportMaxMonths` of `SocialSecurity.lean`), the competent institution as payer
   (para. 1(d)), the return (para. 2) and the maximum total period between two periods of
   employment (para. 3), in both versions.
6. Art. 64a: benefits from the Member State competent under Art. 61(2) for the period of
   Art. 64(1)(c) (para. 1) and job search in a third Member State (para. 2).

Arithmetic: periods are whole months (as counted under the legislation where they were
completed), the four-week condition is in weeks, salaries are natural numbers (for example
cents).

Assumptions (also stated at each definition):
* Art. 87b(6) keeps the previous Chapter 6 for benefits claimed before "the relevant date of
  application as set out in Article 91, third, fourth and fifth paragraphs". Read here: for
  Arts. 60a to 64a the relevant date is 2 November 2028 for everyone, since Art. 91, fourth
  paragraph, names only Arts. 65, 65a and 86 (`chapterVersion`). The other reading treats the
  Chapter as a block: for persons for whom Luxembourg was the competent Member State, the
  previous Arts. 61 to 64 would also apply to claims made until 2 November 2031 (or 2033)
  (`chapterVersionLuxembourgBlock`); it differs only for those persons
  (`luxembourgBlock_eq`), and avoids combining the new Arts. 61 and 62 with the previous
  Art. 65.
* Art. 61(1) and (2), new: "uninterrupted period of at least one month" is read on the most
  recent spell in the Member State concerned; a career is given as a list of uninterrupted
  spells, most recent first. "The previous Member State" of para. 2 is the Member State of the
  most recent spell in another Member State than that of the most recent period; para. 3 then
  only looks at these two Member States.
* The previous Art. 61(2): the most recent period must be under the legislation of the Member
  State whose institution receives the claim, and of the kind that legislation requires.
* The previous Art. 61(1): periods completed in other Member States count "as though" completed
  under the legislation applied; only the insurance proviso of the second subparagraph is
  applied to them. Periods completed in the competent Member State count as its legislation says
  (`countsForUnemployment`, an input).
* The exception for persons referred to in Art. 65(2), (3) and (5) (new Art. 61(1)) or
  Art. 65(5)(a) (previous Art. 61(2)) is an input (`Claim.art65Case`); for Luxembourg cases
  claimed between 2028 and 2031, where the new Art. 61 meets the previous Art. 65, it is read as
  referring to the persons covered by the residence rules of the version of Art. 65 that
  applies.
* Art. 62(1): "his or her last activity" under the legislation is the most recent uninterrupted
  run of months under that legislation, cut to the national reference period; earlier months
  under the same legislation are not added.
* Art. 62(3): the persons concerned are the wholly unemployed persons whose benefits the
  Member State of residence provides under `unemploymentState` of `SocialSecurity.lean`, which
  applies the version of Art. 65 selected by `art65Version` and, in the previous text, Art. 65a
  (self-employed frontier workers, paid by the Member State of last activity).
* Art. 64(1)(c): the period of n months from the date on which the person ceased to be available
  ends on the same date n months later (as in Art. 3(2)(c) of Regulation (EEC, Euratom)
  No 1182/71), without the postponement to the next working day of its Art. 3(4), since this
  is not a time limit for an act. Extensions by the competent services are inputs: recital (32a)
  of Regulation (EU) 2026/2359 leaves to the Member States whether to extend the six months.
* Art. 64a(1): "the period laid down in Article 64(1), point (c)" includes the possibility of
  extension given in that point.

Not modelled: Art. 64(4) and the procedures of Arts. 54 to 57 of Regulation (EC) No 987/2009
(documents, information, follow-up, civil servants); national conditions of entitlement,
amounts and reference periods (inputs); Art. 65 and Art. 65a(1) and (2) of the previous text
(in `SocialSecurity.lean`); Art. 65a(3) of the previous text; Art. 6 and Art. 7 as general rules (only their use in this Chapter is modelled).
-/

namespace EuLaw.Social.UnemploymentBenefits

open EuLaw.Time EuLaw.Social.SocialSecurity

/-! ## Version (Art. 87b(6), Art. 91) -/

/-- Art. 87b(6) and Art. 91, third paragraph, point (2)(k) to (m): the version of Arts. 60a to
    64a applicable to benefits claimed on the given date: the previous text for claims submitted
    before 2 November 2028, the text as amended by Regulation (EU) 2026/2359 from that date.
    Assumption: no Luxembourg exception for these articles, as Art. 91, fourth paragraph, names
    only Arts. 65, 65a and 86. -/
def chapterVersion (claimDate : Date) : Version := versionOn claimDate

/-- The other reading of Art. 87b(6): the relevant date of Art. 91, fourth and fifth paragraphs,
    applies to the whole Chapter for persons for whom Luxembourg was the competent Member State
    during their last activity, so that the previous Arts. 61 to 64 apply to their claims made
    until 2 November 2031 (2 November 2033 if Luxembourg prolongs the period). -/
def chapterVersionLuxembourgBlock (luxembourgCompetent prolonged : Bool) (claimDate : Date) :
    Version :=
  if luxembourgCompetent &&
      decide (claimDate ≤ (if prolonged then ⟨2033, 11, 2⟩ else ⟨2031, 11, 2⟩))
  then .current else versionOn claimDate

/-- The two readings of Art. 87b(6) agree for every person for whom Luxembourg was not the
    competent Member State. -/
theorem luxembourgBlock_eq (prolonged : Bool) (d : Date) :
    chapterVersionLuxembourgBlock false prolonged d = chapterVersion d := by
  simp [chapterVersionLuxembourgBlock, chapterVersion]

/-! ## Aggregation and competence (Arts. 60a and 61) -/

/-- The kind of period required by a legislation (previous Art. 61(1) and (2)). -/
inductive PeriodKind where
  | insurance
  | employment
  | selfEmployment
  deriving DecidableEq, Repr

/-- An uninterrupted period completed under the legislation of one Member State. -/
structure Spell where
  state : MemberState
  kind : PeriodKind
  /-- Length in whole months, counted under the legislation of `state`. -/
  months : Nat
  /-- Art. 60a: the period is taken into account under the legislation of `state` for the purpose
      of acquiring and retaining the right to unemployment benefits. -/
  countsForUnemployment : Bool := true
  /-- Previous Art. 61(1), second subparagraph: a period of employment or self-employment that
      would have been a period of insurance had it been completed under the legislation
      applied. -/
  insuranceEquivalent : Bool := false
  deriving DecidableEq, Repr

/-- A claim for unemployment benefits. -/
structure Claim where
  /-- The date on which the claim was submitted (Art. 87b(6)). -/
  claimDate : Date
  /-- The Member State whose institution receives the claim: under the previous text the
      competent Member State, under the new text the State designated by Art. 65 in the cases
      excepted from Art. 61(1). -/
  claimedIn : MemberState
  /-- The periods completed, most recent first. -/
  career : List Spell
  /-- The kind of periods required by the legislation applied. -/
  required : PeriodKind
  /-- The qualifying period required by the legislation applied, in months. -/
  qualifyingMonths : Nat
  /-- A wholly unemployed person referred to in Art. 65(2), (3) or (5) (new Art. 61(1)) or in
      Art. 65(5)(a) (previous Art. 61(2)). -/
  art65Case : Bool := false
  deriving Repr

/-- Whether a period is aggregated by the institution of `aggregator`.
    Previous Art. 61(1): periods of the other Member States count as though completed under the
    legislation applied, except that, where that legislation requires periods of insurance,
    periods of employment or self-employment count only if they would have been periods of
    insurance. New Art. 60a: only periods taken into account for unemployment benefits under the
    legislation of the Member State where they were completed. Periods of `aggregator` itself
    count as its legislation says. -/
def counts (v : Version) (aggregator : MemberState) (required : PeriodKind) (s : Spell) : Bool :=
  match v with
  | .current =>
    if s.state = aggregator then s.countsForUnemployment
    else required != .insurance || s.kind == .insurance || s.insuranceEquivalent
  | .reformed => s.countsForUnemployment

/-- Art. 6 with Art. 60a (previously Art. 61(1)): the months taken into account with
    aggregation. -/
def aggregatedMonths (v : Version) (aggregator : MemberState) (required : PeriodKind)
    (career : List Spell) : Nat :=
  total ((career.filter (counts v aggregator required)).map (·.months))

/-- The months that count under the legislation of `st` alone. -/
def ownMonths (st : MemberState) (career : List Spell) : Nat :=
  total ((career.filter fun s => s.state == st && s.countsForUnemployment).map (·.months))

/-- New Art. 61(2): the most recent spell in a Member State other than `last`. -/
def previousSpell (last : MemberState) : List Spell → Option Spell
  | [] => none
  | s :: rest => if s.state = last then previousSpell last rest else some s

/-- The provision of the new Art. 61 that designates the competent Member State. -/
inductive Competence where
  /-- Art. 65(2), (3) and (5): Art. 61(1) does not apply. -/
  | art65
  /-- Art. 61(1): at least one month in the Member State of the most recent period. -/
  | para1
  /-- Art. 61(2): the previous Member State, with at least one month there. -/
  | para2
  /-- Art. 61(3): neither; the Member State of the most recent period. -/
  | para3
  deriving DecidableEq, Repr

/-- New Art. 61(1) to (3): the provision applied and the competent Member State. A person with no
    period is left with the Member State claimed (nothing to aggregate). -/
def art61 (c : Claim) : Competence × MemberState :=
  if c.art65Case then (.art65, c.claimedIn) else
  match c.career with
  | [] => (.para1, c.claimedIn)
  | s :: rest =>
    if 1 ≤ s.months then (.para1, s.state)
    else
      match previousSpell s.state rest with
      | some p => if 1 ≤ p.months then (.para2, p.state) else (.para3, s.state)
      | none => (.para3, s.state)

/-- The Member State whose institution decides on the claim and aggregates: under the previous
    text the Member State claimed; under the new text the one designated by Art. 61. -/
def competentState (c : Claim) : MemberState :=
  match chapterVersion c.claimDate with
  | .current => c.claimedIn
  | .reformed => (art61 c).2

/-- Whether the competent institution aggregates. Previous Art. 61(2): only if the person most
    recently completed, under the legislation under which benefits are claimed, periods of the
    kind it requires (except in the cases of Art. 65(5)(a)). New Art. 61(1) to (3): the
    Member State that Art. 61 makes competent always applies Arts. 6 and 60a "to the extent
    necessary". -/
def aggregationAllowed (c : Claim) : Bool :=
  match chapterVersion c.claimDate with
  | .current =>
    c.art65Case ||
      match c.career with
      | [] => false
      | s :: _ => s.state == c.claimedIn && s.kind == c.required
  | .reformed => true

/-- Entitlement as to the qualifying period: under the competent legislation alone, or with
    aggregation where it is allowed. -/
def entitled (c : Claim) : Bool :=
  decide (c.qualifyingMonths ≤ ownMonths (competentState c) c.career) ||
    (aggregationAllowed c &&
      decide (c.qualifyingMonths ≤
        aggregatedMonths (chapterVersion c.claimDate) (competentState c) c.required c.career))

/-! ### Theorems on aggregation and competence -/

theorem total_filter_le (p q : Spell → Bool) (h : ∀ s, p s = true → q s = true) :
    ∀ l : List Spell, total ((l.filter p).map (·.months)) ≤ total ((l.filter q).map (·.months))
  | [] => by simp [total]
  | s :: rest => by
    have ih := total_filter_le p q h rest
    by_cases hp : p s = true
    · have hq := h s hp
      simp only [List.filter_cons, hp, hq, ↓reduceIte, List.map_cons, total]
      omega
    · by_cases hq : q s = true
      · simp only [List.filter_cons, hp, hq, ↓reduceIte, List.map_cons, total, Bool.false_eq_true]
        omega
      · simp only [List.filter_cons, hp, hq, ↓reduceIte, Bool.false_eq_true]
        exact ih

/-- Art. 6: aggregation never counts fewer months than the competent legislation alone, in either
    version. -/
theorem own_le_aggregated (v : Version) (m : MemberState) (req : PeriodKind)
    (career : List Spell) : ownMonths m career ≤ aggregatedMonths v m req career := by
  apply total_filter_le
  intro s hs
  simp only [Bool.and_eq_true, beq_iff_eq] at hs
  cases v <;> simp [counts, hs]

/-- A person entitled under the competent legislation alone stays entitled: aggregation is
    only ever an addition. -/
theorem entitled_of_own (c : Claim)
    (h : c.qualifyingMonths ≤ ownMonths (competentState c) c.career) : entitled c = true := by
  simp [entitled, h]

/-- Art. 60a narrows the previous Art. 61(1): where the legislation does not require periods of
    insurance, the new text never aggregates more months than the previous one. -/
theorem art60a_le_previous (m : MemberState) (req : PeriodKind) (hreq : req ≠ .insurance) :
    ∀ career : List Spell,
      aggregatedMonths .reformed m req career ≤ aggregatedMonths .current m req career := by
  intro career
  apply total_filter_le
  intro s hs
  simp only [counts] at hs
  by_cases h : s.state = m <;> simp [counts, h, hs, hreq]

/-- New Art. 61: whatever the career, the competent Member State applies aggregation; under the
    previous text a person whose most recent period is elsewhere gets none (see the tests). -/
theorem reformed_aggregates (c : Claim) (h : chapterVersion c.claimDate = .reformed) :
    aggregationAllowed c = true := by
  simp [aggregationAllowed, h]

/-- New Art. 61(1): with at least one month in the Member State of the most recent period, that
    Member State is competent. -/
theorem para1_competent (c : Claim) (s : Spell) (rest : List Spell)
    (hv : chapterVersion c.claimDate = .reformed) (h65 : c.art65Case = false)
    (hc : c.career = s :: rest) (hm : 1 ≤ s.months) : competentState c = s.state := by
  simp [competentState, hv, art61, h65, hc, hm]

theorem previousSpell_ne (last : MemberState) :
    ∀ (l : List Spell) (p : Spell), previousSpell last l = some p → p.state ≠ last
  | [], _, h => by simp [previousSpell] at h
  | s :: rest, p, h => by
    unfold previousSpell at h
    split at h
    · exact previousSpell_ne last rest p h
    · rename_i hs
      simp only [Option.some.injEq] at h
      rw [← h]; exact hs

/-- New Art. 61(2): when the previous Member State is competent, it is never the Member State of
    the most recent period, where the person is available for work: the benefits cross a border
    (Art. 64a(1)). -/
theorem para2_other_state (c : Claim) (s : Spell) (rest : List Spell)
    (hc : c.career = s :: rest) (h : (art61 c).1 = .para2) : (art61 c).2 ≠ s.state := by
  unfold art61 at h ⊢
  rw [hc] at h ⊢
  split at h
  · simp at h
  · simp only at h ⊢
    split at h
    · simp at h
    · split at h
      · rename_i p hp
        split at h
        · simp only [↓reduceIte, *]
          exact previousSpell_ne s.state rest p hp
        · simp at h
      · simp at h

/-! ## Calculation of benefits (Art. 62) -/

/-- A month of activity, under the legislation of `state`, with the salary or professional
    income received. -/
structure PayMonth where
  state : MemberState
  pay : Nat
  deriving DecidableEq, Repr

/-- Art. 62(1): the months of the last activity under the legislation of `st`: the more recent
    months under other legislations are skipped, then the uninterrupted run under `st` is taken
    (assumption: earlier months under `st` belong to another activity). `months` is most recent
    first. -/
def lastActivity (st : MemberState) (months : List PayMonth) : List PayMonth :=
  (months.dropWhile fun m => m.state != st).takeWhile fun m => m.state == st

/-- Art. 62(1) and (2): the salaries taken into account by an institution applying the
    legislation of `st` with a reference period of `referenceMonths` months: exclusively those of
    the last activity under that legislation, even where the reference period covers months
    under another legislation. -/
def art62Salaries (st : MemberState) (referenceMonths : Nat) (months : List PayMonth) :
    List Nat :=
  ((lastActivity st months).take referenceMonths).map (·.pay)

/-- Art. 62(3): a wholly unemployed person whose benefits the Member State of residence provides
    under Art. 65 (new Art. 65(2), first and second subparagraphs; previous Art. 65(5)(a)). -/
def art62_3 (u : UnemployedPerson) : Bool :=
  u.kind == .wholly && u.residence != u.competent && unemploymentState u == u.residence

/-- Art. 62(1) to (3): the salaries the paying institution takes into account: those received
    under its own legislation, or, under para. 3, those received in the Member State to whose
    legislation the person was subject during the last activity (the new text adds "under the
    conditions and limitations of the legislation it applies": ceilings and the formula are
    national law). -/
def basisSalaries (u : UnemployedPerson) (referenceMonths : Nat) (months : List PayMonth) :
    List Nat :=
  art62Salaries (if art62_3 u then u.competent else unemploymentState u) referenceMonths months

/-- An illustrative national formula: the average monthly salary, rounded down. -/
def averagePay (l : List Nat) : Nat := total l / l.length

/-- Art. 62(1): every month taken into account is a month under the legislation applied. -/
theorem lastActivity_state (st : MemberState) (months : List PayMonth) :
    ∀ m ∈ lastActivity st months, m.state = st := by
  intro m hm
  have h := List.all_eq_true.mp
    (List.all_takeWhile (p := fun m : PayMonth => m.state == st)
      (l := months.dropWhile fun m => m.state != st)) m hm
  simpa using h

/-- Art. 62(2): never more months than the national reference period. -/
theorem art62Salaries_length (st : MemberState) (n : Nat) (months : List PayMonth) :
    (art62Salaries st n months).length ≤ n := by
  simp only [art62Salaries, List.length_map, List.length_take]
  omega

/-- Art. 62(1) and (3): an unemployed person paid by the competent Member State is assessed on
    salaries of that State; one paid by the Member State of residence under Art. 65 is assessed
    on salaries of the competent Member State of the last activity, not of the paying State. -/
theorem basis_state (u : UnemployedPerson) (n : Nat) (months : List PayMonth) :
    basisSalaries u n months =
      art62Salaries u.competent n months ∨ (art62_3 u = false ∧
        basisSalaries u n months = art62Salaries (unemploymentState u) n months) := by
  unfold basisSalaries
  by_cases h : art62_3 u = true
  · left; simp [h]
  · right; simp at h; simp [h]

/-! ## Waiving of residence rules (Art. 63) -/

/-- The provision under which an unemployed person stays in a Member State other than the
    competent one. -/
inductive Stay where
  | art64
  | art64a
  | art65
  /-- Previous Art. 65a (self-employed frontier workers); deleted by Regulation (EU)
      2026/2359. -/
  | art65a
  /-- Any other case. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 63: Art. 7 (waiving of residence rules) applies in this Chapter only in the cases of
    Arts. 64, 64a and 65 (previous text: Arts. 64, 65 and 65a), within the limits they set. -/
def residenceRulesWaived : Version → Stay → Bool
  | .current, .art64 | .current, .art65 | .current, .art65a => true
  | .reformed, .art64 | .reformed, .art64a | .reformed, .art65 => true
  | _, _ => false

/-- Art. 63: outside Arts. 64, 64a, 65 and 65a, a residence clause of national law may be
    opposed to an unemployed person, in either version. -/
theorem other_not_waived (v : Version) : residenceRulesWaived v .other = false := by
  cases v <;> rfl

/-- Art. 63: the two versions differ exactly on Art. 64a (added) and Art. 65a (deleted). -/
theorem art63_versions_differ (s : Stay) :
    residenceRulesWaived .current s ≠ residenceRulesWaived .reformed s ↔
      s = .art64a ∨ s = .art65a := by
  cases s <;> decide

/-- Art. 63: the cases of Arts. 64 and 65 are covered in both versions. -/
theorem art64_art65_waived (v : Version) :
    residenceRulesWaived v .art64 = true ∧ residenceRulesWaived v .art65 = true := by
  cases v <;> exact ⟨rfl, rfl⟩

/-! ## Unemployed persons going to another Member State (Art. 64) -/

/-- A wholly unemployed person who satisfies the conditions of the competent legislation and goes
    to another Member State to seek work (Art. 64(1)), or, under Art. 64a(2), to a Member State
    other than the competent one and that of the most recent period. -/
structure JobSearch where
  /-- The date of the claim for unemployment benefits (Art. 87b(6)). -/
  claimDate : Date
  /-- Art. 64(1)(a): weeks during which the person was registered and available to the employment
      services of the competent Member State (Art. 64a(2): of the Member State of the most recent
      period) after becoming unemployed and before departure. -/
  weeksAvailable : Nat
  /-- Art. 64(1)(a): the competent services authorised departure before four weeks. -/
  earlyDepartureAuthorised : Bool := false
  /-- The date on which the person ceased to be available to the employment services of the
      Member State left. -/
  ceased : Date
  /-- The date of registration with the employment services of the Member State gone to. -/
  registered : Date
  /-- Art. 64(1)(b): the competent services extended the seven days (exceptional cases). -/
  registrationDelayExtended : Bool := false
  /-- The months of entitlement remaining under the competent legislation. -/
  remainingMonths : Nat
  /-- Art. 64(1)(c): months by which the competent services extend the period. -/
  extensionMonths : Nat := 0
  /-- Art. 64(3): months already retained under Art. 64(1) (and Art. 64a, new text) since the
      last period of employment. -/
  alreadyRetainedMonths : Nat := 0
  /-- Art. 64(3): months by which the competent services extend the maximum total period. -/
  totalExtensionMonths : Nat := 0
  /-- Art. 64(3): the competent legislation is more favourable as to the total period. -/
  moreFavourableTotal : Bool := false
  /-- Art. 64(2): the date of return to the competent Member State, if any. -/
  returnDate : Option Date := none
  /-- Art. 64(2): the competent services allow a later return (exceptional cases). -/
  lateReturnAllowed : Bool := false
  /-- Art. 64(2): the competent legislation is more favourable as to the return. -/
  moreFavourableReturn : Bool := false
  deriving Repr

/-- Art. 64(1)(a): four weeks. -/
def fourWeeks : Nat := 4

/-- Art. 64(1)(b): seven days. -/
def registrationDays : Nat := 7

/-- Art. 64(1)(a): registered and available for at least four weeks before departure, unless
    the competent services authorised an earlier departure. -/
def departureAllowed (j : JobSearch) : Bool :=
  decide (fourWeeks ≤ j.weeksAvailable) || j.earlyDepartureAuthorised

/-- Art. 64(1)(b): registration within seven days of the date on which the person ceased to be
    available in the Member State left (or within the extended period) satisfies the condition
    for the period before registration. -/
def registeredInTime (j : JobSearch) : Bool :=
  decide (j.registered ≤ j.ceased.addDays registrationDays) || j.registrationDelayExtended

/-- Art. 64(1)(b): the first day for which benefits are provided in the Member State gone to. -/
def benefitsFrom (j : JobSearch) : Date :=
  if registeredInTime j then j.ceased else j.registered

/-- Art. 64(1)(c): the period of retention with any extension granted: three months extendable
    to six (previous text), six months extendable to the end of entitlement (new text); never
    more than the remaining entitlement. -/
def periodMonths (j : JobSearch) : Nat :=
  min (exportMaxMonths j.claimDate j.remainingMonths)
    (exportMonths j.claimDate j.remainingMonths + j.extensionMonths)

/-- Art. 64(3): the maximum total period between two periods of employment: three months
    extendable to six (previous text), six months extendable until the end of entitlement (new
    text, which also counts Art. 64a). -/
def totalCap (v : Version) (extension : Nat) : Nat :=
  match v with
  | .current => min 6 (3 + extension)
  | .reformed => 6 + extension

/-- Art. 64(1)(c) and (3): the months for which the entitlement is retained. -/
def retainedMonths (j : JobSearch) : Nat :=
  if j.moreFavourableTotal then periodMonths j
  else
    min (periodMonths j)
      (totalCap (chapterVersion j.claimDate) j.totalExtensionMonths - j.alreadyRetainedMonths)

/-- Art. 64(1)(c): the date on which the period of retention expires (assumption: the same date
    `retainedMonths` months after the person ceased to be available). -/
def retentionEnd (j : JobSearch) : Date := j.ceased.addMonths (retainedMonths j)

/-- Art. 64(1) and (1)(d): the months of benefits provided abroad by the competent institution, at
    its own expense; none if the condition of para. 1(a) is not met. -/
def exportedMonths (j : JobSearch) : Nat :=
  if departureAllowed j then retainedMonths j else 0

/-- Art. 64(2): the person keeps the entitlement under the competent legislation after the stay
    abroad if he or she returns on or before the expiry of the period, if the competent services
    allow a later return, or if the competent legislation is more favourable. -/
def keepsEntitlement (j : JobSearch) : Bool :=
  j.moreFavourableReturn || j.lateReturnAllowed ||
    match j.returnDate with
    | some r => decide (r ≤ retentionEnd j)
    | none => false

/-! ### Theorems on Art. 64 -/

theorem exportMonths_le_max (d : Date) (e : Nat) : exportMonths d e ≤ exportMaxMonths d e := by
  unfold exportMonths exportMaxMonths
  cases versionOn d <;> simp <;> omega

theorem exportMaxMonths_le (d : Date) (e : Nat) : exportMaxMonths d e ≤ e := by
  unfold exportMaxMonths
  cases versionOn d <;> simp <;> omega

/-- Art. 64(1)(c): the total duration of the benefits never exceeds the entitlement under the
    competent legislation. -/
theorem retained_le_remaining (j : JobSearch) : retainedMonths j ≤ j.remainingMonths := by
  have h1 := exportMaxMonths_le j.claimDate j.remainingMonths
  have h2 : periodMonths j ≤ j.remainingMonths := by unfold periodMonths; omega
  unfold retainedMonths
  split <;> omega

/-- Art. 64(1)(c) and (3), previous text: never more than six months, whatever the
    extensions. -/
theorem current_le_six (j : JobSearch) (hv : chapterVersion j.claimDate = .current) :
    retainedMonths j ≤ 6 := by
  have hv' : versionOn j.claimDate = .current := hv
  have : periodMonths j ≤ 6 := by
    simp only [periodMonths, exportMaxMonths, hv']
    omega
  unfold retainedMonths
  split <;> omega

/-- Art. 64(1)(c), previous text: without extension, three months at most. -/
theorem current_three (j : JobSearch) (hv : chapterVersion j.claimDate = .current)
    (he : j.extensionMonths = 0) : retainedMonths j ≤ 3 := by
  have hv' : versionOn j.claimDate = .current := hv
  have : periodMonths j ≤ 3 := by
    simp only [periodMonths, exportMonths, hv', he]
    omega
  unfold retainedMonths
  split <;> omega

/-- Art. 64(1)(c) and (3), new text: a person with six months of entitlement left, who has not
    yet used the total period, retains it for at least six months, without any extension. -/
theorem reformed_six (j : JobSearch) (hv : chapterVersion j.claimDate = .reformed)
    (hr : 6 ≤ j.remainingMonths) (ha : j.alreadyRetainedMonths = 0) : 6 ≤ retainedMonths j := by
  have hv' : versionOn j.claimDate = .reformed := hv
  have : 6 ≤ periodMonths j := by
    simp only [periodMonths, exportMonths, exportMaxMonths, hv']
    omega
  unfold retainedMonths
  split
  · exact this
  · simp only [totalCap, hv, ha]
    omega

/-- Art. 64(1)(c): for the same entitlement, the period before extension under the new text is
    never shorter than under the previous text, and nor is the maximum extension. -/
theorem reformed_not_shorter (d d' : Date) (e : Nat) (hd : versionOn d = .current)
    (hd' : versionOn d' = .reformed) :
    exportMonths d e ≤ exportMonths d' e ∧ exportMaxMonths d e ≤ exportMaxMonths d' e := by
  simp only [exportMonths, exportMaxMonths, hd, hd']
  omega

/-- Art. 64(1)(a): without four weeks of availability or an authorisation, no benefit is
    exported. -/
theorem no_export_before_four_weeks (j : JobSearch) (hw : j.weeksAvailable < 4)
    (ha : j.earlyDepartureAuthorised = false) : exportedMonths j = 0 := by
  have : ¬ fourWeeks ≤ j.weeksAvailable := by unfold fourWeeks; omega
  simp [exportedMonths, departureAllowed, this, ha]

/-- Art. 64(2): a person who returns after the expiry of the period loses all entitlement under
    the competent legislation, unless that legislation is more favourable or a later return is
    allowed. -/
theorem late_return_loses (j : JobSearch) (r : Date) (hr : j.returnDate = some r)
    (hlate : retentionEnd j < r) (hl : j.lateReturnAllowed = false)
    (hf : j.moreFavourableReturn = false) : keepsEntitlement j = false := by
  have : ¬ r ≤ retentionEnd j := fun h =>
    Nat.lt_irrefl _ (Nat.lt_of_lt_of_le hlate h)
  simp [keepsEntitlement, hr, hl, hf, this]

/-! ## Unemployed persons who move without fulfilling Art. 61(1) (Art. 64a) -/

/-- Art. 64a(1): in the situation of Art. 61(2), the Member State that becomes competent provides
    benefits for the period of Art. 64(1)(c), with Art. 64(3) applying mutatis mutandis, if the
    person makes him or herself available to the employment services of the Member State of the
    most recent period (`available`); registration there has the same effect as registration in
    the competent Member State. Only under the new text. `j` gives the period (its `claimDate` is
    assumed to be that of `c`). -/
def art64a1Months (c : Claim) (j : JobSearch) (available : Bool) : Nat :=
  if chapterVersion c.claimDate == .reformed && (art61 c).1 == .para2 && available then
    retainedMonths j
  else 0

/-- Art. 64a(1): never more than the entitlement, and only in the situation of Art. 61(2) under
    the new text. -/
theorem art64a1_bounds (c : Claim) (j : JobSearch) (available : Bool)
    (h : 0 < art64a1Months c j available) :
    art64a1Months c j available ≤ j.remainingMonths ∧
      chapterVersion c.claimDate = .reformed ∧ (art61 c).1 = .para2 := by
  unfold art64a1Months at h ⊢
  split at h
  · rename_i hc
    simp only [hc, ↓reduceIte]
    simp only [Bool.and_eq_true, beq_iff_eq] at hc
    exact ⟨retained_le_remaining j, hc.1.1, hc.1.2⟩
  · simp at h

/-- Art. 64a(2): job search in a third Member State: Art. 64 applies mutatis mutandis, with the
    four weeks of Art. 64(1)(a) spent available to the employment services of the Member State of
    the most recent period (`JobSearch.weeksAvailable`). -/
def art64a2Months (c : Claim) (j : JobSearch) : Nat :=
  if chapterVersion c.claimDate == .reformed && (art61 c).1 == .para2 then exportedMonths j
  else 0

end EuLaw.Social.UnemploymentBenefits
