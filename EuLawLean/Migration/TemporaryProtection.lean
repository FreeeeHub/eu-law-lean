import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Migration.FamilyReunification

/-!
# Temporary Protection Directive 2001/55/EC and its activation for Ukraine

Council Directive 2001/55/EC of 20 July 2001 on minimum standards for giving temporary
protection in the event of a mass influx of displaced persons and on measures promoting a
balance of efforts between Member States in receiving such persons and bearing the consequences
thereof, OJ L 212, 7.8.2001, p. 12, ELI <http://data.europa.eu/eli/dir/2001/55/oj>,
CELEX 32001L0055.

## Version used and legal position on 11 December 2026

The Directive has never been amended: CELLAR records no amending act and no corrigendum, and the
text used is the Official Journal text 32001L0055. It entered into force on the day of its
publication, 7 August 2001 (Art. 33); transposition was due by 31 December 2002 (Art. 32).

Regulation (EU) 2024/1359 of 14 May 2024 addressing situations of crisis and force majeure in
the field of migration and asylum (CELEX 32024R1359), read on CELLAR in this run, does not repeal
or amend the Directive. Its recital states that it lays down rules "complementary" to those of
the Directive, "which can be used at the same time". Its Art. 20 makes it apply from
1 July 2026 (not 12 June 2026). Its only operative link with the Directive is the last
subparagraph of its Art. 9(1): where the Directive is activated for the same situation and the
Member States agree at the moment of activation not to apply Art. 11 of the Directive, the
mandatory responsibility offsets do not apply. So on 11 December 2026 the Directive is in force
and unamended, and both instruments apply side by side (`directiveInForce`,
`crisisRegulationApplies`, `mandatoryOffsetsApply`).

## Ukraine (data, read on CELLAR in this run)

* Council Implementing Decision (EU) 2022/382 of 4 March 2022 (OJ L 71, 4.3.2022), in force on
  the day of its publication (its Art. 4): mass influx established (Art. 1); persons displaced
  from Ukraine on or after 24 February 2022 (Art. 2(1)(a) to (c)); permanent residents:
  this Decision or adequate national protection (Art. 2(2)); optional extension under Art. 7 of
  the Directive (Art. 2(3)).
* Initial year until 4 March 2023 and automatic extension until 4 March 2024 (recital 2 of
  2023/2409 and of 2024/1836, Art. 4(1) of the Directive).
* Implementing Decision (EU) 2023/2409 of 19 October 2023 (OJ L, 24.10.2023), Art. 4(2):
  extended until 4 March 2025.
* Implementing Decision (EU) 2024/1836 of 25 June 2024 (OJ L, 3.7.2024), Art. 4(2): extended
  "for a further period of 1 year, until 4 March 2026".
* Implementing Decision (EU) 2025/1460 of 15 July 2025 (OJ L, 24.7.2025), Art. 4(2): extended
  until 4 March 2027.
* Implementing Decision (EU) 2026/1912 of 30 July 2026 (OJ L, 4.8.2026), Arts. 4(2) and
  5(3)(a) of the Directive. Decision Art. 1 extends protection until 4 March 2028
  and applies from 5 March 2027. Decision Art. 2 applies from 5 August 2026, the day
  after publication (Art. 3). The exception covers persons already protected on or
  before 4 August 2026 who retain that status continuously in that Member State.
  Corrected text 02026D1912-20260804 checked on 13 December 2026:
  <https://eur-lex.europa.eu/eli/dec_impl/2026/1912/2026-08-04/eng>,
  corrigendum <https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=OJ:L_202690680>.
* All four extension decisions enter into force on the twentieth day after publication except
  2026/1912 (day after); computed with `OfficialJournal.entryIntoForce`.

## Checked figures and rules

* Art. 1: purpose. Art. 2: definitions of temporary protection, displaced persons, mass influx,
  unaccompanied minors, sponsor.
* Art. 3: no prejudice to refugee status; non-refoulement; more favourable national conditions.
* Art. 4(1): one year; automatic extension "by six monthly periods for a maximum of one year"
  unless ended under Art. 6(1)(b). Art. 4(2): Council extension "by up to one year".
* Art. 5: Council Decision by qualified majority on a Commission proposal, with minimum content
  (Art. 5(3)(a) to (d)); Parliament informed (Art. 5(5)).
* Art. 6: end on reaching the maximum duration (Art. 6(1)(a)) or at any time by Council
  Decision (Art. 6(1)(b)), based on safe and durable return (Art. 6(2)).
* Art. 7: national extension to additional categories displaced for the same reasons and from
  the same country or region; Arts. 24 to 26 then do not apply.
* Art. 8(1): residence permits for the entire duration; Art. 8(3) visas. Arts. 9, 10:
  information document, registration.
* Art. 11: take-back, unless disapplied by bilateral agreement.
* Art. 12: employment for a period not exceeding that of temporary protection; Union
  preference allowed.
* Art. 13: accommodation, welfare, medical care (at least emergency care and essential
  treatment), special needs. Art. 14: education for persons under 18 on the same conditions as
  nationals; adults optional. Art. 16: unaccompanied minors.
* Art. 15: family reunification: Art. 15(1)(a) family members "shall" be reunited, Art. 15(1)(b)
  dependent relatives "may" be reunited (extreme hardship, case by case); Art. 15(3) requires
  need of protection for members not yet in a Member State.
* Arts. 17 to 19: asylum application at any time; examination completed after the end; optional
  non-concurrency (Art. 19(1)); continued protection after rejection, subject to Art. 28
  (Art. 19(2)).
* Arts. 20 to 23: general law after the end; voluntary return; enforced return with
  humanitarian reasons; no expulsion while unfit to travel (Art. 23(1)); completion of the
  school period (Art. 23(2), optional).
