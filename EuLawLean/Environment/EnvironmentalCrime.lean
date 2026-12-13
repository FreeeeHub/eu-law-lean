import EuLawLean.Time.Reg1182_71

/-!
# Directive (EU) 2024/1203 (Environmental Crime Directive)

Directive (EU) 2024/1203 of the European Parliament and of the Council of 11 April 2024 on the
protection of the environment through criminal law and replacing Directives 2008/99/EC and
2009/123/EC. OJ L, 2024/1203, 30.4.2024, ELI <http://data.europa.eu/eli/dir/2024/1203/oj>,
CELEX `32024L1203`, consolidated version `02024L1203-20240430`.

English Corrigendum `32024L1203R(01)` (OJ L, 2025/90336, 15.4.2025) corrects Art. 3(2)(g) to
refer to Art. 3(26), not Art. 2(26), of Regulation (EU) 2024/1157; the text modelled here is
the corrected one. Corrigenda R(02) and R(03) concern only the Estonian and Polish language
versions and change no figure modelled here.

## Arithmetic and rounding

Imprisonment terms, limitation periods and review periods are natural numbers of years.
Fines are natural numbers of euros. A percentage `p` of an amount `x` is `x * p / 100`,
rounded down (in favour of the person fined), so the 5 % and 3 % turnover shares of Art.
7(3) are `turnover * 5 / 100` and `turnover * 3 / 100`.

## Scope

* Art. 1 and Art. 2: subject matter and definitions (`LegalPerson` with the Art. 2(2)(a)
  exclusions; "habitat within a protected site" and "ecosystem" of Art. 2(2)(b) and (c) are
  qualitative and only cited).
* Art. 3: the twenty offence points `OffencePoint` (points (a) to (t) of Art. 3(2)),
  unlawfulness under Art. 3(1) (including fraudulent, corrupt or manifestly breaching
  authorisations), qualified offences under Art. 3(3), serious-negligence offences under
  Art. 3(4), and the assessment criteria of Arts. 3(6) to 3(8) (cited).
* Art. 4: inciting, aiding and abetting (Art. 4(1)) and attempt (Art. 4(2)).
* Art. 5: imprisonment floors of Art. 5(2)(a) to (e) for natural persons and the accessory
  penalties of Art. 5(3).
* Art. 6: liability of legal persons. Art. 7: fine floors of Art. 7(3)(a) and (b) under the
  Member State's chosen `FineBasis` (`turnover` or `fixedAmount`) and the sanctions of Art.
  7(2); Art. 7(4) requires more severe penalties for Art. 3(3) offences.
* Art. 8 and Art. 9: aggravating and mitigating circumstances.
* Art. 10: freezing and confiscation (with Directive 2014/42/EU for bound Member States).
* Art. 11: limitation periods for prosecution (Art. 11(2)) and enforcement (Art. 11(3)), and
  the derogation of Art. 11(4).
* Art. 12: jurisdiction. Arts. 13 to 20: investigative tools, protection of reporting persons,
  access to justice, prevention, resources, training, national coordination and Union
  cooperation (cited). Art. 21: national strategy by 21 May 2027, reviewed at least every
  five years. Art. 22: statistical data, annual transmission, review at least every three
  years. Arts. 23 to 25: implementing format by 21 May 2027, committee procedure, Commission
  reports by 21 May 2028 and 21 May 2031. Arts. 26 and 27: replacement of the earlier
  directives. Art. 28: transposition by 21 May 2026. Art. 29: entry into force on the
  twentieth day following publication (20 May 2024). Art. 30: addressees.

Not modelled: the substantive content of the Union laws listed in Art. 3(2) (the offence
points are taken as given), the weighting of the Art. 3(6) to (8) criteria, and the
qualitative duties of Arts. 13 to 20 beyond their citation.
-/

namespace EuLaw.Environment.EnvironmentalCrime

open EuLaw.Time

/-! ## Dates (Arts. 21, 23, 25, 28, 29) -/

/-- Adoption date: 11 April 2024 (signature block). -/
def adoption : Date := ⟨2024, 4, 11⟩

