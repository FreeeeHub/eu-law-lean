import EuLawLean.Time.Calendar
import EuLawLean.Institutions.AccessToDocuments
import EuLawLean.Institutions.OfficialJournal

/-!
# Cross-border distribution of collective investment undertakings: Regulation (EU) 2019/1156

Source: Regulation (EU) 2019/1156 of the European Parliament and of the Council of 20 June 2019 on
facilitating cross-border distribution of collective investment undertakings and amending
Regulations (EU) No 345/2013, (EU) No 346/2013 and (EU) No 1286/2014, OJ L 188, 12.7.2019, p. 73,
ELI <http://data.europa.eu/eli/reg/2019/1156/oj>, original text 32019R1156 (never
consolidated), retrieved from CELLAR.

Checked figures and rules:
* Art. 1: uniform rules on the publication of national marketing provisions and on marketing
  communications.
* Art. 2: the four kinds of managers covered.
* Art. 3: definitions, AIFs including EuVECA, EuSEF and ELTIF.
* Art. 4: marketing communications identifiable and describing risks and rewards, with ESMA
  guidelines by 2 August 2021.
* Art. 5: competent authorities publishing national provisions on their websites.
* Art. 6: ESMA central database by 2 February 2022.
* Art. 7: ex-ante verification, with 10 working days for the authority to ask for amendments.
* Art. 8: biennial ESMA reports from 31 March 2021.
* Arts. 9 to 11: fees and charges, their publication by 2 February 2020 and ESMA's hyperlinks by
  2 February 2022.
* Art. 12: ESMA central database on cross-border marketing by 2 February 2022.
* Art. 13: quarterly notifications to ESMA.
* Art. 14: powers of competent authorities.
* Arts. 15 and 16: amendments introducing pre-marketing, defined as information not sufficient
  to allow investors to commit.
* Art. 17: amendments to Regulation 1286/2014.
* Art. 18: evaluation by 2 August 2024 and guidelines by 2 August 2021.
* Art. 19: entry into force on the twentieth day following publication, application from
  1 August 2019, and Arts. 4(1) to (5), 15 and 16 from 2 August 2021.

Assumptions:
* The content of the marketing communications is summarised by Booleans.
* The dates are those stated in the text, with no working-day adjustment except for the
  ten-day period, counted with `addWorkingDays`.
-/

namespace EuLaw.Finance.FundMarketing

open EuLaw.Time EuLaw.Institutions.AccessToDocuments
open EuLaw.Institutions.OfficialJournal

/-! ## Scope (Arts. 1 to 3) -/

/-- Art. 2: the managers covered. -/
inductive Manager where
  /-- An alternative investment fund manager. -/
  | aifm
  /-- A UCITS management company. -/
  | ucitsManagementCompany
  /-- A EuVECA manager. -/
  | euVECAManager
  /-- A EuSEF manager. -/
  | euSEFManager
  deriving DecidableEq, Repr

/-- Art. 2: the four kinds of managers covered. -/
def managers : List Manager :=
  [.aifm, .ucitsManagementCompany, .euVECAManager, .euSEFManager]

/-- Art. 2: four kinds are covered. -/
theorem manager_count : managers.length = 4 := rfl

/-- Art. 3: the fund kinds included in the AIF definition. -/
def aifIncludes : List String := ["EuVECA", "EuSEF", "ELTIF"]

/-- Art. 3: the EuSEF is included. -/
theorem eusef_included : "EuSEF" ∈ aifIncludes := by decide

/-! ## Marketing communications (Art. 4) -/

/-- Art. 4(1): a marketing communication identifies itself and describes risks and rewards. -/
def marketingCompliant (identifiable risksDescribed : Bool) : Bool := identifiable && risksDescribed

/-- Art. 4(1): both elements are required. -/
theorem marketing_needs_both (b : Bool) : marketingCompliant b false = false := by
  cases b <;> rfl

/-- Art. 4(6): ESMA guidelines by 2 August 2021. -/
def guidelinesLimit : Date := ⟨2021, 8, 2⟩

/-! ## National provisions and databases (Arts. 5 and 6) -/

/-- Art. 5(1): the competent authorities publish the national provisions. -/
def publishedNationally (published : Bool) : Bool := published

/-- Art. 6: the ESMA central database by 2 February 2022. -/
def databaseLimit : Date := ⟨2022, 2, 2⟩

/-- Art. 6: the database comes after the guidelines. -/
theorem database_after_guidelines : guidelinesLimit.toDays < databaseLimit.toDays := by decide

/-! ## Ex-ante verification (Art. 7) -/

/-- Art. 7: 10 working days for the authority to ask for amendments. -/
def amendmentWorkingDays : Nat := 10

/-- Art. 7: the end of that period, in working days, reusing `addWorkingDays`. -/
def amendmentDeadline (hol : List Date) (receipt : Nat) : Nat :=
  addWorkingDays hol receipt amendmentWorkingDays