* Arts. 24 to 26: solidarity; capacity; Council examination when eligible persons exceed
  capacity (Art. 25(3)); transfers with consent and end of obligations in the State of
  departure (Art. 26(1), (4)).
* Art. 28: exclusion grounds, personal conduct, proportionality. Art. 29: legal challenge.
* Judgment of 27 February 2025, A. N. v Ministerstvo vnitra, C-753/23, EU:C:2025:133
  (operative part read on CELLAR): Art. 8(1) precludes refusing a residence permit because the
  person has already applied for, but not obtained, such a permit in another Member State; a
  right to an effective remedy exists against a decision rejecting the application as
  inadmissible (Art. 47 of the Charter).
* Judgment of 19 December 2024, C-244/24 (Grand Chamber, operative part read on CELLAR):
  Arts. 4 and 7 allow a Member State to withdraw Art. 7 protection before the end of the
  Council period (point 1); Art. 6 of Directive 2008/115 precludes a return decision before
  that protection ends (point 2).
* Judgment of 20 November 2025, C-195/25, point 1 (read on CELLAR): Arts. 3, 17 and 19 do not
  allow rejecting a subsidiary protection application on the sole ground of temporary
  protection.
* Judgment of 1 October 2026, C-249/25 (provisional text read on CELLAR): Art. 17(2) precludes
  automatically suspending the examination of asylum applications during temporary
  protection; temporary deferral only in exceptional cases.

## Assumptions

* Art. 4 read literally gives 12 + 6 + 6 + 12 = 36 months (`literalCapMonths`). The Council
  has applied Art. 4(2) four times for Ukraine, so that protection runs 72 months to
  4 March 2028: the model keeps both readings (`literalValid` and `practiceValid`) and proves
  that the Ukraine timeline breaks the literal cap while each Council step stays within one
  year. No judgment read in this run rules on the repeated use of Art. 4(2); C-244/24 refers
  to "the period of that protection decided by the Council ... pursuant to Article 4(2)"
  without questioning it.
* "Until 4 March" is inclusive (2024/1836, recital 8: needs "as from 5 March 2025"); the end date
  is the start plus the total months (`Date.addMonths`).
* An extension decision counts for `ukraineEndOn` from its entry into force, though its
  extending article may apply later (2026/1912, Art. 3).
* The refusal of a permit to a person who already holds one in another Member State follows
  only recitals (2025/1460 recital 4, 2026/1912 recital 5), not an operative provision.
* Recital 3 of 2025/1460 dates 2024/1836 to 11 June 2024; the Decision itself says 25 June 2024,
  which is used.
* Qualitative duties (Arts. 8 to 16, 21 to 23, 25, 26) are Boolean inputs.
* Art. 8(2) allows permits shorter than the protection ("whatever the period of validity"):
  `permitOk` and `employmentOk` read the permit and the work authorisation, renewals included,
  as running at least to the end under the schedule in force; longer is allowed (Art. 3(5)).
* No pending proposal is modelled (COM(2026) 345, proposing the 2028 extension, was adopted as
  2026/1912).
-/

namespace EuLaw.Migration.TemporaryProtection

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Dates of the Directive (Arts. 31 to 33) -/

/-- Art. 33: the Directive, published on 7 August 2001, enters into force on that day. -/
def entryIntoForceDate : Date := ⟨2001, 8, 7⟩

/-- Art. 32(1): transposition deadline. -/
def transpositionDeadline : Date := ⟨2002, 12, 31⟩

/-- Art. 31(1): first Commission report, two years after the Art. 32 date. -/
def firstReportDue : Date := ⟨2004, 12, 31⟩

/-- Art. 33 and the absence of any repealing act (checked on CELLAR, including Regulation (EU)
    2024/1359): the Directive is in force on `d`. -/
def directiveInForce (d : Date) : Bool := decide (entryIntoForceDate ≤ d)

/-! ## Art. 2: definitions -/

/-- Art. 2(c): the elements of the definition of displaced persons. -/
structure Person where
  /-- Art. 2(c): third-country national or stateless person. -/
  thirdCountryOrStateless : Bool := true
  /-- Art. 2(c): had to leave the country or region of origin, or was evacuated. -/
  leftOrEvacuated : Bool := true
  /-- Art. 2(c): unable to return in safe and durable conditions. -/
  unableToReturnSafely : Bool := true
  /-- Art. 2(f): age in whole years. -/
  age : Nat := 30
  /-- Art. 2(f): arrived or left without an adult responsible for him or her. -/
  unaccompanied : Bool := false
  deriving DecidableEq, Repr

/-- Art. 2(c): displaced person. -/
def Person.displaced (p : Person) : Bool :=
  p.thirdCountryOrStateless && p.leftOrEvacuated && p.unableToReturnSafely

/-- Art. 2(f): unaccompanied minor (below eighteen). -/
def Person.unaccompaniedMinor (p : Person) : Bool :=
  p.thirdCountryOrStateless && p.age < 18 && p.unaccompanied

/-! ## Art. 4: duration -/

/-- Art. 4(1): the initial duration, one year, in months. -/
def initialMonths : Nat := 12

/-- Art. 4(1): each automatic extension is six months. -/
def autoPeriodMonths : Nat := 6

/-- Art. 4(1): automatic extension "for a maximum of one year", so two six-month periods. -/
def maxAutoPeriods : Nat := 2

/-- Art. 4(2): the Council may extend "by up to one year". -/
def councilMaxMonths : Nat := 12

/-- Art. 4: the literal maximum duration, 36 months. -/
def literalCapMonths : Nat := initialMonths + autoPeriodMonths * maxAutoPeriods + councilMaxMonths

/-- Art. 4: a duration schedule: the automatic six-month periods used and the months of each
    successive Council extension under Art. 4(2). -/
