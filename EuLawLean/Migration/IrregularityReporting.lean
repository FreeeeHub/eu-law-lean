import EuLawLean.Time.Reg1182_71

/-!
# Reporting of irregularities: Commission Implementing Regulation (EU) 2015/1977

Source: Commission Implementing Regulation (EU) 2015/1977 of 8 July 2015 setting out the
frequency and the format of the reporting of irregularities concerning the Asylum, Migration
and Integration Fund and the instrument for financial support for police cooperation,
preventing and combating crime, and crisis management, under Regulation (EU) No 514/2014, OJ
L 293, 10.11.2015, p. 29, ELI <http://data.europa.eu/eli/reg_impl/2015/1977/oj>, original text
32015R1977 (never consolidated), retrieved from CELLAR.

Checked figures and rules:
* Art. 1: frequency and format of the reporting under Regulation 514/2014 Art. 5(2).
* Art. 2(1): within two months after the end of each quarter, the initial report on
  irregularities. Art. 2(2): the follow-up report as soon as possible. Art. 2(3): immediate
  report where an irregularity may have repercussions outside the reporting Member State.
* Art. 3: the reports are sent electronically through the Irregularity Management System.
* Art. 4: amounts in euro, conversion under Regulation 514/2014 Art. 43, or the most recent
  monthly accounting rate where expenditure is not registered.
* Art. 5: entry into force on the day following publication (OJ, 10 November 2015, so
  11 November 2015).

Assumptions:
- The end of each quarter is an input date.
- The exchange rate is an input.

Not modelled: the content of the report (Regulation 2015/1973 Arts. 3 and 4) and the security
requirements of the system.
-/

namespace EuLaw.Migration.IrregularityReporting

open EuLaw.Time EuLaw.Time.Reg1182_71

/-- Art. 2: the three kinds of report. -/
inductive ReportKind where
  /-- (1): the initial quarterly report. -/
  | initial
  /-- (2): the follow-up report. -/
  | followUp
  /-- (3): the immediate report of a cross-border irregularity. -/
  | immediate
  deriving DecidableEq, Repr

/-- Art. 2(1): the initial report is due within two months after the quarter. -/
def initialDeadline (hol : List Date) (quarterEnd : Date) : Nat :=
  periodEnd hol quarterEnd (.months 2)

/-- Art. 2(1): the initial deadline is at least two months after the quarter. -/
theorem initialDeadline_ge (hol : List Date) (q : Date) :
    (q.addMonths 2).toDays ≤ initialDeadline hol q := by
  unfold initialDeadline
  exact lastDay_le_periodEnd hol q (.months 2)

/-- Art. 2(3): an irregularity with possible repercussions outside the territory is reported
    immediately. -/
def immediateReport (repercussionOutside : Bool) : Bool :=
  repercussionOutside

/-- Art. 2(3): a cross-border irregularity is reported immediately. -/
theorem immediate_if_cross_border : immediateReport true = true := rfl

/-- Art. 2(3): a purely national irregularity follows the quarterly route. -/
theorem not_immediate_if_national : immediateReport false = false := rfl

/-- Art. 3: the report is sent electronically through the Irregularity Management System. -/
def reportingMeans (electronic ims : Bool) : Bool :=
  electronic && ims

/-- Art. 3: a paper report is not allowed. -/
theorem no_paper_report (i : Bool) : reportingMeans false i = false := rfl

/-- Art. 3: the IMS electronic route is allowed. -/
theorem ims_report : reportingMeans true true = true := rfl

/-- Art. 4: amounts are denominated in euro. -/
def inEuro (currency : String) : Bool :=
  currency == "EUR"

/-- Art. 4: a national currency is not euro. -/
theorem not_national_currency : inEuro "CHF" = false := rfl

/-- Art. 4(2): conversion at the Art. 43 rate, or the latest monthly accounting rate where the
    expenditure is not registered. -/
def conversionRate (registered : Bool) (art43Rate monthlyRate : Nat) : Nat :=
  if registered then art43Rate else monthlyRate

/-- Art. 4(2): unregistered expenditure uses the monthly accounting rate. -/
theorem unregistered_monthly : conversionRate false 10 11 = 11 := rfl

/-- Art. 4(2): registered expenditure uses the Art. 43 rate. -/
theorem registered_art43 : conversionRate true 10 11 = 10 := rfl

/-! ## Entry into force (Art. 5) -/

/-- OJ publication on 10 November 2015. -/
def published : Date := ⟨2015, 11, 10⟩

/-- Art. 5: entry into force on the day following publication. -/
def entryIntoForce : Date := published.addDays 1

/-- Art. 5: 11 November 2015. -/
theorem entryIntoForce_eq : entryIntoForce = ⟨2015, 11, 11⟩ := by decide

end EuLaw.Migration.IrregularityReporting