/-- Publication in the Official Journal: OJ L, 2024/1203, 30 April 2024. -/
def publication : Date := ⟨2024, 4, 30⟩

/-- Art. 29: entry into force on the twentieth day following publication, i.e. 20 May 2024
    (the day of publication does not count). -/
def entryIntoForce : Date := publication.addDays 20

/-- Art. 28(1): transposition deadline, 21 May 2026. -/
def transpositionDeadline : Date := ⟨2026, 5, 21⟩

/-- Art. 21(1): national strategy on combatting environmental criminal offences to be
    established and published by 21 May 2027. -/
def nationalStrategyDeadline : Date := ⟨2027, 5, 21⟩

/-- Art. 23(1): standard format for the transmission of statistical data to be established
    by implementing acts by 21 May 2027. -/
def implementingFormatDeadline : Date := ⟨2027, 5, 21⟩

/-- Art. 25(1): Commission report on compliance by the Member States, by 21 May 2028. -/
def complianceReportDeadline : Date := ⟨2028, 5, 21⟩

/-- Art. 25(2): Commission evaluation of the impact of the Directive, by 21 May 2031. -/
def impactEvaluationDeadline : Date := ⟨2031, 5, 21⟩

/-- Art. 29: 30 April 2024 plus twenty days is 20 May 2024. -/
theorem entryIntoForce_eq : entryIntoForce = ⟨2024, 5, 20⟩ := by decide

/-- Arts. 21, 23, 25, 28 and 29: the dates are strictly in order (the two 21 May 2027 deadlines
    coincide). -/
theorem dates_in_order :
    publication < entryIntoForce ∧ entryIntoForce < transpositionDeadline ∧
    transpositionDeadline < nationalStrategyDeadline ∧
    nationalStrategyDeadline = implementingFormatDeadline ∧
    nationalStrategyDeadline < complianceReportDeadline ∧
    complianceReportDeadline < impactEvaluationDeadline := by
  decide

/-! ## Art. 1 and Art. 2: subject matter and definitions -/

/-- Art. 2(2)(a): a "legal person" is any legal entity having such status under the
    applicable national law, except for States or public bodies exercising State authority
    and for public international organisations. -/
structure LegalPerson where
  legalEntity : Bool
  stateOrPublicBodyExercisingAuthority : Bool
  publicInternationalOrganisation : Bool
  deriving DecidableEq, Repr

/-- Art. 2(2)(a): whether the entity counts as a legal person for the Directive. -/
def LegalPerson.isLegalPerson (l : LegalPerson) : Bool :=
  l.legalEntity && !(l.stateOrPublicBodyExercisingAuthority || l.publicInternationalOrganisation)

/-- Art. 2(2)(a): States, public bodies exercising State authority and public international
    organisations are never legal persons. -/
theorem legal_person_excludes_states_and_public_bodies
    (l : LegalPerson) (h : l.stateOrPublicBodyExercisingAuthority = true) :
    l.isLegalPerson = false := by
  simp [LegalPerson.isLegalPerson, h]

/-! ## Art. 3: criminal offences -/

/-- The twenty offence points of Art. 3(2), points (a) to (t). -/
inductive OffencePoint where
  | a | b | c | d | e | f | g | h | i | j | k | l | m | n | o | p | q | r | s | t
  deriving DecidableEq, Repr

/-- An authorisation of a competent authority of a Member State, for Art. 3(1). -/
structure Authorisation where
  /-- Obtained fraudulently or by corruption, extortion or coercion (Art. 3(1) second
      subparagraph). -/
  fraudulentlyOrCorruptlyObtained : Bool
  /-- In manifest breach of relevant substantive legal requirements (Art. 3(1) second
      subparagraph). -/
  manifestBreach : Bool
  deriving DecidableEq, Repr