structure Schedule where
  /-- Art. 4(1): number of automatic six-month periods. -/
  autoPeriods : Nat
  /-- Art. 4(2): months of each Council extension, in order. -/
  councilMonths : List Nat
  deriving DecidableEq, Repr

/-- Art. 4: total duration in months. -/
def Schedule.totalMonths (s : Schedule) : Nat :=
  initialMonths + autoPeriodMonths * s.autoPeriods + s.councilMonths.sum

/-- Art. 4 read literally: at most two automatic periods and at most one Council extension of
    at most one year. -/
def Schedule.literalValid (s : Schedule) : Bool :=
  decide (s.autoPeriods ≤ maxAutoPeriods) && decide (s.councilMonths.length ≤ 1) &&
    s.councilMonths.all (fun m => decide (m ≤ councilMaxMonths))

/-- Art. 4(2) as applied by the Council for Ukraine: any number of Council extensions, each of
    at most one year. -/
def Schedule.practiceValid (s : Schedule) : Bool :=
  decide (s.autoPeriods ≤ maxAutoPeriods) &&
    s.councilMonths.all (fun m => decide (m ≤ councilMaxMonths))

/-- Art. 4(1), (2): a further Council extension of `m` months. -/
def Schedule.extend (s : Schedule) (m : Nat) : Schedule :=
  { s with councilMonths := s.councilMonths ++ [m] }

/-- Art. 4: the last day of protection, inclusive, for a start date. -/
def endDate (start : Date) (s : Schedule) : Date := start.addMonths s.totalMonths

/-- Helper for Art. 4(2): a list of extensions each of at most `c` months sums to at most
    `c` times its length. -/
theorem sum_le_of_all_le (c : Nat) :
    ∀ l : List Nat, (l.all (fun m => decide (m ≤ c))) = true → l.sum ≤ c * l.length
  | [], _ => by simp
  | a :: l, h => by
    simp only [List.all_cons, Bool.and_eq_true, decide_eq_true_eq] at h
    have ih := sum_le_of_all_le c l h.2
    simp only [List.sum_cons, List.length_cons, Nat.mul_succ]
    omega

/-- Art. 4: under the literal reading, the total duration is at most three years. -/
theorem totalMonths_le_literalCap (s : Schedule) (h : s.literalValid = true) :
    s.totalMonths ≤ literalCapMonths := by
  simp only [Schedule.literalValid, Bool.and_eq_true, decide_eq_true_eq] at h
  obtain ⟨⟨ha, hl⟩, hall⟩ := h
  have hs := sum_le_of_all_le councilMaxMonths s.councilMonths hall
  simp only [Schedule.totalMonths, literalCapMonths, initialMonths, autoPeriodMonths,
    maxAutoPeriods, councilMaxMonths] at *
  have : 12 * s.councilMonths.length ≤ 12 := by omega
  omega

/-- Art. 4: the literal cap is 36 months. -/
theorem literalCap_eq : literalCapMonths = 36 := rfl

/-- Art. 4(2) as applied by the Council: each extension adds at most one year, so `k`
    extensions give at most 24 + 12 k months. -/
theorem totalMonths_le_practice (s : Schedule) (h : s.practiceValid = true) :
    s.totalMonths ≤ 24 + 12 * s.councilMonths.length := by
  simp only [Schedule.practiceValid, Bool.and_eq_true, decide_eq_true_eq] at h
  have hs := sum_le_of_all_le councilMaxMonths s.councilMonths h.2
  simp only [Schedule.totalMonths, initialMonths, autoPeriodMonths, maxAutoPeriods,
    councilMaxMonths] at *
  omega

/-- Art. 4: an extension never shortens protection (monotone in months). -/
theorem extend_totalMonths (s : Schedule) (m : Nat) :
    (s.extend m).totalMonths = s.totalMonths + m := by
  simp [Schedule.extend, Schedule.totalMonths, List.sum_append]
  omega

/-- Art. 4: extension is monotone. -/
theorem extend_mono (s : Schedule) (m : Nat) : s.totalMonths ≤ (s.extend m).totalMonths := by
  rw [extend_totalMonths]; omega

/-- Art. 4(1): each automatic period lengthens protection. -/
theorem auto_mono (a b : Nat) (l : List Nat) (h : a ≤ b) :
    (Schedule.mk a l).totalMonths ≤ (Schedule.mk b l).totalMonths := by
  simp only [Schedule.totalMonths, autoPeriodMonths]
  omega

/-- Art. 4: a literally valid schedule stays valid under practice. -/
theorem literal_imp_practice (s : Schedule) (h : s.literalValid = true) :
    s.practiceValid = true := by
  simp only [Schedule.literalValid, Schedule.practiceValid, Bool.and_eq_true] at *
  exact ⟨h.1.1, h.2⟩

/-- Art. 4: non-vacuity witness: the full literal schedule reaches exactly the cap. -/
theorem full_literal_witness :
    (Schedule.mk 2 [12]).literalValid = true ∧ (Schedule.mk 2 [12]).totalMonths = 36 := by
  decide

/-- Art. 4: counterexample: literal validity is not preserved by a further Council
    extension, though the total keeps growing. -/
theorem literal_not_closed_under_extend :
    (Schedule.mk 2 [12]).literalValid = true ∧
      ((Schedule.mk 2 [12]).extend 12).literalValid = false := by
  decide

/-! ## Arts. 5 and 6: existence and end -/

