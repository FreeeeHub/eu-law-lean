import EuLawLean.Statistics.NationalAccounts
import EuLawLean.Statistics.NACE
import EuLawLean.Regional.NUTS
import EuLawLean.Institutions.Population2026
import EuLawLean.Institutions.Comitology

/-!
# Economic accounts for agriculture (EAA)

Regulation (EC) No 138/2004, CELEX 32004R0138, https://eur-lex.europa.eu/eli/reg/2004/138/oj.
Consolidation 02004R0138-20220502, including Regulation (EU) 2022/590 (regional accounts,
quality and replacement of Annex II). Checked on 12 December 2026. Other sources:

* https://eur-lex.europa.eu/eli/dec_impl/2023/570/oj (temporary regional derogations),
* https://eur-lex.europa.eu/eli/reg_del/2024/3102/oj (Annex I, NACE from reference year 2028),
* https://eur-lex.europa.eu/eli/reg_impl/2025/1542/oj (quality reports).

The codification proposals COM(2024) 255 and COM(2026) 159, procedure 2024/0144(COD), are
not applied. This is the EU Member State programme, without adaptations for third countries.

We start from classified flows, in integer multiples of the same monetary unit throughout
(e.g. hundredths of a million national currency units). Signed arithmetic preserves losses
and disposals. The classification of holdings, individual valuation and allocation methods,
price indices, income indicators A to C and the detailed quality report forms are out of scope.
The transmission matrix is the current Annex II, not a reconstruction of past versions.
-/

namespace EuLaw.Statistics.AgriculturalAccounts

open EuLaw.Time EuLaw.Institutions EuLaw.Statistics.NationalAccounts

/-- Art. 1(1)-(2). The methodology and timetable are compulsory for Union accounts and
    transmission. A Member State can choose its method for exclusively domestic purposes. -/
inductive Purpose where
  | unionAccounts | eurostatTransmission | domesticOnly
  deriving DecidableEq, Repr

/-- Art. 1(1)(a)-(b) and Art. 1(2). Does this Regulation require the EAA methodology? -/
def requiresEAA (p : Purpose) : Bool := p != .domesticOnly

/-! ## Art. 2(1), Annex I, points 1.43, 2.082-2.086, 5.03-5.08 and 7.23-7.52 -/

/-- Annex II, introductory paragraph and table 1, items 01-18. Producer prices exclude
    invoiced VAT and separately invoiced transport. Product taxes exclude VAT. -/
structure Output where
  producer : Int
  productSubsidies : Int
  productTaxes : Int
  deriving Repr

/-- Annex I, points 2.082, 2.085-2.086 and 7.26. Only product adjustments enter basic prices. -/
def Output.basic (o : Output) : Int := o.producer + o.productSubsidies - o.productTaxes

/-- Annex II, table 1, items 10-18. In each valuation, animals and animal products form
    item 13. Adding crops gives 14, services give 16 and inseparable secondary activities 18. -/
structure Industry where
  crops : Output
  animals : Output
  animalProducts : Output
  services : Output
  inseparable : Output
  deriving Repr

/-- Annex II, table 1, item 18. Use this same aggregation for each of the four valuations. -/
def Industry.total (i : Industry) (value : Output → Int) : Int :=
  value i.crops + (value i.animals + value i.animalProducts) + value i.services +
    value i.inseparable

/-- Annex I, points 2.085 and 7.26. Valuing components before aggregation agrees with
    applying the product adjustments to the industry's producer-price total. -/
theorem basic_total (i : Industry) :
    i.total Output.basic =
      i.total Output.producer + i.total Output.productSubsidies - i.total Output.productTaxes := by
  unfold Industry.total Output.basic
  omega

/-- Annex I, points 1.43, 5.04-5.07, 5.11 and 7.50-7.52. Inputs to Annex II, tables 1-3.
    Item 19 is at purchasers' prices. Items 23 and 28 are classified amounts after any
    mixed-income treatment of shareholder labour and rents. Item 30 includes interest
    receivable by agricultural units organised as companies only. -/
