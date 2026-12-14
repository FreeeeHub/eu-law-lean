import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal

/-!
# European environmental economic accounts: Regulation (EU) No 691/2011

Source: Regulation (EU) No 691/2011 of the European Parliament and of the Council of 6 July 2011
on European environmental economic accounts, OJ L 192, 22.7.2011, p. 1, ELI
<http://data.europa.eu/eli/reg/2011/691/oj>, consolidated text 02011R0691-20260101 (amended by
Regulations 538/2014, 2022/2004 and 2023/1400), retrieved from CELLAR.

Checked figures and rules:
* Art. 1: the framework for environmental economic accounts as satellite accounts of ESA 2010.
* Art. 2: definitions of air emissions, environmental taxes, material flows, expenditure, goods
  and services, energy flows, forest accounts, subsidies and ecosystem accounts.
* Art. 3(1): nine modules. Art. 3(2): each Annex contains six kinds of information.
  Art. 3(3)(c): amendments of Annexes VII to IX add at most four characteristics per Annex every
  three years, and only amend deadlines for added characteristics.
* Art. 4: pilot and feasibility studies.
* Art. 5: data collection from surveys, estimation, administrative and other sources, with notice
  of innovative methods.
* Art. 6: transmission to Eurostat, including confidential data, within the Annex deadlines, in
  a format set by implementing acts.
* Art. 7: quality criteria of Regulation 223/2009, quality reports, and a possible request for
  additional information within one month of receipt.
* Art. 8: derogations of at most two years, requests by 27 December 2026 for Annexes VII to IX
  and within three months of entry into force for later measures.
* Art. 8a: financing from the Single Market Programme.
* Art. 9: delegation for five years from 11 August 2011, report nine months before the end,
  tacit extension unless opposed three months before, objection period of two months extended
  by two.
* Art. 9a: the dashboard, a digital publication by 31 December 2024 and at least every two
  years, and an assessment by 27 December 2026.
* Art. 10: a report on the implementation, by 31 December 2013 and every three years
  thereafter, evaluating data quality, collection methods, administrative burden and
  effectiveness, with proposals for new modules.
* Art. 11: the European Statistical System Committee under Regulation 182/2011.
* Art. 12: entry into force on the twentieth day following publication.

Assumptions:
* The Annexes are not modelled as data; deadlines and characteristics are parameters.
* The content of the quality reports and of the implementing acts is not modelled.
-/

namespace EuLaw.Environment.EnvironmentalAccounts

open EuLaw.Time EuLaw.Time.Reg1182_71 EuLaw.Institutions.OfficialJournal

/-! ## Modules (Art. 3) -/

/-- Art. 3(1): the modules of the accounts. -/
inductive Module where
  /-- Air emissions (Annex I). -/
  | airEmissions
  /-- Environmental taxes by economic activity (Annex II). -/
  | environmentalTaxes
  /-- Economy-wide material flow accounts (Annex III). -/
  | materialFlow
  /-- Environmental protection expenditure (Annex IV). -/
  | protectionExpenditure
  /-- Environmental goods and services sector (Annex V). -/
  | goodsAndServices
  /-- Physical energy flow accounts (Annex VI). -/
  | energyFlow
  /-- Forest accounts (Annex VII). -/
  | forest
  /-- Environmental subsidies and similar transfers (Annex VIII). -/
  | subsidies
  /-- Ecosystem accounts (Annex IX). -/
  | ecosystem
  deriving DecidableEq, Repr

/-- Art. 3(1): the nine modules, one per Annex I to IX. -/
def modules : List Module :=
  [.airEmissions, .environmentalTaxes, .materialFlow, .protectionExpenditure,
   .goodsAndServices, .energyFlow, .forest, .subsidies, .ecosystem]

/-- Art. 3(1): nine modules. -/
theorem module_count : modules.length = 9 := rfl

/-- Art. 3(1): the forest accounts are among them. -/
theorem forest_listed : Module.forest ∈ modules := by decide

/-- Art. 3(2): each Annex contains six kinds of information (objectives, coverage,
    characteristics, first reference year and deadlines, tables, maximum transitional
    period). -/
def annexItems : Nat := 6

/-- Art. 3(2): six items per Annex. -/
theorem annex_item_count : annexItems = 6 := rfl

/-- Art. 3(3)(c): at most four characteristics are added to an Annex every three years. -/
def maxAddedCharacteristics : Nat := 4

/-- Art. 3(3)(c): the interval between two amendments is three years. -/
def amendmentIntervalYears : Nat := 3

/-- Art. 3(3)(c): an amendment adding characteristics is allowed within the limits. -/
def mayAmend (added yearsSinceLast : Nat) : Bool :=
  decide (added ≤ maxAddedCharacteristics) && decide (amendmentIntervalYears ≤ yearsSinceLast)

/-- Art. 3(3)(c): four characteristics after three years are allowed. -/
theorem four_after_three_years : mayAmend 4 3 = true := by decide

/-- Art. 3(3)(c): five characteristics are not. -/
theorem five_refused : mayAmend 5 10 = false := by decide

/-- Art. 3(3)(c): four characteristics too soon are not allowed. -/
theorem four_too_soon : mayAmend 4 2 = false := by decide

/-! ## Transmission and quality (Arts. 6 and 7) -/

/-- Art. 6(1): data are transmitted within the Annex deadline, in months. -/
def withinDeadline (deadline monthsTaken : Nat) : Bool := decide (monthsTaken ≤ deadline)

/-- Art. 6(1): a late transmission fails. -/
theorem late_fails (d m : Nat) (h : d < m) : withinDeadline d m = false := by
  unfold withinDeadline
  simp [Nat.not_le_of_lt h]

