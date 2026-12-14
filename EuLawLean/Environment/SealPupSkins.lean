import EuLawLean.Time.Calendar

/-!
# Imports of seal pup skins: Directive 83/129/EEC

Source: Council Directive 83/129/EEC of 28 March 1983 concerning the importation into Member
States of skins of certain seal pups and products derived therefrom, OJ L 91, 9.4.1983, p. 30,
ELI <http://data.europa.eu/eli/dir/1983/129/oj>, consolidated text 01983L0129-19890615
(amended by Directives 85/444/EEC and 89/370/EEC), retrieved from CELLAR.

Checked figures and rules:
* Art. 1(1): Member States take or maintain all necessary measures so that the products of the
  Annex are not commercially imported into their territories.
* Art. 1(2): Member States inform the Commission forthwith of such measures.
* Art. 2: the Directive applies from 1 October 1983 (as amended by Directive 89/370/EEC).
* Art. 3: it applies only to products not resulting from traditional hunting by the Inuit
  people.
* Art. 4: addressed to the Member States.
* Annex: raw, tanned or dressed furskins, assembled included, of whitecoat pups of harp seals
  and of pups of hooded seals (blue-backs), and articles of those furskins.

Assumptions:
* The Annex headings are represented by the four kinds of product, all covered.
* Commercial import, Inuit traditional hunting and the measures taken are Boolean inputs.
-/

namespace EuLaw.Environment.SealPupSkins

open EuLaw.Time

/-! ## The Annex products (Art. 1(1)) -/

/-- The kinds of product listed in the Annex. -/
inductive Product where
  /-- Raw furskins. -/
  | rawFurskin
  /-- Furskins, tanned or dressed. -/
  | tannedFurskin
  /-- Furskins assembled in plates, crosses and similar forms. -/
  | assembledFurskin
  /-- Articles of the furskins. -/
  | articleOfFurskin
  deriving DecidableEq, Repr

/-- Art. 1(1) and the Annex: every listed kind is covered. -/
def annexProduct (_p : Product) : Bool := true

/-- The Annex covers all four kinds. -/
theorem every_kind_covered (p : Product) : annexProduct p = true := by
  cases p <;> rfl

/-! ## The commercial import ban (Arts. 1 and 3) -/

/-- Art. 1(1) with Art. 3: an import is prohibited when the product is an Annex product, the
    import is commercial, and the product does not result from Inuit traditional hunting. -/
def importProhibited (annex commercial inuitTraditional : Bool) : Bool :=
  annex && commercial && !inuitTraditional

/-- Art. 1(1): an Annex product commercially imported is prohibited. -/
theorem annex_commercial_prohibited : importProhibited true true false = true := rfl

/-- Art. 3: a product of Inuit traditional hunting is not prohibited. -/
theorem inuit_traditional_not_prohibited (a c : Bool) :
    importProhibited a c true = false := by
  cases a <;> cases c <;> rfl

/-- Art. 1(1): a non-commercial import is not prohibited. -/
theorem non_commercial_not_prohibited (a i : Bool) :
    importProhibited a false i = false := by
  cases a <;> cases i <;> rfl

/-- Art. 1(1) and Art. 3: the prohibition needs all three conditions, so it is exactly their
    conjunction. -/
theorem prohibited_iff (a c i : Bool) :
    importProhibited a c i = true ↔ a = true ∧ c = true ∧ i = false := by
  cases a <;> cases c <;> cases i <;> simp [importProhibited]

/-! ## Measures and information (Art. 1) -/

/-- Art. 1(1): Member States take or maintain the necessary measures. -/
def measuresSufficient (taken maintained : Bool) : Bool :=
  taken || maintained

/-- Art. 1(1): maintaining existing measures suffices. -/
theorem maintained_suffices : measuresSufficient false true = true := rfl

/-- Art. 1(1): taking new measures suffices. -/
theorem taken_suffices : measuresSufficient true false = true := rfl

/-- Art. 1(1): without either there are no measures. -/
theorem no_measures : measuresSufficient false false = false := rfl

/-- Art. 1(2): the Commission is informed forthwith of the measures. -/
def mustInform (measures : Bool) : Bool := measures

/-- Art. 1(2): without measures there is nothing to inform. -/
theorem no_information_without_measures : mustInform false = false := rfl

/-! ## Application in time (Art. 2) -/

/-- Art. 2: the date from which the Directive applies, 1 October 1983. -/
def appliesFrom : Date := ⟨1983, 10, 1⟩

/-- Art. 2: whether the Directive applies on a given day. -/
def applies (d : Date) : Bool := decide (appliesFrom.toDays ≤ d.toDays)

/-- Art. 2: it does not apply before 1 October 1983. -/
theorem not_applies_before : applies ⟨1983, 9, 30⟩ = false := by decide

/-- Art. 2: it applies from 1 October 1983. -/
theorem applies_on_date : applies appliesFrom = true := by decide

/-- Art. 2: it applies later as well. -/
theorem applies_later : applies ⟨2026, 1, 1⟩ = true := by decide

/-! ## Addressees (Art. 4) -/

/-- Art. 4: the addressees are the Member States alone. -/
def addressed (target : String) : Bool := target == "Member States"

/-- Art. 4: a Member State is an addressee. -/
theorem addressed_member_state : addressed "Member States" = true := rfl

/-- Art. 4: a third country is not an addressee. -/
theorem third_country_not_addressed : addressed "Third countries" = false := rfl

end EuLaw.Environment.SealPupSkins
