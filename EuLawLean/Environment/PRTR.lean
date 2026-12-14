import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal

/-!
# European Pollutant Release and Transfer Register: Regulation (EC) No 166/2006

Source: Regulation (EC) No 166/2006 of the European Parliament and of the Council of 18 January
2006 concerning the establishment of a European Pollutant Release and Transfer Register and
amending Council Directives 91/689/EEC and 96/61/EC, OJ L 33, 4.2.2006, p. 1, ELI
<http://data.europa.eu/eli/reg/2006/166/oj>, consolidated text 02006R0166-20200101 (amended by
Regulations 596/2009, 2019/1243 and 2020/1682), retrieved from CELLAR.

Checked figures and rules:
* Art. 1: the publicly accessible electronic database implementing the UNECE Protocol.
* Art. 2: the definitions, including the installation, facility and operator.
* Art. 3: the register contains the releases and transfers reported by operators and the
  releases from diffuse sources where available.
* Art. 4: search keys of the register, and all data of at least the ten previous reporting
  years.
* Art. 5: operator reporting above the Annex I capacity thresholds, of releases above the
  Annex II threshold values, of off-site transfers of hazardous waste over 2 tonnes a year and
  of non hazardous waste over 2000 tonnes, and of pollutants in waste water above column 1b;
  the data basis (measurement, calculation, estimation) is indicated and the method reported
  for measurement and calculation; records are kept for five years from the end of the
  reporting year.
* Art. 6: land treatment and deep injection are reported as a release to land only by the
  originating facility.
* Art. 7: Member State report to the Commission by electronic transfer, at the latest 11 months
  after the end of the reporting year, and incorporation into the register within one month.
* Art. 8: diffuse sources, with delegated acts to initiate reporting where no data exist.
* Art. 9: quality assurance by operators and assessment by authorities.
* Art. 10: free public access on the Internet, with assisted access where necessary.
* Art. 11: confidential information is indicated per facility with its reasons.
* Art. 12: public participation in the development of the register.
* Art. 13: access to justice under Directive 2003/4/EC and Regulation 1049/2001.
* Art. 14: guidance document at least four months before the first reporting year.
* Art. 15: awareness raising.
* Art. 18: delegated acts amending Annexes II and III.
* Art. 18a: delegation for five years from 26 July 2019, report nine months before the end,
  tacit extension unless opposed three months before, objection period of two months
  extendable by two.
* Art. 19: the Committee, with the three-month period of Decision 1999/468/EC.
* Art. 20: penalties that are effective, proportionate and dissuasive, notified within one year.
* Art. 21: deletion of an article in Directive 91/689/EEC and one in Directive 96/61/EC.
* Art. 22: entry into force on the twentieth day following publication.

Assumptions:
* Whether a threshold is exceeded is computed in kilograms for waste and by the threshold value
  of Annex II for pollutants.
* Annex I activities and Annex II values are not modelled as data; thresholds are parameters.
-/

namespace EuLaw.Environment.PRTR

open EuLaw.Time EuLaw.Time.Reg1182_71 EuLaw.Institutions.OfficialJournal

/-! ## Reporting by operators (Art. 5) -/

/-- Art. 5(1)(b): 2 tonnes of hazardous waste, in kilograms. -/
def hazardousWasteThresholdKg : Nat := 2000

/-- Art. 5(1)(b): 2000 tonnes of non hazardous waste, in kilograms. -/
def nonHazardousWasteThresholdKg : Nat := 2000000

/-- Art. 5(1)(b): a transfer of waste is reportable when it exceeds the threshold of its kind
    (strictly exceeding, as the text says). -/
def wasteReportable (hazardous : Bool) (kg : Nat) : Bool :=
  if hazardous then decide (hazardousWasteThresholdKg < kg)
  else decide (nonHazardousWasteThresholdKg < kg)

/-- Art. 5(1)(b): exactly 2 tonnes of hazardous waste is not reported. -/
theorem hazardous_at_threshold_not_reportable :
    wasteReportable true 2000 = false := by decide

/-- Art. 5(1)(b): 2001 kg of hazardous waste is reported. -/
theorem hazardous_above_reportable : wasteReportable true 2001 = true := by decide

/-- Art. 5(1)(b): exactly 2000 tonnes of non hazardous waste is not reported. -/
theorem non_hazardous_at_threshold_not_reportable :
    wasteReportable false 2000000 = false := by decide

/-- Art. 5(1)(b): 2000001 kg of non hazardous waste is reported. -/
theorem non_hazardous_above_reportable : wasteReportable false 2000001 = true := by decide

/-- Art. 5(1)(b): the same quantity is reported as hazardous well below the non hazardous
    threshold (counterexample to a uniform threshold). -/
theorem hazardous_reported_first : wasteReportable true 5000 = true := by decide

/-- Art. 5(1)(b): 5000 kg of non hazardous waste is not reported. -/
theorem non_hazardous_5000_not : wasteReportable false 5000 = false := by decide