/-- Art. 5(3): the minimum content of the Council Decision, and its adoption (Art. 5(1)). -/
structure CouncilDecision where
  /-- Art. 5(1): Commission proposal. -/
  commissionProposal : Bool
  /-- Art. 5(1): qualified majority. -/
  qualifiedMajority : Bool
  /-- Art. 5(3)(a): description of the specific groups. -/
  describesGroups : Bool
  /-- Art. 5(3)(b): date on which temporary protection takes effect. -/
  effectDate : Option Date
  /-- Art. 5(3)(c): Member States' reception capacity. -/
  receptionCapacity : Bool
  /-- Art. 5(3)(d): information from the Commission, UNHCR and other organisations. -/
  internationalInformation : Bool
  deriving DecidableEq, Repr

/-- Arts. 5(1) and 5(3): a Council Decision validly establishes a mass influx. -/
def CouncilDecision.valid (c : CouncilDecision) : Bool :=
  c.commissionProposal && c.qualifiedMajority && c.describesGroups && c.effectDate.isSome &&
    c.receptionCapacity && c.internationalInformation

/-- Art. 6: why temporary protection ends. -/
inductive EndReason where
  /-- Art. 6(1)(a): maximum duration reached. -/
  | maxDuration
  /-- Art. 6(1)(b): Council Decision, based on safe and durable return (Art. 6(2)). -/
  | councilDecision
  deriving DecidableEq, Repr

/-- Arts. 4 to 6: an activation of temporary protection. -/
structure Activation where
  /-- Art. 5(3)(b): the date on which protection takes effect. -/
  start : Date
  /-- Art. 4: the duration schedule. -/
  schedule : Schedule
  /-- Art. 6(1)(b): first day on which protection no longer applies after a Council decision. -/
  terminatedFrom : Option Date := none
  deriving DecidableEq, Repr

/-- Arts. 4 and 6: protection applies on `d`. -/
def Activation.active (a : Activation) (d : Date) : Bool :=
  decide (a.start ≤ d) && decide (d ≤ endDate a.start a.schedule) &&
    (match a.terminatedFrom with
     | none => true
     | some t => decide (d < t))

/-- Art. 6(1): the reason protection has ended on `d`, if it has. -/
def Activation.endReason (a : Activation) (d : Date) : Option EndReason :=
  match a.terminatedFrom with
  | some t => if t ≤ d then some .councilDecision
              else if endDate a.start a.schedule < d then some .maxDuration else none
  | none => if endDate a.start a.schedule < d then some .maxDuration else none

/-- Art. 6(1)(b): a Council decision can only shorten protection. -/
theorem active_terminated_imp (a : Activation) (t d : Date)
    (h : ({ a with terminatedFrom := some t } : Activation).active d = true) :
    ({ a with terminatedFrom := none } : Activation).active d = true := by
  simp only [Activation.active, Bool.and_eq_true, decide_eq_true_eq] at h ⊢
  exact ⟨h.1, trivial⟩

/-! ## Art. 7: additional categories -/

/-- Art. 7(1): a Member State may extend protection to additional categories displaced for the
    same reasons and from the same country or region of origin. -/
def nationalExtensionAllowed (sameReasons sameOrigin : Bool) : Bool := sameReasons && sameOrigin

/-- Arts. 4 and 7, as interpreted in C-244/24 (19 December 2024, point 1): a Member State that
    extended protection to additional categories may withdraw it before the end of the period
    decided by the Council, if it does not undermine the objectives or effectiveness of the
    Directive and respects the general principles of EU law. -/
def art7WithdrawalAllowed (respectsObjectives respectsGeneralPrinciples : Bool) : Bool :=
  respectsObjectives && respectsGeneralPrinciples

/-- Art. 7(2): the solidarity Arts. 24 to 26 apply only to the categories in the Council
    Decision, not to the Art. 7 categories. -/
def solidarityApplies (inCouncilDecision : Bool) : Bool := inCouncilDecision

/-! ## Chapter III: obligations towards beneficiaries (Arts. 8 to 16) -/

/-- Arts. 8 to 16: the treatment a Member State grants to a beneficiary, as Boolean inputs. -/
structure Treatment where
  /-- Art. 8(1): residence permit for the entire duration of protection. -/
  permitUntil : Option Date
  /-- Art. 9: information document in an understood language. -/
  informationDocument : Bool
  /-- Art. 10: registration of the Annex II(a) data. -/
  registered : Bool
  /-- Art. 12: authorisation to work, until this date. -/
  employmentUntil : Option Date
  /-- Art. 13(1): suitable accommodation or the means to obtain housing. -/
  accommodation : Bool
  /-- Art. 13(2): welfare, subsistence and medical care, at least emergency care and essential
      treatment of illness. -/
  welfareAndCare : Bool
  /-- Art. 13(4): assistance for special needs. -/
  specialNeeds : Bool
  /-- Art. 14(1): access to education under the same conditions as nationals (for minors). -/
  educationAsNationals : Bool
  /-- Art. 16: representation and placement of unaccompanied minors. -/
  minorRepresentation : Bool
  deriving DecidableEq, Repr

/-- Art. 8(1): the permit covers the whole protection period. -/
def permitOk (a : Activation) (t : Treatment) : Bool :=
  match t.permitUntil with
  | none => false
  | some u => decide (endDate a.start a.schedule ≤ u)

/-- Art. 12: employment is authorised for the period of protection (Art. 12 sets the period
    owed, "not exceeding that of temporary protection"; a longer national authorisation is a
    more favourable condition kept by Art. 3(5)). -/
def employmentOk (a : Activation) (t : Treatment) : Bool :=
  match t.employmentUntil with
  | none => false
  | some u => decide (endDate a.start a.schedule ≤ u)

/-- Arts. 8 to 16: the treatment complies for this person (Art. 14(1) only for persons under
    18, Art. 16 only for unaccompanied minors). -/