structure Accounts where
  industry : Industry
  intermediate : Int
  consumptionOfFixedCapital : Int
  compensation : Int
  otherTaxes : Int
  otherSubsidies : Int
  rents : Int
  interestPayable : Int
  companyInterestReceivable : Int
  deriving Repr

namespace Accounts

/-- Annex II, table 1, item 20 (18 less 19). -/
def grossValueAdded (a : Accounts) : Int := a.industry.total Output.basic - a.intermediate

/-- Annex II, table 1, item 22 (20 less 21). -/
def netValueAdded (a : Accounts) : Int := a.grossValueAdded - a.consumptionOfFixedCapital

/-- Annex II, table 2, item 26. Other production subsidies are positive inputs here,
    corresponding to negative uses in Annex I, point 1.43, table 2. -/
def factorIncome (a : Accounts) : Int := a.netValueAdded - a.otherTaxes + a.otherSubsidies

/-- Annex II, table 2, item 27. Net operating surplus or mixed income. -/
def surplus (a : Accounts) : Int :=
  a.netValueAdded - a.compensation - a.otherTaxes + a.otherSubsidies

/-- Annex II, table 3, item 31. This is industry income, not disposable household income
    (Annex I, point 5.08). -/
def entrepreneurial (a : Accounts) : Int :=
  a.surplus - a.rents - a.interestPayable + a.companyInterestReceivable

/-- Annex I, points 5.04-5.06. The factor income is fully allocated even for a loss. -/
theorem factor_allocation (a : Accounts) :
    a.factorIncome = a.compensation + a.rents + a.interestPayable -
      a.companyInterestReceivable + a.entrepreneurial := by
  unfold entrepreneurial surplus factorIncome
  omega

/-- Annex II, items 23, 26 and 28-31. Equality at the break-even point is not a loss. -/
theorem loss_iff (a : Accounts) :
    a.entrepreneurial < 0 ↔
      a.factorIncome + a.companyInterestReceivable < a.compensation + a.rents + a.interestPayable := by
  have := a.factor_allocation
  omega

/-- Annex I, points 2.086 and 5.04. Moving a subsidy from other production subsidies to
    subsidies on a product raises basic-price value added but leaves factor income unchanged. -/
theorem reclassify_subsidy (a : Accounts) (b : Industry) (s : Int)
    (h : b.total Output.basic = a.industry.total Output.basic + s) :
    let a' := { a with industry := b, otherSubsidies := a.otherSubsidies - s }
    a'.netValueAdded = a.netValueAdded + s ∧ a'.factorIncome = a.factorIncome := by
  simp only [factorIncome, netValueAdded, grossValueAdded]
  omega

/-- Annex I, points 7.23 and 7.61-7.62. Once output and adjusted intermediate consumption
    reconcile, regional gross value added adds up to the national figure. -/
theorem regional_gva (national : Accounts) (regions : List Accounts)
    (output : (regions.map fun r => r.industry.total Output.basic).sum =
      national.industry.total Output.basic)
    (inputs : (regions.map intermediate).sum = national.intermediate) :
    (regions.map grossValueAdded).sum = national.grossValueAdded := by
  unfold grossValueAdded
  rw [← output, ← inputs]
  clear output inputs
  induction regions with
  | nil => simp
  | cons r rs ih =>
    simp only [List.map_cons, List.sum_cons]
    omega

/-- Annex II, table 4, item 35. Item 34 is the sum of items 32 and 33 excluding deductible VAT.
    Deduct the same consumption of fixed capital as in item 22. -/
def netFormation (a : Accounts) (agricultural other : Int) : Int :=
  agricultural + other - a.consumptionOfFixedCapital

end Accounts

