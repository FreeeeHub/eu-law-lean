import EuLawLean.Social.SocialSecurity
import EuLawLean.Social.PensionProcedure
import EuLawLean.Social.CoordinationPrinciples
import EuLawLean.Time.Reg1182_71

/-!
# Miscellaneous, transitional and final provisions: Title V of Regulation (EC) No 987/2009

Medical examinations and administrative checks, evaluation, notifications, information, currency
conversion, statistics, transitional provisions, repeal of Regulation (EEC) No 574/72, entry into
force and the staged dates of application of Regulation (EU) 2026/2359.

Source: Regulation (EC) No 987/2009 laying down the procedure for implementing Regulation (EC)
No 883/2004 (the implementing Regulation), <https://eur-lex.europa.eu/eli/reg/2009/987/oj>,
Arts. 87 to 97, in the consolidated text `02009R0987-20261101` retrieved from CELLAR on
12 December 2026, compared with the previous consolidated text `02009R0987-20180101` and with
Art. 2, points (45) to (52), of Regulation (EU) 2026/2359 (OJ L, 2026/2359, 27.10.2026), which
entered into force on 1 November 2026 (its Art. 3). "Basic Regulation" means Regulation (EC)
No 883/2004.

Regulation (EU) 2026/2359 amended Art. 87(4) and (6), inserted Art. 87a, deleted Art. 89(3) and
Art. 92, replaced Art. 93, inserted Art. 94a, amended Art. 96(1) and inserted Art. 96(1a), and
replaced Art. 97. Under the new Art. 97, second paragraph, point (1)(l) to (p), all these changes
apply from 1 November 2026; the module selects the wording of Arts. 87(6), 89(3), 93 and 96 by
that date, not by `versionOn` of `EuLawLean/Social/SocialSecurity.lean`, which switches on
2 November 2028. Art. 92 (amendment of the Annexes by Commission Regulation) was deleted from
1 November 2026; the Annexes are now amended by delegated acts under Arts. 88 and 88a of the basic
Regulation.

Administrative Commission Decision No H12 of 19 October 2021 (OJ C 93, 28.2.2022, p. 6, CELEX
`32022D0228(01)`), retrieved from CELLAR on 12 December 2026, fixes the reference dates of
Art. 90. It applies from its publication, 28 February 2022, and replaces Decision No H3 of
15 October 2009 (OJ C 106, 24.4.2010, p. 56), as amended by Decision No H7. CELLAR records H12 as
in force.

This module reuses `MemberState`, `Version`, `versionOn`, `reformDate` and `art65Version` of
`EuLawLean/Social/SocialSecurity.lean`, `entryIntoForce` of
`EuLawLean/Social/PensionProcedure.lean` (Art. 94 is modelled there), `rightsFrom` of
`EuLawLean/Social/CoordinationPrinciples.lean` (Arts. 87 and 87b of the basic Regulation) and the
working days of `EuLawLean/Time/Reg1182_71.lean`.

## What is modelled

1. Art. 97: entry into force on 1 May 2010; the complete table of the second paragraph, point by
   point and letter by letter: point (1)(a) to (q), applicable from 1 November 2026, point (2)(a)
   to (v), from 2 November 2028, point (3), Art. 64 from 1 January 2027; the Luxembourg
   derogation of the third paragraph (old Arts. 56 and 70 and Annex 5 until 2 November 2031,
   Art. 56a not applicable to Luxembourg) and its prolongation to 2 November 2033 under the
   fourth paragraph. `newVersionFrom` gives, for an article, paragraph or Annex, the date from
   which its new version applies.
2. Art. 87: the institution that carries out a medical examination, an administrative check or a
   check of the state of dependence (paras. 1, 3 and 4), the binding effect of its findings and
   the debtor institution's own doctor (para. 2), the conditions for asking the beneficiary to
   return, and the refund of the expenses in both wordings of para. 6.
3. Art. 87a: the Commission evaluation due by 2 November 2031.
4. Arts. 88, 89 and 91, and the duties in Arts. 87a, 90 and 95: who must do what, and from or
   until when (Art. 89(3) applies until 31 October 2026); the electronic identity of notified
   bodies (Art. 88(2)).
5. Art. 90 and Decision H12: conversion at the ECB reference rate and the date whose rate is
   used, by kind of operation, including the ECB working day preceding a request for offsetting
   or recovery.
6. Art. 93, both wordings, with Art. 87b(1) and (3) of the basic Regulation for the provisions of
   Art. 97, second paragraph.
7. Art. 94a: the old Arts. 56 and 70 and Annex 5 for applications submitted before the relevant
   dates, the old Art. 73 for settlements started, and the old Section 3 of Chapter III of
   Title IV for requests and contestations made, before 2 November 2028.
8. Art. 95: the transitional period for electronic data exchanges.
9. Art. 96: repeal of Regulation 574/72, the instruments for which it remains in force, the
   exception of its Art. 107 and the currency rule of para. 1a from 1 November 2026, and the
   reading of references to it.

Arithmetic: amounts are natural numbers (for example cents); exchange rates are units of the
currency per euro in ten-thousandths (the ECB quotes most rates with four decimals); converted
amounts are rounded down (neither the Regulation nor Decision H12 sets a rounding rule).

Assumptions (also stated at each definition):
* Art. 97, third paragraph: "until 2 November 2031" (or 2033) includes that day, as in
  `SocialSecurity.art65Version` for the parallel Art. 91, fourth paragraph, of the basic
  Regulation; the new version applies to the persons concerned from the next day.
  `luxembourg_readings_differ_only_on_last_day` shows that the other reading changes only that
  day.
* Art. 97, third paragraph: "Article 56a shall not apply to Luxembourg" is read at the level of
  the Member State (Luxembourg is not bound by Art. 56a), not of the persons whose last competent
  State was Luxembourg.
* Art. 97, second paragraph, point (2)(t): "Articles 79 to 82" includes Art. 81a, inserted by
  Regulation (EU) 2026/2359.
* A provision amended by Regulation (EU) 2026/2359 but not listed in Art. 97 applies in its new
  version from 1 November 2026, the entry into force of that Regulation; `newVersionFrom` returns
  `none` for it and leaves the date to the caller.
* Art. 94a(1): an application is kept under the old Arts. 56 and 70 and Annex 5 exactly when the
  old version applied to the person on the day it was submitted; for a person whose last
  competent Member State was Luxembourg the relevant date of application is therefore
  3 November 2031 (or 2033).
* Art. 87(2): the debtor institution is bound by the findings of the institution of the place of
  stay or residence unless it has the beneficiary examined by a doctor of its choice, as the Court
  held for Art. 18 of Regulation 574/72, the predecessor provision on incapacity for work
  (Case C-45/90 Paletta, judgment of 3 June 1992).
* Art. 87(6): the wording is selected by the date on which the check is carried out.
* Art. 87(4): from 1 November 2026 the paragraph refers to the long-term care benefits of
  Art. 1(vb) of the basic Regulation, a definition that applies only from 2 November 2028
  (Art. 91, third paragraph, point (2)(a), of the basic Regulation); before, it referred to
  Art. 34. Whether a benefit is a long-term care benefit is an input; only the reference changes.
