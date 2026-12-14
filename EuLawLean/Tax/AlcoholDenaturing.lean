import EuLawLean.Institutions.OfficialJournal

/-!
# Mutual recognition of alcohol-denaturing procedures: Regulation (EC) No 3199/93

Source: Commission Regulation (EC) No 3199/93 of 22 November 1993 on the mutual recognition of
procedures for the complete denaturing of alcohol for the purposes of exemption from excise
duty, OJ L 288, 23.11.1993, p. 12, ELI <http://data.europa.eu/eli/reg/1993/3199/oj>,
consolidated text 01993R3199-20181223, retrieved from CELLAR.

Checked figures and rules:
* Art. 1: the denaturants employed in each Member State for the complete denaturing of alcohol
  under Art. 27(1)(a) of Directive 92/83/EEC are those described in the Annex.
* Art. 2: entry into force on the day of publication in the Official Journal.
* Annex: the list of authorised products with their CAS registry numbers, a common denaturing
  procedure for several Member States, and the statement that any dye may be added to give the
  denatured alcohol a characteristic colour.

Assumptions: the Annex recipes and per-country quantities are data, not modelled; the
authorised-product list is modelled by its membership.

Note: the Regulation has two articles, the Annex being part of the same text.
-/

namespace EuLaw.Tax.AlcoholDenaturing

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Denaturants (Art. 1) -/

/-- Art. 1 and the Annex: the authorised denaturants, in the order of the Annex. -/
def denaturants : List String :=
  ["Acetone", "Denatonium benzoate", "Ethanol", "Ethyl tert-butyl ether", "Fluorescein",
   "Gasoline", "Isopropyl alcohol", "Kerosene", "Lamp oil", "Methanol", "Methyl ethyl ketone",
   "Methyl isobutyl ketone", "Methylene blue", "Solvent naphtha", "Spirits of turpentine",
   "Technical petrol"]

/-- The Annex lists sixteen products. -/
theorem denaturant_count : denaturants.length = 16 := rfl

/-- Art. 1: acetone is authorised. -/
theorem acetone_authorised : "Acetone" ∈ denaturants := by decide

/-- Art. 1: a product not listed is not authorised. -/
def authorised (product : String) : Bool := decide (product ∈ denaturants)

/-- Art. 1: methanol is authorised. -/
theorem methanol_authorised : authorised "Methanol" = true := by decide

/-- Art. 1: water is not a denaturant. -/
theorem water_not_authorised : authorised "Water" = false := by decide

/-- The Annex assigns a CAS registry number to each product. -/
def casNumbers : List String :=
  ["67-64-1", "3734-33-6", "64-17-5", "637-92-3", "2321-07-5", "86290-81-5", "67-63-0",
   "8008-20-6", "64742-47-8 and 64742-48-9", "67-56-1", "78-93-3", "108-10-1", "61-73-4",
   "92062-36-7", "8006-64-2", "92045-57-3"]

/-- The Annex gives sixteen CAS entries, one per product. -/
theorem cas_count : casNumbers.length = denaturants.length := rfl

/-- No CAS entry is repeated. -/
theorem cas_distinct : casNumbers.Nodup := by decide

/-- The CAS entry of methanol is 67-56-1. -/
theorem methanol_cas : casNumbers[9]? = some "67-56-1" := rfl

/-- The Annex: any dye may be added to give the alcohol a characteristic colour. -/
def dyeMayBeAdded : Bool := true

/-- The dye rule holds in all Member States. -/
theorem dye_allowed : dyeMayBeAdded = true := rfl

/-! ## Common procedure -/

/-- The Annex describes a common procedure for a group of Member States. -/
def commonProcedureStates : List String :=
  ["Belgium", "Bulgaria", "Czech Republic", "Denmark", "Germany", "Estonia", "Ireland", "Greece",
   "Spain", "France", "Italy", "Cyprus", "Latvia", "Lithuania", "Luxembourg", "Hungary", "Malta",
   "Netherlands", "Austria", "Poland", "Portugal", "Romania", "Slovenia", "Slovakia", "Finland"]

/-- Twenty-five Member States follow the common procedure. -/
theorem common_count : commonProcedureStates.length = 25 := rfl

/-- France follows the common procedure. -/
theorem france_common : "France" ∈ commonProcedureStates := by decide

/-- Whether a State follows the common procedure (the other States have their own entries in the
    Annex, not modelled). -/
def followsCommon (state : String) : Bool :=
  decide (state ∈ commonProcedureStates)

/-- Germany follows the common procedure. -/
theorem germany_common : followsCommon "Germany" = true := by decide

/-! ## Entry into force (Art. 2) -/

/-- Art. 2: entry into force on the day of publication, under the Official Journal model. -/
def entryOn (d : Date) : Date :=
  entryIntoForce d (some .dayOfPublication)

/-- Art. 2: entry into force is the publication day itself. -/
theorem entry_eq (d : Date) : entryOn d = d := rfl

end EuLaw.Tax.AlcoholDenaturing
