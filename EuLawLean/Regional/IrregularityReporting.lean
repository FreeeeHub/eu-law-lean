import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal

/-!
# Reporting of irregularities in the shared management funds: Implementing Regulation (EU)
2015/1974

Source: Commission Implementing Regulation (EU) 2015/1974 of 8 July 2015 setting out the
frequency and the format of the reporting of irregularities concerning the European Regional
Development Fund, the European Social Fund, the Cohesion Fund and the European Maritime and
Fisheries Fund, OJ L 293, 10.11.2015, p. 20, ELI
<http://data.europa.eu/eli/reg_impl/2015/1974/oj>, original text 32015R1974 (never consolidated),
retrieved from CELLAR.

Checked figures and rules:
* Art. 1: the frequency and format of the reporting under Art. 122(2), sixth subparagraph, of
  Regulation 1303/2013.
* Art. 2(1): within two months following the end of each quarter, the initial report on
  irregularities under Art. 3 of Delegated Regulation 2015/1970.
* Art. 2(2): the follow-up report under Art. 4 of that Delegated Regulation as soon as possible.
* Art. 2(3): immediate report of irregularities possibly having repercussions outside the
  territory, indicating the other Member States concerned.
* Art. 3: electronic transmission through the Irregularity Management System (IMS).
* Art. 4: amounts in euro, conversion under Art. 133 of Regulation 1303/2013 or Art. 28 of
  Regulation 1299/2013, and the most recent monthly rate where the expenditure is not yet
  registered.
* Art. 5: entry into force on the day following publication.

Assumptions:
* The precise content of the IMS format is not modelled; the transmission channel is.
* Amounts and exchange rates are inputs.
-/

namespace EuLaw.Regional.IrregularityReporting

open EuLaw.Time EuLaw.Time.Reg1182_71 EuLaw.Institutions.OfficialJournal

/-! ## Frequency (Arts. 1 and 2) -/

/-- Art. 2(1): a quarter has three months. -/
def quarterMonths : Nat := 3

/-- Art. 2(1): four quarters a year. -/
def quartersPerYear : Nat := 4

/-- Art. 2(1): four quarters make a year. -/
theorem quarters_complete : quarterMonths * quartersPerYear = 12 := rfl

/-- Art. 2(1): the initial report is due within two months of the quarter's end. -/
def reportDelayMonths : Nat := 2

/-- Art. 2(1): the deadline for a quarter ending on a date, under Regulation 1182/71. -/
def reportDeadline (hol : List Date) (quarterEnd : Date) : Nat :=
  periodEnd hol quarterEnd (.months reportDelayMonths)

/-- Art. 2(1): the deadline is at least two months after the quarter's end. -/
theorem reportDeadline_ge (hol : List Date) (d : Date) :
    (d.addMonths 2).toDays ≤ reportDeadline hol d := by
  unfold reportDeadline reportDelayMonths
  exact lastDay_le_periodEnd hol d (.months 2)

/-- Art. 2(1): the end of the first quarter, 31 March. -/
def firstQuarterEnd (year : Nat) : Date := ⟨year, 3, 31⟩

/-- Art. 2(1): the end of the second quarter, 30 June. -/
def secondQuarterEnd (year : Nat) : Date := ⟨year, 6, 30⟩

/-- Art. 2(1): the second quarter ends after the first, in 2026. -/
theorem second_after_first : firstQuarterEnd 2026 < secondQuarterEnd 2026 := by decide

/-- Art. 2(2): the follow-up report is sent as soon as the information is available. -/
def followUpSent (informationAvailable : Bool) : Bool := informationAvailable

/-- Art. 2(2): without information no follow-up is due. -/
theorem no_follow_up_without_information : followUpSent false = false := rfl

/-- Art. 2(3): a cross-border irregularity is reported immediately. -/
def immediateReport (possibleRepercussionsAbroad : Bool) : Bool := possibleRepercussionsAbroad

/-- Art. 2(3): with possible repercussions abroad the report is immediate. -/
theorem immediate_if_abroad : immediateReport true = true := rfl

/-- Art. 2(3): the other Member States concerned are indicated. -/
def indicateOthers (_others : List String) : Bool := true

/-! ## Format (Art. 3) -/

/-- Art. 3: transmission is electronic through the IMS. -/
def viaIMS (system : String) : Bool := system == "IMS"

/-- Art. 3: the IMS is accepted. -/
theorem ims_accepted : viaIMS "IMS" = true := rfl

/-- Art. 3: another channel is not the one prescribed. -/
theorem other_channel_refused : viaIMS "paper" = false := rfl

/-! ## Euro (Art. 4) -/

/-- Art. 4(1): amounts are in euro. -/
def inEuro (currency : String) : Bool := currency == "EUR"

/-- Art. 4(1): euro is accepted. -/
theorem euro_accepted : inEuro "EUR" = true := rfl

/-- Art. 4(1): a national currency is not. -/
theorem national_currency_refused : inEuro "DEM" = false := rfl

/-- Art. 4(2): the conversion uses the most recent monthly rate where the expenditure is not
    registered. -/
def monthlyRate (registered : Bool) (registeredRate latestMonthly : Nat) : Nat :=
  if registered then registeredRate else latestMonthly

/-- Art. 4(2): an unregistered expenditure uses the latest monthly rate. -/
theorem unregistered_uses_monthly : monthlyRate false 10 12 = 12 := rfl

/-- Art. 4(2): a registered expenditure uses the accounting rate. -/
theorem registered_uses_accounting : monthlyRate true 10 12 = 10 := rfl

/-! ## Entry into force (Art. 5) -/

/-- Art. 5: entry into force on the day following publication, under the Official Journal
    model. -/
def entryDate (publication : Date) : Date :=
  entryIntoForce publication (some .dayFollowing)

/-- Art. 5: entry into force is exactly one day after publication. -/
theorem entryDate_offset (publication : Date) :
    (entryDate publication).toDays = publication.toDays + 1 :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce_offset publication .dayFollowing 1 rfl

end EuLaw.Regional.IrregularityReporting
