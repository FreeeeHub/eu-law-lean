import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Implementation of the Schedule CXL concessions: Regulation (EC) No 1095/96

Source: Council Regulation (EC) No 1095/96 of 18 June 1996 on the implementation of the
concessions set out in Schedule CXL drawn up in the wake of the conclusion of the GATT XXIV.6
negotiations, OJ L 146, 20.6.1996, p. 1, ELI <http://data.europa.eu/eli/reg/1996/1095/oj>,
original text 31996R1095 (never consolidated), retrieved from CELLAR.

Checked figures and rules:
* Art. 1(1): the Commission adopts at the earliest opportunity the measures required as from
  1 January 1996 to implement in agriculture the Schedule CXL (European Communities)
  concessions forwarded to the WTO, applying to the customs territory as constituted at
  1 January 1995, according to the committee procedures of the common market organisations
  (Art. 23 of Regulation 1766/92, the corresponding provisions of the other organisations, and
  Art. 33 of Regulation 1035/72 for CN 0701 90 51).
* Art. 1(2): after any authorised amendment of Schedule CXL, the resulting measures follow the
  same procedure.
* Art. 2: entry into force on the day of publication in the Official Journal.

Assumptions:
* The concessions themselves are not modelled; the schedules are data of the WTO.
* The measure dates are as stated, and the retroactive effect of the 1 January 1996 measures
  follows from the publication of 20 June 1996.
-/

namespace EuLaw.Trade.GATTConcessions

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Implementation of the concessions (Art. 1) -/

/-- Art. 1(1): the measures are required as from 1 January 1996. -/
def measuresFrom : Date := ⟨1996, 1, 1⟩

/-- Art. 1(1): the customs territory is the one constituted at 1 January 1995. -/
def customsTerritoryAsAt : Date := ⟨1995, 1, 1⟩

/-- Art. 1(1): the territory reference precedes the measures. -/
theorem territory_before_measures : customsTerritoryAsAt.toDays ≤ measuresFrom.toDays := by
  decide

/-- Art. 2: the publication of the Regulation, 20 June 1996 (OJ L 146). -/
def publication : Date := ⟨1996, 6, 20⟩

/-- Art. 1 and Art. 2: the measures apply from 1 January 1996 although the Regulation is
    published on 20 June 1996, so they have retroactive effect. -/
theorem measures_retroactive : measuresFrom.toDays < publication.toDays := by decide

/-- Art. 1(1): the measures are adopted through the management committee procedure. -/
def committeeProcedure (consultsCommittee : Bool) : Bool := consultsCommittee

/-- Art. 1(1): without the committee the procedure is not followed. -/
theorem no_measure_without_committee : committeeProcedure false = false := rfl

/-- Art. 1(1): the cereals committee procedure is Art. 23 of Regulation 1766/92. -/
def cerealsCommitteeArticle : Nat := 23

/-- Art. 1(1): the cereals procedure is that of Art. 23. -/
theorem cereals_art23 : cerealsCommitteeArticle = 23 := rfl

/-- Art. 1(1): for CN 0701 90 51 the procedure is Art. 33 of Regulation 1035/72. -/
def potatoesCommitteeArticle : Nat := 33

/-- Art. 1(1): the potatoes procedure is that of Art. 33. -/
theorem potatoes_art33 : potatoesCommitteeArticle = 33 := rfl

/-- Art. 1(2): after an authorised amendment of Schedule CXL the measures follow the same
    procedure. -/
def afterAmendment (sameProcedure : Bool) : Bool := sameProcedure

/-- Art. 1(2): an amended schedule keeps the procedure. -/
theorem amendment_same_procedure : afterAmendment true = true := rfl

/-- Art. 1: the concessions are implemented in agriculture. -/
def inAgriculture (_sector : String) : Bool := true

/-! ## Entry into force (Art. 2) -/

/-- Art. 2: entry into force on the day of publication, under the Official Journal model. -/
def entryOn (d : Date) : Date :=
  entryIntoForce d (some .dayOfPublication)

/-- Art. 2: entry into force is the publication day itself. -/
theorem entry_eq (d : Date) : entryOn d = d := rfl

/-- Art. 2: for the OJ of 20 June 1996, entry into force on 20 June 1996. -/
theorem entry_1996 : entryOn publication = publication := rfl

end EuLaw.Trade.GATTConcessions