def treatmentCompliant (a : Activation) (p : Person) (t : Treatment) : Bool :=
  permitOk a t && t.informationDocument && t.registered && employmentOk a t &&
    t.accommodation && t.welfareAndCare && t.specialNeeds &&
    (decide (18 ≤ p.age) || t.educationAsNationals) &&
    (!p.unaccompaniedMinor || t.minorRepresentation)

/-- Art. 14: education under the same conditions as nationals is owed to minors only; for
    adults it is optional (Art. 14(2)). -/
theorem adult_education_optional (a : Activation) (p : Person) (t : Treatment)
    (hp : 18 ≤ p.age) (h : treatmentCompliant a p t = true) :
    treatmentCompliant a p { t with educationAsNationals := false } = true := by
  simp only [treatmentCompliant, Bool.and_eq_true, Bool.or_eq_true, decide_eq_true_eq] at h ⊢
  refine ⟨⟨⟨⟨⟨⟨⟨⟨h.1.1.1.1.1.1.1.1, h.1.1.1.1.1.1.1.2⟩, h.1.1.1.1.1.1.2⟩, h.1.1.1.1.1.2⟩,
    h.1.1.1.1.2⟩, h.1.1.1.2⟩, h.1.1.2⟩, Or.inl hp⟩, h.2⟩

/-! ## Art. 8(1): residence permits after C-753/23 -/

/-- Art. 8(1): a permit request, with the situation in other Member States. -/
structure PermitRequest where
  /-- C-753/23, point 1: an application lodged, not yet granted, in another Member State. -/
  appliedElsewhere : Bool
  /-- 2025/1460 recital 4, 2026/1912 recital 5: a permit already obtained elsewhere. -/
  permitHeldElsewhere : Bool
  deriving DecidableEq, Repr

/-- Art. 8(1), as interpreted in C-753/23 (point 1) and the recitals of 2025/1460 and
    2026/1912: on the multiple-registration ground, refusal is allowed only where a permit was
    already obtained elsewhere (other grounds, such as Art. 28, are modelled separately). -/
def mayRefusePermit (r : PermitRequest) : Bool := r.permitHeldElsewhere

/-- Art. 8(1), C-753/23, point 1: a pending application elsewhere is no ground for refusal. -/
theorem pending_elsewhere_no_refusal :
    mayRefusePermit ⟨true, false⟩ = false := rfl

/-- Art. 8(1) read with Art. 47 of the Charter, C-753/23, point 2: an inadmissibility decision
    on a permit application can be challenged before a tribunal. -/
def effectiveRemedyAgainstInadmissibility : Bool := true

/-! ## Art. 11: take-back -/

/-- Art. 11: a Member State takes back a beneficiary who stays or enters elsewhere without
    authorisation during the Council Decision period, unless a bilateral agreement (or, for
    Ukraine, the statement of 4 March 2022 recalled in recital 4 of 2024/1836) disapplies it. -/
def takeBackDue (unauthorisedElsewhere disapplied : Bool) : Bool :=
  unauthorisedElsewhere && !disapplied

/-! ## Art. 15: family reunification -/

/-- Art. 15(1): the family categories. -/
inductive FamilyCategory where
  /-- Art. 15(1)(a): spouse or comparable partner, minor unmarried children. -/
  | core
  /-- Art. 15(1)(b): other close dependent relatives of the family unit. -/
  | dependentRelative
  /-- Not a family member under Art. 15(1). -/
  | other
  deriving DecidableEq, Repr

/-- Art. 15(2), (3): the obligation to reunite. -/
inductive Reunification where
  /-- "shall reunite". -/
  | mandatory
  /-- "may reunite", considering extreme hardship case by case. -/
  | discretionary
  /-- No obligation under Art. 15. -/
  | none
  deriving DecidableEq, Repr

/-- Art. 15: the family existed in the country of origin and was separated by the mass influx
    (Art. 15(1)); a member not yet in a Member State must need protection (Art. 15(3)). -/
def reunification (c : FamilyCategory) (separatedByInflux inMemberState needsProtection : Bool) :
    Reunification :=
  if !separatedByInflux || (!inMemberState && !needsProtection) then .none
  else match c with
    | .core => .mandatory
    | .dependentRelative => .discretionary
    | .other => .none

/-- Art. 15(2), (3): core family members separated by the influx are always reunited when the
    conditions are met; dependent relatives never mandatorily. -/
theorem dependent_never_mandatory (s i n : Bool) :
    reunification .dependentRelative s i n ≠ .mandatory := by
  cases s <;> cases i <;> cases n <;> decide

/-- Art. 15 is the reunification route for beneficiaries: Art. 3(2)(b) of Directive 2003/86
    excludes sponsors enjoying temporary protection (reuse of `FamilyReunification`). -/
theorem familyReunificationDirective_excludes :
    EuLaw.Migration.FamilyReunification.inScope
      { protection := .temporaryProtection } = false := by decide

/-! ## Arts. 17 to 19: asylum -/

/-- Art. 17(1): a beneficiary can lodge an asylum application at any time. -/
def canApplyForAsylum (_d : Date) : Bool := true

/-- Art. 17(2): an application pending at the end of protection is still examined. -/
def examinationContinuesAfterEnd : Bool := true

/-- Art. 19: an eligible person enjoys temporary protection unless excluded under Art. 28 or,
    while an asylum application is pending, the Member State uses the Art. 19(1) option against
    concurrent statuses; after a refusal (no longer pending) protection continues for the
    remainder of the period (Art. 19(2)). -/
def enjoysTemporaryProtection (eligible noConcurrencyRule applicationPending excluded : Bool) :
    Bool :=
  eligible && !excluded && (!applicationPending || !noConcurrencyRule)

/-- Art. 19(2): after a refusal, an eligible person not excluded under Art. 28 keeps protection,
    whatever the Art. 19(1) option. -/