/-- Art. 3(1): conduct is unlawful where it breaches Union law contributing to the
    objectives of the Union's environmental policy (point (a)) or a national law, regulation,
    administrative provision or decision giving effect to it (point (b)). The parameter
    `breaches` says whether the conduct would breach that law without an authorisation; a valid
    authorisation removes the breach, but under Art. 3(1) second subparagraph a fraudulently
    or corruptly obtained authorisation, or one in manifest breach of substantive legal
    requirements, never does. -/
def unlawful (breaches : Bool) (auth : Option Authorisation) : Bool :=
  breaches && (match auth with
    | none => true
    | some a => a.fraudulentlyOrCorruptlyObtained || a.manifestBreach)

/-- Art. 3(1) second subparagraph: an authorisation obtained fraudulently or by corruption,
    extortion or coercion, or in manifest breach of relevant substantive legal requirements,
    does not render breaching conduct lawful. -/
theorem bad_authorisation_never_legalises (a : Authorisation)
    (h : (a.fraudulentlyOrCorruptlyObtained || a.manifestBreach) = true) :
    unlawful true (some a) = true := by
  simp [unlawful, h]

/-- Art. 3(3): the two kinds of qualified damage turning an Art. 3(2) offence into a
    qualified criminal offence. -/
structure QualifiedDamage where
  /-- Art. 3(3)(a): destruction of, or widespread and substantial damage which is either
      irreversible or long-lasting to, an ecosystem of considerable size or environmental
      value or a habitat within a protected site. -/
  ecosystemOrHabitat : Bool
  /-- Art. 3(3)(b): widespread and substantial damage which is either irreversible or
      long-lasting to the quality of air, soil or water. -/
  airSoilWater : Bool
  deriving DecidableEq, Repr

/-- Art. 3(3): whether the damage qualifies the offence. -/
def isQualifiedOffence (d : QualifiedDamage) : Bool := d.ecosystemOrHabitat || d.airSoilWater

/-- Art. 3(4): whether conduct under point `p` of Art. 3(2) is also a criminal offence when
    carried out with at least serious negligence. The covered points are (a) to (d), (f), (g),
    (i) to (q), (r)(ii), (s) and (t); for point (r) only the second limb, (r)(ii), is covered,
    hence the `rSecondLimb` parameter. Points (e) and (h) are never covered. -/
def seriousNegligenceCovered (pt : OffencePoint) (rSecondLimb : Bool) : Bool :=
  match pt with
  | .r => rSecondLimb
  | .a | .b | .c | .d | .f | .g | .i | .j | .k | .l | .m | .n | .o | .p | .q | .s | .t => true
  | .e | .h => false

/-! Arts. 3(6) to 3(8) list the elements to take into account when assessing whether damage is
substantial (Art. 3(6)), whether conduct is likely to cause damage (Art. 3(7)) and whether a
quantity is negligible or non-negligible (Art. 3(8)); they give no weighting and are only
cited here. -/

/-! ## Art. 4: inciting, aiding and abetting, and attempt -/

/-- Art. 4(2): an attempt to commit an offence under Art. 3(2), points (a) to (d), (f),
    (g), (i) to (m), and (o), (p), (r), (s) and (t), is punishable. Points (e), (h), (n) and
    (q) are not covered. Art. 4(1) makes inciting, aiding and abetting any Art. 3(2) or
    Art. 3(3) offence punishable. -/
def attemptPunishable : OffencePoint → Bool
  | .a | .b | .c | .d | .f | .g | .i | .j | .k | .l | .m | .o | .p | .r | .s | .t => true
  | .e | .h | .n | .q => false

/-! ## Art. 5: penalties for natural persons -/

/-- Art. 5(2)(a): points of Art. 3(2) whose offence, if it causes the death of any person, must
    be punishable by a maximum term of imprisonment of at least 10 years: points (a) to (d), and
    (f), (j), (k), (l) and (r). -/
def art5_2_a (pt : OffencePoint) : Bool :=
  match pt with
  | .a | .b | .c | .d | .f | .j | .k | .l | .r => true
  | _ => false

/-- Art. 5(2)(d): points of Art. 3(2) whose offence must be punishable by a maximum term of
    imprisonment of at least 5 years: points (a) to (l), and (p), (s) and (t). -/