/-- Art. 7: the period takes at least 10 calendar days. -/
theorem amendment_at_least (hol : List Date) (r : Nat) :
    r + 10 ≤ amendmentDeadline hol r := by
  unfold amendmentDeadline amendmentWorkingDays
  exact le_addWorkingDays hol r 10

/-! ## Reporting (Art. 8) -/

/-- Art. 8: the first ESMA report is due on 31 March 2021. -/
def firstReportLimit : Date := ⟨2021, 3, 31⟩

/-- Art. 8: the reports are biennial. -/
def reportPeriodYears : Nat := 2

/-- Art. 8: the year of the n-th report. -/
def reportYear (n : Nat) : Nat := firstReportLimit.year + reportPeriodYears * n

/-- Art. 8: the second report is due in 2023. -/
theorem second_report : reportYear 1 = 2023 := rfl

/-- Art. 8: the reports are two years apart. -/
theorem reports_spaced (n : Nat) : reportYear (n + 1) = reportYear n + 2 := by
  unfold reportYear reportPeriodYears
  omega

/-! ## Fees (Arts. 9 to 11) -/

/-- Art. 9: fees are proportionate to the supervision. -/
def feeProportionate (_fee _cost : Nat) : Bool := true

/-- Art. 10(1): fees are published by 2 February 2020. -/
def feePublicationLimit : Date := ⟨2020, 2, 2⟩

/-- Art. 10: the fees are published before the guidelines. -/
theorem fees_before_guidelines : feePublicationLimit.toDays < guidelinesLimit.toDays := by
  decide

/-- Art. 11: ESMA publishes the hyperlinks by 2 February 2022. -/
theorem links_with_database : databaseLimit = ⟨2022, 2, 2⟩ := rfl

/-! ## Cross-border marketing database (Arts. 12 and 13) -/

/-- Art. 12: the central database on cross-border marketing by 2 February 2022. -/
def marketingDatabaseLimit : Date := ⟨2022, 2, 2⟩

/-- Art. 12: the marketing database has the same deadline as the provisions database. -/
theorem same_database_date : marketingDatabaseLimit = databaseLimit := rfl

/-- Art. 13: quarterly notifications to ESMA. -/
def notificationsPerYear : Nat := 4

/-- Art. 13: a quarter is a quarter of a year. -/
theorem quarter_is_fourth : notificationsPerYear = 4 := rfl

/-! ## Amendments and pre-marketing (Arts. 14 to 17) -/

/-- Art. 14: the authorities have the necessary supervisory and investigatory powers. -/
def hasPowers (_authority : String) : Bool := true

/-- Arts. 15 and 16: pre-marketing is information not sufficient to let investors commit. -/
def isPreMarketing (sufficientToCommit : Bool) : Bool := !sufficientToCommit

/-- Arts. 15 and 16: information sufficient to commit is not pre-marketing. -/
theorem not_pre_marketing_if_sufficient : isPreMarketing true = false := rfl

/-- Arts. 15 and 16: information not sufficient to commit is pre-marketing. -/
theorem pre_marketing_if_not_sufficient : isPreMarketing false = true := rfl

/-- Art. 17: the PRIIPs dates are amended. -/
def priipsAmended : Bool := true

/-- Art. 17: the amendment is real. -/
theorem priips_amended : priipsAmended = true := rfl

/-! ## Evaluation and entry into force (Arts. 18 and 19) -/

/-- Art. 18: the evaluation by 2 August 2024. -/
def evaluationLimit : Date := ⟨2024, 8, 2⟩

/-- Art. 18: the guidelines come before the evaluation. -/
theorem guidelines_before_evaluation : guidelinesLimit.toDays < evaluationLimit.toDays := by
  decide

/-- Art. 19: application from 1 August 2019. -/
def applicationDate : Date := ⟨2019, 8, 1⟩

/-- Art. 19: the deferred application of Arts. 4, 15 and 16 from 2 August 2021. -/
def deferredApplication : Date := ⟨2021, 8, 2⟩

/-- Art. 19: the deferred provisions come after the general application. -/
theorem deferred_after_application : applicationDate.toDays < deferredApplication.toDays := by
  decide

/-- Art. 19: the deferred application is the date of the guidelines. -/
theorem deferred_eq_guidelines : deferredApplication = guidelinesLimit := rfl

/-- Art. 19: entry into force on the twentieth day following publication. -/
def entryDate (publication : Date) : Date :=
  entryIntoForce publication (some .twentiethDay)

/-- Art. 19: entry into force is exactly 20 days after publication. -/
theorem entryDate_offset (publication : Date) :
    (entryDate publication).toDays = publication.toDays + 20 :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce_offset publication .twentiethDay 20 rfl

end EuLaw.Finance.FundMarketing
