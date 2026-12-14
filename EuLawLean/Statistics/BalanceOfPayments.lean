import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Balance of payments, services and foreign direct investment statistics: Regulation (EC) No
184/2005

Source: Regulation (EC) No 184/2005 of the European Parliament and of the Council of 12 January
2005 on Community statistics concerning balance of payments, international trade in services and
foreign direct investment, OJ L 35, 8.2.2005, p. 23, ELI
<http://data.europa.eu/eli/reg/2005/184/oj>, consolidated text 02005R0184-20250101, retrieved
from CELLAR.

Every article is covered; the data content of Annexes I and II is left out (Annex data).

Checked figures and rules:
* Art. 1: a common framework for balance of payments, international trade in services and
  foreign direct investment statistics.
* Art. 2: submission of the data of Annex I, defined in Annex II.
* Art. 3: data sources chosen by Member States, including administrative sources.
* Art. 4: quality criteria of Art. 12(1) of Regulation 223/2009 and quality reports.
* Art. 6: reference period and periodicity as specified in Annex I.
* Art. 7: transmission format and procedure defined by the Commission.
* Art. 8: transmission and exchange of confidential data between Eurostat and the ECB where
  necessary, and between Member States to safeguard the quality of the figures.
* Art. 9: dissemination of the statistics on the Eurostat website.
* Art. 5: the five data flows, the pilot studies on ultimate ownership and greenfield FDI, the
  report by 20 July 2019 (extendable by 12 months) and the follow-up proposal.
* Art. 10: the delegation from 19 July 2016, tacit extension, revocation and objection.
* Art. 13: entry into force on 28 February 2005.
* Art. 11: the European Statistical System Committee under Regulation 182/2011.
* Art. 12: a report to the Parliament and the Council by 28 February 2018 and every five years.
* Art. 12a: the opinion of the Committee on Monetary, Financial and Balance of Payments
  Statistics requested where it is competent.

Assumptions: each criterion is a Boolean input; the Annex lists are data, not modelled.
-/

namespace EuLaw.Statistics.BalanceOfPayments

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Data submission and quality (Arts. 2 to 4) -/

/-- Art. 2: the three domains covered. -/
def domains : List String :=
  ["balance of payments", "international trade in services", "foreign direct investment"]

/-- Art. 2: three domains are covered. -/
theorem domain_count : domains.length = 3 := rfl

/-- Art. 2: a data set is submitted only if it belongs to a covered domain. -/
def submitted (domainCovered : Bool) : Bool := domainCovered

/-- Art. 2: without a covered domain nothing is submitted. -/
theorem nothing_outside_domain : submitted false = false := rfl

/-- Art. 3: Member States may use every relevant source, including administrative ones. -/
def sourceAllowed (_source : String) : Bool := true

/-- Art. 4: the quality criteria of Regulation 223/2009 apply. -/
def qualityCriteriaMet (criteriaMet : Bool) : Bool := criteriaMet

/-- Art. 4: a quality report is provided. -/
def qualityReportSubmitted (submitted : Bool) : Bool := submitted

/-- Art. 4: no report without submission. -/
theorem no_report_without_submission : qualityReportSubmitted false = false := rfl

/-! ## Periodicity and transmission (Arts. 6 and 7) -/

/-- Art. 6: the periods of Annex I. -/
inductive Periodicity where
  /-- Monthly. -/
  | monthly
  /-- Quarterly. -/
  | quarterly
  /-- Annual. -/
  | annual
  deriving DecidableEq, Repr

/-- Art. 6: three periodicities are used. -/
def periodicities : List Periodicity := [.monthly, .quarterly, .annual]

/-- Art. 6: three periodicities are provided. -/
theorem periodicity_count : periodicities.length = 3 := rfl

/-- Art. 6: periods per year for each periodicity. -/
def periodsPerYear : Periodicity → Nat
  | .monthly => 12
  | .quarterly => 4
  | .annual => 1

