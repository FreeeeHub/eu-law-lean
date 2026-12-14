import EuLawLean.Time.Calendar

/-!
# Progressive start of the Entry/Exit System: Regulation (EU) 2025/1534

Source: Regulation (EU) 2025/1534 of the European Parliament and of the Council of 18 July 2025
on temporary derogations from certain provisions of Regulations (EU) 2017/2226 and (EU) 2016/399
as regards the progressive start of operations of the Entry/Exit System, OJ L, 2025/1534,
23.7.2025, ELI <http://data.europa.eu/eli/reg/2025/1534/oj>, original text 32025R1534 (never
consolidated), retrieved from CELLAR.

The Regulation replaces the single full start of operations of the Entry/Exit System (EES) by a
progressive start of 180 days, with minimum shares of border crossings registered at fixed
milestones, a phasing of the biometric functionalities, roll-out plans and reporting, and a set
of temporary derogations from Regulations (EU) 2017/2226 and (EU) 2016/399.

Checked figures and rules:
* Art. 1: subject matter, the progressive start of the EES and the temporary derogations from
  Regulations 2017/2226 and 2016/399.
* Art. 2(1): the progressive start is 180 days from the date decided by the Commission under
  Art. 66(1) of Regulation 2017/2226.
* Art. 3(1): eu-LISA high-level roll-out plan by 25 August 2025. Art. 3(2): national roll-out
  plans by 24 September 2025. Art. 3(3): monthly reports from the 30th day.
* Art. 4(2): from day 1, EES at one or more border crossing points; by day 30, at least 10 % of
  the estimated number of border crossings; the first 60 days may run without biometrics.
* Art. 4(3): by day 90, biometrics at at least half of the border crossing points and 35 %
  registered. Art. 4(4): by day 150, biometrics everywhere and 50 %. Art. 4(5): by day 170,
  biometrics everywhere and all third-country nationals.
* Art. 7(1): partial suspension collects the data of Arts. 16 to 20 of Regulation 2017/2226
  except biometrics; full suspension collects none; notification within 6 hours.
* Art. 7(3): 90 days after the progressive start, partial suspension of at most 6 hours.
  Art. 7(4): extended by 60 days if less than 80 % of the files contain biometric data.
  Art. 7(5): statistics by day 10 and Commission information by day 30.
* Art. 8(1): entry into force on the third day following publication (OJ, 23 July 2025, so
  26 July 2025); application from the EES start date; Art. 3 from 26 July 2025.
* Art. 8(2): cease to apply 180 days from the start; Art. 5(13) and Art. 6(1), (3) and (4)
  after 5 years and 180 days; Art. 6(2), second subparagraph, after 360 days; Art. 7(3) and (4)
  after 330 days; Art. 7(5) after 210 days.

Assumptions:
* The EES start date is an input; day counts are counted from it.
* The estimated number of border crossings and the percentage registered are inputs.

* Art. 5: the other derogations (systematic stamping, which of stamp and EES data prevails, the
  presumption of irregular stay and its rebuttal, VIS access, disregarded outputs, suspended
  provisions, the transitional period, the border check regime, the Programme Management
  Board). Art. 6: access to the EES data (incompleteness, carriers, completion, Frontex).
-/

namespace EuLaw.Migration.EntryExitProgressive

open EuLaw.Time

/-! ## Definitions and dates (Arts. 2 and 3) -/

/-- Art. 2(1): the progressive start lasts 180 days. -/
def progressiveDays : Nat := 180

/-- Art. 3(1): the eu-LISA high-level roll-out plan is due by 25 August 2025. -/
def euLisaPlanDate : Date := ⟨2025, 8, 25⟩

/-- Art. 3(2): national roll-out plans are due by 24 September 2025. -/
def nationalPlanDate : Date := ⟨2025, 9, 24⟩

/-- Art. 3(3): monthly reports start on the 30th day. -/
def monthlyReportStartDay : Nat := 30

/-- Art. 3: the eu-LISA plan comes before the national plans. -/
theorem plan_dates_ordered : euLisaPlanDate < nationalPlanDate := by decide

/-! ## Milestones of the progressive start (Art. 4) -/

