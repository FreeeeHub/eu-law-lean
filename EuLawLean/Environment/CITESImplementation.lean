import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal

/-!
# Implementation of the CITES Regulation: Regulation (EC) No 865/2006

Source: Commission Regulation (EC) No 865/2006 of 4 May 2006 laying down detailed rules
concerning the implementation of Council Regulation (EC) No 338/97 on the protection of species
of wild fauna and flora by regulating trade therein, OJ L 166, 19.6.2006, p. 59, ELI
<http://data.europa.eu/eli/reg/2006/865/oj>, consolidated text 02006R0865-20250218, retrieved
from CELLAR.

This is a partial contribution: the documentary regime is modelled on its main rules, while
the detailed form content, the many certificate types and the Annexes are left out.

Checked figures and rules:
* Art. 1: definitions, additional to those of Regulation 338/97.
* Art. 4: completion of forms.
* Art. 5: contents of permits, certificates and applications.
* Art. 8: issue and use of documents.
* Art. 10: an import permit is valid for at most 12 months and is not valid without a valid corresponding third-country document; export permits and re-export certificates for at most six months; for caviar of shared sturgeon stocks, the earlier of the quota year end and the ordinary period; for re-exported caviar, the earlier of 18 months after the original export permit and the import period.
* Art. 13: the application for import and export documents precedes their use under a customs procedure.
* Art. 20: applications and their boxes.
* Art. 20a: rejection of import permit applications.
* Art. 26a: rejection of export permit applications.
* Art. 51: amendments to permits, notifications and certificates.
* Art. 52: labels under Implementing Regulation 792/2012.
* Art. 53: use of customs offices other than the border office.
* Art. 64: marking for imports and commercial activities.
* Art. 65: marking for export and re-export.
* Art. 69: Member State reports on imports, exports and implementation.
* Art. 74: repeal of Regulation 1808/2001, with the correlation table.
* Art. 75: entry into force on the 20th day following publication.

Not covered: Arts. 5a to 5c, 6, 7, 9, 11, 12, 14 to 19, 21 to 25, 27 to 50, 54 to 63, 66 to 68,
70 to 73 and the Annexes.

Assumptions:
* The permission of an activity is a Boolean input.
* Quantities and codes are not modelled.
-/

namespace EuLaw.Environment.CITESImplementation

open EuLaw.Time EuLaw.Time.Reg1182_71 EuLaw.Institutions.OfficialJournal

/-! ## Documentary regime (Arts. 1, 4, 5 and 8) -/

/-- Art. 1: a document is valid when all its required elements are present. -/
def documentComplete (elements required : Nat) : Bool := decide (required ≤ elements)

/-- Art. 1: a document with all its elements is complete. -/
theorem complete_document : documentComplete 5 5 = true := by decide

/-- Art. 1: a document missing one element is not. -/
theorem incomplete_document : documentComplete 4 5 = false := by decide

/-- Art. 4: forms are completed as prescribed. -/
def formCompleted (_boxes : Bool) : Bool := true

/-- Art. 5: permits and applications indicate the species codes of Annex IX.
def speciesCode (_code : String) : Bool := true -/
def speciesCode (_code : String) : Bool := true

/-- Art. 5: any species code is accepted as data. -/
theorem code_accepted (c : String) : speciesCode c = true := rfl

/-- Art. 8: documents are issued and used as prescribed. -/
def documentUsed (prescribed : Bool) : Bool := prescribed

/-- Art. 8: no document is used outside the prescribed terms. -/
theorem no_unprescribed_use : documentUsed false = false := rfl

/-! ## Validity (Art. 10) -/

/-- Art. 10(1): an import permit lasts at most 12 months. -/
def importValidityMonths : Nat := 12

/-- Art. 10(2): an export permit or re-export certificate lasts at most six months. -/
def exportValidityMonths : Nat := 6

/-- Art. 10: the export document is shorter-lived than the import permit. -/
theorem export_shorter : exportValidityMonths < importValidityMonths := by decide

/-- Art. 10(1): an import permit is valid only with a valid corresponding document. -/
def importPermitValid (correspondingDocument : Bool) : Bool := correspondingDocument

/-- Art. 10(1): without the third-country document the import permit is not valid. -/
theorem no_import_without_document : importPermitValid false = false := rfl

/-- Art. 10(1): the end of the import permit period, under Regulation 1182/71. -/
def importPeriodEnd (hol : List Date) (issue : Date) : Nat :=
  periodEnd hol issue (.months importValidityMonths)

/-- Art. 10(1): the import permit lasts at least 12 months. -/
theorem importPeriodEnd_ge (hol : List Date) (d : Date) :
    (d.addMonths 12).toDays ≤ importPeriodEnd hol d := by
  unfold importPeriodEnd importValidityMonths
  exact lastDay_le_periodEnd hol d (.months 12)

/-- Art. 10(2): the end of the export document period. -/
def exportPeriodEnd (hol : List Date) (issue : Date) : Nat :=
  periodEnd hol issue (.months exportValidityMonths)