def art5_2_d (pt : OffencePoint) : Bool :=
  match pt with
  | .a | .b | .c | .d | .e | .f | .g | .h | .i | .j | .k | .l | .p | .s | .t => true
  | _ => false

/-- Art. 5(2)(e): points of Art. 3(2) whose offence must be punishable by a maximum term of
    imprisonment of at least 3 years: points (m), (n), (o), (q) and (r). -/
def art5_2_e (pt : OffencePoint) : Bool :=
  match pt with
  | .m | .n | .o | .q | .r => true
  | _ => false

/-- Art. 5(2)(c): the points of Art. 3(2) to which Art. 3(4) refers for which a
    serious-negligence offence causing the death of any person must be punishable by at least
    5 years: points (a) to (d), and (f), (j), (k) and (l). -/
def art5_2_c (pt : OffencePoint) : Bool :=
  match pt with
  | .a | .b | .c | .d | .f | .j | .k | .l => true
  | _ => false

/-- The Art. 5(2)(a), (d) and (e) floor of the maximum term of imprisonment for an
    intentional Art. 3(2) offence at point `p`: 10 years if `p` is an Art. 5(2)(a) point and
    the offence causes death, otherwise 5 years for the Art. 5(2)(d) points, otherwise
    3 years (every point is covered by Art. 5(2)(d) or Art. 5(2)(e)). -/
def baseFloor (pt : OffencePoint) (causesDeath : Bool) : Nat :=
  if art5_2_a pt && causesDeath then 10
  else if art5_2_d pt then 5
  else 3

/-- The required minimum of the maximum term of imprisonment for an offence at point `p` of
    Art. 3(2): the Art. 5(2) floor, raised to at least 8 years when the offence is qualified
    under Art. 3(3) (Art. 5(2)(b)). -/
def imprisonmentFloor (pt : OffencePoint) (causesDeath : Bool) (qd : QualifiedDamage) : Nat :=
  max (baseFloor pt causesDeath) (if isQualifiedOffence qd then 8 else 0)

/-- Art. 5(2)(c): floor for a serious-negligence offence (Art. 3(4)) at point `p` causing
    death: at least 5 years for the listed points, 0 (no Art. 5(2)(c) floor) otherwise. -/
def negligenceDeathFloor (pt : OffencePoint) (causesDeath : Bool) : Nat :=
  if art5_2_c pt && causesDeath then 5 else 0

/-- The accessory criminal or non-criminal penalties or measures of Art. 5(3)(a) to (g) that
    natural persons may be subject to. -/
inductive AccessoryPenalty where
  | restorationOrCompensation | fines | exclusionFromPublicFunding | disqualification
  | withdrawalOfPermits | banOnPublicOffice | publication
  deriving DecidableEq, Repr

/-- The four imprisonment tiers of Art. 5(2) are strictly ordered. -/
theorem tiers_ordered : 3 < 5 ∧ 5 < 8 ∧ 8 < 10 := by decide

/-- Art. 5(2): the base floor never exceeds the highest tier, 10 years. -/
theorem baseFloor_le_10 (pt : OffencePoint) (cd : Bool) : baseFloor pt cd ≤ 10 := by
  cases pt <;> cases cd <;> decide

/-- Art. 5(2)(b): a qualified offence (Art. 3(3)) always reaches at least the 8-year tier. -/
theorem qualified_ge_8 (pt : OffencePoint) (cd : Bool) (qd : QualifiedDamage)
    (h : isQualifiedOffence qd = true) : 8 ≤ imprisonmentFloor pt cd qd := by
  simp only [imprisonmentFloor, h, ite_true]
  exact Nat.le_max_right _ _

/-- Art. 5(2)(a) and (b): a qualified offence at an Art. 5(2)(a) point that causes death
    reaches the highest tier, 10 years. -/
theorem death_qualified_reaches_10 (pt : OffencePoint) (h : art5_2_a pt = true) :
    imprisonmentFloor pt true { ecosystemOrHabitat := true, airSoilWater := false } = 10 := by
  cases pt <;> simp [imprisonmentFloor, baseFloor, art5_2_a, isQualifiedOffence] at h ⊢ <;> omega