/-- Art. 4(2) to (5): the minimum share of the estimated border crossings that must be
    registered by a day of the progressive start, in per cent. -/
def requiredShare (day : Nat) : Nat :=
  if day < 30 then 0
  else if day < 90 then 10
  else if day < 150 then 35
  else if day < 170 then 50
  else 100

/-- Art. 4: the required share never decreases. -/
theorem requiredShare_mono {a b : Nat} (h : a ≤ b) : requiredShare a ≤ requiredShare b := by
  unfold requiredShare
  repeat' split
  all_goals omega

/-- Art. 4(2): nothing is required before day 30. -/
theorem requiredShare_before_30 (d : Nat) (h : d < 30) : requiredShare d = 0 := by
  simp [requiredShare, h]

/-- Art. 4(2): 10 % by day 30. -/
theorem requiredShare_30 : requiredShare 30 = 10 := by decide

/-- Art. 4(3): 35 % by day 90. -/
theorem requiredShare_90 : requiredShare 90 = 35 := by decide

/-- Art. 4(4): 50 % by day 150. -/
theorem requiredShare_150 : requiredShare 150 = 50 := by decide

/-- Art. 4(5): everything by day 170. -/
theorem requiredShare_170 : requiredShare 170 = 100 := by decide

/-- Art. 4: every milestone falls within the 180-day progressive start. -/
theorem milestones_within (d : Nat) (h : d ≤ 170) : d ≤ progressiveDays :=
  Nat.le_trans h (by decide)

/-- Art. 4(2): the first 60 days may run without biometrics. -/
def biometricsOptional (day : Nat) : Prop :=
  day ≤ 60

/-- Art. 4(3): biometrics at at least half of the border crossing points from day 90. -/
def biometricsHalfRequired (day : Nat) : Prop :=
  90 ≤ day

/-- Art. 4(4) and (5): biometrics at all border crossing points from day 150. -/
def biometricsAllRequired (day : Nat) : Prop :=
  150 ≤ day

instance (day : Nat) : Decidable (biometricsOptional day) := inferInstanceAs (Decidable (day ≤ 60))
instance (day : Nat) : Decidable (biometricsHalfRequired day) := inferInstanceAs (Decidable (90 ≤ day))
instance (day : Nat) : Decidable (biometricsAllRequired day) := inferInstanceAs (Decidable (150 ≤ day))

/-- Art. 4(3) to (5): requiring biometrics everywhere also satisfies the half requirement. -/
theorem all_implies_half (day : Nat) (h : biometricsAllRequired day) :
    biometricsHalfRequired day :=
  Nat.le_trans (by decide) h

/-- Art. 4(2): in the first 60 days, biometrics are not required everywhere. -/
theorem not_all_in_first_60 (day : Nat) (h : biometricsOptional day) :
    ¬ biometricsAllRequired day := by
  unfold biometricsOptional at h
  unfold biometricsAllRequired
  omega

/-! ## Suspension (Art. 7) -/

/-- Art. 7(1): the data collected during a suspension. -/
inductive DataCollection where
  /-- Partial suspension: the data of Arts. 16 to 20 of Regulation 2017/2226 except
      biometrics. -/
  | allExceptBiometrics
  /-- Full suspension: no data. -/
  | none
  deriving DecidableEq, Repr

/-- Art. 7(1): partial suspension keeps the non-biometric data, full suspension none. -/
def suspensionData (full : Bool) : DataCollection :=
  if full then .none else .allExceptBiometrics

/-- Art. 7(1): a partial suspension keeps the non-biometric data. -/
theorem partial_keeps_data : suspensionData false = .allExceptBiometrics := rfl

/-- Art. 7(1): a full suspension collects nothing. -/
theorem full_collects_nothing : suspensionData true = .none := rfl

/-- Art. 7(1): the Commission and eu-LISA are notified within 6 hours. -/
def suspensionNoticeHours : Nat := 6

/-- Art. 7(1): 6 hours are exactly 6 hours. -/
theorem suspensionNotice_eq : suspensionNoticeHours = 6 := rfl

/-- Art. 7(3): partial suspension of at most 6 hours in the 90 days after the progressive
    start. -/