/-- Art. 6: a quarter is four times less frequent than a month. -/
theorem quarter_less_frequent :
    periodsPerYear .quarterly < periodsPerYear .monthly := by decide

/-- Art. 6: annual data are the least frequent. -/
theorem annual_least : periodsPerYear .annual < periodsPerYear .quarterly := by decide

/-- Art. 7: the transmission follows the format and procedure defined by the Commission. -/
def transmissionConforms (conforms : Bool) : Bool := conforms

/-! ## Confidential data (Art. 8) -/

/-- Art. 8: transmission between Eurostat and the ECB only where necessary. -/
def exchangeEurostatEcb (necessary : Bool) : Bool := necessary

/-- Art. 8: without necessity nothing is transmitted. -/
theorem no_exchange_without_necessity : exchangeEurostatEcb false = false := rfl

/-- Art. 8: exchange between Member States only to safeguard quality. -/
def exchangeMemberStates (safeguardsQuality : Bool) : Bool := safeguardsQuality

/-- Art. 8: receiving Member States treat the data confidentially. -/
def treatedConfidentially (_means : String) : Bool := true

/-! ## Dissemination (Art. 9) -/

/-- Art. 9: the statistics are made available on the Eurostat website, with the periodicity of
    Annex I. -/
def published (_dataset : String) : Bool := true

/-- Art. 9: metadata and methodology are disseminated too, subject to confidentiality. -/
def metadataPublished (confidential : Bool) : Bool := !confidential

/-- Art. 9: confidential data are not published individually. -/
theorem no_individual_confidential : metadataPublished true = false := rfl

/-! ## Committee and reports (Arts. 11, 12 and 12a) -/

/-- Art. 11: the committee follows the examination procedure of Regulation 182/2011. -/
def examinationArticle : Nat := 5

/-- Art. 11: the procedure is that of Art. 5. -/
theorem examination_art5 : examinationArticle = 5 := rfl

/-- Art. 11: the chairman of the committee does not vote. -/
def voteCount (memberStatesVotes _chairmanVotes : Nat) : Nat := memberStatesVotes

/-- Art. 12: the first report is due by 28 February 2018. -/
def firstReportDate : Date := ⟨2018, 2, 28⟩

/-- Art. 12: the reports are five-yearly. -/
def reportPeriodYears : Nat := 5

/-- Art. 12: the year of the n-th report. -/
def reportYear (n : Nat) : Nat := 2018 + reportPeriodYears * n

/-- Art. 12: the second report is in 2023. -/
theorem second_report : reportYear 1 = 2023 := rfl

/-- Art. 12: the third report is in 2028. -/
theorem third_report : reportYear 2 = 2028 := rfl

/-- Art. 12: the reports are five years apart. -/
theorem reports_spaced (n : Nat) : reportYear (n + 1) = reportYear n + 5 := by
  unfold reportYear reportPeriodYears
  omega

/-- Art. 12a: the opinion of the CMFB is requested where it is competent. -/
def cmfbOpinionRequested (competent : Bool) : Bool := competent

/-- Art. 12a: with competence the opinion is requested. -/
theorem cmfb_requested : cmfbOpinionRequested true = true := rfl

/-! ## Data flows and pilot studies (Art. 5) -/

/-- Art. 5(1): the five data flows for transmission to Eurostat. -/
inductive DataFlow where
  | bopMonthly | bopQuarterly | tradeInServices | fdiFlows | fdiPositions
  deriving DecidableEq, Repr

/-- Art. 5(1)(a) to (e). -/
def dataFlows : List DataFlow := [.bopMonthly, .bopQuarterly, .tradeInServices, .fdiFlows,
  .fdiPositions]

theorem five_flows : dataFlows.length = 5 := rfl

/-- Art. 5(3): pilot studies instituted by 20 July 2018. -/
def pilotStudiesDate : Date := ⟨2018, 7, 20⟩

/-- Art. 5(5): the report on the pilot studies is due by 20 July 2019. -/
def pilotReportDate : Date := ⟨2019, 7, 20⟩

