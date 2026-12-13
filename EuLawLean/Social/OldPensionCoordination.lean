import EuLawLean.Social.PensionCoordination
import EuLawLean.Social.PensionSpecialSchemes
import EuLawLean.Social.ThirdCountryNationalsSS

/-!
# Old-age and death pensions under Regulation (EEC) No 1408/71 (Title III, Chapter 3)

Source: Regulation (EEC) No 1408/71 of the Council of 14 June 1971 on the application of social
security schemes to employed persons, to self-employed persons and to members of their families
moving within the Community, OJ L 149, 5.7.1971, p. 2, ELI
<http://data.europa.eu/eli/reg/1971/1408/oj>, CELEX 31971R1408. Version used: the last
consolidated text, `01971R1408-20080707` (last amendment: Regulation (EC) No 592/2008),
retrieved from CELLAR on 12 December 2026. CELLAR has a later entry, `01971R1408-20100501`,
which only records the repeal by Regulation (EC) No 883/2004 and points back to the 2008
version. The text of Chapter 3 is the one of Regulation (EC) No 118/97 (the base `B` of the
consolidation), with Art. 44(3) as amended by Regulation (EC) No 1399/1999 (`M5`) and Art. 51a
as inserted by Regulation (EC) No 1606/98 (`M3`). Two errors of the English consolidated text
are read as the French text (`01971R1408-20080707`, French expression, also from CELLAR):
Art. 45(6) refers to "Article 81 (1) (a) (ii)", the French text to Art. 71(1)(a)(ii), the
provision on unemployed frontier workers that Art. 47(4) also cites; Art. 50 repeats "equal to
all the periods of insurance or residence", read once.

## When Regulation 1408/71 still applies

Art. 90(1), first subparagraph, of Regulation (EC) No 883/2004 (consolidated text
`02004R0883-20261101`) repeals 1408/71 from the date of application of 883/2004, 1 May 2010
(Art. 91, second paragraph). Under its second subparagraph, 1408/71 remains in force and
continues to have legal effect for the purposes of:
* (a) Regulation (EC) No 859/2003 (third-country nationals), as long as it is not repealed or
  modified. Art. 2 of Regulation (EU) No 1231/2010 repealed it from 1 January 2011 between the
  Member States bound by 1231/2010, which excludes the United Kingdom and Denmark (see
  `EuLawLean/Social/ThirdCountryNationalsSS.lean`, whose `regime` is reused here). From that
  date, 1408/71 governs a third-country national only in a relation with the United Kingdom,
  whose status on a given date is an input (`tcn_1408_needs_uk`).
* (b) Regulation (EEC) No 1661/85 (Greenland), as long as it is not repealed or modified.
* (c) the EEA Agreement, the Agreement with Switzerland on the free movement of persons, and other
  agreements referring to 1408/71, as long as they are not modified in the light of 883/2004.
  - Switzerland: Decision No 1/2012 of the EU-Swiss Joint Committee of 31 March 2012 (CELEX
    22012D0195) replaced Annex II to the Agreement; under its Art. 3 it entered into force on the
    day following its adoption, 1 April 2012. The new Annex II still lists 1408/71 "as applicable
    between Switzerland and the Member States before the entry into force of this Decision", and
    when referred to in 883/2004 or 987/2009 or for cases which occurred in the past.
  - EEA: Decision of the EEA Joint Committee No 76/2011 of 1 July 2011 (CELEX 22011D0076)
    incorporated 883/2004 and repealed 1408/71 under the Agreement. Under its Art. 4 it entered
    into force on the day following the last notification under Art. 103(1) of the Agreement;
    the text gives no date (constitutional requirements were indicated), so the date is an input.
  - Greenland and other agreements: whether and from when they were modified is an input.
Art. 96(1) of Regulation (EC) No 987/2009 (`02009R0987-20261101`) keeps the implementing
Regulation (EEC) No 574/72 alive for the same three purposes, except its Art. 107, with currency
conversion governed by Art. 90 of 987/2009 (Art. 96(1a)).

Between Member States of the Union, 1408/71 keeps an effect after 1 May 2010 through Art. 87
of 883/2004 (transitional provisions):
* Art. 87(1) to (3): no right under 883/2004 for a period before its date of application in the
  Member State concerned; earlier periods count; a contingency that arose earlier can give a
  right. A pension awarded under 1408/71 before that date stays as awarded.
* Art. 87(5) to (7): that pension may, at the request of the person concerned, be reviewed taking
  into account 883/2004; a request within two years of the date of application has effect from
  that date, without forfeiture or limitation; a later request from the date of the request,
  subject to more favourable national provisions (`reviewEffect`).
* Art. 87(9): Art. 55 of 883/2004 applies only to pensions not subject to Art. 46c of 1408/71 on
  the date of application of 883/2004. A pension that was subject to Art. 46c on 1 May 2010 is
  still governed by Art. 46c, whose division differs from that of Art. 55 (`reduction1408`,
  `division_matters`). This is the provision of Chapter 3 that keeps applying to pensions in
  payment between Member States.
`governing` returns the Regulation that governs a relation on a date.

## What is modelled

1. Art. 44: rights determined under the chapter, processing of a claim under all the legislations
   unless postponement is requested (reusing `Legislation`), and the exclusion of child increases
   and orphans' pensions (para. 3).
2. Art. 45: aggregation (para. 1), special schemes for employed persons and specific employments
   (para. 2), special schemes for self-employed persons listed in Annex IV, part B (para. 3),
   periods of special schemes in the general scheme (para. 4), the condition of being insured
   when the risk materialises (para. 5) and periods of full unemployment of the workers of
   Art. 71(1)(a)(ii) or (b)(ii) (para. 6).
3. Art. 46: independent benefit, theoretical amount and pro rata benefit (paras 1 and 2, reusing
   `award` and `proRata`), the optional waiver of the pro rata calculation (para. 1(b)), the
   highest amount after national reductions (para. 3) and multilateral conventions (para. 4).
4. Arts. 46a, 46b and 46c: benefits of the same kind and of a different kind, what is taken into
   account, the limits on the rules against overlapping, and the division of the amounts not
   paid among the benefits subject to reduction.
5. Art. 47: maximum period for a full benefit, calculation bases (para. 1), revalorisation
   (para. 2), members of the family residing in another Member State (para. 3) and the reference
   salary of unemployed persons (para. 4).
6. Art. 48: periods of less than one year, including which periods enter the ratio of
   Art. 46(2)(b) (`ratioPeriods`).
7. Art. 49: conditions not satisfied under every legislation and postponement, and the automatic
   recalculation.
8. Art. 50: supplement up to the minimum benefit of the State of residence.
9. Art. 51: revalorisation and recalculation.
10. Art. 51a: special schemes for civil servants.

Differences from Arts. 50 to 60 of Regulation 883/2004 proved below: the waiver of the pro rata
calculation is optional and conditioned differently (`waiver_optional_vs_mandatory`); the gross
amount of foreign benefits is always taken into account (`taken_le_taken1408`); Art. 46c divides
the amounts not paid, Art. 55 the amounts taken into account (`division_matters`); recalculation
under Art. 49(2) has no exception (`recalculation_wider`); a change in the personal situation is
not a ground of recalculation under Art. 51 (`treatments_differ_iff`); insurance in another
Member State satisfies the condition of insurance when the risk materialises without previous
insurance in the State concerned, but a benefit due elsewhere does not
(`insured_without_previous_insurance`, `benefit_due_elsewhere_not_enough`); a special scheme for
self-employed persons not listed in Annex IV, part B, aggregates all periods
(`unlisted_scheme_aggregates_more`).

