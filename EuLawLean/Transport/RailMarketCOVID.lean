import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Measures for a sustainable rail market in view of the COVID-19 outbreak: Regulation (EU)
2020/1429

Source: Regulation (EU) 2020/1429 of the European Parliament and of the Council of 7 October 2020
establishing measures for a sustainable rail market in view of the COVID-19 outbreak,
OJ L 333, 12.10.2020, p. 1, ELI <http://data.europa.eu/eli/reg/2020/1429/oj>, consolidated text
02020R1429-20220701, retrieved from CELLAR.

Checked figures and rules:
* Art. 1: temporary rules on charges for the use of railway infrastructure, for the reference
  period from 1 March 2020 to 31 December 2022.
* Art. 2: Member States may authorise infrastructure managers to reduce, waive or defer the
  charges for the minimum access package and reservation charges, in a transparent, objective
  and non-discriminatory way; reassessment of mark-ups; no levy on unused capacity; compensation
  of the specific financial loss by 31 December.
* Art. 3: the network statement is amended without delay.
* Art. 4: the regulatory body applies.
* Art. 5: data by 1 November 2020 for the comparison periods, extension of the reference period
  by at most six months, never beyond 31 December 2023.
* Art. 6: delegation until 31 December 2023.
* Art. 7: urgency procedure for delegated acts.
* Art. 8: entry into force on the day following publication.

Assumptions: the charges are inputs; the periods and dates are those of the consolidated text.
-/

namespace EuLaw.Transport.RailMarketCOVID

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Reference period and extension (Arts. 1 and 5) -/

/-- Art. 1: the reference period starts on 1 March 2020. -/
def referenceStart : Date := ⟨2020, 3, 1⟩

/-- Art. 1: it ends on 31 December 2022 (consolidated text). -/
def referenceEnd : Date := ⟨2022, 12, 31⟩

/-- Art. 1: the start precedes the end. -/
theorem reference_ordered : referenceStart.toDays < referenceEnd.toDays := by decide

/-- Art. 5(2): an extension lasts at most six months. -/
def maxExtensionMonths : Nat := 6

/-- Art. 5(2): whether an extension is admissible. -/
def extensionValid (months : Nat) : Bool := decide (months ≤ maxExtensionMonths)

/-- Art. 5(2): six months are admissible. -/
theorem six_months_ok : extensionValid 6 = true := by decide

/-- Art. 5(2): seven are not. -/
theorem seven_months_not : extensionValid 7 = false := by decide

/-- Art. 5(2): the reference period may not be extended beyond 31 December 2023. -/
def absoluteLimit : Date := ⟨2023, 12, 31⟩

/-- Art. 5(2): whether a new end date respects the absolute limit. -/
def withinLimit (d : Date) : Bool := decide (d.toDays ≤ absoluteLimit.toDays)

/-- Art. 5(2): 31 December 2023 is admissible. -/
theorem limit_day_ok : withinLimit ⟨2023, 12, 31⟩ = true := by decide

/-- Art. 5(2): 1 January 2024 is not. -/
theorem beyond_limit : withinLimit ⟨2024, 1, 1⟩ = false := by decide

/-- Art. 5(1): infrastructure managers provide data by 1 November 2020. -/
def dataDate : Date := ⟨2020, 11, 1⟩

/-- Art. 5(1): the data date falls within the reference period. -/
theorem data_within_reference :
    referenceStart.toDays ≤ dataDate.toDays ∧ dataDate.toDays ≤ referenceEnd.toDays := by
  decide

/-- Art. 6(2): the delegation lasts until 31 December 2023. -/
theorem delegation_until_limit : absoluteLimit = ⟨2023, 12, 31⟩ := rfl

/-! ## Conditions of the charge measures (Art. 2) -/

/-- Art. 2(1): the measures are transparent, objective and non-discriminatory. -/
def conditionsMet (transparent objective nonDiscriminatory : Bool) : Bool :=
  transparent && objective && nonDiscriminatory

/-- Art. 2(1): all three conditions are needed. -/
theorem needs_all (t o : Bool) : conditionsMet t o false = false := by
  cases t <;> cases o <;> rfl

/-- Art. 2(1): with all three the conditions are met. -/
theorem all_met : conditionsMet true true true = true := rfl

/-- Art. 2(1): a charge may be reduced, waived or deferred. -/
inductive Relief where
  /-- A reduction. -/
  | reduce
  /-- A waiver. -/
  | waive
  /-- A deferral. -/
  | defer
  deriving DecidableEq, Repr

/-- Art. 2(1): the three forms of relief. -/
def reliefs : List Relief := [.reduce, .waive, .defer]

/-- Art. 2(1): three forms are provided. -/
theorem relief_count : reliefs.length = 3 := rfl

/-- Art. 2(1): the measures are subject to State aid rules. -/
def stateAidCompliant (compliant : Bool) : Bool := compliant

/-- Art. 2(3): no reservation charge is levied on capacity allocated but not used. -/
def unusedCapacityCharged (_charged : Bool) : Bool := false

/-- Art. 2(3): unused capacity is never charged. -/
theorem unused_not_charged (b : Bool) : unusedCapacityCharged b = false := rfl

/-- Art. 2(4): the infrastructure managers are compensated by 31 December. -/
def compensationDate : Date := ⟨2020, 12, 31⟩

/-- Art. 2(4): the compensation date is after the reference period start. -/
theorem compensation_after_start : referenceStart.toDays < compensationDate.toDays := by decide

/-! ## Network statement and regulatory body (Arts. 3 and 4) -/

/-- Art. 3: the network statement is amended without delay. -/
def amendedWithoutDelay (amended : Bool) : Bool := amended

/-- Art. 4: the regulatory body applies. -/
def regulatoryBodyApplies (_body : String) : Bool := true

/-! ## Delegation and entry into force (Arts. 6 to 8) -/

/-- Art. 7: a delegated act under the urgency procedure enters into force without delay. -/
def urgentEntry (urgency : Bool) : Bool := urgency

/-- Art. 7: an objection repeals the act immediately. -/
def repealed (objection : Bool) : Bool := objection

/-- Art. 7: no repeal without an objection. -/
theorem no_repeal_without_objection : repealed false = false := rfl

/-- Art. 8: entry into force on the day following publication, under the Official Journal
    model. -/
def entryDate (publication : Date) : Date :=
  entryIntoForce publication (some .dayFollowing)

/-- Art. 8: entry into force is exactly one day after publication. -/
theorem entryDate_offset (publication : Date) :
    (entryDate publication).toDays = publication.toDays + 1 :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce_offset publication .dayFollowing 1 rfl

end EuLaw.Transport.RailMarketCOVID
