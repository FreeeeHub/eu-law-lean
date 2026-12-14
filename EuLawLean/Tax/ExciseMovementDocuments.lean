import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Structure and content of excise movement documents: Delegated Regulation (EU) 2022/1636

Source: Commission Delegated Regulation (EU) 2022/1636 of 5 July 2022 supplementing Council
Directive (EU) 2020/262 by establishing the structure and content of the documents exchanged in
the context of the movement of excise goods under suspension of excise duty, OJ L 247,
23.9.2022, p. 2, ELI <http://data.europa.eu/eli/reg_del/2022/1636/oj>, consolidated text
02022R1636-20260212, retrieved from CELLAR.

Checked figures and rules:
* Art. 1: the common partial loss threshold for manufactured tobacco is 0 %.
* Art. 2: the messages comply with Annex I, with the codes of Annex II.
* Arts. 3 to 8: the draft and electronic administrative documents, the simplified ones,
  cancellation, change of destination, export under suspension, splitting of energy products,
  and the end of the movement, each with the corresponding Tables of Annex I.
* Art. 6a: messages on excise goods exported under suspension.
* Art. 9: fallback documents, their data elements, and the titles of the fallback report of
  receipt, report of export and export declaration invalidation notification.
* Art. 10: Regulations 3649/92 and 684/2009 repealed with effect from 13 February 2023, the
  former still applying until 31 December 2023 to movements initiated before that date.
* Art. 11: entry into force on the twentieth day following publication, application from
  13 February 2023.

Assumptions: the Annex I tables are data, not modelled; the message-to-table correspondence is
modelled by its numbers.
-/

namespace EuLaw.Tax.ExciseMovementDocuments

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Loss threshold (Art. 1) -/

/-- Art. 1: the common partial loss threshold for manufactured tobacco, 0 %. -/
def tobaccoLossThresholdBp : Nat := 0

/-- Art. 1: a loss is allowed only up to the threshold. -/
def lossAllowed (lossBp : Nat) : Bool := decide (lossBp ≤ tobaccoLossThresholdBp)

/-- Art. 1: no loss is allowed for manufactured tobacco. -/
theorem no_tobacco_loss : lossAllowed 1 = false := by decide

/-- Art. 1: a zero loss is allowed. -/
theorem zero_loss : lossAllowed 0 = true := by decide

/-! ## Messages and Annex I tables (Arts. 2 to 8 and 6a) -/

/-- The correspondence between a message and its Annex I table(s). -/
def tables : String → List Nat
  | "electronic administrative document" => [1]
  | "cancellation" => [2]
  | "change of destination" => [3, 4]
  | "splitting of energy products" => [4, 5]
  | "end of movement" => [6]
  | "export under suspension" => [7, 8]
  | _ => []

/-- The administrative document uses Table 1. -/
theorem ead_table : tables "electronic administrative document" = [1] := rfl

/-- Cancellation and the end of the movement use different tables. -/
theorem cancellation_differs :
    tables "cancellation" ≠ tables "end of movement" := by decide

/-- The change of destination and the splitting share Table 4. -/
theorem shared_table_4 :
    4 ∈ tables "change of destination" ∧ 4 ∈ tables "splitting of energy products" := by
  decide

/-- The eight tables of Annex I are used. -/
def usedTables : List Nat := [1, 2, 3, 4, 5, 6, 7, 8]

/-- Eight tables are referenced. -/
theorem table_count : usedTables.length = 8 := rfl

/-- Art. 2: a message table is one of the Annex I tables, checked by membership. -/
def tableValid (message : String) (n : Nat) : Bool :=
  decide (n ∈ tables message) && decide (n ∈ usedTables)

/-- Art. 2: the administrative document is valid with Table 1. -/
theorem ead_valid : tableValid "electronic administrative document" 1 = true := by decide

/-- Art. 2: it is not valid with Table 6. -/
theorem ead_invalid_6 : tableValid "electronic administrative document" 6 = false := by decide

/-! ## Fallback documents (Art. 9) -/

/-- Art. 9: the titles of the fallback documents. -/
def fallbackTitles : List String :=
  ["Fallback report of receipt for movements of excise goods",
   "Fallback report of export for movements of excise goods under suspension of excise duty",
   "Fallback export declaration invalidation notification to Member State Authorities of dispatch"]

/-- Art. 9: three titles are provided. -/
theorem fallback_title_count : fallbackTitles.length = 3 := rfl

/-- Art. 9: the fallback documents contain the data elements of columns A and B of Table 1. -/
def fallbackColumns : List String := ["A", "B"]

/-- Art. 9: two columns are required. -/
theorem fallback_column_count : fallbackColumns.length = 2 := rfl

/-! ## Repeal and application (Arts. 10 and 11) -/

/-- Art. 10: the repealed Regulations. -/
def repealedRegulations : List String := ["3649/92", "684/2009"]

/-- Art. 10: two Regulations are repealed. -/
theorem repeal_count : repealedRegulations.length = 2 := rfl

/-- Art. 10: the repeal takes effect on 13 February 2023. -/
def repealEffective : Date := ⟨2023, 2, 13⟩

/-- Art. 10: Regulation 3649/92 applies until 31 December 2023 to earlier movements. -/
def oldRegimeEnd : Date := ⟨2023, 12, 31⟩

/-- Art. 10: the old regime ends after the repeal date. -/
theorem old_regime_later : repealEffective.toDays < oldRegimeEnd.toDays := by decide

/-- Art. 11: application from 13 February 2023. -/
def applicationDate : Date := ⟨2023, 2, 13⟩

/-- Art. 11: application coincides with the repeal. -/
theorem application_eq_repeal : applicationDate = repealEffective := rfl

/-- Art. 11: entry into force on the twentieth day following publication, under the Official
    Journal model. -/
def entryDate (publication : Date) : Date :=
  entryIntoForce publication (some .twentiethDay)

/-- Art. 11: entry into force is exactly 20 days after publication. -/
theorem entryDate_offset (publication : Date) :
    (entryDate publication).toDays = publication.toDays + 20 :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce_offset publication .twentiethDay 20 rfl

end EuLaw.Tax.ExciseMovementDocuments