def maxPartialSuspensionHours : Nat := 6

/-- Art. 7(4): the 90-day period is extended by 60 days when fewer than 80 % of the files carry
    biometric data. -/
def extensionApplies (biometricFilesPct : Nat) : Bool :=
  decide (biometricFilesPct < 80)

/-- Art. 7(4): 79 % extends. -/
theorem extension_below_80 : extensionApplies 79 = true := by decide

/-- Art. 7(4): exactly 80 % does not extend. -/
theorem no_extension_at_80 : extensionApplies 80 = false := by decide

/-- Art. 7(3) and (4): the length of the period, 90 or 150 days. -/
def postProgressivePeriod (biometricFilesPct : Nat) : Nat :=
  90 + if extensionApplies biometricFilesPct then 60 else 0

/-- Art. 7(4): the extension never shortens the period. -/
theorem period_never_shorter (pct : Nat) : 90 ≤ postProgressivePeriod pct := by
  unfold postProgressivePeriod
  split <;> omega

/-- Art. 7(4): below 80 %, the period is 150 days. -/
theorem period_below_80 : postProgressivePeriod 79 = 150 := by decide

/-- Art. 7(5): eu-LISA statistics by day 10, Commission information by day 30, after the end of
    the progressive start. -/
def statisticsDay : Nat := 10

/-- Art. 7(5): the Commission informs the Member States by day 30. -/
def commissionInfoDay : Nat := 30

/-- Art. 7(5): the statistics come before the Commission information. -/
theorem statistics_before_info : statisticsDay < commissionInfoDay := by decide

/-! ## Entry into force and application (Art. 8) -/

/-- OJ publication on 23 July 2025. -/
def published : Date := ⟨2025, 7, 23⟩

/-- Art. 8(1): the third day following publication. -/
def entryIntoForce : Date := published.addDays 3

/-- Art. 8(1): 26 July 2025. -/
theorem entryIntoForce_eq : entryIntoForce = ⟨2025, 7, 26⟩ := by decide

/-- Art. 8(1): Art. 3 applies from 26 July 2025. -/
def art3AppliesFrom : Date := ⟨2025, 7, 26⟩

/-- Art. 8(1): Art. 3 applies from the entry into force. -/
theorem art3_from_entry : art3AppliesFrom = entryIntoForce := by decide

/-- Art. 8(2): the general date on which the Regulation ceases to apply, 180 days after the
    EES start. -/
def ceaseDate (start : Date) : Date := start.addDays progressiveDays

/-- Art. 8(2)(d): Art. 7(5) ceases after 210 days. -/
def sunset210 (start : Date) : Date := start.addDays 210

/-- Art. 8(2)(c): Arts. 7(3) and (4) cease after 330 days. -/
def sunset330 (start : Date) : Date := start.addDays 330

/-- Art. 8(2)(b): Art. 6(2), second subparagraph, ceases after 360 days. -/
def sunset360 (start : Date) : Date := start.addDays 360

/-- Art. 8(2)(a): Art. 5(13) and Art. 6(1), (3) and (4) cease after 5 years and 180 days. -/
def sunsetLong (start : Date) : Date := (start.addMonths 60).addDays 180

/-- Helper: a smaller day number gives an earlier date. -/
theorem ofDays_le_ofDays {a b : Nat} (h : a ≤ b) : Date.ofDays a ≤ Date.ofDays b := by
  show (Date.ofDays a).toDays ≤ (Date.ofDays b).toDays
  rw [Date.toDays_ofDays, Date.toDays_ofDays]
  exact h

/-- Art. 8(2): the general end at 180 days comes no later than the 210-day sunset. -/
theorem cease_before_210 (start : Date) : start.addDays 180 ≤ sunset210 start := by
  unfold sunset210 Date.addDays
  exact ofDays_le_ofDays (Nat.add_le_add_left (by decide : 180 ≤ 210) _)

/-- Art. 8(2): the sunsets are ordered, 210 before 330 before 360. -/
theorem sunsets_ordered (start : Date) :
    start.addDays 210 ≤ start.addDays 330 ∧ start.addDays 330 ≤ start.addDays 360 := by
  constructor <;> (unfold Date.addDays; exact ofDays_le_ofDays (Nat.add_le_add_left (by decide) _))