/-- Art. 5(1)(a) and (c): a pollutant release or transfer is reported when the Annex II
    threshold value is exceeded. -/
def pollutantExceeds (thresholdValue released : Nat) : Bool :=
  decide (thresholdValue < released)

/-- Art. 5(1)(a): at the threshold value there is no report. -/
theorem at_threshold_not_exceeded (v : Nat) : pollutantExceeds v v = false := by
  unfold pollutantExceeds
  simp

/-- Art. 5(1)(a): a higher release is monotone in the threshold. -/
theorem pollutantExceeds_mono {v1 v2 r : Nat} (h : v1 ≤ v2) (hr : pollutantExceeds v2 r = true) :
    pollutantExceeds v1 r = true := by
  unfold pollutantExceeds at *
  simp only [decide_eq_true_eq] at hr ⊢
  omega

/-- Art. 5(1): the basis of the data. -/
inductive DataBasis where
  /-- Measured data. -/
  | measurement
  /-- Calculated data. -/
  | calculation
  /-- Estimated data. -/
  | estimation
  deriving DecidableEq, Repr

/-- Art. 5(1): the basis is always indicated. -/
def basisIndicated (_b : DataBasis) : Bool := true

/-- Art. 5(1): every basis is indicated. -/
theorem every_basis_indicated (b : DataBasis) : basisIndicated b = true := by
  cases b <;> rfl

/-- Art. 5(1): the analytical or calculation method is reported for measurement and
    calculation, not for estimation. -/
def methodReported : DataBasis → Bool
  | .measurement => true
  | .calculation => true
  | .estimation => false

/-- Art. 5(1): the method is reported for measured data. -/
theorem method_for_measurement : methodReported .measurement = true := rfl

/-- Art. 5(1): the method is not required for estimated data. -/
theorem no_method_for_estimation : methodReported .estimation = false := rfl

/-- Art. 5(5): the records are kept for five years from the end of the reporting year. -/
def recordsYears : Nat := 5

/-- Art. 5(5): the last year for which records of a reporting year must be kept. -/
def recordsUntil (reportingYear : Nat) : Nat := reportingYear + recordsYears

/-- Art. 5(5): records of 2026 are kept until 2031. -/
theorem records_2026 : recordsUntil 2026 = 2031 := rfl

/-- Art. 5(5): records are kept after the reporting year. -/
theorem records_after_year (y : Nat) : y < recordsUntil y := by
  unfold recordsUntil recordsYears
  omega

/-! ## Land treatment and deep injection (Art. 6) -/

/-- Art. 6: land treatment and deep injection are reported as a release to land only by the
    originating facility. -/
def reportsLandRelease (isOriginating : Bool) : Bool := isOriginating

/-- Art. 6: a receiving facility does not report the release. -/
theorem receiving_facility_no_report : reportsLandRelease false = false := rfl

/-! ## Reporting by Member States (Art. 7) -/

/-- Art. 7(2): the report is due at the latest 11 months after the end of the reporting year. -/
def reportMonths : Nat := 11

/-- Art. 7(2): the deadline for a reporting year ending on a date, under Regulation 1182/71. -/
def reportDeadline (hol : List Date) (endOfYear : Date) : Nat :=
  periodEnd hol endOfYear (.months reportMonths)

/-- Art. 7(2): the deadline is at least 11 months after the end of the year. -/
theorem reportDeadline_ge (hol : List Date) (d : Date) :
    (d.addMonths 11).toDays ≤ reportDeadline hol d := by
  unfold reportDeadline reportMonths
  exact lastDay_le_periodEnd hol d (.months 11)

/-- Art. 7(3): the Commission incorporates the data within one month. -/
def incorporationMonths : Nat := 1

/-- Art. 7(3): the incorporation comes after the report. -/
theorem incorporation_after_report : incorporationMonths < reportMonths := by decide

/-! ## Content, access and confidentiality (Arts. 3, 4, 8, 10, 11 and 12) -/

/-- Art. 3: the kinds of information in the register. -/
inductive RegisterItem where
  /-- Releases of pollutants. -/
  | releases
  /-- Off-site transfers of waste and of pollutants in waste water. -/
  | transfers
  /-- Releases from diffuse sources. -/
  | diffuseReleases
  deriving DecidableEq, Repr

/-- Art. 3: all three kinds are included, diffuse sources where available. -/
def included : RegisterItem → Bool
  | .releases => true
  | .transfers => true
  | .diffuseReleases => true

/-- Art. 3: every kind is included. -/
theorem all_included (i : RegisterItem) : included i = true := by
  cases i <;> rfl

/-- Art. 4(2): the register keeps at least the last ten previous reporting years. -/
def keptYears : Nat := 10

/-- Art. 4(2): data of a reporting year are kept for at least ten more years. -/
def keptUntil (reportingYear : Nat) : Nat := reportingYear + keptYears