* Art. 90: between two currencies other than the euro, the rate is the cross rate of the two ECB
  euro reference rates (the ECB publishes rates against the euro only).
* Art. 96(2): references to Regulation 574/72 are read as references to the implementing
  Regulation except for the instruments for which para. 1 keeps Regulation 574/72 in force; the
  paragraph states no such exception.
* Art. 95: "shall not exceed 24 months from the date of entry into force" is read as a period
  ending before 1 May 2012; an extension agreed by the Administrative Commission is an input.

Not modelled: Art. 87(5) (a permission to conclude agreements on labour-market readiness), the
agreements of Annex 1 waiving the refund of the costs of checks, the content of the information
and statistics of Arts. 89 and 91, the ECB rate itself and the rate to use when no rate is
published on the day named by Decision H12 (paras. 3(b), 5 and 7 name the first day of a month),
Decision H3 for operations before 28 February 2022, the rest of Arts. 87, 87a(1) and 87b of the
basic Regulation (applied by Art. 93; see `CoordinationPrinciples`), the date on which an
instrument referred to in Art. 96(1)(a) to (c) was repealed or amended on the basis of the
implementing Regulation (an input), and the content of Annex 1, Annex 5 and Annex 6.
-/

namespace EuLaw.Social.ImplementingFinalProvisions

open EuLaw.Time EuLaw.Social.SocialSecurity

/-! ## Dates of application (Art. 97) -/

/-- Art. 97, first paragraph: the implementing Regulation entered into force on 1 May 2010 (the
    same date as `PensionProcedure.entryIntoForce`). -/
abbrev entryIntoForce : Date := PensionProcedure.entryIntoForce

/-- Art. 97, second paragraph, point (1), and Art. 3 of Regulation (EU) 2026/2359:
    1 November 2026, the entry into force of that Regulation. -/
def amendmentDate : Date := ⟨2026, 11, 1⟩

/-- Art. 97, second paragraph, point (3): 1 January 2027. -/
def art64Date : Date := ⟨2027, 1, 1⟩

/-- The three points of Art. 97, second paragraph. -/
inductive Stage where
  /-- Point (1): the new version applies from 1 November 2026. -/
  | point1
  /-- Point (2): the new version applies from 2 November 2028. -/
  | point2
  /-- Point (3): Art. 64, new version from 1 January 2027. -/
  | point3
  deriving DecidableEq, Repr

/-- Art. 97, second paragraph: the date of application of each point. Point (2) uses `reformDate`
    of `SocialSecurity`. -/
def Stage.date : Stage → Date
  | .point1 => amendmentDate
  | .point2 => reformDate
  | .point3 => art64Date

/-- An article number of the implementing Regulation: `⟨85, true⟩` is Art. 85a (the only suffix
    in Art. 97 is "a"). -/
structure ArtNo where
  num : Nat
  a : Bool := false
  deriving DecidableEq, Repr

/-- A paragraph number: `num 2 true` is paragraph 2a; `minusOne` is paragraph -1 of Art. 56. -/
inductive Para where
  | minusOne
  | num (n : Nat) (a : Bool := false)
  deriving DecidableEq, Repr

/-- A provision listed in Art. 97: an article (all of it when `paras` is empty, otherwise the
    listed paragraphs) or an Annex of the implementing Regulation. -/
inductive Ref where
  | art (n : ArtNo) (paras : List Para)
  | annex (n : Nat)
  deriving DecidableEq, Repr

/-- One lettered entry of Art. 97, second paragraph (`letter` is `none` for point (3), which has
    no letters). -/
structure Entry where
  stage : Stage
  letter : Option Char
  refs : List Ref
  deriving DecidableEq, Repr

/-- Shorthands for the table: `p 2` is paragraph 2, `pa 1` paragraph 1a, `ar 14 [...]` Art. 14,
    `ara 85 []` Art. 85a. -/
abbrev p (n : Nat) : Para := .num n
abbrev pa (n : Nat) : Para := .num n true
abbrev ar (n : Nat) (ps : List Para) : Ref := .art ⟨n, false⟩ ps
abbrev ara (n : Nat) (ps : List Para) : Ref := .art ⟨n, true⟩ ps

/-- Art. 97, second paragraph, point (1)(a) to (q): provisions applying in their version in
    force from 1 November 2026 from that date. -/
def point1 : List Entry :=
  [⟨.point1, 'a', [ar 1 [p 2]]⟩,
   ⟨.point1, 'b', [ar 2 [pa 2, p 5, p 6]]⟩,
   ⟨.point1, 'c', [ar 3 [p 3]]⟩,
   ⟨.point1, 'd', [ar 19 [p 2, p 3]]⟩,
   ⟨.point1, 'e', [ar 26 [p 4]]⟩,
   ⟨.point1, 'f', [ar 43 [p 3]]⟩,
   ⟨.point1, 'g', [ar 65 []]⟩,
   ⟨.point1, 'h', [ar 66 [p 2]]⟩,
   ⟨.point1, 'i', [ar 68 [p 2]]⟩,
   ⟨.point1, 'j', [ar 75 [p 1, p 3, p 4]]⟩,
   ⟨.point1, 'k', [ara 85 [], ar 86 [], ara 86 []]⟩,
   ⟨.point1, 'l', [ar 87 [p 4, p 6]]⟩,
   ⟨.point1, 'm', [ara 87 []]⟩,
   ⟨.point1, 'n', [ar 89 [p 3]]⟩,
   ⟨.point1, 'o', [ar 92 [], ar 93 [], ara 94 []]⟩,
   ⟨.point1, 'p', [ar 96 [p 1, pa 1]]⟩,
   ⟨.point1, 'q', [.annex 1]⟩]

/-- Art. 97, second paragraph, point (2)(a) to (v): provisions applying in their version in
    force from 1 November 2026 from 2 November 2028. Point (2)(t) "Articles 79 to 82" is read as
    including Art. 81a. -/
def point2 : List Entry :=
  [⟨.point2, 'a', [ar 5 [p 2, p 3, p 4, p 5]]⟩,
   ⟨.point2, 'b', [ar 14 [p 1, pa 1, p 3, pa 5, p 10, p 12]]⟩,
   ⟨.point2, 'c', [ar 15 []]⟩,
   ⟨.point2, 'd', [ar 16 [p 1, p 2, p 3, p 5]]⟩,
   ⟨.point2, 'e', [ara 19 []]⟩,
   ⟨.point2, 'f', [ar 20 [p 3, p 4]]⟩,
   ⟨.point2, 'g', [ar 25 [p 1, p 3]]⟩,
   ⟨.point2, 'h', [ar 31 [p 2]]⟩,
   ⟨.point2, 'i', [ar 32 [p 1]]⟩,
   ⟨.point2, 'j', [ar 54 [p 1]]⟩,
   ⟨.point2, 'k', [ara 54 []]⟩,
   ⟨.point2, 'l', [ar 55 [p 1, p 4, p 5, p 7]]⟩,
   ⟨.point2, 'm', [ar 56 [.minusOne, p 1, p 3]]⟩,
   ⟨.point2, 'n', [ara 56 []]⟩,
   ⟨.point2, 'o', [ar 67 [p 3, p 7]]⟩,
   ⟨.point2, 'p', [ar 70 []]⟩,
   ⟨.point2, 'q', [ar 72 [p 1]]⟩,
   ⟨.point2, 'r', [ar 73 [], ar 77 []]⟩,
   ⟨.point2, 's', [ar 78 [p 1, p 2, p 3, p 4, p 6]]⟩,
   ⟨.point2, 't', [ar 79 [], ar 80 [], ar 81 [], ara 81 [], ar 82 [], ar 84 []]⟩,
   ⟨.point2, 'u', [ar 85 [p 1, pa 1]]⟩,
   ⟨.point2, 'v', [.annex 5, .annex 6]⟩]

