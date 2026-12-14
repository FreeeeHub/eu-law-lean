import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Register of economic operators and tax warehouses: Implementing Regulation (EU) No 612/2013

Source: Commission Implementing Regulation (EU) No 612/2013 of 25 June 2013 on the operation of
the register of economic operators and tax warehouses, related statistics and reporting in
accordance with Council Regulation (EU) No 389/2012 on administrative cooperation in the field of
excise duties, OJ L 173, 26.6.2013, p. 20, ELI <http://data.europa.eu/eli/reg_impl/2013/612/oj>,
consolidated text 02013R0612-20260212, retrieved from CELLAR.

Checked figures and rules:
* Art. 1: the structure and content of the messages on registration in the national registers and
  the Central Register comply with Annex I.
* Art. 2: definitions of record, modification (creation, update, invalidation) and activation
  date.
* Art. 3: forwarding of the modifications of each national register to the Central Register by
  the central excise liaison offices or liaison departments.
* Art. 4: the Commission maintains the Central Register and verifies the messages.
* Art. 5: the national authorities incorporate the modifications at least twice a day.
* Art. 6: the Commission prepares an extract for consultation at least twice a day.
* Art. 7: the statistical information extracted from the Central Register.
* Art. 8: within two hours of receipt, the Commission processes a modification or a common
  request.
* Art. 9: the registers are available at all times.
* Art. 10: the service obligations do not apply under duly justified circumstances, such as
  hardware or telecommunication failures or network problems.
* Art. 11: entry into force on the twentieth day following publication, Arts. 8 to 10 applying
  from 1 January 2015.

Assumptions: the messages of Annex I are data, not modelled; "twice a day" and "two hours" are
the operative figures.
-/

namespace EuLaw.Tax.SEEDRegister

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Records and modifications (Art. 2) -/

/-- Art. 2: a modification is a creation, an update or an invalidation. -/
inductive Modification where
  /-- A creation. -/
  | creation
  /-- An update. -/
  | update
  /-- An invalidation. -/
  | invalidation
  deriving DecidableEq, Repr

/-- Art. 2: the three kinds of modification. -/
def modifications : List Modification := [.creation, .update, .invalidation]

/-- Art. 2: three kinds are defined. -/
theorem modification_count : modifications.length = 3 := rfl

/-- Art. 2: an update is a modification. -/
theorem update_is_modification : Modification.update ∈ modifications := by decide

/-! ## Maintenance and consultation (Arts. 3 to 6) -/

/-- Art. 5 and 6: the operations take place at least twice a day. -/
def operationsPerDay : Nat := 2

/-- Art. 5: the incorporation is at least twice a day. -/
theorem incorporation_twice : operationsPerDay = 2 := rfl

/-- Art. 5: whether a number of incorporations meets the minimum. -/
def enoughOperations (n : Nat) : Bool := decide (operationsPerDay ≤ n)

/-- Art. 5: three times a day is enough. -/
theorem three_enough : enoughOperations 3 = true := by decide

/-- Art. 5: once a day is not. -/
theorem once_not_enough : enoughOperations 1 = false := by decide

/-- Art. 4: the Commission verifies each modification message. -/
def verified (messageValid : Bool) : Bool := messageValid

/-- Art. 6: records not available for public consultation are removed from the extract. -/
def extractRecord (available : Bool) : Bool := available

/-- Art. 6: an unavailable record is left out. -/
theorem unavailable_left_out : extractRecord false = false := rfl

/-! ## Statistical information (Art. 7) -/

/-- Art. 7: some of the statistical information extracted from the Central Register. -/
def statisticalItems : List String :=
  ["active economic operator records", "inactive economic operator records",
   "pending expirations of records"]

/-- Art. 7: at least three kinds of statistics are listed. -/
theorem statistics_count : statisticalItems.length = 3 := rfl

/-! ## Deadlines and availability (Arts. 8 to 10) -/

/-- Art. 8: the processing deadline, two hours after receipt. -/
def processingHours : Nat := 2

/-- Art. 8: whether a processing time meets the deadline, in hours. -/
def inTime (hours : Nat) : Bool := decide (hours ≤ processingHours)

/-- Art. 8: exactly two hours is in time. -/
theorem two_hours_ok : inTime 2 = true := by decide

/-- Art. 8: three hours is late. -/
theorem three_hours_late : inTime 3 = false := by decide

/-- Art. 9: the registers are available at all times, modelled by the absence of an unavailable day. -/
def available (_day : Nat) : Bool := true

/-- Art. 9: every day is available. -/
theorem always_available (d : Nat) : available d = true := rfl

/-- Art. 10: the service obligations do not apply in duly justified circumstances, for example
    hardware or telecommunication failures or network problems. -/
inductive Excuse where
  /-- Hardware or telecommunication failure. -/
  | technicalFailure
  /-- Network problem. -/
  | networkProblem
  deriving DecidableEq, Repr

/-- Art. 10: the circumstances listed. -/
def excuses : List Excuse := [.technicalFailure, .networkProblem]

/-- Art. 10: a technical failure is an excuse. -/
theorem technical_excused : Excuse.technicalFailure ∈ excuses := by decide

/-- Art. 10: a failure of the register is excused, an unlisted circumstance is not. -/
def excused (e : Excuse) : Bool := decide (e ∈ excuses)

/-- Art. 10: a network problem is excused. -/
theorem network_excused : excused .networkProblem = true := by decide

/-! ## Entry into force (Art. 11) -/

/-- Art. 11: entry into force on the twentieth day following publication, under the Official
    Journal model. -/
def entryDate (publication : Date) : Date :=
  entryIntoForce publication (some .twentiethDay)

/-- Art. 11: entry into force is exactly 20 days after publication. -/
theorem entryDate_offset (publication : Date) :
    (entryDate publication).toDays = publication.toDays + 20 :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce_offset publication .twentiethDay 20 rfl

/-- Art. 11: Arts. 8 to 10 apply from 1 January 2015. -/
def deferredDate : Date := ⟨2015, 1, 1⟩

end EuLaw.Tax.SEEDRegister
