import EuLawLean.Time.Calendar

/-!
# Entry of a PGI in the register: Commission Implementing Regulation (EU) 2015/39

Source: Commission Implementing Regulation (EU) 2015/39 of 13 January 2015 entering a name in
the register of protected designations of origin and protected geographical indications
(Focaccia di Recco col formaggio (PGI)), OJ L 8, 14.1.2015, p. 7, ELI
<http://data.europa.eu/eli/reg_impl/2015/39/oj>, original text 32015R0039 (never consolidated),
retrieved from CELLAR.

Checked figures and rules:
* Art. 1: the name 'Focaccia di Recco col formaggio' (PGI) is entered in the register; it
  identifies a product of Class 2.3 (bread, pastry, cakes and other baker's wares) under Annex
  XI to Implementing Regulation (EU) No 668/2014.
* Art. 2: entry into force on the twentieth day following publication (OJ, 14 January 2015, so
  3 February 2015).

The recitals record two admissible oppositions (Portugal, the United Kingdom) and one
inadmissible for lack of legitimate interest, and the Commission settling the matter under
Regulation 1151/2012 Art. 52(3)(b).

Assumptions:
- The register is modelled as a list of registered names.
- Compliance with the specification is a Boolean input.

Not modelled: the content of the specification and the procedure of Regulation 1151/2012.
-/

namespace EuLaw.Agriculture.PDORegistration

open EuLaw.Time

/-- A registered name with its scheme and product class. -/
structure RegisteredName where
  name : String
  /-- Protected geographical indication rather than protected designation of origin. -/
  pgi : Bool
  /-- Product class of Annex XI to Regulation 668/2014. -/
  productClass : String
  deriving DecidableEq, Repr

/-- Art. 1: the registered name. -/
def focaccia : RegisteredName :=
  ⟨"Focaccia di Recco col formaggio", true, "2.3"⟩

/-- Art. 1: the name is a PGI. -/
theorem is_pgi : focaccia.pgi = true := rfl

/-- Art. 1: the product class is 2.3, baker's wares. -/
theorem class_2_3 : focaccia.productClass = "2.3" := rfl

/-- Art. 1: a name is in the register when the register lists it. -/
def inRegister (r : RegisteredName) (register : List RegisteredName) : Bool :=
  register.any (fun x => x.name == r.name)

/-- Art. 1: the name is in the register after registration. -/
theorem registered : inRegister focaccia [focaccia] = true := by decide

/-- Art. 1: another name is not in the register. -/
theorem other_not_registered :
    inRegister ⟨"Other product", false, "1.1"⟩ [focaccia] = false := by decide

/-- Art. 1 and recital 7: the name may be used only for products complying with the
    specification. -/
def mayUseName (complies : Bool) : Bool :=
  complies

/-- The name may not be used for a non-complying product. -/
theorem no_name_without_compliance : mayUseName false = false := rfl

/-- A notice of opposition with the facts relevant to its admissibility. -/
structure Opposition where
  legitimateInterest : Bool
  deriving DecidableEq, Repr

/-- Recital 2: an opposition is admissible with a legitimate interest. -/
def admissible (o : Opposition) : Bool :=
  o.legitimateInterest

/-- Recital 2: the opposition of the company without legitimate interest is inadmissible. -/
theorem inadmissible_without_interest : admissible ⟨false⟩ = false := rfl

/-- Recital 2: an opposition with a legitimate interest is admissible. -/
theorem admissible_with_interest : admissible ⟨true⟩ = true := rfl

/-- Art. 2: publication on 14 January 2015. -/
def published : Date := ⟨2015, 1, 14⟩

/-- Art. 2: the twentieth day following publication. -/
def entryIntoForce : Date := published.addDays 20

/-- Art. 2: 3 February 2015. -/
theorem entryIntoForce_eq : entryIntoForce = ⟨2015, 2, 3⟩ := by decide

end EuLaw.Agriculture.PDORegistration