/-- Art. 97, second paragraph, point (3): Art. 64, in its version in force from 1 November 2026,
    applies from 1 January 2027. -/
def point3 : List Entry := [⟨.point3, none, [ar 64 []]⟩]

/-- The whole table of Art. 97, second paragraph. -/
def art97Table : List Entry := point1 ++ point2 ++ point3

/-- A provision asked about: an article, or one of its paragraphs, or an Annex. -/
inductive Query where
  | art (n : ArtNo) (para : Option Para)
  | annex (n : Nat)
  deriving DecidableEq, Repr

/-- The entry `r` lists the provision `q`: the same Annex, the whole of the same article, or the
    paragraph asked about. An article asked about without a paragraph is listed only if the
    table lists the whole article. -/
def Ref.covers : Ref → Query → Bool
  | .art n ps, .art m para =>
    n == m && (ps.isEmpty || match para with
      | some x => ps.contains x
      | none => false)
  | .annex n, .annex m => n == m
  | _, _ => false

/-- Art. 97, second paragraph: the point that lists the provision, if any. -/
def stageOf (q : Query) : Option Stage :=
  (art97Table.find? fun e => e.refs.any (·.covers q)).map (·.stage)

/-- Art. 97, third paragraph: the last day of the Luxembourg timeframe, 2 November 2031, or
    2 November 2033 if Luxembourg notified the prolongation under the fourth paragraph. -/
def luxembourgLastDay (prolonged : Bool) : Date :=
  if prolonged then ⟨2033, 11, 2⟩ else ⟨2031, 11, 2⟩

/-- Art. 97, third paragraph: the provisions kept in their old version for persons whose last
    competent Member State was Luxembourg: Arts. 56 and 70 and Annex 5. -/
def luxembourgCovers : Query → Bool
  | .art ⟨56, false⟩ _ | .art ⟨70, false⟩ _ | .annex 5 => true
  | _ => false

/-- Art. 97, second, third and fourth paragraphs: the date from which the new version of a
    provision applies. `luxembourgLast`: during the last activity as an employed or self-employed
    person, Luxembourg was the competent Member State. Assumption: the third paragraph includes
    its last day, so the new version applies from the next day. `none`: the provision is not
    listed in Art. 97 (for example Art. 56(2), which was not amended). -/
def newVersionFrom (q : Query) (luxembourgLast prolonged : Bool) : Option Date :=
  if luxembourgLast && luxembourgCovers q && (stageOf q).isSome then
    some ((luxembourgLastDay prolonged).addDays 1)
  else (stageOf q).map Stage.date

/-- Art. 97, third paragraph: Art. 56a, which applies from 2 November 2028 (point (2)(n)), does not
    bind Luxembourg until the end of the timeframe. Assumption: the exclusion is read at the level
    of the Member State. -/
def art56aBinds (s : MemberState) (d : Date) (prolonged : Bool) : Bool :=
  decide (reformDate ≤ d) && !(s == .LU && decide (d ≤ luxembourgLastDay prolonged))

/-- Art. 97, second paragraph, point (2), and third and fourth paragraphs: the version of
    Arts. 56 and 70 and Annex 5 applicable on a date to a person. -/
def unemploymentVersion (d : Date) (luxembourgLast prolonged : Bool) : Version :=
  if luxembourgLast && decide (d ≤ luxembourgLastDay prolonged) then .current else versionOn d

/-- The other reading of the third paragraph: the new version applies from 2 November 2031 (or
    2033) itself. -/
def unemploymentVersionExclusive (d : Date) (luxembourgLast prolonged : Bool) : Version :=
  if luxembourgLast && decide (d < luxembourgLastDay prolonged) then .current else versionOn d

/-! ### Theorems on the table -/

/-- Art. 97, second paragraph: 17 entries in point (1), 22 in point (2) and one in point (3). -/
theorem table_sizes : point1.length = 17 ∧ point2.length = 22 ∧ point3.length = 1 := by decide

/-- Each entry sits in the list of its own point. -/
theorem stages_consistent :
    point1.all (·.stage == .point1) ∧ point2.all (·.stage == .point2) ∧
      point3.all (·.stage == .point3) := by decide

/-- Two provisions listed in Art. 97 overlap: the same Annex, or the same article with a common
    paragraph or with one of them listing the whole article. -/
def Ref.overlaps : Ref → Ref → Bool
  | .art n ps, .art m qs => n == m && (ps.isEmpty || qs.isEmpty || ps.any (qs.contains ·))
  | .annex n, .annex m => n == m
  | _, _ => false

/-- All the provisions of the table with their point. -/
def allRefs : List (Stage × Ref) := art97Table.flatMap fun e => e.refs.map (e.stage, ·)