/-- Annex I, point 7.36. An interregional livestock sale is a disposal in the seller's GFCF
    and an acquisition in the buyer's. Only ownership transfer costs survive aggregation. -/
theorem livestock_transfer (seller buyer animal costs : Int) :
    (seller - animal) + (buyer + animal + costs) = seller + buyer + costs := by omega

/-- Annex I, points 4.07-4.12. Exact numerator and denominator of one person's annual work
    units. Supply the applicable full-time hours (possibly category-specific). In the absence
    of a national minimum, the survey fallback is 1 800 hours. Reject a zero denominator. -/
def annualWorkUnits (hours : Nat) (fullTime : Nat := 1800) : Option (Nat × Nat) :=
  if fullTime = 0 then none else some (min hours fullTime, fullTime)

/-- Annex I, point 4.08. Combining a person's hours before capping prevents double counting. -/
theorem at_most_one_awu {hours full n d : Nat} (h : annualWorkUnits hours full = some (n, d)) :
    0 < d ∧ n ≤ d := by
  unfold annualWorkUnits at h
  split at h
  · contradiction
  · simp only [Option.some.injEq, Prod.mk.injEq] at h
    omega

/-! ## Art. 3, Annex II. Transmission to Eurostat -/

/-- Art. 3(1)-(2), Annex II, columns a, b, c and d respectively. -/
inductive Column where
  | firstEstimate | secondEstimate | national | regional
  deriving DecidableEq, Repr

/-- Art. 3(1), Annex II, tables 1-5. The ordinary deadlines specify months, not days. -/
def Column.dueMonth (year : Nat) : Column → RefPeriod
  | .firstEstimate => .month year 11
  | .secondEstimate => .month (year + 1) 3
  | .national => .month (year + 1) 9
  | .regional => .month (year + 2) 9

/-- Art. 3(1), Annex II. Calendar month index for comparing transmission slots. -/
def Column.slot (year : Nat) (col : Column) : Nat :=
  let d := col.dueMonth year |>.lastDay
  12 * d.year + d.month

/-- Art. 3(1), Annex II. The two estimates precede national data. The regional data for
    the same year follow the national data by exactly twelve months. -/
theorem transmission_order (y : Nat) :
    Column.firstEstimate.slot y < Column.secondEstimate.slot y ∧
    Column.secondEstimate.slot y < Column.national.slot y ∧
    Column.regional.slot y = Column.national.slot y + 12 := by
  simp only [Column.slot, Column.dueMonth, RefPeriod.lastDay]
  omega

/-- Art. 3(2). The explicit first national transmission predates entry into force. -/
def firstNational : RefPeriod := .month 2003 11

/-- Art. 3(2), Annex II, column d. NUTS 2 from 2021, also the series start in the Annex
    to Implementing Regulation 2024/1961. -/
def firstRegionalYear : Nat := Regional.NUTS.Domain.agricultureEconomicAccounts.startNuts2

/-- Art. 3(2). The first REAA deadline is expressly fixed, subject to Art. 4b. -/
def firstRegionalDue : Date := ⟨2023, 9, 30⟩

/-- Art. 3(2). Column d for the first NUTS 2 reference year ends on the statutory date. -/
theorem first_regional_agrees :
    (Column.regional.dueMonth firstRegionalYear).lastDay = firstRegionalDue := by decide

/-- Art. 2(1), Annex I as amended by Delegated Regulation 2024/3102, Art. 2. For the
    current programme, use Rev. 2 until the reference period triggers Rev. 2.1, even if
    transmission takes place later. The NACE module leaves the earlier choice to this act. -/
def classification (year : Nat) (sent : Date) : NACE.Revision :=
  (NACE.revisionFor .agriculturalAccounts ⟨⟨year, 1, 1⟩, sent, none⟩).getD .rev2

/-- Art. 2(1), Annex I and Delegated Regulation 2024/3102, Art. 2. Filing late does not
    move a reference year across the classification boundary. -/