Arithmetic: amounts are natural numbers (for example cents), periods are whole months. Divisions
round down; the Regulation sets no rounding rule and national rounding rules are not modelled.

## Case law

Operative parts read on CELLAR on 12 December 2026:
* Case 24/75 Petroni, 21 October 1975: Art. 46(3) of 1408/71 in its original wording, which
  limited the total of the benefits to the highest theoretical amount and reduced the benefits
  awarded under national law alone, is incompatible with Art. 51 of the EEC Treaty to the extent
  that it reduces a benefit acquired under national legislation alone. The version modelled
  gives the highest of the independent and pro rata benefits instead (`independent_le_award`).
* Case 64/77 Torri, 13 October 1977, and Case 22/81 Browning, 14 January 1982, on Art. 50: the
  supplement is due only where the legislation of the State of residence provides for a minimum
  pension, a specific guarantee of a minimum income in excess of what the periods of insurance
  and contributions alone give.
* Case C-282/11 Salgado Gonzalez, 21 February 2013: Art. 48 TFEU and Arts. 3, 46(2)(a) and
  47(1)(a) of 1408/71 preclude a national rule under which the theoretical amount of the pension
  of a self-employed worker is invariably calculated on the contribution bases of a fixed
  reference period before his last contribution in that State, with a fixed divisor, that cannot
  be adapted to the exercise of free movement. The national basis of calculation is an input.

## Assumptions (also stated at each definition)

* Art. 46(1)(b): the waiver depends on the comparison of the two calculations in the case at
  hand, within a rounding tolerance (an input); the list of Annex IV, part C, is read as
  describing those cases, not as a further condition.
* Art. 46(4): where the total due under a multilateral convention exceeds the total under the
  chapter, the convention keeps applying (Art. 6 replaces conventions "subject to" Art. 46(4)).
* Art. 46b(2)(b)(i): the English text says "a benefit of the same kind", Art. 54(2)(b)(i) of
  883/2004 "a benefit of the same type"; the French texts of both say "du même type", so the two
  rules are read as one and `sameKindRuleApplies` is reused.
* Art. 46c(3)(a): "the number of benefits subject to reduction, suspension or withdrawal" counts
  every benefit subject to the rules by default; `DivisorReading` gives the other reading, as for
  Art. 55(1)(c) of 883/2004. The national rule is an input mapping the benefit or income taken
  into account to the amount that would not be paid in strict application.
* Art. 48(2): the periods of less than one year are taken into account for Art. 46(2)(a) (the
  theoretical amount) but not for Art. 46(2)(b) (the ratio): the ratio of the other institutions
  rests on the periods of the institutions not relieved, so that they take the short periods
  over (`ratioPeriods`). Keeping the short periods in the ratio would give each institution
  less; `award_ratioPeriods_ge` shows the difference. Art. 57(2) of 883/2004 is the parallel rule.
* Art. 45(5): the procedures of Annex VI are an input that defaults to satisfied.
* Arts. 45(1) and 46: whether the conditions of a legislation are satisfied, the theoretical
  amount, the independent benefit and the minimum benefit are inputs (national law).
* The relations of `governing`: the Union relation assumes both States were Member States on the
  date; the date from which 1408/71 itself applied (1972 for the original Member States, later
  accessions) is not modelled.

Not modelled: the content of Annexes IV and VI (lists of schemes, of benefits and agreements,
and national procedures), the deduction of contributions under Art. 45(6), second subparagraph,
Art. 87(4) and (8) of 883/2004 (benefits suspended for nationality or residence, applicable
legislation), and the relations between Switzerland and the EEA EFTA States.
-/

namespace EuLaw.Social.OldPensionCoordination

open EuLaw.Time
open EuLaw.Social.SocialSecurity
open EuLaw.Social.PensionCoordination
open EuLaw.Social.PensionSpecialSchemes

/-! ## Which Regulation governs (Arts. 87, 90 and 91 of 883/2004, Art. 96 of 987/2009) -/

/-- Art. 91, second paragraph, of 883/2004: application from 1 May 2010, the date from which
    Art. 90(1) repeals 1408/71. -/
def application883 : Date := ⟨2010, 5, 1⟩

/-- Decision No 1/2012 of the EU-Swiss Joint Committee: adopted on 31 March 2012. -/
def adoptionSwiss : Date := ⟨2012, 3, 31⟩

/-- Art. 3 of Decision No 1/2012: entry into force on the day following its adoption. -/
def applicationSwiss : Date := adoptionSwiss.addDays 1

/-- Art. 3 of Decision No 1/2012: 1 April 2012. -/
theorem applicationSwiss_eq : applicationSwiss = ⟨2012, 4, 1⟩ := by decide

/-- The coordination Regulation that governs a relation. -/
inductive Coordination where
  /-- Regulation (EEC) No 1408/71 (with 574/72). -/
  | reg1408
  /-- Regulation (EC) No 883/2004 (with 987/2009). -/
  | reg883
  /-- Neither. -/
  | none
  deriving DecidableEq, Repr

/-- The framework of a relation between two States. -/
inductive Framework where
  /-- Two Member States of the Union, for a person covered by the Regulations in his or her own
      right (Art. 90(1), first subparagraph, of 883/2004). -/
  | union
  /-- Art. 90(1)(a): a third-country national, between the State of residence and another State;
      `uk` says whether the United Kingdom counts as a Member State on the date (an input of
      `ThirdCountryNationalsSS.Context`). -/
  | thirdCountryNational (uk : Bool) (residence partner : ThirdCountryNationalsSS.Country)
  /-- Art. 90(1)(c): the Agreement with Switzerland on the free movement of persons. -/
  | swiss
  /-- Art. 90(1)(c): the EEA Agreement, with the date of entry into force of EEA Joint Committee
      Decision No 76/2011 (an input). -/
  | eea (decision76 : Date)
  /-- Art. 90(1)(b) and (c): Regulation 1661/85 (Greenland) or another agreement referring to
      1408/71, with the date from which it was modified in the light of 883/2004, if any. -/
  | other (modifiedFrom : Option Date)
  deriving Repr

/-- Arts. 90(1) and 91 of 883/2004: the Regulation that governs a relation on a date. -/
def governing (f : Framework) (d : Date) : Coordination :=
  match f with
  | .union => if d < application883 then .reg1408 else .reg883
  | .thirdCountryNational uk a b =>
    match ThirdCountryNationalsSS.regime ⟨d, uk⟩ a b with
    | .reg859 => .reg1408
    | .reg1231 => .reg883
    | .none => .none
  | .swiss => if d < applicationSwiss then .reg1408 else .reg883
  | .eea e => if d < e then .reg1408 else .reg883
  | .other none => .reg1408
  | .other (some m) => if d < m then .reg1408 else .reg883

/-- Arts. 87 and 91 of 883/2004 and the decisions of the joint committees: the date of
    application of 883/2004 in the relation, from which the transitional provisions run. -/
def application883In : Framework → Option Date
  | .union => some application883
  | .swiss => some applicationSwiss
  | .eea e => some e
  | .other m => m
  | .thirdCountryNational _ _ _ => some ThirdCountryNationalsSS.application1231