theorem keeps_after_refusal (noConcurrency : Bool) :
    enjoysTemporaryProtection true noConcurrency false false = true := by
  cases noConcurrency <;> rfl

/-- Art. 18: the Member State responsible for an asylum application of a beneficiary is the one
    that accepted his transfer onto its territory, if any; otherwise the general criteria apply
    (`none`). -/
def responsibleAfterTransfer (acceptedTransferBy : Option String) : Option String :=
  acceptedTransferBy

/-- Arts. 3, 17 and 19, as interpreted in C-195/25 (20 November 2025, point 1): an application
    for subsidiary protection cannot be rejected on the sole ground that the applicant enjoys
    temporary protection. -/
def mayRejectSubsidiarySolelyForTP : Bool := false

/-- Art. 17(2), as interpreted in C-249/25 (1 October 2026): the examination of asylum
    applications of beneficiaries may not be suspended automatically for the period of
    protection; it may be deferred temporarily only in exceptional cases, because of an
    objective impossibility of meeting the time limit, and where necessary to avoid inundating
    the asylum system. -/
def deferralLawful (automatic exceptional objectiveImpossibility necessary : Bool) : Bool :=
  !automatic && exceptional && objectiveImpossibility && necessary

/-- Art. 17(2), C-249/25: an automatic suspension is never lawful. -/
theorem automatic_suspension_unlawful (e o n : Bool) : deferralLawful true e o n = false := rfl

/-! ## Arts. 20 to 23: after protection -/

/-- Arts. 20, 22, 23: an expulsion after the end of protection is barred while the person cannot
    travel for health reasons (Art. 23(1)) or compelling humanitarian reasons make it
    unreasonable (Art. 22(2)); a return decision before the end is precluded (C-244/24, point 2, for Art. 7 protection). -/
def mayEnforceReturn (a : Activation) (d : Date) (unfitToTravel humanitarianBar
    admissible : Bool) : Bool :=
  (a.endReason d).isSome && !unfitToTravel && !humanitarianBar && !admissible