/-- Art. 5(2)(b) versus (d) and (e): a qualified offence strictly exceeds the non-qualified
    floor whenever the latter is at most 5 years (the 3-year and 5-year tiers). -/
theorem qualified_strictly_above_low_tiers (pt : OffencePoint) (cd : Bool)
    (h : baseFloor pt cd ≤ 5) :
    imprisonmentFloor pt cd { ecosystemOrHabitat := false, airSoilWater := true } >
      imprisonmentFloor pt cd { ecosystemOrHabitat := false, airSoilWater := false } := by
  cases pt <;> cases cd <;>
    simp [imprisonmentFloor, baseFloor, art5_2_a, art5_2_d, isQualifiedOffence] at h ⊢ <;> omega

/-! ## Art. 6: liability of legal persons -/

/-- A liability case under Art. 6. -/
structure LiabilityCase where
  /-- The offence was committed for the benefit of the legal person. -/
  forBenefit : Bool
  /-- Art. 6(1): committed by a person with a leading position (power of representation,
      authority to take decisions, or authority to exercise control), acting individually or
      as part of an organ. -/
  leadingPerson : Bool
  /-- Art. 6(2): made possible by lack of supervision or control by such a person. -/
  lackOfSupervision : Bool
  deriving DecidableEq, Repr

/-- Arts. 6(1) and 6(2): whether the legal person can be held liable. Art. 6(3): this
    liability does not preclude criminal proceedings against natural persons who commit,
    incite or are accessories to the offences. -/
def legalPersonLiable (c : LiabilityCase) : Bool :=
  c.forBenefit && (c.leadingPerson || c.lackOfSupervision)

/-! ## Art. 7: penalties for legal persons -/

/-- Art. 7(3)(a): points of Art. 3(2) whose offence must carry a fine of at least 5 % of total
    worldwide turnover or EUR 40 000 000: points (a) to (l), and (p), (s) and (t). -/
def art7_3_a (pt : OffencePoint) : Bool :=
  match pt with
  | .a | .b | .c | .d | .e | .f | .g | .h | .i | .j | .k | .l | .p | .s | .t => true
  | _ => false

/-- Art. 7(3)(b): points of Art. 3(2) whose offence must carry a fine of at least 3 % of total
    worldwide turnover or EUR 24 000 000: points (m), (n), (o), (q) and (r). -/
def art7_3_b (pt : OffencePoint) : Bool :=
  match pt with
  | .m | .n | .o | .q | .r => true
  | _ => false

/-- Art. 7(3): Member States choose whether to set the maximum fine floor as a percentage of
    total worldwide turnover (point (i)) or as a fixed euro amount (point (ii)); unlike
    provisions using "whichever is higher", Art. 7(3) leaves the choice of basis to the
    Member State. -/
inductive FineBasis where
  | turnover
  | fixedAmount
  deriving DecidableEq, Repr

/-- `p` % of `x`, rounded down: `x * p / 100`. -/
def percentOf (x p : Nat) : Nat := x * p / 100

/-- Art. 7(3)(a): the floor of the maximum fine for the higher tier, under the chosen basis:
    5 % of total worldwide turnover or EUR 40 000 000. -/
def fineFloorHigher (basis : FineBasis) (turnover : Nat) : Nat :=
  match basis with
  | .turnover => percentOf turnover 5
  | .fixedAmount => 40000000

/-- Art. 7(3)(b): the floor of the maximum fine for the lower tier, under the chosen basis:
    3 % of total worldwide turnover or EUR 24 000 000. -/
def fineFloorLower (basis : FineBasis) (turnover : Nat) : Nat :=
  match basis with
  | .turnover => percentOf turnover 3
  | .fixedAmount => 24000000

/-- Art. 7(3): the floor of the maximum fine for an offence at point `p`, given the Member
    State's chosen `FineBasis` and the legal person's total worldwide turnover in the
    relevant business year. -/