theorem classification_independent (year : Nat) (sent later : Date) :
    classification year sent = classification year later := rfl

/-- Annex II, tables 1-5. Codes retain leading zeroes, dots and slashes. The four lists
    partition all 139 items and sub-items by their exact pattern of marked columns. -/
inductive Pattern where
  | allFour | dataOnly | nationalDataOnly | allNational
  deriving DecidableEq, Repr

/-- Annex II, tables 1-5. The entries marked X in a given column. -/
def Pattern.includes (c : Column) : Pattern → Bool
  | .allFour => true
  | .dataOnly => c == .national || c == .regional
  | .nationalDataOnly => c == .national
  | .allNational => c != .regional

/-- Annex II, tables 1-5. Item codes grouped by transmission pattern.
    For example, 19.06/1 is in all four columns, but 19.02/1 only in column c. -/
def Pattern.codes : Pattern → List String
  | .allFour =>
    ["01", "01.1", "01.2", "01.3", "01.4", "01.5", "01.6", "01.7",
     "02", "02.1", "02.2", "02.3", "02.4", "02.5", "03", "04", "04.1", "04.2", "05",
     "06", "06.1", "06.2", "06.3", "06.4", "06.5", "07", "08", "09", "10",
     "11", "11.1", "11.2", "11.3", "11.4", "11.5", "11.6", "12", "12.1", "12.2", "12.3",
     "13", "14", "15", "16", "17", "17.1", "17.2", "18",
     "19", "19.01", "19.02", "19.03", "19.04", "19.05", "19.06",
     "19.06/1", "19.06/2", "19.06/3", "19.07", "19.08", "19.09", "19.10", "19.11",
     "20", "21", "22", "23", "24", "25", "26", "27", "28", "29", "30", "31"]
  | .dataOnly =>
    ["01.1/1", "01.1/2", "02.1/1", "02.1/2", "02.1/3", "02.1/4", "03.1", "03.2", "03.3",
     "32", "33", "34", "35", "36", "37"]
  | .nationalDataOnly =>
    ["02.5/1", "02.5/2", "02.5/3", "04.1/1", "04.1/2", "04.1/3", "04.2/1", "04.2/2", "04.2/3",
     "06.1/1", "06.1/2", "06.1/3", "06.1/4", "06.2/1", "06.2/2", "06.2/3", "06.2/4",
     "06.4/1", "06.4/2", "06.5/1", "06.5/2", "07.1", "07.2", "09.1", "09.2", "09.3",
     "12.3/1", "12.3/2", "12.3/3", "15.1", "15.2",
     "19.02/1", "19.02/2", "19.02/3", "19.02/4", "21.1", "21.2", "21.3", "21.4",
     "32.1", "32.2", "33.1", "33.2", "33.3", "37.1", "37.2"]
  | .allNational => ["38", "38.1", "38.2"]

/-- Art. 3(1), Annex II. All rows required at the ordinary transmission, before derogations. -/
def Column.items (c : Column) : List String :=
  let patterns : List Pattern := [.allFour, .dataOnly, .nationalDataOnly, .allNational]
  (patterns.filter (Pattern.includes c)).flatMap Pattern.codes

/-- Annex II, introductory paragraphs. Each monetary entry is in millions of units of
    national currency. Output requires basic prices and all three components. -/
inductive Measure where
  | basic | producer | productSubsidies | productTaxes | amount | thousandAWU
  deriving DecidableEq, Repr

/-- Annex II, introductory paragraphs and tables 1, 4 and 5. Price basis for a cell. -/
inductive Basis where
  | current | previousYear | labour
  deriving DecidableEq, Repr

/-- Annex II. Return every required basis and measure for one code. Only table 1 (01-22)
    and GFCF (32-34, excluding net formation 35) also use previous-year prices nationally.
    The two-digit prefix is read only after checking membership of the column. -/