/-! ## Other derogations (Art. 5) -/

/-- Art. 5(1): the rules of Art. 5 apply during the progressive start whatever way a Member State
    chooses to start operating the EES. -/
def art5Applies (_wayOfStart : Nat) (duringProgressiveStart : Bool) : Bool := duringProgressiveStart

/-- Art. 5(2): travel documents of third-country nationals within Art. 2(1) and (2) of
    Regulation 2017/2226 are stamped systematically on entry and exit. -/
def mustStamp (inScope2017_2226 : Bool) : Bool := inScope2017_2226

/-- Art. 5(3): what the authority has before it when entering, amending, erasing or consulting. -/
inductive Evidence where
  /-- No relevant EES data. -/
  | noEESData
  /-- Discrepancy between a file with biometric data and the stamp. -/
  | biometricFileVsStamp
  /-- The stamp is missing. -/
  | stampMissing
  /-- Discrepancy between a file without biometric data and the stamp. -/
  | nonBiometricFileVsStamp
  /-- A case of Art. 16(4) of Regulation 2017/2226. -/
  | art16_4Case
  deriving DecidableEq, Repr

/-- Art. 5(3): which source prevails. -/
inductive Prevails where
  | stamp | eesData | caseByCase
  deriving DecidableEq, Repr

/-- Art. 5(3)(a) to (c). -/
def prevails : Evidence → Prevails
  | .noEESData => .stamp
  | .biometricFileVsStamp => .eesData
  | .stampMissing => .eesData
  | .nonBiometricFileVsStamp => .caseByCase
  | .art16_4Case => .caseByCase

/-- Art. 5(3), last subparagraph: no adverse decision solely because no entry or exit is
    registered in the EES. -/
def adverseDecisionAllowed (onlyGroundIsMissingRegistration : Bool) : Bool :=
  !onlyGroundIsMissingRegistration

/-- Art. 5(4): the facts for the presumption of irregular stay. -/
structure PresenceFacts where
  stamped : Bool
  hasEESFile : Bool
  /-- Second subparagraph: credible evidence of free movement, a residence permit or a long-stay
      visa. -/
  freeMovementOrPermitShown : Bool
  /-- Third subparagraph: credible evidence of respecting the short-stay duration. -/
  shortStayRespectedShown : Bool
  deriving DecidableEq, Repr

/-- Art. 5(4): the authorities may presume irregular stay without stamp and without EES file,
    unless the person shows free movement or a permit or long-stay visa, or rebuts it. -/
def mayPresumeIrregular (f : PresenceFacts) : Bool :=
  !f.stamped && !f.hasEESFile && !f.freeMovementOrPermitShown && !f.shortStayRespectedShown

/-- Art. 5(4): a stamp alone prevents the presumption. -/
theorem stamp_prevents_presumption (f : PresenceFacts) (h : f.stamped = true) :
    mayPresumeIrregular f = false := by simp [mayPresumeIrregular, h]

/-- Art. 5(4), fourth subparagraph: once rebutted, the tasks the authorities may perform. -/
inductive FollowUp where
  | createFile | updateLastRecord | eraseUnderArt35
  deriving DecidableEq, Repr

/-- Art. 5(5): how the VIS is accessed at a border crossing point. -/
inductive VISAccess where
  | throughEESInteroperability | direct
  deriving DecidableEq, Repr

/-- Art. 5(5): interoperability only where the EES is operated and not suspended under Art. 7;
    otherwise direct access continues. -/
def visAccess (eesOperatedHere eesSuspended : Bool) : VISAccess :=
  if eesOperatedHere && !eesSuspended then .throughEESInteroperability else .direct

/-- Art. 5(6): the outputs disregarded during the progressive start. -/
def disregarded : List String := ["automated calculator", "list of overstayers"]

/-- Art. 5(7): processing under this Regulation is not unlawful for Arts. 45 and 48 of
    Regulation 2017/2226. -/
def processingLawful (underThisRegulation : Bool) : Bool := underThisRegulation