def fineFloor (pt : OffencePoint) (basis : FineBasis) (turnover : Nat) : Nat :=
  if art7_3_a pt then fineFloorHigher basis turnover else fineFloorLower basis turnover

/-- The criminal or non-criminal sanctions of Art. 7(2)(a) to (j) that legal persons may be
    subject to in addition to fines. -/
inductive LegalPersonSanction where
  | restorationOrCompensation | exclusionFromBenefits | exclusionFromFunding
  | disqualification | withdrawalOfPermits | judicialSupervision | windingUp | closure
  | dueDiligenceSchemes | publication
  deriving DecidableEq, Repr

/-- Art. 7(3)(a): comparing the two bases, the 5 % turnover share reaches EUR 40 000 000
    at a turnover of EUR 800 000 000, and exceeds it from there on. -/
theorem higherFine_crossover (t : Nat) :
    40000000 ≤ percentOf t 5 ↔ 800000000 ≤ t := by
  unfold percentOf
  rw [Nat.le_div_iff_mul_le (by decide)]
  constructor <;> intro h <;> omega

/-- Art. 7(3)(b): comparing the two bases, the 3 % turnover share reaches EUR 24 000 000
    at a turnover of EUR 800 000 000, and exceeds it from there on. -/
theorem lowerFine_crossover (t : Nat) :
    24000000 ≤ percentOf t 3 ↔ 800000000 ≤ t := by
  unfold percentOf
  rw [Nat.le_div_iff_mul_le (by decide)]
  constructor <;> intro h <;> omega

/-- Art. 7(3): for any chosen basis, the higher-tier fine floor dominates the lower-tier one. -/
theorem higherFine_ge_lowerFine (basis : FineBasis) (t : Nat) :
    fineFloorLower basis t ≤ fineFloorHigher basis t := by
  cases basis
  · exact Nat.div_le_div_right (by omega)
  · dsimp [fineFloorLower, fineFloorHigher]
    decide

/-- Art. 7(3): for any chosen basis, the higher-tier fine floor is monotone in turnover. -/
theorem fineFloorHigher_mono (basis : FineBasis) {m n : Nat} (h : m ≤ n) :
    fineFloorHigher basis m ≤ fineFloorHigher basis n := by
  cases basis
  · exact Nat.div_le_div_right (Nat.mul_le_mul_right 5 h)
  · exact Nat.le_refl _

/-- Art. 7(3): because Member States choose one basis rather than their maximum, the chosen
    floor can be strictly below the maximum of the two bases (both ways around). -/
theorem basis_choice_strictly_below_max :
    fineFloorHigher .turnover 100000000 < fineFloorHigher .fixedAmount 100000000 ∧
    fineFloorHigher .fixedAmount 1000000000 < fineFloorHigher .turnover 1000000000 := by
  decide

/-! ## Art. 8 and Art. 9: aggravating and mitigating circumstances -/

/-- The aggravating circumstances of Art. 8(a) to (h). -/
inductive AggravatingCircumstance where
  | ecosystemDamage | criminalOrganisation | forgedDocuments | publicOfficial
  | previousConviction | financialBenefit | destroyedEvidenceOrIntimidation | protectedSite
  deriving DecidableEq, Repr

/-- Art. 8 last paragraph: the aggravating circumstance of point (a) does not apply to the
    qualified offences of Art. 3(3). -/
def aggravatingApplies (g : AggravatingCircumstance) (qualified : Bool) : Bool :=
  !(g = .ecosystemDamage && qualified)

/-- The mitigating circumstances of Art. 9(a) and (b). -/
inductive MitigatingCircumstance where
  | restorationOrRemediation | informationToAuthorities
  deriving DecidableEq, Repr

/-! ## Art. 10: freezing and confiscation -/

/-- Art. 10: tracing, identifying, freezing and confiscation of instrumentalities and proceeds
    must be enabled; Member States bound by Directive 2014/42/EU take the measures in
    accordance with that Directive. -/
def freezingAndConfiscationRequired : Bool := true

/-! ## Art. 11: limitation periods -/