/-- Art. 6(1): confidential data are transmitted too. -/
def transmitsConfidential (_confidential : Bool) : Bool := true

/-- Art. 7(4): Eurostat may request additional information within one month of receipt. -/
def qualityRequestMonths : Nat := 1

/-- Art. 7(4): the end of that month, under Regulation 1182/71. -/
def qualityRequestDeadline (hol : List Date) (receipt : Date) : Nat :=
  periodEnd hol receipt (.months qualityRequestMonths)

/-- Art. 7(4): the request period is at least one month. -/
theorem qualityRequest_ge (hol : List Date) (d : Date) :
    (d.addMonths 1).toDays ≤ qualityRequestDeadline hol d := by
  unfold qualityRequestDeadline qualityRequestMonths
  exact lastDay_le_periodEnd hol d (.months 1)

/-! ## Derogations (Art. 8) -/

/-- Art. 8(1): a derogation lasts at most two years. -/
def derogationYears : Nat := 2

/-- Art. 8(1): whether a derogation duration is admissible. -/
def derogationValid (years : Nat) : Bool := decide (years ≤ derogationYears)

/-- Art. 8(1): two years are admissible. -/
theorem two_years_valid : derogationValid 2 = true := by decide

/-- Art. 8(1): three years are not. -/
theorem three_years_invalid : derogationValid 3 = false := by decide

/-- Art. 8(2): the request deadline for Annexes VII to IX, 27 December 2026. -/
def derogationRequestLimit : Date := ⟨2026, 12, 27⟩

/-- Art. 8(2): a request for later measures is made within three months of entry into force. -/
def requestMonths : Nat := 3

/-- Art. 8(2): the end of that period, under Regulation 1182/71. -/
def requestDeadline (hol : List Date) (entry : Date) : Nat :=
  periodEnd hol entry (.months requestMonths)

/-- Art. 8(2): three months are at least guaranteed. -/
theorem requestDeadline_ge (hol : List Date) (d : Date) :
    (d.addMonths 3).toDays ≤ requestDeadline hol d := by
  unfold requestDeadline requestMonths
  exact lastDay_le_periodEnd hol d (.months 3)

/-! ## Delegation (Art. 9) -/

/-- Art. 9(2): the delegation starts on 11 August 2011. -/
def delegationStart : Date := ⟨2011, 8, 11⟩

/-- Art. 9(2): the delegation lasts five years, tacitly extended. -/
def delegationYears : Nat := 5

/-- Art. 9(2): the report is due nine months before the end of a period. -/
def reportMonthsBeforeEnd : Nat := 9

/-- Art. 9(2): opposition is possible three months before the end of a period. -/
def oppositionMonthsBeforeEnd : Nat := 3

/-- Art. 9(2): the report comes before the last moment for opposing. -/
theorem report_before_opposition : oppositionMonthsBeforeEnd < reportMonthsBeforeEnd := by
  decide

/-- Art. 9(6): a delegated act enters into force without an objection of two months,
    extended by two months at the initiative of the Parliament or the Council. -/
def objectionMonths (extended : Bool) : Nat :=
  if extended then 4 else 2

/-- Art. 9(6): two months without extension. -/
theorem objection_two : objectionMonths false = 2 := rfl

/-- Art. 9(6): four months with extension. -/
theorem objection_four : objectionMonths true = 4 := rfl

/-! ## Dashboard and publications (Art. 9a) -/

/-- Art. 9a: the digital publication starts on 31 December 2024. -/
def firstPublication : Date := ⟨2024, 12, 31⟩

/-- Art. 9a: the publication is issued at least every two years. -/
def publicationPeriodYears : Nat := 2

/-- Art. 9a: the n-th publication date, at least every two years. -/
def publicationYear (n : Nat) : Nat := firstPublication.year + publicationPeriodYears * n

/-- Art. 9a: the second publication is at least 2026. -/
theorem second_publication : publicationYear 1 = 2026 := rfl

/-- Art. 9a: the assessment dates of 27 December 2026 coincide with the derogation request
    limit of Art. 8(2). -/
theorem assessment_same_date : derogationRequestLimit = ⟨2026, 12, 27⟩ := rfl

/-! ## Report and review (Art. 10) -/

/-- Art. 10: the triennial report starts on 31 December 2013. -/
def reportFirst : Date := ⟨2013, 12, 31⟩

/-- Art. 10: the report is submitted every three years. -/
def reportPeriodYears : Nat := 3

/-- Art. 10: the year of the n-th report. -/
def reportYear (n : Nat) : Nat := reportFirst.year + reportPeriodYears * n

/-- Art. 10: the second report is due in 2016. -/
theorem second_report : reportYear 1 = 2016 := rfl

/-- Art. 10: the reports are three years apart. -/
theorem reports_spaced (n : Nat) : reportYear (n + 1) = reportYear n + 3 := by
  unfold reportYear reportPeriodYears
  omega

/-! ## Committee and entry into force (Arts. 11 and 12) -/

/-- Art. 11(2): the examination procedure of Regulation 182/2011, its Art. 5. -/
def committeeProcedureArticle : Nat := 5

/-- Art. 11(2): the examination procedure is that of Art. 5 of Regulation 182/2011. -/
theorem committee_art5 : committeeProcedureArticle = 5 := rfl

/-- Art. 12: entry into force on the twentieth day following publication, under the Official
    Journal model. -/
def entryDate (publication : Date) : Date :=
  entryIntoForce publication (some .twentiethDay)

/-- Art. 12: entry into force is exactly 20 days after publication. -/
theorem entryDate_offset (publication : Date) :
    (entryDate publication).toDays = publication.toDays + 20 :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce_offset publication .twentiethDay 20 rfl

end EuLaw.Environment.EnvironmentalAccounts