/-- Art. 90(1), first subparagraph: between Member States of the Union, 1408/71 no longer
    governs from 1 May 2010. -/
theorem union_from_2010 (d : Date) (h : application883.toDays ≤ d.toDays) :
    governing .union d = .reg883 := by
  have : ¬ (d < application883) := by
    show ¬ d.toDays < application883.toDays
    omega
  simp [governing, this]

/-- Art. 90(1)(c) and Decision No 1/2012: 1408/71 governs the relations with Switzerland exactly
    until 31 March 2012. -/
theorem swiss_until_2012 (d : Date) :
    governing .swiss d = .reg1408 ↔ d.toDays < applicationSwiss.toDays := by
  unfold governing
  by_cases h : d < applicationSwiss
  · simp only [h, ↓reduceIte, true_iff]
    exact h
  · simp only [h, ↓reduceIte, reduceCtorEq, false_iff]
    exact h

/-- Art. 90(1)(a) of 883/2004 with Art. 2 of Regulation 1231/2010: from 1 January 2011, 1408/71
    governs a third-country national only in a relation with the United Kingdom. -/
theorem tcn_1408_needs_uk (uk : Bool) (a b : ThirdCountryNationalsSS.Country) (d : Date)
    (hd : ThirdCountryNationalsSS.application1231.toDays ≤ d.toDays)
    (h : governing (.thirdCountryNational uk a b) d = .reg1408) : a = .uk ∨ b = .uk := by
  cases hr : ThirdCountryNationalsSS.regime ⟨d, uk⟩ a b with
  | reg859 => exact ThirdCountryNationalsSS.reg859_after_1231 (ctx := ⟨d, uk⟩) hd hr
  | reg1231 => simp [governing, hr] at h
  | none => simp [governing, hr] at h

/-- Art. 90(1)(c): an agreement that has not been modified keeps 1408/71 applicable. -/
theorem unmodified_agreement (d : Date) : governing (.other none) d = .reg1408 := rfl

/-- Art. 87(9) of 883/2004: the rule on overlapping of benefits of a different kind that governs
    a pension. -/
inductive DifferentKindRule where
  /-- Art. 46c of 1408/71. -/
  | art46c
  /-- Art. 55 of 883/2004. -/
  | art55
  deriving DecidableEq, Repr

/-- Art. 87(9) of 883/2004: Art. 55 applies only to pensions not subject to Art. 46c of 1408/71
    on the date of application of 883/2004; a pension subject to Art. 46c on that date stays
    under Art. 46c (reading: the exclusion of Art. 55 leaves Art. 46c in place). -/
def differentKindRule (subjectTo46cOnApplication : Bool) : DifferentKindRule :=
  if subjectTo46cOnApplication then .art46c else .art55

/-- Art. 87(5): a request for review of a pension provided before the date of application of
    883/2004 in the Member State concerned. -/
structure ReviewRequest where
  /-- Art. 87(5): a pension was provided to the person before that date. -/
  pensionBefore : Bool
  /-- The date the request was submitted. -/
  lodged : Date
  /-- Art. 87(7): an earlier date of effect under more favourable provisions of the legislation
      of a Member State. -/
  nationalEarlier : Option Date := none
  deriving Repr

/-- Art. 87(6): the end of the two years from the date of application `start` (Regulation
    1182/71, Art. 3), with the public holidays `hol`. -/
def reviewDeadline (hol : List Date) (start : Date) : Date :=
  Reg1182_71.periodEndDate hol start (.years 2)

/-- Art. 87(7): the date of effect of a late request: the date of the request, or an earlier
    national date, never before the date of application (Art. 87(1)). -/
def lateReviewFrom (start : Date) (r : ReviewRequest) : Date :=
  match r.nationalEarlier with
  | some e =>
    if e.toDays < r.lodged.toDays then (if e.toDays < start.toDays then start else e)
    else r.lodged
  | none => r.lodged

/-- Art. 87(5) to (7) of 883/2004: the effect of a request for review of a pension awarded before
    the date of application `start`: from `start` without forfeiture or limitation if the request
    is submitted within two years, otherwise from `lateReviewFrom`, national rules on forfeiture
    and limitation applying. `none`: no pension provided before that date. -/
def reviewEffect (hol : List Date) (start : Date) (r : ReviewRequest) :
    Option ThirdCountryNationalsSS.Effect :=
  if !r.pensionBefore then none
  else if r.lodged.toDays ≤ (reviewDeadline hol start).toDays then some ⟨start, false⟩
  else some ⟨lateReviewFrom start r, true⟩

/-- Art. 87(6): a request within two years takes effect from the date of application. -/
theorem timely_review (hol : List Date) (start : Date) (r : ReviewRequest)
    (hp : r.pensionBefore = true) (ht : r.lodged.toDays ≤ (reviewDeadline hol start).toDays) :
    reviewEffect hol start r = some ⟨start, false⟩ := by
  simp [reviewEffect, hp, ht]

/-- Art. 87(1) and (7): a late request never has effect before the date of application, if
    submitted after it. -/
theorem lateReviewFrom_ge (start : Date) (r : ReviewRequest)
    (h : start.toDays ≤ r.lodged.toDays) : start.toDays ≤ (lateReviewFrom start r).toDays := by
  unfold lateReviewFrom
  split
  · split
    · split <;> omega
    · omega
  · omega

/-- Art. 87(7): national provisions can only bring the date of effect forward, never past the
    request. -/
theorem lateReviewFrom_le (start : Date) (r : ReviewRequest)
    (h : start.toDays ≤ r.lodged.toDays) : (lateReviewFrom start r).toDays ≤ r.lodged.toDays := by
  unfold lateReviewFrom
  split
  · split
    · split <;> omega
    · omega
  · omega

/-! ## General provisions (Art. 44) -/

/-- Art. 44(3): what is claimed. -/
inductive PensionItem where
  /-- An invalidity, old-age or survivor's pension. -/
  | pension
  /-- An increase in or supplement to a pension in respect of children, other than one of an
      insurance scheme for accidents at work and occupational diseases (Art. 77(1)). -/
  | childIncrease
  /-- An orphan's pension to be granted under Chapter 8: the deceased was at any time covered
      by a scheme listed in Annex VIII (Art. 78a), and the pension is not one of a special
      scheme for civil servants (Art. 79a(1)). Any other orphan's pension is a `pension`. -/
  | orphansPension
  deriving DecidableEq, Repr

/-- Art. 44(1) and (3): the chapter determines the rights to benefits, except increases in or
    supplements to pensions in respect of children and the orphans' pensions "to be granted in
    accordance with the provisions of Chapter 8". Which orphans' pensions those are is decided
    by Arts. 78a and 79a (`OldFamilyBenefits.chapterOf`). -/
def inChapter3 : PensionItem → Bool
  | .pension => true
  | .childIncrease | .orphansPension => false

/-- Art. 44(2): the legislations to which the processing of a claim has regard: all those to
    which the person has been subject, except those under which the person expressly asks for
    postponement of the award of old-age benefits (`Legislation.deferred`). -/
def processedUnder (ls : List Legislation) : List MemberState :=
  (ls.filter determinesEntitlement).map (·.state)