def Column.fields (c : Column) (code : String) : List (Basis × Measure) :=
  if !(c.items.contains code) then [] else
  let item := (code.take 2).toString.toNat?.getD 0
  if item = 38 then [(.labour, .thousandAWU)] else
  let measures : List Measure :=
    if item ≤ 18 then [.basic, .producer, .productSubsidies, .productTaxes] else [.amount]
  let bases : List Basis :=
    if c != .regional && (item ≤ 22 || (32 ≤ item && item ≤ 34)) then
      [.current, .previousYear]
    else [.current]
  bases.flatMap fun b => measures.map fun m => (b, m)

/-! ## Art. 4b. Regional derogations -/

/-- Art. 4b(1)-(2). Necessary conditions for a grant, not an entitlement to one.
    Duration is expressed in whole months. Major adaptations concern Chapter VII and
    the REAA programme. The first transmission remains subject to an absolute ceiling. -/
def grantWithinLimits (majorAdaptations reasoned : Bool) (requested : Date)
    (months : Nat) (firstTransmission : Date) : Bool :=
  majorAdaptations && reasoned && requested ≤ (⟨2022, 8, 21⟩ : Date) &&
    months ≤ 24 && firstTransmission ≤ (⟨2025, 9, 30⟩ : Date)

/-- Art. 4b(1), Implementing Decision 2023/570, Art. 1 and Annex. Country and variable
    scope for valid REAA codes. Spain's list is reproduced in full, before intersecting
    it with the actual X marks. The Italian range includes both endpoints. -/
def coveredByGrant (state : MemberState) (code : String) : Bool :=
  match state with
  | .poland | .slovenia => true
  | .italy =>
    let n := (code.take 2).toString.toNat?.getD 0
    21 ≤ n && n ≤ 37
  | .spain => ["32.1", "32.2", "33.1", "33.3", "36", "37.1", "37.2"].contains code
  | _ => false

/-- Art. 4b(1), Decision 2023/570, Annex. Only actual regional transmissions for
    reference years 2021 and 2022 are relieved from 30 September 2023 to 29 September
    2025 inclusive. No new individual due dates are inferred from the end of relief. -/
def derogationApplies (state : MemberState) (year : Nat) (code : String) (onDate : Date) : Bool :=
  (year == 2021 || year == 2022) && firstRegionalDue ≤ onDate &&
    onDate < (⟨2025, 9, 30⟩ : Date) && Column.regional.items.contains code &&
    coveredByGrant state code

/-- Art. 3(1)-(2) and Art. 4b(1). Ordinary month for this row under the current programme.
    No month for absent cells, pre-series years or regional rows covered by a derogation
    on the last day of the scheduled month. This tests the ordinary slot only. -/
def ordinaryMonth (state : MemberState) (year : Nat) (c : Column) (code : String) :
    Option RefPeriod :=
  let month := c.dueMonth year
  let started := if c == .regional then firstRegionalYear ≤ year
                 else firstNational.lastDay.year ≤ year
  if started ∧ code ∈ c.items ∧
      (c ≠ .regional ∨ derogationApplies state year code month.lastDay = false) then
    some month
  else none

/-- Art. 4b(1), Decision 2023/570, Annex. No transition relief can suppress an ordinary
    regional row from reference year 2023 onwards. -/
theorem regional_after_transition (s : MemberState) (y : Nat) (code : String)
    (hy : 2023 ≤ y) (hc : code ∈ Column.regional.items) :
    ordinaryMonth s y .regional code = some (.month (y + 2) 9) := by
  have started : firstRegionalYear ≤ y := Nat.le_trans (by decide : firstRegionalYear ≤ 2023) hy
  have h1 : y ≠ 2021 := by omega
  have h2 : y ≠ 2022 := by omega
  simp [ordinaryMonth, started, hc, derogationApplies, h1, h2, Column.dueMonth]

/-! ## Dissemination and quality -/

