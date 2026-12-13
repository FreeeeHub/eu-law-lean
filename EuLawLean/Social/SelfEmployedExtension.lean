import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Social.CoordinationPrinciples

/-!
# Regulation (EEC) No 1390/81: Regulation 1408/71 extended to self-employed persons

Source: Council Regulation (EEC) No 1390/81 of 12 May 1981 extending to self-employed persons
and members of their families Regulation (EEC) No 1408/71 on the application of social security
schemes to employed persons and their families moving within the Community, OJ L 143,
29.5.1981, p. 1, ELI <http://data.europa.eu/eli/reg/1981/1390/oj>, CELEX 31981R1390.
Version used: the original text `31981R1390` in English, retrieved from CELLAR on 13 December
2026 (<http://publications.europa.eu/resource/celex/31981R1390>). CELLAR records no consolidated
version and no amending or repealing act, and flags the Regulation in force.

Other texts read on CELLAR on 13 December 2026:
* Council Regulation (EEC) No 3795/81 of 8 December 1981 extending Regulation (EEC) No 574/72 to
  self-employed persons (OJ L 378, 31.12.1981, p. 1, CELEX 31981R3795), the Regulation to whose
  publication Art. 4 ties the entry into force;
* Council Regulation (EEC) No 2001/83 of 2 June 1983 (OJ L 230, 22.8.1983, p. 6, CELEX
  31983R2001), whose Art. 1 replaced the whole text of Regulation 1408/71 with effect from
  1 July 1982 (Art. 3); its annexed text is not served by CELLAR as machine-readable text;
* Regulation 1408/71: the original text `31971R1408` and the last consolidated version
  `01971R1408-20080707`; Art. 90 of Regulation (EC) No 883/2004 (`02004R0883-20261101`);
* the judgments listed under "Case law".

## What this act is today

Art. 1 amends Regulation 1408/71 in 61 points: its title; Arts. 1, 2, 3(3), 7(2)(c), 9(1),
10(2); Arts. 13 and 14, replaced by Arts. 13, 14 and 14a to 14d; Arts. 15(1), 17 and 18 to 26;
Arts. 34, 35 and 37 to 41, 44 to 47; Arts. 52 to 55, 58, 60 to 62, 65, 67, 69 to 75, 78 and 79;
Arts. 89 and 93(2); the headings of Title III; Annexes I to V, renumbered II to VI, a new
Annex I (the meaning of "employed person", "self-employed person" and "member of the family"
under general schemes), Annexes II, III, IV and VI amended or replaced and a new Annex VII.
Their content belongs to the modules on Regulation 1408/71 and is not transcribed here; only
the extension of the personal scope (point 2(a), Art. 1(a), and point 3, Art. 2 of 1408/71) is
modelled. Arts. 2 to 4 are autonomous: transitional provisions, earlier agreements on
reimbursement, entry into force.

* Regulation 2001/83 consolidated 1408/71 as amended by 1390/81 and moved the transitional
  provisions into 1408/71 itself: Art. 95 of 1408/71 restates Art. 2 for the date 1 July 1982
  "or the date of its implementation in the territory of the Member State concerned", and
  Art. 96 replaces the rule of Art. 3 (its last recital: it is necessary "to amend the detailed
  rules for extending to self-employed persons agreements referred to in Article 3"). Both are
  read in the consolidated text `01971R1408-20080707`, where they belong to the base text of
  1997; that they date from 2001/83 is inferred from that recital and from the date of
  1 October 1983 in Art. 96.
* Art. 90(1) of Regulation 883/2004 repealed Regulation 1408/71 from 1 May 2010 (Art. 91), but
  keeps it in force for Regulation 859/2003, Regulation 1661/85 (Greenland) and the EEA, Swiss
  and other agreements referring to it, as long as they are not repealed or modified. CELLAR
  flags 1408/71 (repealed, with residual effect), 859/2003 and 1661/85 in force. Art. 87(8) of
  883/2004 kept the legislation determined under Title II of 1408/71 (rewritten by Art. 1,
  points 8 to 10, for self-employed persons) for an unchanged situation for ten years at most,
  and Art. 87(9) leaves the pensions subject to Art. 46c of 1408/71 on 1 May 2010 outside
  Art. 55 of 883/2004.
* The two-year time limit of Art. 2(6) ran out in 1984, but Art. 2(7) has no end date, and the
  Court applied Art. 2(4) of this Regulation in 1986 (C-300/84). The texts read do not show
  clearly that the Regulation is spent, so no override of the CELLAR flag is proposed. Whether
  the EEA and Swiss agreements were modified was not checked.

## What is modelled

1. Art. 4: entry into force on 1 July 1982 (first day of the seventh month following the
   publication of Regulation 3795/81 on 31 December 1981), computed with `OfficialJournal`.
2. Art. 1, points 2(a) and 3: whether a person is covered by 1408/71 in his or her own right,
   as a member of the family or as a survivor, before and after that date; the persons to whom
   the scope "has been extended by virtue of this Regulation"; and from 1 May 2010 the effect
   left under Arts. 87(8), 87(9) and 90(1) of 883/2004.
3. Art. 2(1) to (7), reusing the transitional machinery of Art. 87 of 883/2004 in
   `CoordinationPrinciples` (same seven paragraphs, parameterised by the date): rights never
   before 1 July 1982, earlier periods and contingencies, award or resumption and review on
   application, the deadline of Art. 2(6) computed under Regulation 1182/71 (Monday 2 July
   1984) and late applications.
4. Art. 3, and the rule of Art. 96 of 1408/71 that replaced it, with the proof that their
   default answers are opposite.

## Case law (operative parts read on CELLAR)

* C-300/84 van Roosmalen, 23 October 1986, point 3: Art. 2(4) applies to a refusal of an
  invalidity benefit because the insured person had not previously resided in the Member State
  for a continuous period, but only with effect from 1 July 1982 (point 1 defines
  "self-employed person" in Art. 1(a)(iv) of 1408/71: an input here).
* C-60/85 Luijten, 10 July 1986, and C-128/88 Di Felice, 18 April 1989, interpret 1408/71 as
  amended by this Regulation (applicable legislation, overlapping benefits): not modelled.

## Assumptions

* Art. 1(a) of 1408/71: whether a person is a "worker" under the original definition, or an
  "employed person" or "self-employed person" under the definition as replaced, is an input
  (`Occupation`); it turns on the schemes under which he or she is insured and on Annex I.
  Coverage on a date uses the definition in force on that date: before 1 July 1982 the original
  one, which already reached some self-employed persons (recital 6 of 1390/81), from that date
  the new one.
* Art. 2 of 1408/71 keeps, after the amendment, the wording on nationality and residence of
  Art. 2 of 883/2004, so `CoordinationPrinciples.eligibleStatus` and its two readings
  (`ResidenceReading`) are reused. Which States were Member States on a past date is not
  modelled: `SocialSecurity.MemberState` (the 27 current Member States and the EEA States and
  Switzerland) is used for every date.
* A survivor or member of the family is covered on a date if the insured or deceased person
  qualifies under the definition in force on that date, even if the death or the insurance
  predates it (Art. 2(3) of 1390/81: a right is acquired for a contingency before that date).
* Art. 2(5), second sentence: a review of orphans' benefits under Art. 78 of 1408/71 is a
  `Prior.pensionProvided` request: the lump-sum condition of Art. 2(4) does not concern it.
* Art. 2(6): "within two years from the date of entry into force" is read, as in
  `CoordinationPrinciples` and `ThirdCountryNationalsSS`, as a period of Regulation 1182/71
  (Art. 3(2)(c)) running from 1 July 1982; its last day, Sunday 1 July 1984, moves to Monday
  2 July 1984 under Art. 3(4). National public holidays are an input.
* Art. 2 of 1390/81 has one date only. The later dates of implementation in a Member State
  (Art. 95 of 1408/71, for later accessions) can be passed as the date of application of the
  `CoordinationPrinciples` functions, but are not listed.
* Art. 3: "prior to the entry into force" excludes the day of entry into force. Art. 96 of
  1408/71: the objection is "taken into account" if the competent authority informs the others
  in writing strictly before 1 October 1983; the date of informing is an input.

## Not modelled

The amendments of Art. 1 other than the personal scope (they belong to the modules on
Regulation 1408/71); the content of Annex I of 1408/71 (definitions under general schemes) and
of Annex II (special schemes for self-employed persons excluded from "legislation"); the
content of national legislation and of the agreements under Arts. 36(3), 63(3) and 70(3) of
1408/71; the accession dates of the Member States; Regulation 3795/81 beyond its date of
publication.
-/

namespace EuLaw.Social.SelfEmployedExtension

open EuLaw.Time
open EuLaw.Social.CoordinationPrinciples (Person ResidenceReading Request Effect)

/-! ## Art. 4: entry into force -/

/-- Publication of this Regulation, OJ L 143, 29.5.1981; it does not fix the entry into force
    (Art. 4). -/
def published : Date := ⟨1981, 5, 29⟩

/-- Art. 4: publication of Regulation 3795/81 adapting Regulation 574/72, OJ L 378,
    31.12.1981. -/
def published3795 : Date := ⟨1981, 12, 31⟩

/-- Art. 4: entry into force on the first day of the seventh month following the publication of
    the Regulation adapting Regulation 574/72. -/
def entryIntoForce : Date :=
  EuLaw.Institutions.OfficialJournal.firstDayOfNthMonthFollowing published3795 7

/-- Art. 4: 1 July 1982, the date that recital 3 of Regulation 2001/83 and Art. 95 of 1408/71
    give. -/
theorem entryIntoForce_eq : entryIntoForce = ⟨1982, 7, 1⟩ := by decide

/-! ## Art. 1, points 2(a) and 3: personal scope of Regulation 1408/71 -/

/-- Art. 1(a) of 1408/71, in its two wordings: the inputs on a person's insurance. -/
structure Occupation where
  /-- A "worker" under the original Art. 1(a): insured under a scheme for employed persons, or
      identified as an employed person under a general scheme. -/
  workerOriginal : Bool
  /-- An "employed person" or a "self-employed person" under Art. 1(a) as replaced by Art. 1,
      point 2(a), of 1390/81. -/
  employedOrSelfEmployed : Bool
  deriving DecidableEq, Repr

/-- Art. 1, point 2(a), and Art. 4: the person falls within Art. 1(a) of 1408/71 as worded on
    date `d`. -/
def Occupation.qualifies (d : Date) (o : Occupation) : Bool :=
  if d.toDays < entryIntoForce.toDays then o.workerOriginal else o.employedOrSelfEmployed

/-- Art. 3: a person "to whom the scope of Regulation 1408/71 has been extended by virtue of
    this Regulation": within the new definition, not within the original one. -/
def Occupation.newlyCovered (o : Occupation) : Bool :=
  o.employedOrSelfEmployed && !o.workerOriginal

/-- Art. 2(1) of 1408/71, as amended by Art. 1, point 3(a): covered in his or her own right on
    date `d`. -/
def coveredInOwnRight (r : ResidenceReading) (d : Date) (p : Person) (o : Occupation) : Bool :=
  CoordinationPrinciples.coveredInOwnRight r p && o.qualifies d

/-- Art. 2(1) of 1408/71: a member of the family is covered through the insured person. -/
def coveredAsFamilyMember (r : ResidenceReading) (d : Date) (insured : Person)
    (o : Occupation) : Bool :=
  coveredInOwnRight r d insured o

/-- Art. 2(1) and (2) of 1408/71, as amended by Art. 1, point 3: the survivor of a deceased
    employed or self-employed person (occupation `o`), as survivor of a covered person or,
    whatever the nationality of the deceased, where the survivor has the required status. -/
def coveredAsSurvivor (r : ResidenceReading) (d : Date) (deceased : Person) (o : Occupation)
    (survivor : Person) : Bool :=
  CoordinationPrinciples.coveredAsSurvivor r deceased survivor && o.qualifies d

/-- Art. 4: before 1 July 1982 a self-employed person who was not a "worker" under the
    original definition is not covered, nor are the members of the family or the survivors. -/
theorem not_covered_before (r : ResidenceReading) (d : Date) (p s : Person) (o : Occupation)
    (hd : d.toDays < entryIntoForce.toDays) (ho : o.workerOriginal = false) :
    coveredInOwnRight r d p o = false ∧ coveredAsFamilyMember r d p o = false ∧
      coveredAsSurvivor r d p o s = false := by
  simp [coveredAsFamilyMember, coveredInOwnRight, coveredAsSurvivor, Occupation.qualifies, hd,
    ho]

/-- Art. 1, point 3, and Art. 4: from 1 July 1982 a self-employed person within the new
    Art. 1(a), with the status and subjection required by Art. 2(1) of 1408/71, is covered, and
    so are the members of the family. -/
theorem covered_from (r : ResidenceReading) (d : Date) (p : Person) (o : Occupation)
    (hd : entryIntoForce.toDays ≤ d.toDays) (ho : o.employedOrSelfEmployed = true)
    (hp : CoordinationPrinciples.coveredInOwnRight r p = true) :
    coveredInOwnRight r d p o = true ∧ coveredAsFamilyMember r d p o = true := by
  have : ¬ d.toDays < entryIntoForce.toDays := by omega
  simp [coveredAsFamilyMember, coveredInOwnRight, Occupation.qualifies, this, ho, hp]

/-- Art. 3 and Art. 4: the newly covered persons are exactly those not covered under the
    original definition and covered under the new one. -/
theorem newlyCovered_iff (o : Occupation) (d₁ d₂ : Date)
    (h₁ : d₁.toDays < entryIntoForce.toDays) (h₂ : entryIntoForce.toDays ≤ d₂.toDays) :
    o.newlyCovered = (!o.qualifies d₁ && o.qualifies d₂) := by
  have : ¬ d₂.toDays < entryIntoForce.toDays := by omega
  cases o with
  | mk w e => cases w <;> cases e <;> simp [Occupation.newlyCovered, Occupation.qualifies, h₁, this]

/-- Art. 1, point 2(a): where the new definition reaches everyone the original one did, the
    extension never takes coverage away. -/
theorem qualifies_mono (o : Occupation) (hinc : o.workerOriginal = true →
    o.employedOrSelfEmployed = true) (d₁ d₂ : Date) (h : d₁.toDays ≤ d₂.toDays)
    (hq : o.qualifies d₁ = true) : o.qualifies d₂ = true := by
  unfold Occupation.qualifies at *
  by_cases h₁ : d₁.toDays < entryIntoForce.toDays
  · simp only [h₁, ↓reduceIte] at hq
    by_cases h₂ : d₂.toDays < entryIntoForce.toDays
    · simp [h₂, hq]
    · simp [h₂, hinc hq]
  · have h₂ : ¬ d₂.toDays < entryIntoForce.toDays := by omega
    simp only [h₁, h₂, ↓reduceIte] at hq ⊢
    exact hq

/-- Art. 1, point 2(a): the model does not assume that the new definition reaches everyone the
    original one did (that depends on the schemes and on the Annexes, inputs here); without
    that inclusion, a person can lose coverage on 1 July 1982. -/
theorem qualifies_not_mono_without_inclusion :
    (⟨true, false⟩ : Occupation).qualifies ⟨1982, 6, 30⟩ = true ∧
      (⟨true, false⟩ : Occupation).qualifies ⟨1982, 7, 1⟩ = false := by decide

/-! ## Effect after 1 May 2010 (Arts. 87(8), 87(9) and 90(1) of Regulation 883/2004) -/

/-- Arts. 87(8), 87(9) and 90(1) of 883/2004: the purpose for which Regulation 1408/71, as
    extended, is applied. -/
inductive Purpose where
  /-- The coordination between the Member States in general. -/
  | general
  /-- Art. 87(8): the legislation determined under Title II of 1408/71 (Arts. 13 to 17, which
      Art. 1, points 8 to 10, of 1390/81 rewrote for self-employed persons) continues to apply
      while the situation is unchanged and no request is made (inputs, see
      `CoordinationPrinciples.transition87_8`), for ten years at most. -/
  | titleII
  /-- Art. 90(1): Regulation 859/2003, Regulation 1661/85 or an agreement referring to 1408/71,
      as long as that instrument is not repealed or modified (an input); or Art. 87(9): a
      pension subject to Art. 46c of 1408/71 on 1 May 2010. -/
  | residual
  deriving DecidableEq, Repr

/-- Art. 4 of 1390/81 and Arts. 87(8), 87(9), 90(1) and 91 of 883/2004: the extension has
    effect on date `d` for purpose `p`: from 1 July 1982; from 1 May 2010, for the applicable
    legislation until the last day of Art. 87(8) (`CoordinationPrinciples.lastDay87_8`) and for
    the residual purposes. -/
def extensionHasEffect (d : Date) (p : Purpose) : Bool :=
  decide (entryIntoForce.toDays ≤ d.toDays) &&
    (decide (d.toDays < CoordinationPrinciples.generalApplication.toDays) ||
      match p with
      | .general => false
      | .titleII =>
        decide (d.toDays ≤
          (CoordinationPrinciples.lastDay87_8 CoordinationPrinciples.generalApplication).toDays)
      | .residual => true)

/-- Art. 90(1) of 883/2004: from 1 May 2010 the extension no longer governs the coordination
    in general. -/
theorem no_general_effect_after_2010 (d : Date)
    (h : CoordinationPrinciples.generalApplication.toDays ≤ d.toDays) :
    extensionHasEffect d .general = false := by
  have : ¬ d.toDays < CoordinationPrinciples.generalApplication.toDays := by omega
  simp [extensionHasEffect, this]

/-- Art. 87(8) of 883/2004: the legislation determined under Title II of 1408/71 as extended
    still applied on 1 May 2010, and no longer after 1 May 2020. -/
theorem titleII_effect_bounds :
    extensionHasEffect ⟨2010, 5, 1⟩ .titleII = true ∧
      extensionHasEffect ⟨2020, 5, 2⟩ .titleII = false := by decide

/-- Arts. 87(9) and 90(1) of 883/2004: the residual effect has no end date of its own. -/
theorem residual_effect_after_2010 (d : Date) (h : entryIntoForce.toDays ≤ d.toDays) :
    extensionHasEffect d .residual = true := by
  simp [extensionHasEffect, h]

/-! ## Art. 2: transitional provisions -/

/-- Art. 2(1) and (3): the date from which a right exists: never before 1 July 1982, even for a
    contingency that materialised earlier (`CoordinationPrinciples.rightsFrom`, Art. 87). -/
def rightsFrom (contingency : Date) : Date :=
  CoordinationPrinciples.rightsFrom entryIntoForce contingency

/-- Art. 2(1) and (3), with Art. 1, point 3: the survivor of a self-employed person who died
    before 1 July 1982 is covered from that date and acquires rights from that date, not for
    the period before. -/
theorem survivor_of_earlier_death (r : ResidenceReading) (death : Date) (deceased s : Person)
    (o : Occupation) (hdeath : death.toDays < entryIntoForce.toDays)
    (ho : o.employedOrSelfEmployed = true)
    (hs : CoordinationPrinciples.coveredAsSurvivor r deceased s = true) :
    rightsFrom death = entryIntoForce ∧ coveredAsSurvivor r (rightsFrom death) deceased o s = true
    := by
  have h1 : rightsFrom death = entryIntoForce :=
    CoordinationPrinciples.contingency_before _ _ hdeath
  refine ⟨h1, ?_⟩
  rw [h1]
  simp [coveredAsSurvivor, Occupation.qualifies, hs, ho]

/-- Art. 2(2): every period of insurance, employment, self-employment or residence counts,
    whether completed before 1 July 1982 or after (`CoordinationPrinciples.countedMonths`); a
    rule counting only the periods from that date would never count more. -/
theorem earlier_periods_counted (p : CoordinationPrinciples.DatedPeriod) (d : Date)
    (ps : List CoordinationPrinciples.DatedPeriod) :
    CoordinationPrinciples.countedMonths ({ p with start := d } :: ps) =
        CoordinationPrinciples.countedMonths (p :: ps) ∧
      CoordinationPrinciples.monthsFrom entryIntoForce ps ≤
        CoordinationPrinciples.countedMonths ps :=
  ⟨CoordinationPrinciples.counted_date_irrelevant p d ps,
    CoordinationPrinciples.monthsFrom_le entryIntoForce ps⟩

/-- Art. 2(4) to (7): the effect of an application, with the public holidays `hol`
    (`CoordinationPrinciples.effect`, Art. 87(4) to (7), at the date 1 July 1982). -/
def effect (hol : List Date) (r : Request) : Option Effect :=
  CoordinationPrinciples.effect hol entryIntoForce r

/-- Art. 2(6): the last day for an application, two years from 1 July 1982 under
    Regulation 1182/71. -/
def applicationDeadline (hol : List Date) : Date :=
  CoordinationPrinciples.requestDeadline hol entryIntoForce

/-- Art. 2(6): 1 July 1984 was a Sunday, so the period ends on Monday 2 July 1984 (Art. 3(4) of
    Regulation 1182/71), absent a public holiday on that day. -/
theorem applicationDeadline_eq : applicationDeadline [] = ⟨1984, 7, 2⟩ := by decide

/-- Art. 2(4) and (6), as applied in C-300/84: a benefit refused for lack of prior residence,
    applied for within the two years, is awarded from 1 July 1982, with no forfeiture. -/
theorem timely_award (hol : List Date) (r : Request)
    (hp : r.prior = .notAwarded) (hl : r.lumpSum = false)
    (ht : r.timely hol entryIntoForce = true) :
    effect hol r = some ⟨entryIntoForce, false⟩ :=
  CoordinationPrinciples.timely_effect hol entryIntoForce r
    (by simp [Request.eligible, hp, hl]) ht

/-- Art. 2(5) and (7): a review applied for after the two years has effect from the date of the
    application at the earliest, and never before 1 July 1982. -/
theorem late_review_bounds (hol : List Date) (r : Request) (hp : r.prior = .pensionProvided)
    (ht : r.timely hol entryIntoForce = false) (hlod : entryIntoForce.toDays ≤ r.lodged.toDays) :
    ∃ e, effect hol r = some e ∧ e.forfeitureMayApply = true ∧
      entryIntoForce.toDays ≤ e.from_.toDays ∧ e.from_.toDays ≤ r.lodged.toDays := by
  refine ⟨_, CoordinationPrinciples.late_effect hol entryIntoForce r
    (CoordinationPrinciples.review_eligible r hp) ht, rfl, ?_, ?_⟩
  · exact CoordinationPrinciples.lateFrom_ge _ r hlod
  · exact CoordinationPrinciples.lateFrom_le_lodged _ r hlod

/-! ## Art. 3 and Art. 96 of Regulation 1408/71: earlier agreements on reimbursement -/

/-- Art. 3: the provision of 1408/71 under which an agreement on other methods of reimbursement
    or waiver of reimbursement was concluded. -/
inductive ReimbursementProvision where
  /-- Art. 36(3): sickness and maternity benefits in kind. -/
  | art36
  /-- Art. 63(3): benefits in kind for accidents at work and occupational diseases. -/
  | art63
  /-- Art. 70(3): unemployment benefits. -/
  | art70
  deriving DecidableEq, Repr

/-- Art. 3: an agreement between Member States, or their competent authorities. -/
structure Agreement where
  provision : ReimbursementProvision
  /-- The date it was concluded. -/
  concluded : Date
  deriving DecidableEq, Repr

/-- Art. 3: the agreement does not apply to a person, given whether the person is newly covered
    and whether the Member States concerned decided otherwise. -/
def art3Excludes (a : Agreement) (o : Occupation) (decidedOtherwise : Bool) : Bool :=
  decide (a.concluded.toDays < entryIntoForce.toDays) && o.newlyCovered && !decidedOtherwise

/-- Art. 96, second paragraph, of 1408/71: an objection counts if communicated before
    1 October 1983. -/
def objectionDeadline : Date := ⟨1983, 10, 1⟩

/-- Art. 96 of 1408/71 (text of Regulation 2001/83, applying from 1 July 1982): the agreement
    applies likewise to the newly covered persons, unless a contracting Member State objected
    in writing before 1 October 1983 (`objection`: the date the others were informed). -/
def art96Excludes (a : Agreement) (o : Occupation) (objection : Option Date) : Bool :=
  decide (a.concluded.toDays < entryIntoForce.toDays) && o.newlyCovered &&
    match objection with
    | some x => decide (x.toDays < objectionDeadline.toDays)
    | none => false

/-- Art. 3: persons covered before 1 July 1982 keep the agreements; the exclusion concerns only
    the newly covered (and, under Art. 96, likewise). -/
theorem agreements_kept_for_others (a : Agreement) (o : Occupation) (b : Bool)
    (x : Option Date) (h : o.newlyCovered = false) :
    art3Excludes a o b = false ∧ art96Excludes a o x = false := by
  simp [art3Excludes, art96Excludes, h]

/-- Art. 3: an agreement concluded on or after 1 July 1982 is not "prior to the entry into
    force" and is not excluded. -/
theorem later_agreement_not_excluded (a : Agreement) (o : Occupation) (b : Bool)
    (x : Option Date) (h : entryIntoForce.toDays ≤ a.concluded.toDays) :
    art3Excludes a o b = false ∧ art96Excludes a o x = false := by
  have : ¬ a.concluded.toDays < entryIntoForce.toDays := by omega
  simp [art3Excludes, art96Excludes, this]

/-- Art. 3 and Art. 96 of 1408/71: the default is reversed. With no decision and no objection,
    Art. 3 excludes an earlier agreement for a newly covered person; Art. 96 applies it. -/
theorem default_reversed (a : Agreement) (o : Occupation)
    (ha : a.concluded.toDays < entryIntoForce.toDays) (ho : o.newlyCovered = true) :
    art3Excludes a o false = true ∧ art96Excludes a o none = false := by
  simp [art3Excludes, art96Excludes, ha, ho]

/-- Art. 96 of 1408/71: an objection communicated on or after 1 October 1983 is not taken into
    account. -/
theorem late_objection_ignored (a : Agreement) (o : Occupation) (x : Date)
    (hx : objectionDeadline.toDays ≤ x.toDays) : art96Excludes a o (some x) = false := by
  have : ¬ x.toDays < objectionDeadline.toDays := by omega
  simp [art96Excludes, this]

end EuLaw.Social.SelfEmployedExtension