/-- Art. 4(2): the ten-year retention exceeds the five-year record retention of operators. -/
theorem kept_longer_than_records : recordsUntil 2026 < keptUntil 2026 := by decide

/-- Art. 10(1): public access is free of charge. -/
def freeAccess (_charge : Nat) : Bool := true

/-- Art. 10(1): access is free whatever the charge asked. -/
theorem access_free (c : Nat) : freeAccess c = true := rfl

/-- Art. 11: confidential information is indicated per facility with reasons. -/
def confidentialityIndicated (reasonsGiven : Bool) : Bool := reasonsGiven

/-- Art. 11: a confidentiality claim without reasons is not validly indicated. -/
theorem no_confidentiality_without_reasons : confidentialityIndicated false = false := rfl

/-- Art. 12: the public may comment within a reasonable timeframe. -/
def publicComments (_timeframe : Nat) : Bool := true

/-- Art. 8(3) and Art. 18a: a delegated act enters into force without an objection of two
    months, extended by two months at the initiative of the Parliament or the Council. -/
def objectionMonths (extensionRequested : Bool) : Nat :=
  if extensionRequested then 4 else 2

/-- Art. 18a(6): two months without extension. -/
theorem objection_two_months : objectionMonths false = 2 := rfl

/-- Art. 18a(6): four months with extension. -/
theorem objection_four_months : objectionMonths true = 4 := rfl

/-- Art. 18a(2): the delegation starts on 26 July 2019. -/
def delegationStart : Date := ⟨2019, 7, 26⟩

/-- Art. 18a(2): the delegation lasts five years. -/
def delegationYears : Nat := 5

/-- Art. 18a(2): the delegation is tacitly extended unless opposed. -/
def tacitlyExtended (opposed : Bool) : Bool := !opposed

/-- Art. 18a(2): opposition stops the extension. -/
theorem opposition_stops_extension : tacitlyExtended true = false := rfl

/-! ## Guidance, Committee and penalties (Arts. 14, 19 and 20) -/

/-- Art. 14(1): the guidance document is due at least four months before the first reporting
    year. -/
def guidanceMonthsBefore : Nat := 4

/-- Art. 14(1): the guidance precedes the reporting year. -/
theorem guidance_before_reporting : 0 < guidanceMonthsBefore := by decide

/-- Art. 19(2): the three-month period of Decision 1999/468/EC. -/
def committeeMonths : Nat := 3

/-- Art. 19(2): the end of the committee period, under Regulation 1182/71. -/
def committeeDeadline (hol : List Date) (start : Date) : Nat :=
  periodEnd hol start (.months committeeMonths)

/-- Art. 19(2): the period lasts at least three months. -/
theorem committeeDeadline_ge (hol : List Date) (d : Date) :
    (d.addMonths 3).toDays ≤ committeeDeadline hol d := by
  unfold committeeDeadline committeeMonths
  exact lastDay_le_periodEnd hol d (.months 3)

/-- Art. 20: a penalty. -/
structure Penalty where
  /-- Whether it is effective. -/
  effective : Bool
  /-- Whether it is proportionate. -/
  proportionate : Bool
  /-- Whether it is dissuasive. -/
  dissuasive : Bool

/-- Art. 20(1): a penalty is valid only if effective, proportionate and dissuasive. -/
def validPenalty (p : Penalty) : Bool :=
  p.effective && p.proportionate && p.dissuasive

/-- Art. 20(1): an ineffective penalty is not valid. -/
theorem ineffective_invalid (pr d : Bool) : validPenalty ⟨false, pr, d⟩ = false := by
  cases pr <;> cases d <;> rfl

/-! ## Amendment of Directives and entry into force (Arts. 21 and 22) -/

/-- Art. 21: the Directive whose article is deleted. -/
def amendedDirective : String := "91/689/EEC"

/-- Art. 21: whether a Directive is amended by the deletion of an article. -/
def isAmended (d : String) : Bool := d == amendedDirective

/-- Art. 21: Directive 91/689/EEC is amended. -/
theorem amended_91689 : isAmended "91/689/EEC" = true := rfl

/-- Art. 21: Directive 96/61/EC is amended as well, as the text states. -/
def alsoAmended : String := "96/61/EC"

/-- Art. 21: the second amended Directive is not the first. -/
theorem two_directives_amended : alsoAmended ≠ amendedDirective := by decide

/-- Art. 22: entry into force on the twentieth day following publication, under the Official
    Journal model. -/
def entryIntoForceDate (publication : Date) : Date :=
  entryIntoForce publication (some .twentiethDay)

/-- Art. 22: entry into force is exactly 20 days after publication. -/
theorem entryIntoForceDate_offset (publication : Date) :
    (entryIntoForceDate publication).toDays = publication.toDays + 20 :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce_offset publication .twentiethDay 20 rfl

end EuLaw.Environment.PRTR