/-- Art. 23(1): no expulsion while the person cannot reasonably travel. -/
theorem no_return_unfit (a : Activation) (d : Date) (h a' : Bool) :
    mayEnforceReturn a d true h a' = false := by
  simp [mayEnforceReturn]

/-- Art. 21(3): Chapter III obligations may be extended individually until return for persons
    in a voluntary return programme (optional). -/
def chapterIIIExtendedUntilReturn (inProgramme nationalOption : Bool) : Bool :=
  inProgramme && nationalOption

/-! ## Arts. 24 to 26: solidarity -/

/-- Art. 25(3): the Council must examine the situation when eligible persons exceed the reception
    capacity indicated. -/
def councilMustExamine (eligible capacity : Nat) : Bool := decide (capacity < eligible)

/-- Art. 25(3): more capacity never triggers the duty. -/
theorem councilMustExamine_anti (e c c' : Nat) (h : c ≤ c')
    (h' : councilMustExamine e c' = true) : councilMustExamine e c = true := by
  simp only [councilMustExamine, decide_eq_true_eq] at *
  omega

/-- Art. 26(1), (4): a transfer requires consent; the permit in the State of departure then
    expires and the new State grants temporary protection. -/
def transferEffective (consent receivingAgrees : Bool) : Bool := consent && receivingAgrees

/-! ## Arts. 28 and 29: exclusion -/

/-- Art. 28(1): the exclusion grounds. -/
inductive ExclusionGround where
  /-- Art. 28(1)(a)(i): crime against peace, war crime, crime against humanity. -/
  | internationalCrime
  /-- Art. 28(1)(a)(ii): serious non-political crime before admission. -/
  | seriousNonPoliticalCrime
  /-- Art. 28(1)(a)(iii): acts contrary to the purposes and principles of the UN. -/
  | contraryToUN
  /-- Art. 28(1)(b): danger to security, or to the community after a final conviction of a
      particularly serious crime. -/
  | danger
  deriving DecidableEq, Repr

/-- Art. 28: an exclusion is lawful only on a listed ground, based solely on personal conduct
    and proportionate (Art. 28(2)). -/
def exclusionLawful (g : Option ExclusionGround) (personalConduct proportionate : Bool) : Bool :=
  g.isSome && personalConduct && proportionate

/-- Art. 28: the grounds are exhaustive: without a ground, no exclusion. -/
theorem no_ground_no_exclusion (pc pr : Bool) : exclusionLawful none pc pr = false := rfl

/-- Art. 29: an excluded person can mount a legal challenge. -/
def legalChallengeAvailable (excluded : Bool) : Bool := excluded

/-! ## Ukraine: Implementing Decision 2022/382 and its extensions -/

/-- Art. 5(3)(b) and 2022/382 Art. 4: protection for Ukraine took effect on 4 March 2022. -/
def ukraineStart : Date := ⟨2022, 3, 4⟩

/-- 2022/382 Art. 2(1): the date of the invasion; persons displaced on or after it. -/
def invasionDate : Date := ⟨2022, 2, 24⟩

/-- 2022/382 Art. 2: the categories of persons. -/
inductive UkraineCategory where
  /-- Art. 2(1)(a): Ukrainian nationals residing in Ukraine before 24 February 2022. -/
  | ukrainianNational
  /-- Art. 2(1)(b): stateless persons and third-country nationals with protection in Ukraine. -/
  | protectedInUkraine
  /-- Art. 2(1)(c), 2(4): family members of the above. -/
  | familyMember
  /-- Art. 2(2): permanent residents unable to return safely. -/
  | permanentResident
  /-- Art. 2(3): other legal residents unable to return safely (Art. 7 of the Directive). -/
  | otherLegalResident
  /-- Outside the Decision. -/
  | none
  deriving DecidableEq, Repr

/-- 2022/382 Art. 2: what a Member State owes to a category displaced on or after
    24 February 2022. -/
inductive UkraineCoverage where
  /-- Art. 2(1): the Decision applies. -/
  | mandatory
  /-- Art. 2(2): the Decision or adequate national protection. -/
  | decisionOrNational
  /-- Art. 2(3): optional. -/
  | optional
  /-- Not covered. -/
  | notCovered
  deriving DecidableEq, Repr

/-- 2022/382 Art. 2: coverage by category, for persons displaced on or after the invasion. -/
def ukraineCoverage (c : UkraineCategory) (displacedOn : Date) : UkraineCoverage :=
  if displacedOn < invasionDate then .notCovered
  else match c with
    | .ukrainianNational | .protectedInUkraine | .familyMember => .mandatory
    | .permanentResident => .decisionOrNational
    | .otherLegalResident => .optional
    | .none => .notCovered

/-- Implementing Decision 2026/1912 Art. 2, second subparagraph, as corrected in
    OJ L 2026/90680. Last qualifying date for the exception. -/
def ukraineHolderCutoff : Date := ⟨2026, 8, 4⟩

/-- Implementing Decision 2026/1912 Art. 3, second paragraph, as corrected.
    Only Art. 2 applies from this date. -/
def ukraineConditionFrom : Date := ⟨2026, 8, 5⟩

/-- Art. 2 and Art. 3 of 2026/1912. There is no gap between the last qualifying day
    and application of the individual condition. -/
theorem ukraine_cutoff_adjacent :
    ukraineHolderCutoff.addDays 1 = ukraineConditionFrom := by decide

/-- Art. 2 of 2026/1912. Check only this additional condition, without prejudice to
    Union law and fundamental rights. The first flag includes any applicable proof.
    The second requires uninterrupted status in the same Member State from a qualifying
    date. Use `grantConditionMet` when the underlying facts are available. -/
def ukraineGrantAllowed (d : Date) (militaryCompliant continuousHolder : Bool) : Bool :=
  decide (d < ukraineConditionFrom) || continuousHolder || militaryCompliant

/-- Art. 2 of 2026/1912. Start of the current status and continuity through the assessment
    in the Member State concerned. A previous status elsewhere is insufficient. -/
structure ProtectionHistory where
  heldFrom : Date
  retainedInSameState : Bool
  deriving Repr

/-- Art. 2, second subparagraph, of 2026/1912. An ongoing spell must have started on
    or before the corrected cut-off. Absence of such a spell is represented by none. -/
def retainedStatus (history : Option ProtectionHistory) : Bool :=
  history.any fun h => decide (h.heldFrom ≤ ukraineHolderCutoff) && h.retainedInSameState

/-- Art. 2, first subparagraph, of 2026/1912. Compliance and evidence where applicable
    are distinct facts. The model does not determine when evidence is required. -/
def grantConditionMet (d : Date) (history : Option ProtectionHistory)
    (compliant proofRequired proofPresented : Bool) : Bool :=
  ukraineGrantAllowed d (compliant && (!proofRequired || proofPresented)) (retainedStatus history)

/-- Art. 2 and Art. 3 of 2026/1912. This condition cannot prevent an earlier grant. -/
theorem condition_not_retroactive (d : Date) (h : d < ukraineConditionFrom)
    (history : Option ProtectionHistory) (c r p : Bool) :
    grantConditionMet d history c r p = true := by
  simp [grantConditionMet, ukraineGrantAllowed, h]

/-- Art. 2 of 2026/1912. After application, absent the exception, the individual
    condition requires compliance and any evidence that is applicable. -/
theorem ordinary_grant_iff (d : Date) (h : ukraineConditionFrom ≤ d)
    (history : Option ProtectionHistory) (hn : retainedStatus history = false) (c r p : Bool) :
    grantConditionMet d history c r p = true ↔ c = true ∧ (r = false ∨ p = true) := by
  have hd : ¬d < ukraineConditionFrom := Nat.not_lt_of_le h
  simp [grantConditionMet, ukraineGrantAllowed, hd, hn]

/-- 2026/1912 Art. 2, second subparagraph: continuous holders are never affected. -/
theorem continuous_holder_unaffected (d : Date) (m : Bool) :
    ukraineGrantAllowed d m true = true := by
  simp [ukraineGrantAllowed]

/-- Art. 4(2): a Council extension decision for Ukraine. -/
structure Extension where
  /-- The number of the Implementing Decision. -/
  number : String
  /-- Date of adoption. -/
  adopted : Date
  /-- Date of publication in the Official Journal. -/
  published : Date
  /-- Date of entry into force. -/
  inForce : Date
  /-- Last day of protection as extended. -/
  endsOn : Date
  deriving DecidableEq, Repr

/-- Implementing Decision (EU) 2023/2409 (Art. 4(2)): until 4 March 2025. -/
def ext2023 : Extension :=
  ⟨"2023/2409", ⟨2023, 10, 19⟩, ⟨2023, 10, 24⟩, entryIntoForce ⟨2023, 10, 24⟩ none,
    ⟨2025, 3, 4⟩⟩

/-- Implementing Decision (EU) 2024/1836 (Art. 4(2)): until 4 March 2026. -/
def ext2024 : Extension :=
  ⟨"2024/1836", ⟨2024, 6, 25⟩, ⟨2024, 7, 3⟩, entryIntoForce ⟨2024, 7, 3⟩ none, ⟨2026, 3, 4⟩⟩

/-- Implementing Decision (EU) 2025/1460 (Art. 4(2)): until 4 March 2027. -/
def ext2025 : Extension :=
  ⟨"2025/1460", ⟨2025, 7, 15⟩, ⟨2025, 7, 24⟩, entryIntoForce ⟨2025, 7, 24⟩ none,
    ⟨2027, 3, 4⟩⟩

/-- Implementing Decision (EU) 2026/1912 (Arts. 4(2) and 5(3)(a)): until 4 March 2028; in force
    the day after publication (its Art. 3). -/
def ext2026 : Extension :=
  ⟨"2026/1912", ⟨2026, 7, 30⟩, ⟨2026, 8, 4⟩, entryIntoForce ⟨2026, 8, 4⟩ (some .dayFollowing),
    ⟨2028, 3, 4⟩⟩

/-- Implementing Decision 2026/1912 Art. 3. Art. 2 applies on entry into force,
    before Art. 1 extends the previous period from 5 March 2027. -/
theorem individual_condition_before_extension :
    ukraineConditionFrom = ext2026.inForce ∧
    ukraineConditionFrom < ext2025.endsOn.addDays 1 ∧
    ext2025.endsOn.addDays 1 = ⟨2027, 3, 5⟩ := by decide

/-- Art. 4(2): the Ukraine extension decisions, in order. -/
def ukraineExtensions : List Extension := [ext2023, ext2024, ext2025, ext2026]

/-- Art. 4(1): end of the initial year plus automatic extension, 4 March 2024. -/
def ukraineBaseEnd : Date := endDate ukraineStart ⟨2, []⟩

/-- Art. 4: the end of Ukraine protection as known on `d`: the latest end set by an extension
    in force on `d`. -/
def ukraineEndOn (d : Date) : Date :=
  ukraineExtensions.foldl
    (fun acc e => if e.inForce ≤ d ∧ acc < e.endsOn then e.endsOn else acc) ukraineBaseEnd

/-- Art. 4: the Ukraine schedule after `k` Council extensions of one year each. -/
def ukraineSchedule (k : Nat) : Schedule := ⟨2, List.replicate k 12⟩

/-- Art. 4(1): the initial year and automatic extension end on 4 March 2024. -/
theorem ukraine_base_end : ukraineBaseEnd = ⟨2024, 3, 4⟩ := by decide

/-- Art. 4: the data of each extension match the schedule (4 March 2025 to 2028). -/
theorem ukraine_schedule_matches :
    endDate ukraineStart (ukraineSchedule 1) = ext2023.endsOn ∧
    endDate ukraineStart (ukraineSchedule 2) = ext2024.endsOn ∧
    endDate ukraineStart (ukraineSchedule 3) = ext2025.endsOn ∧
    endDate ukraineStart (ukraineSchedule 4) = ext2026.endsOn := by decide

/-- Art. 4: the Ukraine end under 2023/2409 is within the literal cap, exactly at it. -/
theorem ukraine_2023_within_literal_cap :
    (ukraineSchedule 1).literalValid = true ∧
      (ukraineSchedule 1).totalMonths = literalCapMonths := by decide

/-- Art. 4: counterexample: from 2024/1836 on, the Ukraine timeline exceeds the literal
    three-year cap; under 2026/1912 it runs 72 months. -/
theorem ukraine_exceeds_literal_cap :
    (ukraineSchedule 2).literalValid = false ∧
      literalCapMonths < (ukraineSchedule 2).totalMonths ∧
      (ukraineSchedule 4).totalMonths = 72 := by decide

/-- Art. 4(2) as applied by the Council: every Ukraine extension is at most one year, so the
    end stays within the practice bound. -/
theorem ukraine_within_practice (k : Nat) :
    (ukraineSchedule k).practiceValid = true ∧
      (ukraineSchedule k).totalMonths ≤ 24 + 12 * k := by
  have hv : (ukraineSchedule k).practiceValid = true := by
    simp [ukraineSchedule, Schedule.practiceValid, maxAutoPeriods, councilMaxMonths]
  refine ⟨hv, ?_⟩
  have := totalMonths_le_practice _ hv
  simpa [ukraineSchedule] using this

/-- Art. 4: each further Ukraine extension lengthens protection by one year. -/
theorem ukraine_extension_mono (k : Nat) :
    (ukraineSchedule (k + 1)).totalMonths = (ukraineSchedule k).totalMonths + 12 := by
  simp [ukraineSchedule, Schedule.totalMonths, List.replicate_succ', List.sum_append]
  omega

/-! ## Regulation (EU) 2024/1359 -/

/-- Regulation (EU) 2024/1359, Art. 20: applies from 1 July 2026. -/
def crisisRegulationApplicationDate : Date := ⟨2026, 7, 1⟩

/-- Regulation (EU) 2024/1359, Art. 20: it applies on `d`. -/
def crisisRegulationApplies (d : Date) : Bool := decide (crisisRegulationApplicationDate ≤ d)

/-- Regulation (EU) 2024/1359, Art. 9(1), last subparagraph: mandatory offsets do not apply
    where this Directive is activated for the same situation with Art. 11 disapplied, or where
    the Council authorises the application of Art. 13 of that Regulation. -/
def mandatoryOffsetsApply (tpdActivatedSameSituation art11Disapplied art13Authorised : Bool) :
    Bool :=
  !(tpdActivatedSameSituation && art11Disapplied) && !art13Authorised

/-- Art. 33 and Regulation (EU) 2024/1359, Art. 20: on 11 December 2026 the Directive and the
    Regulation both apply, with no repeal. -/
theorem both_apply_on_reference_date :
    directiveInForce ⟨2026, 12, 11⟩ = true ∧ crisisRegulationApplies ⟨2026, 12, 11⟩ = true := by
  decide

/-- Art. 34 of 32001L0055: the act is addressed to the Member States, which are bound by it;
    individuals are reached through the national measures. -/
def art34Addressees : List String := ["Member States"]

end EuLaw.Migration.TemporaryProtection