/-- Art. 44(2): without postponement, the claim is processed under every legislation. -/
theorem processed_all (ls : List Legislation) (h : ∀ l ∈ ls, l.deferred = false) :
    processedUnder ls = ls.map (·.state) := by
  unfold processedUnder
  rw [List.filter_eq_self.mpr]
  intro l hl
  simp [determinesEntitlement, h l hl]

/-- Art. 44(2), second sentence: a postponed legislation is left out of the processing. -/
theorem postponed_left_out (l : Legislation) (ls : List Legislation) (h : l.deferred = true) :
    processedUnder (l :: ls) = processedUnder ls := by
  simp [processedUnder, determinesEntitlement, h]

/-! ## Aggregation (Art. 45) -/

/-- The scheme under which a benefit is claimed, for Art. 45(1) to (3). -/
inductive Scheme1408 where
  /-- A scheme which is not a special scheme within the meaning of Art. 45(2) or (3). -/
  | general
  /-- Art. 45(2): a special scheme for employed persons. -/
  | employedSpecial
  /-- Art. 45(2): benefits conditional on periods completed in a specific employment. -/
  | specificEmployment
  /-- Art. 45(3): a special scheme for self-employed persons; `listed`: it is listed in Annex IV,
      part B (an input). -/
  | selfEmployedSpecial (listed : Bool)
  deriving DecidableEq, Repr

/-- Art. 45(2) and (3): the restriction on the periods of other Member States. Para. 2: a
    corresponding scheme or, failing that, the same occupation, or for a specific employment the
    same employment (`ForeignPeriod.sameActivity`). Para. 3: a corresponding scheme or, failing
    that, the same occupation, for the schemes of Annex IV, part B, only; other schemes fall
    under para. 1. -/
def restriction45 : Scheme1408 → Option Requirement
  | .general => none
  | .employedSpecial => some .specialScheme
  | .specificEmployment => some .specificActivity
  | .selfEmployedSpecial true => some .specialScheme
  | .selfEmployedSpecial false => none

/-- Art. 45(1) to (3): the periods taken into account for the benefits of the scheme. Para. 1:
    the periods of every Member State, under a general or a special scheme, as an employed or a
    self-employed person, as if completed under the legislation applied. Paras 2 and 3: only the
    qualifying foreign periods (`PensionSpecialSchemes.specialPeriods`). -/
def periods45 (s : Scheme1408) (c : SpecialSchemeClaim) : Nat :=
  match restriction45 s with
  | none => c.ownSpecial + c.ownGeneral + allForeign c
  | some r => specialPeriods { c with requirement := r }

/-- Art. 45(2) to (4): the scheme under which the benefit is provided. When the conditions of the
    special scheme are not satisfied, the periods are taken into account for the general scheme
    (or the scheme for manual or clerical workers), provided the person had been affiliated to
    it, including the periods of special schemes of other Member States (para. 4): the rule of
    `PensionSpecialSchemes.schemeOutcome`. Under para. 1 there is no fallback. -/
def outcome45 (s : Scheme1408) (minSpecial minGeneral : Nat) (c : SpecialSchemeClaim) :
    SchemeOutcome :=
  match restriction45 s with
  | none => if minSpecial ≤ periods45 s c then .special else .noBenefit
  | some r => schemeOutcome minSpecial minGeneral { c with requirement := r }

/-- Art. 45(1) and (3): a special scheme for self-employed persons that is not listed in Annex IV,
    part B, takes into account at least the periods that a listed one would. Under Art. 51(1) of
    883/2004 every special scheme for self-employed persons restricts the periods. -/
theorem unlisted_scheme_aggregates_more (c : SpecialSchemeClaim) :
    periods45 (.selfEmployedSpecial true) c ≤ periods45 (.selfEmployedSpecial false) c := by
  simp only [periods45, restriction45, specialPeriods]
  have := qualifyingForeign_le { c with requirement := .specialScheme }
  simp only [allForeign] at this ⊢
  omega

/-- Art. 45(5): the condition of being insured when the risk materialises is regarded as
    satisfied in the case of insurance under the legislation of another Member State, in
    accordance with the procedures of Annex VI for the Member State concerned (`annexVI`, an
    input; true when Annex VI lays down none). -/
def insuredCondition45 (i : InsuranceAtRisk) (annexVI : Bool := true) : Bool :=
  i.insuredHere || (i.insuredElsewhere && annexVI)

/-- Art. 45(5) against Art. 51(3) of 883/2004: under 1408/71 insurance in another Member State
    suffices even for a person never insured under the legislation concerned; under 883/2004 the
    person must have been previously insured under it. -/
theorem insured_without_previous_insurance (i : InsuranceAtRisk) (h : i.insuredHere = false)
    (hp : i.previouslyInsured = false) (he : i.insuredElsewhere = true) :
    insuredCondition45 i = true ∧ insuredConditionMet i = false := by
  simp [insuredCondition45, insuredConditionMet, h, hp, he]

/-- Art. 45(5) against Art. 51(3) of 883/2004: under 1408/71 a benefit due under the legislation
    of another Member State does not replace insurance there; under 883/2004 it does. -/
theorem benefit_due_elsewhere_not_enough (i : InsuranceAtRisk) (h : i.insuredHere = false)
    (hp : i.previouslyInsured = true) (he : i.insuredElsewhere = false)
    (hb : i.benefitDueElsewhere = true) :
    insuredCondition45 i = false ∧ insuredConditionMet i = true := by
  simp [insuredCondition45, insuredConditionMet, h, hp, he, hb]