/-- Art. 3a. For data transmitted under Art. 3, Eurostat must disseminate online for free.
    Assess only these two requirements, subject to Regulations 1367/2006 and 223/2009
    (including confidentiality). This is not a permission to release protected data. -/
def disseminationTermsMet (online : Bool) (fee : Nat) : Bool := online && fee == 0

/-- Art. 3b(2). The applicable assessment criteria are those of Regulation 223/2009,
    Art. 12(1), including accessibility and clarity as separate criteria. -/
def missingCriteria (assessed : List EuropeanStatistics.QualityCriterion) :
    List EuropeanStatistics.QualityCriterion :=
  EuropeanStatistics.QualityCriterion.all.filter fun c => !assessed.contains c

/-- Art. 3b(3) and Implementing Regulation 2025/1542, Art. 1(1). Reference years
    ending in 3 and 8 starting with 2023, paired with the five-year reporting deadlines. -/
def qualityCycle (k : Nat) : Nat × Date := (2023 + 5*k, ⟨2025 + 5*k, 12, 31⟩)

/-- Art. 3b(3)-(4), Implementing Regulation 2025/1542, Arts. 1-2. One report for
    the whole programme, via the ESS standard. This checks scope, channel and timing. -/
def reportInOrder (k referenceYear reports : Nat) (wholeProgramme ess : Bool)
    (sent : Date) : Bool :=
  referenceYear == (qualityCycle k).1 && reports == 1 && wholeProgramme && ess &&
    sent ≤ (qualityCycle k).2

/-- Art. 3b(3). A quality report is due in the same year as regional data for
    its reference year, but after their September transmission. -/
theorem quality_after_regional (k : Nat) :
    Column.regional.slot (qualityCycle k).1 + 3 =
      12 * (qualityCycle k).2.year + (qualityCycle k).2.month := by
  simp only [Column.slot, Column.dueMonth, RefPeriod.lastDay, qualityCycle]
  omega

/-- Art. 3b(5)-(6). Information or changes substantially affecting data quality must be
    reported without delay even without a request. Necessary clarifications must also
    be given without delay upon a duly justified request from Eurostat. -/
def informationDuties (materialInformationOrChange justifiedRequest clarificationNeeded : Bool) :
    Bool × Bool := (materialInformationOrChange, justifiedRequest && clarificationNeeded)

/-! ## Delegation and implementing measures -/

/-- Art. 2(2) and Art. 3(3). Findings on the draft delegated act. Justification
    includes expert input and cost-effectiveness analysis where appropriate. -/
structure Amendment where
  justified : Bool
  significantBurdenOnStates : Bool
  significantBurdenOnRespondents : Bool
  specifiesAndImproves : Bool
  harmonisesInterpretation : Bool
  ensuresInternationalComparability : Bool
  changesConcepts : Bool
  extraESSResources : Bool
  deriving Repr

/-- Art. 3(3). Conditions on changing the list of Annex II variables. -/
def Amendment.variablesAllowed (a : Amendment) : Bool :=
  a.justified && !a.significantBurdenOnStates && !a.significantBurdenOnRespondents

/-- Art. 2(2). Additional limits for amendments of the Annex I methodology. -/
def Amendment.methodAllowed (a : Amendment) : Bool :=
  a.variablesAllowed && a.specifiesAndImproves &&
    (a.harmonisesInterpretation || a.ensuresInternationalComparability) &&
    !a.changesConcepts && !a.extraESSResources

/-- Art. 2(2) and Art. 3(3). A significant additional burden on respondents
    independently bars either kind of delegated amendment. -/
theorem burden_bars_both (a : Amendment) (h : a.significantBurdenOnRespondents = true) :
    a.methodAllowed = false ∧ a.variablesAllowed = false := by
  simp [Amendment.methodAllowed, Amendment.variablesAllowed, h]

/-- Art. 4(2). Five-year terms from 10 January 2014, assuming tacit extension.
    Use the anniversary as the end for the nine-month report and three-month opposition. -/