/-- No provision is listed twice, so no provision has two dates of application. -/
def noProvisionListedTwice : List (Stage × Ref) → Bool
  | [] => true
  | (_, r) :: rest => rest.all (fun (_, r') => !r.overlaps r') && noProvisionListedTwice rest

theorem art97_no_overlap : noProvisionListedTwice allRefs = true := by decide

/-- The dates of the three points are in the order 1 November 2026, 1 January 2027,
    2 November 2028, all after the entry into force of the implementing Regulation. -/
theorem stage_dates_ordered :
    entryIntoForce < Stage.point1.date ∧ Stage.point1.date < Stage.point3.date ∧
      Stage.point3.date < Stage.point2.date := by decide

/-- Point (2) is the switch of `versionOn`: on every date, the new version of a point (2)
    provision applies exactly when `versionOn` says `reformed`. -/
theorem point2_is_versionOn (d : Date) :
    (Stage.point2.date ≤ d ↔ versionOn d = .reformed) := by
  unfold versionOn Stage.date
  split <;> simp_all

/-- Art. 97, third paragraph: the provisions kept for Luxembourg are all point (2) provisions. -/
theorem luxembourg_only_point2 :
    stageOf (.art ⟨56, false⟩ (some (p 1))) = some .point2 ∧
      stageOf (.art ⟨70, false⟩ none) = some .point2 ∧ stageOf (.annex 5) = some .point2 ∧
      stageOf (.art ⟨56, true⟩ none) = some .point2 := by decide

/-- Every date given by Art. 97 is on or after 1 November 2026, the entry into force of
    Regulation (EU) 2026/2359: no new version applies earlier. -/
theorem newVersionFrom_ge (q : Query) (lu pr : Bool) (d : Date)
    (h : newVersionFrom q lu pr = some d) : amendmentDate ≤ d := by
  unfold newVersionFrom at h
  split at h
  · cases pr <;> simp [luxembourgLastDay] at h <;> subst h <;> decide
  · cases hs : stageOf q with
    | none => simp [hs] at h
    | some s => cases s <;> simp [hs, Stage.date] at h <;> subst h <;> decide

/-- The Luxembourg derogation postpones the new version: it never applies earlier for a person
    whose last competent State was Luxembourg. -/
theorem luxembourg_later (q : Query) (pr : Bool) (d d' : Date)
    (h : newVersionFrom q false pr = some d) (h' : newVersionFrom q true pr = some d') :
    d ≤ d' := by
  unfold newVersionFrom at h h'
  by_cases hc : luxembourgCovers q = true
  · simp only [Bool.false_and, Bool.false_eq_true, ite_false] at h
    cases hs : stageOf q with
    | none => simp [hs] at h
    | some s =>
      simp only [Bool.true_and, hc, hs, Option.isSome_some, ite_true, Option.some.injEq] at h'
      subst h'
      cases s <;> cases pr <;> simp [hs, Stage.date] at h <;> subst h <;> decide
  · simp only [Bool.true_and, hc, Bool.false_eq_true, ite_false, Bool.false_and] at h h'
    rw [h] at h'
    cases h'
    exact Nat.le_refl _

/-- Agreement with `SocialSecurity.art65Version` (Art. 91, fourth paragraph, of the basic
    Regulation, selected by the date of the claim): on the day of the claim, the same person gets
    the same version of Arts. 56 and 70 of the implementing Regulation as of Art. 65 of the basic
    Regulation. -/
theorem agrees_with_art65Version (u : UnemployedPerson) :
    unemploymentVersion u.claimDate (u.competent == .LU) u.luxembourgProlonged =
      art65Version u := by
  unfold unemploymentVersion art65Version luxembourgLastDay
  cases u.luxembourgProlonged <;> simp

/-- The two readings of "until 2 November 2031" differ only on that day (or on
    2 November 2033). -/
theorem luxembourg_readings_differ_only_on_last_day (d : Date) (lu pr : Bool)
    (h : d.toDays ≠ (luxembourgLastDay pr).toDays) :
    unemploymentVersion d lu pr = unemploymentVersionExclusive d lu pr := by
  unfold unemploymentVersion unemploymentVersionExclusive
  have : (d ≤ luxembourgLastDay pr) ↔ (d < luxembourgLastDay pr) := by
    show d.toDays ≤ _ ↔ d.toDays < _
    omega
  simp [this]

/-! ## Medical examinations and administrative checks (Art. 87) -/

/-- The wording of a provision amended with effect from 1 November 2026. -/
inductive Wording where
  /-- The text in force until 31 October 2026. -/
  | original
  /-- The text as amended by Regulation (EU) 2026/2359, from 1 November 2026. -/
  | amended
  deriving DecidableEq, Repr

/-- Art. 97, second paragraph, point (1): the wording applicable on a date. -/
def wordingOn (d : Date) : Wording := if amendmentDate ≤ d then .amended else .original

/-- The kinds of check of Art. 87. -/
inductive CheckKind where
  /-- Para. 1: a medical examination. -/
  | medicalExamination
  /-- Para. 3: an administrative check. -/
  | administrativeCheck
  /-- Para. 4: determining or checking the state of dependence of a recipient or claimant of
      long-term care benefits (paras. 2 and 3 apply). -/
  | dependence
  deriving DecidableEq, Repr

/-- A check requested by a debtor institution, concerning a recipient or claimant of benefits or
    a member of his or her family. -/
structure Check where
  kind : CheckKind
  /-- The date on which the check is carried out (Assumption: it selects the wording of
      para. 6). -/
  date : Date
  /-- The Member State in which the debtor institution is located. -/
  debtorState : MemberState
  /-- The Member State in which the person concerned is staying or residing. -/
  stayState : MemberState
  /-- The debtor institution requested the check from the institution of the place of stay or
      residence. -/
  requested : Bool := true
  /-- The effective amount of the expenses of the check (para. 6). -/
  expenses : Nat := 0
  /-- Para. 6, second sentence (new): the requested institution also uses the findings for the
      granting of benefits for its own account to the person concerned under the legislation it
      applies. -/
  usedForOwnBenefits : Bool := false
  deriving DecidableEq, Repr

/-- Art. 87(1), (3) and (4): the Member State whose institution of the place of stay or residence
    carries out the check, under the procedures of the legislation it applies; `none` when
    Art. 87 does not apply (the person is in the debtor institution's Member State, or no request
    was made). -/
def examiningState (c : Check) : Option MemberState :=
  if c.debtorState ≠ c.stayState && c.requested then some c.stayState else none

/-- Art. 87(2), applied by paras. 3 and 4: the debtor institution is bound by the findings of the
    institution of the place of stay or residence. Assumption: unless it has the beneficiary
    examined by a doctor of its choice (Case C-45/90 Paletta, on Art. 18 of Regulation 574/72). -/
def findingsBind (c : Check) (ownDoctor : Bool) : Bool :=
  (examiningState c).isSome && !ownDoctor

/-- Art. 87(2), second subparagraph: the beneficiary may be asked to return to the Member State of
    the debtor institution only if able to make the journey without prejudice to his or her health
    and if the debtor institution pays the cost of travel and accommodation. -/
def mayAskToReturn (fitToTravel debtorPaysTravel : Bool) : Bool := fitToTravel && debtorPaysTravel

/-- The provision of the basic Regulation that identifies the long-term care benefits of
    Art. 87(4). -/
inductive LtcReference where
  /-- Art. 34 of the basic Regulation (wording until 31 October 2026). -/
  | art34
  /-- Art. 1(vb) of the basic Regulation (wording from 1 November 2026; that definition applies
      from 2 November 2028 under Art. 91, third paragraph, point (2)(a), of the basic
      Regulation). -/
  | art1vb
  deriving DecidableEq, Repr

/-- Art. 87(4) in its two wordings. -/
def ltcReference (d : Date) : LtcReference :=
  match wordingOn d with
  | .original => .art34
  | .amended => .art1vb

/-- Art. 87(6): the amount the debtor institution refunds to the institution that carried out
    the check, as an exception to the free administrative cooperation of Art. 76(2) of the basic
    Regulation: the effective expenses; under the wording from 1 November 2026, nothing if that
    institution also uses the findings for benefits for its own account. -/
def refund (c : Check) : Nat :=
  if (examiningState c).isNone then 0
  else
    match wordingOn c.date with
    | .original => c.expenses
    | .amended => if c.usedForOwnBenefits then 0 else c.expenses

/-- Art. 87(1) and (3): a check is carried out by the institution of another Member State only if
    the person is there; never by an institution of the debtor's own State under Art. 87. -/
theorem examiningState_other (c : Check) (s : MemberState) (h : examiningState c = some s) :
    s = c.stayState ∧ s ≠ c.debtorState := by
  unfold examiningState at h
  split at h
  · rename_i hc
    simp only [Option.some.injEq] at h
    subst h
    simp only [Bool.and_eq_true, decide_eq_true_eq] at hc
    exact ⟨rfl, fun e => hc.1 e.symm⟩
  · cases h

/-- Art. 87(2): the debtor institution that has the beneficiary examined by its own doctor is not
    bound. -/
theorem own_doctor_not_bound (c : Check) : findingsBind c true = false := by
  simp [findingsBind]

/-- Art. 87(6): the refund never exceeds the effective expenses. -/
theorem refund_le (c : Check) : refund c ≤ c.expenses := by
  unfold refund
  split
  · omega
  · split
    · omega
    · split <;> omega

/-- Art. 87(6), wording until 31 October 2026: every requested check is refunded in full. -/
theorem refund_original (c : Check) (hd : c.date < amendmentDate)
    (he : (examiningState c).isSome) : refund c = c.expenses := by
  have hw : wordingOn c.date = .original := by
    unfold wordingOn
    have : ¬ amendmentDate ≤ c.date := by
      show ¬ amendmentDate.toDays ≤ c.date.toDays
      have : c.date.toDays < amendmentDate.toDays := hd
      omega
    simp [this]
  have hn : (examiningState c).isNone = false := by
    cases h : examiningState c <;> simp_all
  simp [refund, hw, hn]

/-- Art. 87(6), second sentence, from 1 November 2026: no refund when the requested institution
    also uses the findings for benefits for its own account. -/
theorem refund_amended_shared (c : Check) (hd : amendmentDate ≤ c.date)
    (hu : c.usedForOwnBenefits = true) : refund c = 0 := by
  have hw : wordingOn c.date = .amended := by simp [wordingOn, hd]
  simp [refund, hw, hu]

/-- The amendment of Art. 87(6) only ever lowers the refund. -/
theorem refund_amendment_lowers (c : Check) :
    refund { c with date := amendmentDate } ≤ refund { c with date := ⟨2026, 10, 31⟩ } := by
  have h1 : wordingOn amendmentDate = .amended := by decide
  have h2 : wordingOn ⟨2026, 10, 31⟩ = .original := by decide
  simp only [refund, examiningState, h1, h2]
  cases c.usedForOwnBenefits <;> simp

/-! ## Evaluation (Art. 87a) -/

/-- Art. 87a, first paragraph: the Commission carries out its evaluation by 2 November 2031. -/
def evaluationDeadline : Date := ⟨2031, 11, 2⟩

/-- Art. 87a: the subjects of the evaluation. -/
inductive EvaluationSubject where
  /-- Compliance with the time limits of Title II of the implementing Regulation. -/
  | titleIITimeLimits
  /-- The implementation of Art. 14(5a) of the implementing Regulation. -/
  | art14_5a
  /-- Whether to extend the scope of long-term care benefits to work-related benefits (second
      paragraph). -/
  | ltcWorkRelated
  deriving DecidableEq, Repr

/-- Art. 87a: the evaluation is on time if carried out on or before 2 November 2031; Art. 87a
    applies from 1 November 2026 (Art. 97, second paragraph, point (1)(m)), so no earlier
    obligation exists. -/
def evaluationOnTime (done : Date) : Bool := decide (done ≤ evaluationDeadline)

/-- Art. 87a: the evaluation falls due while the Luxembourg derogation of Art. 97, third
    paragraph, still applies, so the Commission evaluates before the new Arts. 56 and 70 have
    applied to persons last insured in Luxembourg. -/
theorem evaluation_before_luxembourg_switch (pr : Bool) (q : Query) (d : Date)
    (hq : luxembourgCovers q = true) (h : newVersionFrom q true pr = some d) :
    evaluationDeadline < d := by
  unfold newVersionFrom at h
  cases hs : stageOf q with
  | none => simp [hs, hq] at h
  | some s =>
    simp only [hq, hs, Bool.true_and, Option.isSome_some, ite_true, Option.some.injEq] at h
    subst h
    cases pr <;> decide

/-! ## Who does what (Arts. 87a, 88, 89, 90, 91 and 95) -/

/-- The actors of Title V. -/
inductive Actor where
  | memberStates
  | competentAuthorities
  | commission
  | administrativeCommission
  /-- The Advisory Committee of Art. 75 of the basic Regulation. -/
  | advisoryCommittee
  deriving DecidableEq, Repr

/-- The tasks of Title V. -/
inductive Task where
  /-- Art. 87a, first and third paragraphs: evaluation and report to the European Parliament,
      the Council and the Economic and Social Committee. -/
  | evaluateAndReport
  /-- Art. 87a, third paragraph: provide the Commission with the information for the report. -/
  | informForEvaluation
  /-- Art. 88(1): notify the details of the bodies of Art. 1(m), (q) and (r) of the basic
      Regulation, Art. 1(2)(a) and (b) of the implementing Regulation and designated
      institutions. -/
  | notifyBodies
  /-- Art. 88(3): structure, content, detailed arrangements, common format and model of the
      notification. -/
  | notificationFormat
  /-- Art. 88(4): establish and manage the public database of Annex 4. -/
  | manageDatabase
  /-- Art. 88(4): input of the national contact information into the database. -/
  | inputContactInformation
  /-- Art. 88(4): accuracy of that input. -/
  | ensureAccuracy
  /-- Art. 88(5): keep the notified information up to date. -/
  | keepUpToDate
  /-- Art. 89(1): prepare the information on rights and formalities, disseminate it online where
      possible, keep it updated, monitor the quality of services. -/
  | prepareInformation
  /-- Art. 89(2): opinions and recommendations on the information. -/
  | adviseOnInformation
  /-- Art. 89(3) (until 31 October 2026): ensure that institutions are aware of and apply the
      Union provisions, including the decisions of the Administrative Commission. -/
  | ensureInstitutionsApply
  /-- Art. 90: fix the date for determining the exchange rate. -/
  | fixExchangeRateDate
  /-- Art. 91: compile statistics and forward them to the secretariat of the Administrative
      Commission. -/
  | compileStatistics
  /-- Art. 91: define the plan and method of the statistics. -/
  | statisticsMethod
  /-- Art. 91: disseminate the statistical information. -/
  | disseminateStatistics
  /-- Art. 95(1): agree an extension of the transitional periods for electronic exchanges. -/
  | extendTransition
  /-- Art. 95(2): lay down the practical arrangements for the transitional periods. -/
  | transitionArrangements
  deriving DecidableEq, Repr

/-- Who is responsible for each task. -/
def responsible : Task → Actor
  | .evaluateAndReport => .commission
  | .informForEvaluation => .memberStates
  | .notifyBodies => .memberStates
  | .notificationFormat => .administrativeCommission
  | .manageDatabase => .commission
  | .inputContactInformation => .memberStates
  | .ensureAccuracy => .memberStates
  | .keepUpToDate => .memberStates
  | .prepareInformation => .administrativeCommission
  | .adviseOnInformation => .advisoryCommittee
  | .ensureInstitutionsApply => .competentAuthorities
  | .fixExchangeRateDate => .administrativeCommission
  | .compileStatistics => .competentAuthorities
  | .statisticsMethod => .administrativeCommission
  | .disseminateStatistics => .commission
  | .extendTransition => .administrativeCommission
  | .transitionArrangements => .administrativeCommission

/-- Whether the task is an obligation ("shall") rather than a power ("may"): Art. 89(2) and
    Art. 95(1), third subparagraph, confer powers. -/
def mandatory : Task → Bool
  | .adviseOnInformation | .extendTransition => false
  | _ => true

/-- The task exists on the date: Art. 87a applies from 1 November 2026 (Art. 97, second
    paragraph, point (1)(m)); Art. 89(3) was deleted with effect from that date (point (1)(n)). -/
def taskExists (t : Task) (d : Date) : Bool :=
  match t with
  | .evaluateAndReport | .informForEvaluation => decide (amendmentDate ≤ d)
  | .ensureInstitutionsApply => decide (entryIntoForce ≤ d) && decide (d < amendmentDate)
  | _ => decide (entryIntoForce ≤ d)

/-- Arts. 87a, 88(4) and 91: the Commission establishes and manages the database, evaluates and
    disseminates statistics, and nothing else; in particular it never answers for the content of
    the database (input, accuracy and updating are the Member States'). -/
theorem commission_tasks (t : Task) (h : responsible t = .commission) :
    t = .evaluateAndReport ∨ t = .manageDatabase ∨ t = .disseminateStatistics := by
  cases t <;> simp_all [responsible]

/-- Art. 89(3) and Art. 97, second paragraph, point (1)(n): from 1 November 2026 the competent
    authorities' duty to ensure that institutions apply Union law no longer exists in Art. 89. -/
theorem art89_3_gone (d : Date) (h : amendmentDate ≤ d) :
    taskExists .ensureInstitutionsApply d = false := by
  have : ¬ d < amendmentDate := by
    show ¬ d.toDays < amendmentDate.toDays
    have : amendmentDate.toDays ≤ d.toDays := h
    omega
  simp [taskExists, this]

/-- Art. 91: the competent authorities' only obligations in Title V on 12 December 2026 are the
    statistics (Art. 89(3) having gone). -/
theorem competent_authorities_2026 (t : Task) (h : responsible t = .competentAuthorities)
    (he : taskExists t ⟨2026, 12, 12⟩ = true) : t = .compileStatistics := by
  cases t <;> first | rfl | (simp [responsible] at h) | (revert he; decide) | skip
  all_goals exact absurd he (by decide)

/-- A body notified under Art. 88(1). -/
inductive Body where
  /-- Art. 1(m) of the basic Regulation. -/
  | competentAuthority
  /-- Art. 1(q) of the basic Regulation. -/
  | competentInstitution
  /-- Art. 1(r) of the basic Regulation. -/
  | institutionOfResidence
  | institutionOfStay
  /-- Art. 1(2)(b) of the implementing Regulation. -/
  | liaisonBody
  /-- Art. 1(2)(a) of the implementing Regulation. -/
  | accessPoint
  /-- An institution designated in accordance with the implementing Regulation. -/
  | designatedInstitution
  deriving DecidableEq, Repr

/-- An entry of the database of Art. 88(4) and Annex 4. -/
structure Notification where
  state : MemberState
  body : Body
  /-- Art. 88(2): identification code. -/
  identificationCode : Option String
  /-- Art. 88(2): electronic address. -/
  electronicAddress : Option String
  deriving DecidableEq, Repr

/-- Art. 88(2): the body has an electronic identity, an identification code and an electronic
    address. -/
def hasElectronicIdentity (n : Notification) : Bool :=
  n.identificationCode.isSome && n.electronicAddress.isSome

/-- Art. 88(4): the Member State responsible for the accuracy of an entry is the Member State that
    notified it. -/
def accuracyResponsibility (n : Notification) : MemberState := n.state

/-! ## Currency conversion (Art. 90, Decision H12) -/

/-- Decision H12, para. 8: it applies from its publication, 28 February 2022 (OJ C 93). -/
def h12From : Date := ⟨2022, 2, 28⟩

/-- An operation for which Decision H12 fixes the date of the rate. -/
inductive Operation where
  /-- Para. 2: any other operation, on the day it is performed. -/
  | other (performed : Date)
  /-- Paras. 3(a) and 4: first calculation or recalculation of a benefit where amounts of a
      period before the date for which the benefit is calculated are taken into account: the
      last day of that period. -/
  | periodAmounts (periodEnd : Date)
  /-- Paras. 3(b) and 4: one amount is taken into account: the first day of the month
      immediately preceding the month when the provision must be applied. -/
  | singleAmount (applied : Date)
  /-- Para. 5: recalculation of a regularly indexed benefit: the first day of the month preceding
      the month when the indexation is due, unless national legislation provides otherwise
      (`nationalDate`). -/
  | indexation (due : Date) (nationalDate : Option Date)
  /-- Para. 6(a): offsetting from arrears or ongoing payments: the ECB working day immediately
      preceding the day the applicant party sent the final request. -/
  | offsetting (finalRequestSent : Date)
  /-- Para. 6(b): recovery: the ECB working day immediately preceding the day the applicant party
      sent the first request. -/
  | recovery (firstRequestSent : Date)
  /-- Para. 7: comparison under Art. 65(6) and (7) of the basic Regulation and Art. 70 of the
      implementing Regulation: the first day of the calendar month in which the reimbursable
      period ended. -/
  | unemploymentReimbursement (periodEnd : Date)
  deriving DecidableEq, Repr

/-- The first day of the month preceding the month of the date. -/
def firstOfPrecedingMonth (d : Date) : Date :=
  if d.month ≤ 1 then ⟨d.year - 1, 12, 1⟩ else ⟨d.year, d.month - 1, 1⟩

/-- Search backwards from day number `n` for a working day (`Reg1182_71.isWorkingDay`: neither a
    weekend nor a listed holiday), with `fuel` steps. -/
def searchBack (hol : List Date) : Nat → Nat → Option Nat
  | 0, _ => none
  | f + 1, n => if Reg1182_71.isWorkingDay hol n then some n else searchBack hol f (n - 1)

/-- Decision H12, para. 6: the ECB working day immediately preceding a date. `ecbClosed` lists the
    weekdays on which the ECB publishes no reference rate (an input: the TARGET closing days). -/
def precedingEcbDay (ecbClosed : List Date) (d : Date) : Option Date :=
  if d.toDays = 0 then none
  else (searchBack ecbClosed d.toDays (d.toDays - 1)).map Date.ofDays

/-- Decision H12: the date whose ECB reference rate is used. -/
def rateDate (ecbClosed : List Date) : Operation → Option Date
  | .other d => some d
  | .periodAmounts e => some e
  | .singleAmount a => some (firstOfPrecedingMonth a)
  | .indexation due national => some (national.getD (firstOfPrecedingMonth due))
  | .offsetting s => precedingEcbDay ecbClosed s
  | .recovery s => precedingEcbDay ecbClosed s
  | .unemploymentReimbursement e => some ⟨e.year, e.month, 1⟩

/-- Art. 90: an ECB euro reference rate, in units of the currency per euro, in ten-thousandths
    (the euro itself is `10000`). -/
abbrev Rate := Nat

/-- Art. 90: converts an amount from a currency quoted at `fromRate` to one quoted at `toRate`,
    through the two ECB euro rates (Assumption: the cross rate), rounded down. -/
def convert (amount : Nat) (fromRate toRate : Rate) : Nat := amount * toRate / fromRate

/-- The search finds a working day, not after its starting point, and no working day lies between
    the two. -/
theorem searchBack_spec (hol : List Date) (f n m : Nat) (h : searchBack hol f n = some m) :
    Reg1182_71.isWorkingDay hol m = true ∧ m ≤ n ∧
      ∀ k, m < k → k ≤ n → Reg1182_71.isWorkingDay hol k = false := by
  induction f generalizing n with
  | zero => simp [searchBack] at h
  | succ f ih =>
    simp only [searchBack] at h
    split at h
    · rename_i hw
      simp only [Option.some.injEq] at h
      subst h
      exact ⟨hw, Nat.le_refl _, fun k h1 h2 => absurd h2 (by omega)⟩
    · rename_i hw
      obtain ⟨h1, h2, h3⟩ := ih (n - 1) h
      refine ⟨h1, by omega, fun k hk1 hk2 => ?_⟩
      by_cases hk : k ≤ n - 1
      · exact h3 k hk1 hk
      · have : k = n := by omega
        subst this
        simpa using hw

/-- Decision H12, para. 6: the date found is an ECB working day strictly before the request, and
    it is the latest one. -/
theorem precedingEcbDay_spec (hol : List Date) (d r : Date) (h : precedingEcbDay hol d = some r) :
    Reg1182_71.isWorkingDay hol r.toDays = true ∧ r.toDays < d.toDays ∧
      ∀ k, r.toDays < k → k < d.toDays → Reg1182_71.isWorkingDay hol k = false := by
  unfold precedingEcbDay at h
  split at h
  · cases h
  · rename_i h0
    cases hs : searchBack hol d.toDays (d.toDays - 1) with
    | none => simp [hs] at h
    | some m =>
      simp only [hs, Option.map_some, Option.some.injEq] at h
      subst h
      have hm := (Date.ofDays_spec m).2
      obtain ⟨h1, h2, h3⟩ := searchBack_spec hol _ _ m hs
      rw [hm]
      exact ⟨h1, by omega, fun k hk1 hk2 => h3 k hk1 (by omega)⟩

/-- Converting with the same rate on both sides changes nothing. -/
theorem convert_same (amount r : Nat) (hr : 0 < r) : convert amount r r = amount := by
  simp [convert, Nat.mul_div_cancel _ hr]

/-- Rounding down never favours either side: converting and converting back never gives more
    than the original amount. -/
theorem convert_round_trip_le (amount a b : Nat) :
    convert (convert amount a b) b a ≤ amount := by
  unfold convert
  have h1 : amount * b / a * a ≤ amount * b := Nat.div_mul_le_self _ _
  exact Nat.div_le_of_le_mul (by rw [Nat.mul_comm b amount]; exact h1)

/-- A larger amount never converts to a smaller one. -/
theorem convert_mono (x y a b : Nat) (h : x ≤ y) : convert x a b ≤ convert y a b :=
  Nat.div_le_div_right (Nat.mul_le_mul_right _ h)

/-! ## Transitional provisions (Art. 93, with Art. 87b of the basic Regulation) -/

/-- The transitional Articles of the basic Regulation. -/
inductive BasicTransitional where
  /-- Art. 87 (application from 1 May 2010). -/
  | art87
  /-- Art. 87a (Regulation (EU) No 465/2012). -/
  | art87a
  /-- Art. 87b (Regulation (EU) 2026/2359). -/
  | art87b
  deriving DecidableEq, Repr

/-- Art. 93 in its two wordings: the transitional Articles of the basic Regulation that apply to
    the situations covered by the implementing Regulation. -/
def art93 (d : Date) : List BasicTransitional :=
  match wordingOn d with
  | .original => [.art87]
  | .amended => [.art87, .art87a, .art87b]

/-- Art. 93 with Art. 87b(1) and (3) of the basic Regulation: the date from which a right under a
    provision listed in Art. 97, second paragraph, exists for a contingency on the given date. A
    right may relate to a contingency before the date of application, but none is acquired before
    that date. For a provision not listed, the date of the contingency. -/
def rightFrom (q : Query) (contingency : Date) : Date :=
  match stageOf q with
  | some s => CoordinationPrinciples.rightsFrom s.date contingency
  | none => contingency

/-- Art. 87b(1): no right under a listed provision before its date of application. -/
theorem rightFrom_ge (q : Query) (s : Stage) (c : Date) (h : stageOf q = some s) :
    s.date ≤ rightFrom q c := by
  simp only [rightFrom, h]
  exact CoordinationPrinciples.rightsFrom_ge _ _

/-- Art. 87b(3): a contingency before the date of application gives a right from that date. -/
theorem rightFrom_earlier_contingency (q : Query) (s : Stage) (c : Date)
    (h : stageOf q = some s) (hc : c < s.date) : rightFrom q c = s.date := by
  simp only [rightFrom, h]
  exact CoordinationPrinciples.contingency_before _ _ hc

/-! ## Transitional provisions relating to unemployment benefits (Art. 94a) -/

/-- Art. 94a(1): the version of Arts. 56 and 70 and Annex 5 for an unemployment benefit applied
    for on `submitted`, on a later date `d`: the old version continues for an application submitted
    when the old version applied to the person (Assumption), otherwise the version on `d`. -/
def art94a_1 (submitted d : Date) (luxembourgLast prolonged : Bool) : Version :=
  match unemploymentVersion submitted luxembourgLast prolonged with
  | .current => .current
  | .reformed => unemploymentVersion d luxembourgLast prolonged

/-- Art. 94a(2) and (3): the version of Art. 73 for a settlement of claims, and of Section 3 of
    Chapter III of Title IV for a request or contestation, started or made on `start`, on a later
    date `d`: the old version continues for anything started before 2 November 2028. -/
def art94a_2_3 (start d : Date) : Version :=
  match versionOn start with
  | .current => .current
  | .reformed => versionOn d

/-- Once the new version applies, it keeps applying. -/
theorem versionOn_mono (a b : Date) (h : a ≤ b) (ha : versionOn a = .reformed) :
    versionOn b = .reformed := by
  unfold versionOn at *
  split at ha
  · rename_i h1
    have : reformDate ≤ b := by
      show reformDate.toDays ≤ b.toDays
      have : reformDate.toDays ≤ a.toDays := h1
      have : a.toDays ≤ b.toDays := h
      omega
    simp [this]
  · cases ha

theorem unemploymentVersion_mono (a b : Date) (lu pr : Bool) (h : a ≤ b)
    (ha : unemploymentVersion a lu pr = .reformed) :
    unemploymentVersion b lu pr = .reformed := by
  unfold unemploymentVersion at *
  split at ha
  · cases ha
  · rename_i hn
    have hb : ¬ (lu && decide (b ≤ luxembourgLastDay pr)) = true := by
      intro hb
      apply hn
      simp only [Bool.and_eq_true, decide_eq_true_eq] at hb ⊢
      refine ⟨hb.1, ?_⟩
      show a.toDays ≤ (luxembourgLastDay pr).toDays
      have : a.toDays ≤ b.toDays := h
      have : b.toDays ≤ (luxembourgLastDay pr).toDays := hb.2
      omega
    simp only [hb]
    exact versionOn_mono a b h ha

/-- Art. 94a(1): the version is fixed on the day of the application and does not change while
    the claim is handled. -/
theorem art94a_1_fixed (submitted d : Date) (lu pr : Bool) (h : submitted ≤ d) :
    art94a_1 submitted d lu pr = unemploymentVersion submitted lu pr := by
  unfold art94a_1
  cases hv : unemploymentVersion submitted lu pr with
  | current => rfl
  | reformed => exact unemploymentVersion_mono submitted d lu pr h hv

/-- Art. 94a(1) keeps, for the whole handling of the claim, the version of Art. 65 of the basic
    Regulation that `SocialSecurity.art65Version` selects by the date of the claim. -/
theorem art94a_1_agrees_with_art65Version (u : UnemployedPerson) (d : Date)
    (h : u.claimDate ≤ d) :
    art94a_1 u.claimDate d (u.competent == .LU) u.luxembourgProlonged = art65Version u := by
  rw [art94a_1_fixed _ _ _ _ h, agrees_with_art65Version]

/-- Art. 94a(2) and (3): the same for settlements, requests and contestations. -/
theorem art94a_2_3_fixed (start d : Date) (h : start ≤ d) :
    art94a_2_3 start d = versionOn start := by
  unfold art94a_2_3
  cases hv : versionOn start with
  | current => rfl
  | reformed => exact versionOn_mono start d h hv

/-- Art. 94a(2) and (3) depart from the plain switch of Art. 97: a request made on
    1 November 2028 keeps the old version when it is handled in 2029. -/
theorem art94a_pending_request :
    art94a_2_3 ⟨2028, 11, 1⟩ ⟨2029, 3, 1⟩ = .current ∧ versionOn ⟨2029, 3, 1⟩ = .reformed := by
  decide

/-! ## Transitional period for electronic data exchanges (Art. 95) -/

/-- Art. 95(1): the transitional period may not exceed 24 months from the entry into force of the
    implementing Regulation (it ends before 1 May 2012), unless the Administrative Commission
    agreed an extension (an input: the first day on which the period no longer runs). -/
def transitionEnd (extension : Option Date) : Date :=
  extension.getD (entryIntoForce.addMonths 24)

/-- Art. 95(1): a Member State may still exchange data other than by electronic means under the
    transitional period on the date. -/
def inTransition (d : Date) (extension : Option Date) : Bool :=
  decide (entryIntoForce ≤ d) && decide (d < transitionEnd extension)

/-- Art. 95(1): without an extension, the transitional period ends on 30 April 2012. -/
theorem transition_24_months : transitionEnd none = ⟨2012, 5, 1⟩ := by decide

/-! ## Repeal of Regulation (EEC) No 574/72 (Art. 96) -/

/-- Art. 96(1), second subparagraph: the instruments for which Regulation 574/72 remains in
    force. -/
inductive Residual where
  /-- Point (a): Regulation (EC) No 859/2003 (third-country nationals). -/
  | thirdCountryNationals
  /-- Point (b): Regulation (EEC) No 1661/85 (Greenland). -/
  | greenland
  /-- Point (c): the EEA Agreement, the Agreement with Switzerland and other agreements referring
      to Regulation 574/72. -/
  | agreement
  deriving DecidableEq, Repr

/-- A situation for Art. 96: governed by one of the instruments of para. 1(a) to (c), or not. -/
structure Context96 where
  residual : Option Residual
  /-- The instrument has been repealed or amended on the basis of the implementing Regulation
      (an input). -/
  updated : Bool := false
  deriving DecidableEq, Repr

/-- Art. 96(1): Regulation 574/72 applies to the situation on the date, for its Article `art`:
    before 1 May 2010 always; afterwards only for the instruments of para. 1(a) to (c) not yet
    updated, and, from 1 November 2026, with the exception of its Art. 107 (Art. 97, second
    paragraph, point (1)(p)). -/
def reg574Applies (c : Context96) (d : Date) (art : Nat) : Bool :=
  if d < entryIntoForce then true
  else c.residual.isSome && !c.updated && (art != 107 || decide (d < amendmentDate))

/-- The currency conversion rule. -/
inductive ConversionRule where
  /-- Art. 107 of Regulation 574/72. -/
  | reg574Art107
  /-- Art. 90 of the implementing Regulation. -/
  | art90
  deriving DecidableEq, Repr

/-- Art. 96(1a), from 1 November 2026: for the instruments of para. 1, currency conversion is
    governed by Art. 90; before, by Art. 107 of Regulation 574/72 where that Regulation applied. -/
def conversionRule (c : Context96) (d : Date) : ConversionRule :=
  if reg574Applies c d 107 then .reg574Art107 else .art90

/-- The Regulation a reference to Regulation 574/72 points to. -/
inductive Implementing where
  | reg574
  | reg987
  deriving DecidableEq, Repr

/-- Art. 96(2): in Directive 98/49/EC and all other acts, a reference to Regulation 574/72 is read
    as a reference to the implementing Regulation. Assumption: not for the instruments for which
    para. 1 keeps Regulation 574/72 in force (para. 2 states no exception; without one, para. 1
    would have no effect). The article number `0` stands for any provision other than
    Art. 107. -/
def referenceTo574 (c : Context96) (d : Date) : Implementing :=
  if reg574Applies c d 0 then .reg574 else .reg987

/-- Art. 96(1a): from 1 November 2026, currency conversion is governed by Art. 90 in every
    situation. -/
theorem conversion_art90 (c : Context96) (d : Date) (h : amendmentDate ≤ d) :
    conversionRule c d = .art90 := by
  have h1 : ¬ d < entryIntoForce := by
    show ¬ d.toDays < entryIntoForce.toDays
    have : amendmentDate.toDays ≤ d.toDays := h
    have : entryIntoForce.toDays < amendmentDate.toDays := by decide
    omega
  have h2 : ¬ d < amendmentDate := by
    show ¬ d.toDays < amendmentDate.toDays
    have : amendmentDate.toDays ≤ d.toDays := h
    omega
  simp [conversionRule, reg574Applies, h1, h2]

/-- Art. 96(1): outside the instruments of para. 1(a) to (c), Regulation 574/72 has no effect from
    1 May 2010. -/
theorem repealed_general (c : Context96) (d : Date) (n : Nat) (hc : c.residual = none)
    (h : entryIntoForce ≤ d) : reg574Applies c d n = false := by
  have : ¬ d < entryIntoForce := by
    show ¬ d.toDays < entryIntoForce.toDays
    have : entryIntoForce.toDays ≤ d.toDays := h
    omega
  simp [reg574Applies, this, hc]

/-- Art. 96(1), second subparagraph, as amended: the other provisions of Regulation 574/72 keep
    applying to the instruments of points (a) to (c) not yet updated. -/
theorem residual_keeps_574 (c : Context96) (d : Date) (n : Nat) (hr : c.residual.isSome)
    (hu : c.updated = false) (hn : n ≠ 107) : reg574Applies c d n = true := by
  unfold reg574Applies
  split
  · rfl
  · simp [hr, hu, hn]

end EuLaw.Social.ImplementingFinalProvisions
