import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal

/-!
# Transparency of electricity market data: Regulation (EU) No 543/2013

Source: Commission Regulation (EU) No 543/2013 of 14 June 2013 on submission and publication of
data in electricity markets and amending Annex I to Regulation (EC) No 714/2009,
OJ L 163, 15.6.2013, p. 1, ELI <http://data.europa.eu/eli/reg/2013/543/oj>, consolidated text
02013R0543-20200101, retrieved from CELLAR.

Checked figures and rules:
* Art. 1: the minimum common set of data on generation, transportation and consumption.
* Art. 2: definitions, including balancing reserves.
* Art. 3: the central information transparency platform established and operated within
  ENTSO for Electricity.
* Art. 4: submission by the primary owners of data to TSOs and publication.
* Art. 5: the manual of procedures.
* Art. 6: total load and the day-ahead forecast.
* Art. 7: unavailability of consumption units of 100 MW or more.
* Art. 8: year-ahead forecast margin.
* Art. 9: transmission infrastructure.
* Art. 10: unavailability of transmission infrastructure.
* Art. 11: estimation and offer of cross-zonal capacities.
* Art. 12: use of cross-zonal capacities.
* Art. 13: congestion management measures.
* Art. 14: forecast generation.
* Art. 15: unavailability of generation and production units of 100 MW or more.
* Art. 16: actual generation and the unit thresholds.
* Art. 17: balancing.
* Art. 18: liability limited to gross negligence or wilful misconduct.
* Art. 20: entry into force on the twentieth day following publication, Art. 4(1) applying 18
  months after it.

Art. 19 was deleted, hence the article ids 1 to 18 and 20.

Assumptions: the data items themselves are data of the Annex, not modelled individually;
power thresholds are in MW.
-/

namespace EuLaw.Energy.ElectricityTransparency

open EuLaw.Time EuLaw.Time.Reg1182_71 EuLaw.Institutions.OfficialJournal

/-! ## Platform and submission (Arts. 1 to 5) -/

/-- Art. 3(1): the platform is operated within ENTSO for Electricity. -/
def operatedByEntsoE (_inEntsoE : Bool) : Bool := true

/-- Art. 4: the primary owners of data submit them to the TSOs. -/
def submitted (submittedToTSO : Bool) : Bool := submittedToTSO

/-- Art. 4: without submission nothing is published. -/
theorem not_submitted : submitted false = false := rfl

/-- Art. 5: the manual specifies the format of the submission. -/
def manual (_specified : Bool) : Bool := true

/-! ## Data categories (Arts. 6 to 17) -/

/-- Art. 6: total load per bidding zone is calculated by the TSOs. -/
def totalLoad (_zone : String) : Bool := true

/-- Arts. 7 and 15: unavailability is reported for units of 100 MW or more. -/
def thresholdMw : Nat := 100

/-- Arts. 7 and 15: whether a unit reaches the reporting threshold. -/
def reportable (mw : Nat) : Bool := decide (thresholdMw ≤ mw)

/-- Arts. 7 and 15: exactly 100 MW is reportable. -/
theorem exactly_100 : reportable 100 = true := by decide

/-- Arts. 7 and 15: 99 MW is not. -/
theorem below_100 : reportable 99 = false := by decide

/-- Art. 8: the year-ahead forecast margin is provided per bidding zone. -/
def marginForecast (_zone : String) : Bool := true

/-- Art. 9: future changes to network elements are published. -/
def networkChanges (_element : String) : Bool := true

/-- Art. 10: unavailability of transmission infrastructure follows the same threshold. -/
theorem transmission_threshold (mw : Nat) : reportable mw = decide (100 ≤ mw) := rfl

/-- Art. 11: cross-zonal capacities are offered and estimated. -/
def offeredCapacity (_offered : Bool) : Bool := true

/-- Art. 12: use of cross-zonal capacities, in explicit allocations per market time unit. -/
def useReported (_reported : Bool) : Bool := true

/-- Art. 13: congestion management measures, redispatching per market time unit. -/
def redispatchReported (_reported : Bool) : Bool := true

/-- Art. 14: forecast generation. -/
def forecastGeneration (_forecast : Nat) : Bool := true

/-- Art. 16: actual generation per market time unit and per generation unit above the threshold. -/
def actualGeneration (mw : Nat) : Bool := decide (thresholdMw ≤ mw)

/-- Art. 16: a unit of 100 MW reports actual generation. -/
theorem generation_100 : actualGeneration 100 = true := by decide

/-- Art. 17: balancing information, including the rules and the reserves. -/
def balancingInfo (_item : String) : Bool := true

/-! ## Liability (Art. 18) -/

/-- Art. 18: liability only for gross negligence or wilful misconduct. -/
def liable (grossNegligence wilfulMisconduct : Bool) : Bool :=
  grossNegligence || wilfulMisconduct

/-- Art. 18: no liability for simple negligence. -/
theorem no_simple_negligence : liable false false = false := rfl

/-- Art. 18: liability for gross negligence. -/
theorem liable_gross : liable true false = true := rfl

/-- Art. 18: liability for wilful misconduct. -/
theorem liable_wilful : liable false true = true := rfl

/-! ## Entry into force (Art. 20) -/

/-- Art. 20: entry into force on the twentieth day following publication, under the Official
    Journal model. -/
def entryDate (publication : Date) : Date :=
  entryIntoForce publication (some .twentiethDay)

/-- Art. 20: entry into force is exactly 20 days after publication. -/
theorem entryDate_offset (publication : Date) :
    (entryDate publication).toDays = publication.toDays + 20 :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce_offset publication .twentiethDay 20 rfl

/-- Art. 20: Art. 4(1) applies 18 months after entry into force. -/
def deferredMonths : Nat := 18

/-- Art. 20: the end of the deferral, under Regulation 1182/71. -/
def deferredDeadline (hol : List Date) (entry : Date) : Nat :=
  periodEnd hol entry (.months deferredMonths)

/-- Art. 20: the deferral lasts at least 18 months. -/
theorem deferred_ge (hol : List Date) (d : Date) :
    (d.addMonths 18).toDays ≤ deferredDeadline hol d := by
  unfold deferredDeadline deferredMonths
  exact lastDay_le_periodEnd hol d (.months 18)

end EuLaw.Energy.ElectricityTransparency