/-- Art. 11(2): limitation period for investigation, prosecution, trial and adjudication,
    from the commission of the offence: at least 10 years for an offence punishable by a
    maximum of at least 10 years (point (a)), at least 5 years for at least 5 years (point
    (b)), at least 3 years for at least 3 years (point (c)); 0 where Art. 11(2) sets no floor. -/
def prosecutionLimitation (maxImprisonment : Nat) : Nat :=
  if 10 ≤ maxImprisonment then 10
  else if 5 ≤ maxImprisonment then 5
  else if 3 ≤ maxImprisonment then 3
  else 0

/-- Art. 11(3): limitation period for the enforcement of penalties, from the final conviction:
    at least 10 years if imprisonment of more than 5 years was imposed or the offence is
    punishable by at least 10 years (point (a)); at least 5 years if more than 1 year was
    imposed or the maximum is at least 5 years (point (b)); otherwise at least 3 years
    (point (c)). -/
def enforcementLimitation (imposed maxImprisonment : Nat) : Nat :=
  if 5 < imposed ∨ 10 ≤ maxImprisonment then 10
  else if 1 < imposed ∨ 5 ≤ maxImprisonment then 5
  else 3

/-- Art. 11(2) matched with the Art. 5(2) tiers: 10-year offences get a 10-year period, the
    8-year qualified tier and the 5-year tier get 5 years, the 3-year tier gets 3 years. -/
theorem limitation_tiers :
    prosecutionLimitation 10 = 10 ∧ prosecutionLimitation 8 = 5 ∧
    prosecutionLimitation 5 = 5 ∧ prosecutionLimitation 3 = 3 := by
  decide

/-- Art. 11(2): the limitation period is monotone in the maximum term of imprisonment. -/
theorem prosecutionLimitation_mono {m n : Nat} (h : m ≤ n) :
    prosecutionLimitation m ≤ prosecutionLimitation n := by
  unfold prosecutionLimitation
  split <;> (try split) <;> (try split) <;> (try split) <;> (try split) <;> (try split) <;>
    (try split) <;> omega

/-- Art. 11(2): every Art. 3/4 offence floor gets a limitation period of at least 3 years. -/
theorem limitation_of_floor (pt : OffencePoint) (cd : Bool) (qd : QualifiedDamage) :
    3 ≤ prosecutionLimitation (imprisonmentFloor pt cd qd) := by
  have hb : 3 ≤ baseFloor pt cd := by cases pt <;> cases cd <;> decide
  have hf : baseFloor pt cd ≤ imprisonmentFloor pt cd qd := Nat.le_max_left _ _
  have hmono := prosecutionLimitation_mono (Nat.le_trans hb hf)
  rw [show prosecutionLimitation 3 = 3 from by decide] at hmono
  exact hmono

/-- Art. 11(3): concrete enforcement periods: more than 5 years imposed, or a 10-year maximum,
    give 10 years; more than 1 year, or a 5-year maximum, give 5 years; up to 1 year gives
    3 years. -/
theorem enforcementLimitation_values :
    enforcementLimitation 6 0 = 10 ∧ enforcementLimitation 0 10 = 10 ∧
    enforcementLimitation 2 0 = 5 ∧ enforcementLimitation 0 5 = 5 ∧
    enforcementLimitation 1 0 = 3 ∧ enforcementLimitation 0 3 = 3 := by
  decide

/-- Art. 11(3): the enforcement limitation period is always at least 3 years. -/
theorem enforcementLimitation_ge_3 (imposed max : Nat) :
    3 ≤ enforcementLimitation imposed max := by
  unfold enforcementLimitation
  split <;> (try split) <;> (try split) <;> omega

/-- Art. 11(4): a derogation period is shorter than 10 years but not shorter than 5 years,
    and only if it may be interrupted or suspended in the event of specified acts. -/
def derogationLimitation (d : Nat) (interruptible : Bool) : Bool :=
  decide (5 ≤ d) && decide (d < 10) && interruptible