/-- Art. 5(8): verification under Art. 23 of Regulation 2017/2226 is carried out where the EES
    is operated with biometric functionalities, self-service systems included. -/
def art23Verification (biometricFunctionalities : Bool) : Bool := biometricFunctionalities

/-- Art. 5(9) to (11): information to travellers: the supplemented template, the EES website
    adapted by the Commission and the information campaign. -/
inductive Information where
  | templateSupplement | websiteAdapted | campaignAdapted
  deriving DecidableEq, Repr

/-- Art. 5(12): the provisions suspended during the progressive start, as (regulation, article)
    pairs: Arts. 11(3), 12(1) and (2), 13(1) and (2), 20 and 21 of 2017/2226 and Art. 8(9) of
    2016/399 (Art. 5(14), last subparagraph, adds Arts. 9(3) and 12 of 2016/399). -/
def suspended : List (String × String) :=
  [("2017/2226", "11(3)"), ("2017/2226", "12(1)"), ("2017/2226", "12(2)"),
    ("2017/2226", "13(1)"), ("2017/2226", "13(2)"), ("2017/2226", "20"), ("2017/2226", "21"),
    ("2016/399", "8(9)"), ("2016/399", "9(3)"), ("2016/399", "12")]

/-- Art. 5(13): the transitional period of Art. 22 of 2017/2226 and Art. 12a of 2016/399 starts
    the first day after the end of the progressive start. -/
def transitionalPeriodStart (start : Date) : Date := (ceaseDate start).addDays 1

/-- Art. 5(14): the border check regime at a crossing point. -/
inductive CheckRegime where
  /-- First subparagraph: the Schengen Borders Code as on the day before the EES start. -/
  | codeAsBeforeEES
  /-- Second subparagraph: both Regulations. -/
  | eesAndCode
  /-- Third subparagraph: both, without the biometric verification provisions. -/
  | eesAndCodeWithoutBiometrics
  deriving DecidableEq, Repr

/-- Art. 5(14). -/
def checkRegime (eesOperated biometric : Bool) : CheckRegime :=
  if !eesOperated then .codeAsBeforeEES
  else if biometric then .eesAndCode else .eesAndCodeWithoutBiometrics

/-- Art. 5(15): the eu-LISA Programme Management Board continues until the end of the
    progressive start, by derogation from Art. 37 of 2017/2226. -/
def boardActive (start d : Date) : Bool := decide (d ≤ ceaseDate start)

/-! ## Access to the EES data (Art. 6) -/

/-- Art. 6(1): those who take the possible incompleteness of the data into account. -/
inductive DataUser where
  | nationalAuthorityOrEuropol | communicatingAuthority | etiasCentralUnit | statistics
  deriving DecidableEq, Repr

/-- Art. 6(1)(a) to (d): every listed user takes incompleteness into account. -/
def takesIncompletenessIntoAccount (_ : DataUser) : Bool := true

/-- Art. 6(2), first subparagraph: carriers may use the web service from the 90th day of the
    progressive start (day 1 being the start). -/
def webServiceFrom (start : Date) : Date := start.addDays 89

/-- Art. 6(2): carriers verify stamps during the progressive start and for 180 days after its
    end. -/
def carriersVerifyStamps (start d : Date) : Bool :=
  decide (start ≤ d) && decide (d ≤ (ceaseDate start).addDays 180)

/-- Art. 6(2): with a start on 12 October 2025, stamps are still verified 180 days after the end
    of the progressive start, and no longer the day after. -/
theorem stamps_after_end :
    carriersVerifyStamps ⟨2025, 10, 12⟩ ((ceaseDate ⟨2025, 10, 12⟩).addDays 180) = true ∧
      carriersVerifyStamps ⟨2025, 10, 12⟩ ((ceaseDate ⟨2025, 10, 12⟩).addDays 181) = false := by
  decide

/-- Art. 6(3): personal data are completed only to the extent possible. -/
def completeTo (needed available : Nat) : Nat := min needed available

/-- Art. 6(4): Frontex staff have no access for risk analyses or vulnerability assessments. -/
def frontexRiskAnalysisAccess : Bool := false

end EuLaw.Migration.EntryExitProgressive