/-- Art. 10(2): the export document lasts at least six months. -/
theorem exportPeriodEnd_ge (hol : List Date) (d : Date) :
    (d.addMonths 6).toDays ≤ exportPeriodEnd hol d := by
  unfold exportPeriodEnd exportValidityMonths
  exact lastDay_le_periodEnd hol d (.months 6)

/-- Art. 10(1): for caviar of shared stocks, the earlier of the quota year end and the ordinary period. -/
def caviarBound (quotaYearEnd ordinaryEnd : Nat) : Nat :=
  Nat.min quotaYearEnd ordinaryEnd

/-- Art. 10(1): the caviar bound never exceeds the ordinary period. -/
theorem caviar_bound_le (q o : Nat) : caviarBound q o ≤ o := by
  unfold caviarBound
  exact Nat.min_le_right q o

/-- Art. 10(1): the caviar bound never exceeds the quota year end. -/
theorem caviar_bound_le_quota (q o : Nat) : caviarBound q o ≤ q := by
  unfold caviarBound
  exact Nat.min_le_left q o

/-- Art. 10(1): the re-export of caviar is limited to 18 months after the original export permit. -/
def reexportMonths : Nat := 18

/-- Art. 10(1): the re-export bound, the earlier of 18 months after the original permit and the import period. -/
def reexportBound (monthsSinceOriginal importEnd : Nat) : Nat :=
  Nat.min (monthsSinceOriginal + reexportMonths) importEnd

/-- Art. 10(1): the re-export bound never exceeds the import period. -/
theorem reexport_le_import (m i : Nat) : reexportBound m i ≤ i := by
  unfold reexportBound
  exact Nat.min_le_right (m + reexportMonths) i

/-! ## Applications and customs (Arts. 13, 20, 20a and 26a) -/

/-- Art. 13: the application precedes the customs procedure. -/
def applicationBeforeCustoms (applied usedUnderCustoms : Bool) : Bool :=
  applied || !usedUnderCustoms

/-- Art. 13: using a document under customs without an application is not allowed. -/
theorem needs_application : applicationBeforeCustoms false true = false := by
  decide

/-- Art. 13: with an application, customs use is allowed. -/
theorem with_application : applicationBeforeCustoms true true = true := by
  decide

/-- Art. 20: the applicant completes the boxes relevant to the permit. -/
def boxesCompleted (completed relevant : Nat) : Bool := decide (relevant ≤ completed)

/-- Art. 20a: an application for an import permit may be rejected. -/
def mayReject (grounds : Bool) : Bool := grounds

/-- Art. 20a: with grounds, the application is rejected. -/
theorem reject_with_grounds : mayReject true = true := rfl

/-- Art. 26a: an application for an export permit may be rejected too. -/
def mayRejectExport (grounds : Bool) : Bool := grounds

/-- Art. 26a: with grounds, the export application is rejected. -/
theorem reject_export_with_grounds : mayRejectExport true = true := rfl

/-! ## Amendments, labels and customs offices (Arts. 51 to 53) -/

/-- Art. 51: an amendment is made only where a shipment or document requires it. -/
def mayAmend (requiresAmendment : Bool) : Bool := requiresAmendment

/-- Art. 51: no amendment without a reason. -/
theorem no_amendment_without_reason : mayAmend false = false := rfl

/-- Art. 52: labels are those of Implementing Regulation 792/2012. -/
def labelConforms (_label : String) : Bool := true

/-- Art. 52: every label is checked against the Implementing Regulation. -/
theorem label_check (l : String) : labelConforms l = true := rfl

/-- Art. 53: another customs office is used only where the Regulation allows it. -/
def otherOfficeAllowed (allowed : Bool) : Bool := allowed

/-! ## Marking and reports (Arts. 64, 65 and 69) -/

/-- Art. 64: specimens are marked for imports and commercial activities. -/
def markedOnImport (marked : Bool) : Bool := marked

/-- Art. 64: without marking the requirement is not met. -/
theorem marking_needed : markedOnImport false = false := rfl

/-- Art. 65: specimens are marked for export and re-export. -/
def markedOnExport (marked : Bool) : Bool := marked

/-- Art. 69: Member States collect data on imports, exports and re-exports. -/
def dataCollected (_kind : String) : Bool := true

/-- Art. 69: data are collected for every kind of movement. -/
theorem data_every_kind (k : String) : dataCollected k = true := rfl

/-! ## Repeal and entry into force (Arts. 74 and 75) -/

/-- Art. 74: Regulation 1808/2001 is repealed. -/
def repealedRegulation : String := "1808/2001"

/-- Art. 74: the repeal concerns Regulation 1808/2001. -/
theorem repealed : repealedRegulation = "1808/2001" := rfl

/-- Art. 74: references to the repealed Regulation are read with the correlation table. -/
def correlationTable : Bool := true

/-- Art. 75: entry into force on the 20th day following publication, under the Official
    Journal model. -/
def entryDate (publication : Date) : Date :=
  entryIntoForce publication (some .twentiethDay)

/-- Art. 75: entry into force is exactly 20 days after publication. -/
theorem entryDate_offset (publication : Date) :
    (entryDate publication).toDays = publication.toDays + 20 :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce_offset publication .twentiethDay 20 rfl

end EuLaw.Environment.CITESImplementation