def delegationTerm (k : Nat) : Date × Date × Date :=
  let start : Date := ⟨2014 + 5*k, 1, 10⟩
  (start, start.addMonths 51, start.addMonths 57)

/-- Art. 4(5). Ordinary and extended scrutiny after simultaneous notification.
    Either institution can trigger the extension. Apply Regulation 1182/71 to the period. -/
def objectionEnd (holidays : List Date) (notification : Date) (epExtends councilExtends : Bool) :
    Date :=
  Reg1182_71.periodEndDate holidays notification
    (.months (if epExtends || councilExtends then 4 else 2))

/-- Art. 4(5). Both institutions may clear scrutiny early. An objection by either
    during the applicable period defeats the condition for entry into force. -/
def scrutinyCleared (periodExpired epWaived councilWaived epObjected councilObjected : Bool) :
    Bool :=
  !epObjected && !councilObjected && (periodExpired || (epWaived && councilWaived))

/-- Art. 4a(1)-(2), Art. 3b(4) and Art. 4b(1). The European Statistical System Committee
    uses the examination procedure of Art. 5 of Regulation 182/2011 for quality-report
    rules and REAA derogations. Assume a full committee ballot on statistical measures. -/
def essCommitteeOutcome (votes : Ballot) : Comitology.Outcome :=
  Comitology.examinationOutcome {} votes

/-- Art. 5. Twentieth day after publication (OJ L 33, 5 February 2004). -/
def entryIntoForce : Date :=
  OfficialJournal.entryIntoForce ⟨2004, 2, 5⟩ (some .twentiethDay)

/-! ## Methodology, quality, delegation and derogations completed (Arts. 2, 3b, 4 and 4b) -/

/-- Art. 2(1): the EAA methodology is that of Annex I (Annex data; the accounting rules used are
    in `Accounts`). Art. 2(2): a delegated act may only specify and improve Annex I for a
    harmonised interpretation or international comparability, without changing its concepts,
    needing additional resources or imposing a significant burden. -/
def methodologyActAllowed (specifiesOrImproves conceptsUnchanged noExtraResources
    noSignificantBurden justified : Bool) : Bool :=
  specifiesOrImproves && conceptsUnchanged && noExtraResources && noSignificantBurden && justified

/-- Art. 3b(1): Member States take the measures needed for the quality of data and metadata. -/
def qualityMeasuresTaken (dataQuality metadataQuality : Bool) : Bool :=
  dataQuality && metadataQuality

/-- Art. 3b(3): quality reports by 31 December 2025 and every five years thereafter. -/
def qualityReportDue (n : Nat) : Date := ⟨2025 + 5 * n, 12, 31⟩

theorem second_quality_report : qualityReportDue 1 = ⟨2030, 12, 31⟩ := rfl

/-- Art. 4(2): the extension is tacit unless either institution opposes it no later than three
    months before the end of the term (the third component of `delegationTerm`). -/
def termExtended (k : Nat) (opposition : Option Date) : Bool :=
  match opposition with
  | none => true
  | some d => !decide (d ≤ (delegationTerm k).2.2)

/-- Art. 4(3): revocation takes effect the day after publication of the decision, or a later
    date it specifies, without affecting delegated acts already in force. -/
def revocationEffective (published : Date) (later : Option Date) : Date :=
  match later with
  | some d => if published.addDays 1 ≤ d then d else published.addDays 1
  | none => published.addDays 1

/-- Art. 4(4): notification of a delegated act to Parliament and Council is simultaneous. -/
def notificationSimultaneous (toParliament toCouncil : Date) : Bool := toParliament == toCouncil

/-- Art. 4b(3): Union financial contributions to national statistical authorities may cover the
    costs where setting up REAA requires major adaptations. -/
def contributionEligible (majorAdaptationsForREAA : Bool) : Bool := majorAdaptationsForREAA

end EuLaw.Statistics.AgriculturalAccounts