/-- Art. 11(4): an allowed derogation period lies in [5, 10). -/
theorem derogation_bounds {d : Nat} (h : derogationLimitation d true = true) :
    5 ≤ d ∧ d < 10 := by
  unfold derogationLimitation at h
  simp only [Bool.and_eq_true, decide_eq_true_eq, Bool.and_true] at h
  exact h

/-! ## Art. 12: jurisdiction -/

/-- The mandatory jurisdiction grounds of Art. 12(1)(a) to (d). -/
inductive MandatoryGround where
  | territory | shipOrAircraft | damageOnTerritory | offenderNational
  deriving DecidableEq, Repr

/-- The optional extended jurisdiction grounds of Art. 12(2)(a) to (d), each requiring the
    Member State to inform the Commission. -/
inductive ExtendedGround where
  | habitualResident | benefitOfLegalPerson | againstNationalOrResident | severeRisk
  deriving DecidableEq, Repr

/-- Art. 12(2): extending jurisdiction under the optional grounds requires informing the
    Commission; where several Member States have jurisdiction, they cooperate and the matter may
    be referred to Eurojust. -/
def extendedJurisdictionRequiresCommissionNotification : Bool := true

/-- Art. 12(3): for the grounds of Art. 12(1)(c) and (d), jurisdiction is not subject to the
    condition that prosecution can be initiated only following a denunciation from the State
    where the offence was committed. -/
def noDenunciationCondition : Bool := true

/-! ## Arts. 13 to 20: investigation, protection, access to justice, prevention, resources,
    training, national coordination, Union cooperation -/

/-
* Art. 13: effective and proportionate investigative tools, including special investigative
  tools such as those used against organised crime, for investigating or prosecuting the
  offences.
* Art. 14: persons reporting the offences, providing evidence or cooperating with the
  authorities have access to support and assistance measures in criminal proceedings.
* Art. 15: the public concerned has appropriate procedural rights and access to information
  on the progress of the proceedings.
* Art. 16: prevention measures such as information and awareness-raising campaigns, research and
  education programmes.
* Art. 17: sufficient qualified staff and financial, technical and technological resources for
  the national authorities.
* Art. 18: specialised regular training for judges, prosecutors, police and judicial staff.
* Art. 19: coordination and cooperation mechanisms between the competent authorities within a
  Member State.
* Art. 20: cooperation between Member States and the Commission, Eurojust, Europol, the EPPO,
  OLAF in cross-border cases.
-/

/-! ## Art. 21: national strategy -/

/-- Art. 21(2): the national strategy is reviewed and updated at intervals of no longer than
    five years. -/
def strategyReviewMaxYears : Nat := 5

/-- Art. 21(2): the review of the national strategy is due at most five years after its
    adoption or last update. -/
def strategyReviewDue (d : Date) : Date := d.addMonths (strategyReviewMaxYears * 12)

/-! ## Art. 22: statistical data -/

/-- Art. 22(4): the statistical data is transmitted to the Commission annually. -/
def statisticsTransmissionPeriodYears : Nat := 1

/-- Art. 22(3): a consolidated review of the statistics is published at least every three
    years. -/
def consolidatedReviewPeriodYears : Nat := 3

/-- Art. 22(5): the Commission publishes a report based on the transmitted data at least
    every three years. -/
def commissionReportPeriodYears : Nat := 3

/-! ## Arts. 23 to 30: implementing powers, committee, reports, replacement, transposition,
    entry into force, addressees -/

/-- Art. 24(3): where the committee delivers no opinion, the Commission does not adopt the
    draft implementing act. -/
def noOpinionBlocksImplementingAct : Bool := true

/-- Art. 26: Directive 2008/99/EC is replaced for the Member States bound by this Directive. -/
def directive2008_99Replaced : Bool := true

/-- Art. 27: Directive 2009/123/EC is replaced for the Member States bound by this Directive. -/
def directive2009_123Replaced : Bool := true

/-- Art. 30: the Directive is addressed to the Member States. -/
def addressedToMemberStates : Bool := true

end EuLaw.Environment.EnvironmentalCrime