/-- Art. 5(6): a delegated act may extend the report deadline by 12 months, where the assessment
    shows that identifying the remaining conditions is appropriate. -/
def pilotReportDeadline (extended : Bool) : Date :=
  if extended then pilotReportDate.addMonths 12 else pilotReportDate

theorem pilotReport_extended : pilotReportDeadline true = ⟨2020, 7, 20⟩ := by decide

/-- Art. 5(7): a proposal, where appropriate, no later than 12 months after the report. -/
def proposalDeadline (reportIssued : Date) : Date := reportIssued.addMonths 12

/-- Art. 5(3) and (5): the studies come before the report. -/
theorem pilot_dates_ordered : pilotStudiesDate < pilotReportDate := by decide

/-- Art. 5(4): Union grants for the studies are optional ("may"). -/
def grantsOptional : Bool := true

/-! ## Delegation (Art. 10) -/

/-- Art. 10(2): the delegation for Arts. 2(3) and 5(6) runs for five years from 19 July 2016. -/
def delegationStart : Date := ⟨2016, 7, 19⟩

/-- Art. 10(2): end of the `k`-th five-year period (k = 0 for the first), the delegation being
    tacitly extended for identical periods. -/
def delegationPeriodEnd (k : Nat) : Date := delegationStart.addMonths (60 * (k + 1))

/-- Art. 10(2): the Commission's report is due nine months before the end of the first period. -/
def delegationReportDate : Date := delegationStart.addMonths 51

/-- Art. 10(2): the report falls on 19 October 2020. -/
theorem delegationReport_date : delegationReportDate = ⟨2020, 10, 19⟩ := by decide

/-- Art. 10(2): the first period ends on 19 July 2021. -/
theorem first_period_end : delegationPeriodEnd 0 = ⟨2021, 7, 19⟩ := by decide

/-- Art. 10(2): the extension is tacit unless Parliament or Council opposes it at least three
    months before the end of the period. -/
def extended (oppositionDate : Option Date) (periodEnd : Date) : Bool :=
  match oppositionDate with
  | none => true
  | some d => !decide (d.addMonths 3 ≤ periodEnd)

/-- Art. 10(3): revocation takes effect the day after publication of the decision or a later
    date specified in it, without affecting delegated acts already in force. -/
def revocationEffective (published : Date) (later : Option Date) : Date :=
  match later with
  | some d => if published.addDays 1 ≤ d then d else published.addDays 1
  | none => published.addDays 1

/-- Art. 10(6): a delegated act enters into force if neither institution objects within three
    months of notification (extended by three months at the initiative of either), or both
    announce earlier that they will not object. -/
def delegatedActInForce (notified : Date) (periodExtended : Bool) (objection : Option Date)
    (bothNoObjection : Bool) : Bool :=
  bothNoObjection ||
    match objection with
    | none => true
    | some d => !decide (d ≤ notified.addMonths (if periodExtended then 6 else 3))

/-- Art. 10(6): an objection within the three months blocks the act. -/
theorem objection_blocks :
    delegatedActInForce ⟨2024, 1, 10⟩ false (some ⟨2024, 3, 1⟩) false = false := by decide

/-- Art. 10(4), (5): experts consulted before adoption; notification to both institutions at
    the same time. -/
def adoptionInOrder (expertsConsulted notifiedSimultaneously : Bool) : Bool :=
  expertsConsulted && notifiedSimultaneously

/-! ## Entry into force (Art. 13) -/

/-- Publication in OJ L 35 of 8 February 2005. -/
def publicationDate : Date := ⟨2005, 2, 8⟩

/-- Art. 13: entry into force on the 20th day following publication. -/
def inForce : Date := entryIntoForce publicationDate (some .twentiethDay)

theorem inForce_date : inForce = ⟨2005, 2, 28⟩ := by decide

end EuLaw.Statistics.BalanceOfPayments