/-- A period of full unemployment, for Art. 45(6). -/
structure FullUnemployment where
  months : Nat
  /-- The worker received benefits under Art. 71(1)(a)(ii) or (b)(ii), first sentence (wholly
      unemployed frontier workers and other workers who reside in another Member State). -/
  art71Benefit : Bool
  /-- The legislation of the State of residence takes such a period into account as a period of
      insurance (an input: "in accordance with the legislation administered by that
      institution"). -/
  countedByResidence : Bool := true
  /-- Art. 45(6), third subparagraph: that legislation takes the period into account only if
      contribution periods were completed in that State. -/
  needsLocalContributions : Bool := false
  /-- Contribution periods were completed in the State of residence. -/
  localContributions : Bool := false
  /-- Contribution periods were completed in another Member State. -/
  contributionsElsewhere : Bool := false
  deriving DecidableEq, Repr

/-- Art. 45(6): the months of full unemployment that the institution of the State of residence
    takes into account, as if its legislation had applied during the last employment. A condition
    of contribution periods in the State of residence is deemed fulfilled by contribution periods
    in another Member State (third subparagraph). -/
def unemploymentMonths45 (u : FullUnemployment) : Nat :=
  if u.art71Benefit && u.countedByResidence &&
      (!u.needsLocalContributions || u.localContributions || u.contributionsElsewhere)
  then u.months else 0

/-- Art. 45(6), third subparagraph: contributions in another Member State satisfy a condition of
    contributions in the State of residence. -/
theorem contributions_elsewhere_suffice (u : FullUnemployment) (ha : u.art71Benefit = true)
    (hc : u.countedByResidence = true) (he : u.contributionsElsewhere = true) :
    unemploymentMonths45 u = u.months := by
  simp [unemploymentMonths45, ha, hc, he]

/-! ## Award of benefits (Art. 46) -/

/-- Art. 46(1)(a)(i), (2) and (3), with the `SocialSecurity` model of Art. 52 of 883/2004, which
    has the same structure: the institution calculates the independent benefit when the
    conditions are satisfied without Art. 45 (`PensionClaim.independent`), the pro rata benefit
    `theoretical * own / total` (Art. 46(2)(a) and (b)), and the person receives the higher
    (Art. 46(3)). Case 24/75 Petroni: the benefit acquired under national legislation alone is
    never reduced by the coordination itself. -/
theorem independent_le_award (c : PensionClaim) (t a : Nat) (h : c.independent = some a) :
    a ≤ award c t := by
  have hr : relieved c = false := by simp [relieved, h]
  simp only [award, hr, Bool.false_eq_true, ↓reduceIte, h, Option.getD_some]
  exact Nat.le_max_left _ _

/-- The rules against overlapping applied by an institution, for Art. 46(1)(b). -/
structure WaiverCase where
  /-- The institution applies a legislation containing rules against overlapping referred to in
      Art. 46b (benefits of the same kind). -/
  appliesArt46b : Bool
  /-- The institution applies a legislation containing rules against overlapping in the case
      referred to in Art. 46c (benefits of a different kind or other income). -/
  appliesArt46c : Bool
  /-- That legislation takes benefits of a different kind into account only on the basis of the
      relation of the periods completed under it alone to the periods it requires for full
      benefit entitlement. -/
  fullBenefitRatio : Bool := false
  deriving DecidableEq, Repr

/-- Art. 46(1)(b): the institution may waive the pro rata calculation if its result, apart from
    differences arising from the use of round figures (`tolerance`, an input), is equal to or
    lower than the independent benefit, in so far as it applies no rules against overlapping
    referred to in Arts. 46b and 46c, or applies them only in the case of Art. 46c with a
    legislation that takes benefits of a different kind into account in proportion to the
    periods required for full benefit. Assumption: the cases listed in Annex IV, part C, are
    those where the comparison gives that result; the listing is not a further condition. -/
def mayWaive (w : WaiverCase) (tolerance : Nat) (c : PensionClaim) (totalPeriods : Nat) : Bool :=
  match c.independent with
  | none => false
  | some a =>
    decide (proRata c.theoretical c.periods totalPeriods ≤ a + tolerance) &&
      !w.appliesArt46b && (!w.appliesArt46c || w.fullBenefitRatio)

/-- Art. 46(1)(b) and (3): the amount due when the institution uses (`waived`) or does not use
    the option to waive the pro rata calculation. -/
def award46 (waived : Bool) (c : PensionClaim) (totalPeriods : Nat) : Nat :=
  if waived then c.independent.getD 0 else award c totalPeriods

/-- Art. 46(1)(b): the waiver costs the person at most the rounding tolerance. -/
theorem waiver_loss_le (w : WaiverCase) (tol : Nat) (c : PensionClaim) (t : Nat)
    (h : mayWaive w tol c t = true) : award46 false c t ≤ award46 true c t + tol := by
  cases hi : c.independent with
  | none => simp [mayWaive, hi] at h
  | some a =>
    have hp : proRata c.theoretical c.periods t ≤ a + tol := by
      simp only [mayWaive, hi, Bool.and_eq_true, decide_eq_true_eq] at h
      exact h.1.1
    have hr : relieved c = false := by simp [relieved, hi]
    simp only [award46, award, hr, Bool.false_eq_true, ↓reduceIte, hi, Option.getD_some]
    omega

/-- Art. 46(1)(b): not waiving never gives the person less than waiving. -/
theorem not_waiving_ge (c : PensionClaim) (t : Nat) : award46 true c t ≤ award46 false c t := by
  cases hi : c.independent with
  | none => simp [award46, hi]
  | some a => simpa [award46, hi] using independent_le_award c t a hi

/-- Art. 46(1)(b) against Art. 52(4) of 883/2004: the waiver of 1408/71 is optional and does not
    depend on Annex VIII nor on Art. 57 (here an institution of an ordinary scheme, with periods
    of less than one year completed in another Member State); under 883/2004 the waiver is
    mandatory where it applies, and it does not apply in this case. -/
theorem waiver_optional_vs_mandatory :
    mayWaive ⟨false, false, false⟩ 0 ⟨.IE, 240, some 900, 1400⟩ 420 = true ∧
      proRataWaived .ordinary ⟨false, false, true⟩ = false ∧
      proRataWaived .annexVIIIPart1 ⟨false, false, true⟩ = false := by
  decide

/-- Art. 46(4): the person benefits from the chapter when the total due under a multilateral
    social security convention referred to in Art. 6(b) does not exceed the total due under
    Art. 46(1) to (3). -/
def chapterApplies (conventionTotal chapterTotal : Nat) : Bool :=
  decide (conventionTotal ≤ chapterTotal)

/-- Art. 46(4) with Art. 6: the total received; the convention keeps applying where it gives more
    (assumption). -/
def totalWithConvention (conventionTotal chapterTotal : Nat) : Nat :=
  if chapterApplies conventionTotal chapterTotal then chapterTotal else conventionTotal

/-- Art. 46(4): the person receives the more favourable of the two totals. -/
theorem totalWithConvention_eq_max (a b : Nat) : totalWithConvention a b = max a b := by
  unfold totalWithConvention chapterApplies
  by_cases h : a ≤ b
  · simp [h, Nat.max_eq_right h]
  · have h' : b ≤ a := by omega
    simp [h, Nat.max_eq_left h']

/-! ## Rules against overlapping (Arts. 46a, 46b and 46c) -/

/-- Art. 46a(1) and (2): overlapping of benefits of the same kind and of a different kind, with
    the same definitions as Art. 53(1) and (2) of 883/2004 (`sameKind`, `differentKind`). -/
theorem art46a_kinds (a b : Benefit) : sameKind a b ≠ differentKind a b := kind_exclusive a b

/-- Art. 46a(3)(a) to (c): the amount of a foreign benefit or income taken into account: nothing
    where the legislation does not provide for benefits or income acquired abroad to be taken
    into account, or for a benefit based on voluntary or continued optional insurance; otherwise
    the amount before deduction of taxes, contributions and other levies. Unlike Art. 53(3)(b) of
    883/2004, there is no exception for legislations that apply their rules after deductions. -/
def taken46a (r : OverlapRule) (i : ForeignItem) : Nat :=
  if !r.countsForeign || i.voluntary then 0 else i.gross

/-- Art. 46a(3)(b): 1408/71 is Art. 53(3) of 883/2004 without the after-deductions exception. -/
theorem taken46a_eq (r : OverlapRule) (i : ForeignItem) :
    taken46a r i = taken { r with afterDeductions := false } i := by
  unfold taken46a taken
  split <;> simp_all

/-- Art. 46a(3)(b) against Art. 53(3)(b) of 883/2004: 1408/71 never takes less into account. -/
theorem taken_le_taken46a (r : OverlapRule) (i : ForeignItem) (h : i.net ≤ i.gross) :
    taken r i ≤ taken46a r i := by
  unfold taken taken46a
  split
  · exact Nat.le_refl _
  · split
    · exact h
    · exact Nat.le_refl _

/-- Art. 46a(3)(d): where only one Member State applies rules on reduction, suspension or
    withdrawal, the benefit may be reduced only within the limit of the benefits or income
    taken into account: `PensionCoordination.reductionSingleState`, as under Art. 53(3)(d). -/
theorem art46a_3_d_limit (n t : Nat) : reductionSingleState n t ≤ t :=
  reductionSingleState_le_taken n t

/-- Art. 46b: whether the national rules on reduction, suspension or withdrawal apply to a benefit
    overlapping with a benefit of the same kind. Never to a benefit calculated under Art. 46(2)
    (para. 1); to a benefit calculated under Art. 46(1)(a)(i) only if listed in Annex IV,
    part D, as a benefit whose amount does not depend on the length of the periods (para. 2(a)),
    or as a credited-period benefit overlapping with a benefit of the same type, unless an
    agreement avoids counting the credited period twice, or with a benefit of point (a)
    (para. 2(b)). Same rule as Art. 54 of 883/2004 (see the assumption on "same kind"). -/
def rulesApply46b (o : SameKindOverlap) : Bool := sameKindRuleApplies o

/-- Art. 46b(1): a pro rata benefit is never reduced, suspended or withdrawn because of a benefit
    of the same kind. -/
theorem art46b_proRata (o : SameKindOverlap) (h : o.calculation = .proRata) :
    rulesApply46b o = false := proRata_immune o h

/-- Art. 46b(2): an independent benefit not listed in Annex IV, part D, is not reduced either. -/
theorem art46b_ordinary (o : SameKindOverlap) (h : o.benefitType = .ordinary) :
    rulesApply46b o = false := ordinary_immune o h

/-- Art. 46c(1), (2), (3) and (4): the amount by which the institution of benefit `b` reduces it
    when the person receives benefits of a different kind or other income of amount `x`, as taken
    into account under Art. 46a(3); `bs` are all the benefits subject to reduction, suspension or
    withdrawal, and `rule` gives the amount that would not be paid in strict application of the
    national provisions. Independent benefit: the amount not paid is divided by the number of
    benefits subject to the rules (paras 1 and 3(a)), unless the legislation already takes the
    other benefits and income into account in proportion to the periods of Art. 46(2)(b)
    (para. 4). Pro rata benefit: the other benefits and income, and the other elements of the
    rule, are taken into account in proportion to those periods (paras 2 and 3(b)); here the
    income is scaled and `rule` stands for the rule with its elements scaled
    (`scaledElement`). -/
def reduction1408 (r : DivisorReading) (rule : Nat → Nat) (bs : List SubjectBenefit)
    (b : SubjectBenefit) (x : Nat) : Nat :=
  match b.calculation with
  | .proRata => rule (proRata x b.own b.totalPeriods)
  | .independent =>
    if b.proportional then rule (proRata x b.own b.totalPeriods) else rule x / divisor r bs

/-- Art. 55(1) and (2) of 883/2004 in the same terms: the amounts taken into account are divided
    (or scaled), then the national rule is applied. -/
def reduction883 (r : DivisorReading) (rule : Nat → Nat) (bs : List SubjectBenefit)
    (b : SubjectBenefit) (x : Nat) : Nat :=
  rule (takenDifferentKind r bs b x)

/-- Art. 87(9) of 883/2004: the reduction of a pension that was or was not subject to Art. 46c
    on the date of application of 883/2004. -/
def reductionDifferentKind (subjectTo46c : Bool) (r : DivisorReading) (rule : Nat → Nat)
    (bs : List SubjectBenefit) (b : SubjectBenefit) (x : Nat) : Nat :=
  match differentKindRule subjectTo46c with
  | .art46c => reduction1408 r rule bs b x
  | .art55 => reduction883 r rule bs b x

/-- Art. 46c(2) and Art. 55(1)(b): for a pro rata benefit the two Regulations coincide. -/
theorem reductions_agree_proRata (r : DivisorReading) (rule : Nat → Nat)
    (bs : List SubjectBenefit) (b : SubjectBenefit) (x : Nat) (h : b.calculation = .proRata) :
    reduction1408 r rule bs b x = reduction883 r rule bs b x := by
  simp [reduction1408, reduction883, takenDifferentKind, h]

/-- Art. 46c(4) and Art. 55(2): so they do for a legislation that already takes a proportional
    part. -/
theorem reductions_agree_proportional (r : DivisorReading) (rule : Nat → Nat)
    (bs : List SubjectBenefit) (b : SubjectBenefit) (x : Nat) (h : b.proportional = true) :
    reduction1408 r rule bs b x = reduction883 r rule bs b x := by
  cases hc : b.calculation <;> simp [reduction1408, reduction883, takenDifferentKind, h, hc]

/-- Art. 46c(1) and Art. 55(1)(a): when the national rule withholds the whole income taken into
    account, dividing the amount not paid and dividing the income are the same. -/
theorem reductions_agree_full_offset (r : DivisorReading) (bs : List SubjectBenefit)
    (b : SubjectBenefit) (x : Nat) :
    reduction1408 r (fun y => y) bs b x = reduction883 r (fun y => y) bs b x := by
  cases hc : b.calculation <;> cases hp : b.proportional <;>
    simp [reduction1408, reduction883, takenDifferentKind, hc, hp]

/-- Art. 46c(1) against Art. 55(1)(a): with a ceiling rule they differ. Two independent survivors'
    pensions of 500, each subject to a national rule withholding the excess of the pension and
    the other income over a ceiling of 900, and an own pension of 600 from another Member State:
    under 1408/71 the 200 not paid in strict application is divided, 100 each; under 883/2004
    each takes 300 into account and nothing is withheld. -/
theorem division_matters :
    let bs : List SubjectBenefit :=
      [⟨.BE, .independent, 240, 360, false⟩, ⟨.IT, .independent, 120, 360, false⟩]
    reduction1408 .allSubject (ceilingReduction 500 900) bs ⟨.BE, .independent, 240, 360, false⟩
        600 = 100 ∧
      reduction883 .allSubject (ceilingReduction 500 900) bs ⟨.BE, .independent, 240, 360, false⟩
        600 = 0 := by
  decide

/-- Art. 46c(1): `n` independent benefits that each withhold the `n`-th part of the amount not
    paid never withhold more than that amount in total. -/
theorem divided_reductions_le (s n : Nat) : n * (s / n) ≤ s := Nat.mul_div_le s n

/-- Art. 87(9) of 883/2004: a pension that was subject to Art. 46c keeps its division. -/
theorem reduction_subject_to_46c (r : DivisorReading) (rule : Nat → Nat)
    (bs : List SubjectBenefit) (b : SubjectBenefit) (x : Nat) :
    reductionDifferentKind true r rule bs b x = reduction1408 r rule bs b x := rfl

/-! ## Additional provisions for the calculation (Art. 47) -/

/-- Art. 47(1)(a): the maximum period required for a full benefit, as in Art. 56(1)(a) of
    883/2004: `PensionCoordination.proRataMax`; never more than the full benefit. -/
theorem art47_1_a_le_full (t own tot m : Nat) : proRataMax t own tot (some m) ≤ t :=
  proRataMax_le_theoretical t own tot m

/-- Art. 47(1)(c) and (g): average earnings, contributions or increases, or the relation
    between the claimant's gross earnings and the average gross earnings, are determined solely
    on the periods completed under the legislation applied: earnings of other Member States do
    not change the basis. -/
theorem art47_1_c_foreign_ignored (e : CalculationElements) (x : Nat) :
    basisPerPeriod { e with foreignBasis := x } = basisPerPeriod e := rfl

/-- Art. 47(1)(d) to (f): the earnings, contributions, increases, standard earnings or fixed
    amounts taken into account for the periods completed in other Member States are the average
    of those recorded for the periods completed under the legislation applied (for standard
    earnings or fixed amounts, the amount itself when it is the same for every period). The last
    clause of point (f), the national earnings corresponding to standard earnings, is an input.
    Returns the total over all periods, with revalorisation under Art. 47(2) (`coefficient` in
    basis points, 10000 for none). -/
def basis47 (e : CalculationElements) (coefficient : Nat) : Nat :=
  revalorisedBasisAllPeriods e coefficient

/-- Art. 47(1)(e): a fixed amount per period is extended unchanged to the periods completed in
    other Member States. -/
theorem fixed_amount_extended (k own foreign : Nat) (ho : 0 < own) :
    basis47 ⟨k * own, own, 0, foreign⟩ 10000 = k * (own + foreign) := by
  simp only [basis47, revalorisedBasisAllPeriods, basisPerPeriod, revalorised]
  rw [Nat.mul_div_cancel _ ho, Nat.mul_div_cancel _ (by decide : 0 < 10000)]

/-- A member of the family, for Art. 47(3). -/
structure FamilyMember where
  child : Bool
  residesInCompetentState : Bool
  deriving DecidableEq, Repr

/-- Art. 47(3): where the amount of benefits depends on members of the family other than
    children, the members of the family residing in another Member State are taken into
    consideration as if they resided in the competent State. -/
def familyCounted (ms : List FamilyMember) : Nat :=
  (ms.filter fun m => !m.child).length

/-- Art. 47(3): residence in another Member State does not change the count. -/
theorem familyCounted_residence (ms : List FamilyMember) :
    familyCounted (ms.map fun m => { m with residesInCompetentState := true }) =
      familyCounted ms := by
  induction ms with
  | nil => rfl
  | cons m ms ih =>
    simp only [familyCounted, List.map_cons, List.filter_cons] at ih ⊢
    split <;> simp_all

/-- Art. 47(4): the salary on which the pension is calculated. Where Art. 45(6), first and second
    subparagraphs, has been applied and only periods of full unemployment with benefits under
    Art. 71(1)(a)(ii) or (b)(ii), first sentence, are taken into consideration in that Member
    State, the pension is paid on the basis of the reference salary of the unemployment
    benefit. -/
def salary47 (applied45_6 onlyUnemployment : Bool) (nationalSalary unemploymentReference : Nat) :
    Nat :=
  if applied45_6 && onlyUnemployment then unemploymentReference else nationalSalary

/-! ## Periods of less than one year (Art. 48) -/

/-- Art. 48(2): the periods on which the ratio of Art. 46(2)(b) rests. The periods relieved under
    Art. 48(1) are taken into account for Art. 46(2) "excepting subparagraph (b)": they enter the
    theoretical amount (`PensionClaim.theoretical`) but not the ratio, which rests on the periods
    of the institutions not relieved. -/
def ratioPeriods (cs : List PensionClaim) : Nat :=
  total ((cs.filter fun c => !relieved c).map (·.periods))

/-- Arts. 46 and 48: the amount due from each Member State. If every institution is relieved
    under Art. 48(1), the last of them (the last claim of the list, assumed to be the last State
    whose conditions are satisfied) provides the benefit as if all periods taken into account
    under Art. 45(1) to (4) had been completed under its legislation (Art. 48(3)). -/
def awards1408 (cs : List PensionClaim) : List (MemberState × Nat) :=
  if cs.all relieved then
    match cs.getLast? with
    | none => []
    | some last => cs.map fun c => (c.state, if c == last then c.theoretical else 0)
  else cs.map fun c => (c.state, award c (ratioPeriods cs))

theorem total_filter_le (f : PensionClaim → Bool) (cs : List PensionClaim) :
    total ((cs.filter f).map (·.periods)) ≤ total (cs.map (·.periods)) := by
  induction cs with
  | nil => simp [total]
  | cons c cs ih =>
    simp only [List.filter_cons]
    split <;> simp only [List.map_cons, total] <;> omega

/-- Art. 48(2): the ratio rests on no more than the aggregated periods. -/
theorem ratioPeriods_le (cs : List PensionClaim) : ratioPeriods cs ≤ aggregated cs :=
  total_filter_le _ cs

/-- Art. 48(2): with no institution relieved, the ratio rests on all the periods. -/
theorem ratioPeriods_eq (cs : List PensionClaim) (h : ∀ c ∈ cs, relieved c = false) :
    ratioPeriods cs = aggregated cs := by
  unfold ratioPeriods aggregated
  rw [List.filter_eq_self.mpr]
  intro c hc
  simp [h c hc]

/-- Art. 46(2)(b): a smaller total in the ratio never lowers the pro rata benefit. -/
theorem proRata_anti (t own a b : Nat) (h : a ≤ b) (ha : 0 < a) :
    proRata t own b ≤ proRata t own a :=
  Nat.div_le_div_left h ha

/-- Art. 48(2): the institutions not relieved take over the periods of less than one year: each
    receives at least what it would with the short periods kept in the ratio (all the
    aggregated periods). -/
theorem award_ratioPeriods_ge (c : PensionClaim) (cs : List PensionClaim)
    (h : 0 < ratioPeriods cs) : award c (aggregated cs) ≤ award c (ratioPeriods cs) := by
  unfold award
  split
  · exact Nat.le_refl _
  · exact Nat.max_le.mpr ⟨Nat.le_max_left _ _,
      Nat.le_trans (proRata_anti _ _ _ _ (ratioPeriods_le cs) h) (Nat.le_max_right _ _)⟩

/-! ## Conditions not satisfied under every legislation (Art. 49) -/

/-- Art. 49(1)(b): the situation of the person under the legislations whose conditions are
    satisfied, without having recourse to the periods completed under the legislations whose
    conditions are not satisfied (or whose old-age benefits are postponed, last subparagraph of
    para. 1). -/
inductive Case49 where
  /-- Point (b)(i): the conditions of at least two legislations are so satisfied. -/
  | atLeastTwo
  /-- Point (b)(ii): the conditions of one legislation only are so satisfied. -/
  | onlyOne
  /-- Point (a): the conditions are satisfied only with those periods. -/
  | needsOthers
  deriving DecidableEq, Repr

/-- Art. 49(1): the amount due from an institution whose conditions are satisfied. `withAll` is
    the Art. 46(2) calculation with all periods, `withoutOthers` the one without the periods of
    the legislations whose conditions are not satisfied, `independent` the benefit under
    Art. 46(1)(a)(i). Point (b)(i): those periods are left out unless taking them into account
    gives a higher amount (the rule of `proRataArt50`). Point (b)(ii): the independent benefit on
    the periods of that legislation only, unless the pro rata benefit with the other periods
    (Art. 46(1)(a)(ii)) is higher. Point (a): Art. 46 with all periods. -/
def amount49 (k : Case49) (withAll withoutOthers : ProRataBasis) (independent : Nat) : Nat :=
  match k with
  | .atLeastTwo => proRataArt50 withAll withoutOthers
  | .onlyOne => max independent withAll.amount
  | .needsOthers => withAll.amount

/-- Art. 49(1)(b): the person never receives less than the calculation with all periods. -/
theorem amount49_ge_all (k : Case49) (a b : ProRataBasis) (i : Nat) :
    a.amount ≤ amount49 k a b i := by
  cases k with
  | atLeastTwo => exact proRataArt50_ge_all a b
  | onlyOne => exact Nat.le_max_right _ _
  | needsOthers => exact Nat.le_refl _

/-- Art. 49(1)(b)(ii): nor less than the independent benefit when only one legislation is
    satisfied on its own periods. -/
theorem amount49_onlyOne_ge (a b : ProRataBasis) (i : Nat) : i ≤ amount49 .onlyOne a b i :=
  Nat.le_max_left _ _

/-- Art. 49(2): when the conditions of another legislation become satisfied, or the person asks
    for an old-age benefit postponed under Art. 44(2), the benefits already awarded are
    recalculated automatically under Art. 46. Unlike Art. 50(4) of 883/2004, there is no
    exception where the periods were already taken into account. Art. 49(3): a recalculation is
    also made where the conditions of a legislation are no longer satisfied. -/
def recalculation49 (_withAll _withoutOthers : ProRataBasis) : Bool := true

/-- Art. 49(2) against Art. 50(4) of 883/2004: every new calculation under 883/2004 is one under
    1408/71, but not conversely: when the other periods were taken into account at once,
    883/2004 makes none. -/
theorem recalculation_wider (a b : ProRataBasis) :
    (newCalculation a b = true → recalculation49 a b = true) ∧
      (othersCounted a b = true → newCalculation a b = false) := by
  constructor
  · intro _
    rfl
  · intro h
    simp [newCalculation, h]

/-! ## Supplement up to the minimum benefit (Art. 50) -/

/-- Art. 50: the supplement paid by the competent institution of the State of residence, under
    whose legislation a benefit is payable, throughout the period of residence: the difference
    between the minimum benefit fixed by that legislation for a period equal to all the periods
    taken into account and the total of the benefits payable under the chapter. Same rule as
    Art. 58 of 883/2004 (`PensionCoordination.supplement`). Cases 64/77 Torri and 22/81
    Browning: `minimum` is `none` where that legislation provides no minimum pension. -/
def supplement50 (residence : MemberState) (minimum : Option Nat)
    (aw : List (MemberState × Nat)) : Nat :=
  supplement residence minimum aw

/-- Art. 50: with the supplement, the person receives at least the minimum benefit. -/
theorem supplement50_reaches_minimum (s : MemberState) (m : Nat)
    (aw : List (MemberState × Nat)) (h : payableIn s aw = true) :
    m ≤ totalDue aw + supplement50 s (some m) aw :=
  supplement_reaches_minimum s m aw h

/-- Art. 50, Case 64/77 Torri: no supplement without a minimum pension in the legislation of the
    State of residence. -/
theorem supplement50_no_minimum (s : MemberState) (aw : List (MemberState × Nat)) :
    supplement50 s none aw = 0 :=
  supplement_no_minimum s aw

/-! ## Revalorisation and recalculation (Art. 51) -/

/-- How a change is reflected in a benefit already determined. -/
inductive Treatment where
  /-- A recalculation in accordance with Art. 46 (Art. 59(1) of 883/2004: Art. 52). -/
  | recalculation
  /-- The percentage or amount applied directly (`PensionCoordination.revalued`). -/
  | directRevaluation
  /-- Not addressed by the provision. -/
  | notAddressed
  deriving DecidableEq, Repr

/-- Art. 51: a fixed percentage or amount, by reason of an increase in the cost of living,
    changes in wages or salaries or other reasons for adjustment, is applied directly to the
    benefits determined under Art. 46, without recalculation (para. 1); an alteration of the
    method of determining benefits or of the rules for calculating them leads to a recalculation
    (para. 2). A change in the personal situation is not mentioned. -/
def treatment1408 : Adjustment → Treatment
  | .methodAltered => .recalculation
  | .percentage _ | .fixedAmount _ => .directRevaluation
  | .personalChange => .notAddressed

/-- Art. 59 of 883/2004, in the same terms. -/
def treatment883 (a : Adjustment) : Treatment :=
  if requiresRecalculation a then .recalculation else .directRevaluation

/-- Art. 51 against Art. 59 of 883/2004: the two differ exactly on a relevant change in the
    personal situation, a ground of recalculation added by Art. 59(1). -/
theorem treatments_differ_iff (a : Adjustment) :
    treatment1408 a ≠ treatment883 a ↔ a = .personalChange := by
  cases a <;> simp [treatment1408, treatment883, requiresRecalculation]

/-! ## Special schemes for civil servants (Art. 51a) -/

/-- The provisions to which Art. 51a(1) refers, with the other provisions of Art. 45. -/
inductive Provision1408 where
  | art44
  | art45_1
  /-- Art. 45(2) to (4): special schemes. -/
  | art45_2to4
  /-- Art. 45(5): insured when the risk materialises. -/
  | art45_5
  | art45_6
  /-- Arts. 46 to 51. -/
  | arts46to51
  deriving DecidableEq, Repr

/-- Art. 51a(1): Art. 44, Art. 45(1), (5) and (6) and Arts. 46 to 51 apply by analogy to persons
    covered by a special scheme for civil servants; Art. 45(2) to (4) do not. -/
def appliesToCivilServants1408 : Provision1408 → Bool
  | .art45_2to4 => false
  | _ => true

/-- Art. 51a(1) against Art. 60(1) of 883/2004: both leave out the special-scheme rules (Art. 45(2)
    to (4), Art. 51(1) and (2)) and keep aggregation, the condition of insurance when the risk
    materialises and the calculation of benefits. -/
theorem civil_servants_same_scope :
    appliesToCivilServants1408 .art45_2to4 = appliesToCivilServants .art51_1_2 ∧
      appliesToCivilServants1408 .art45_1 = appliesToCivilServants .art6 ∧
      appliesToCivilServants1408 .art45_5 = appliesToCivilServants .art51_3 ∧
      appliesToCivilServants1408 .arts46to51 = appliesToCivilServants .arts52to59 := by
  decide

/-- Art. 51a(2): where the legislation requires all periods to be completed under its special
    schemes for civil servants (or to be regarded as equivalent), only the periods recognised
    under it are taken into account; failing the conditions, they are taken into account for the
    general scheme (or the scheme for manual or clerical workers), without a condition of
    affiliation. The text is that of Art. 60(2) of 883/2004: `civilServantOutcome`. -/
def outcome51a (minSpecial minGeneral : Nat) (c : CivilServantClaim) : SchemeOutcome :=
  civilServantOutcome minSpecial minGeneral c

/-- Art. 51a(2), second subparagraph: the periods of civil service are not lost. -/
theorem outcome51a_not_lost (minSpecial minGeneral : Nat) (c : CivilServantClaim)
    (h : c.ownSchemeRequired = true) (hm : minGeneral ≤ c.recognised) :
    outcome51a minSpecial minGeneral c ≠ .noBenefit :=
  civil_service_not_lost minSpecial minGeneral c h hm

/-- Art. 51a(3): where benefits are calculated on the last salary or salaries of a reference
    period, only the salaries, duly revalued, received while subject to the legislation applied
    are taken into account (the text of Art. 60(3) of 883/2004: `referenceSalaries`). -/
theorem art51a_3_foreign_salary (s t : MemberState) (x : Nat) (l : List (MemberState × Nat))
    (h : t ≠ s) : referenceSalaries s ((t, x) :: l) = referenceSalaries s l :=
  foreign_salary_ignored s t x l h

end EuLaw.Social.OldPensionCoordination
