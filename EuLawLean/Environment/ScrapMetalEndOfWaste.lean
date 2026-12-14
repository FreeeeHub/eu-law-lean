import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# End-of-waste criteria for iron, steel and aluminium scrap: Regulation (EU) No 333/2011

Source: Council Regulation (EU) No 333/2011 of 31 March 2011 establishing criteria determining
when certain types of scrap metal cease to be waste under Directive 2008/98/EC,
OJ L 94, 8.4.2011, p. 2, ELI <http://data.europa.eu/eli/reg/2011/333/oj>, original text
32011R0333 (never consolidated), retrieved from CELLAR.

Checked figures and rules:
* Art. 1: the criteria for iron, steel and aluminium (including alloy) scrap ceasing to be
  waste.
* Art. 2: definitions of the scrap kinds, holder, producer, importer, qualified staff, visual
  inspection and consignment.
* Art. 3: iron and steel scrap ceases to be waste when the input, the treatment and the
  resulting scrap meet the Annex I criteria and the producer meets Arts. 5 and 6.
* Art. 4: the same for aluminium scrap, under Annex II.
* Art. 5: a statement of conformity per consignment under the Annex III model, transmitted to
  the next holder, a copy kept at least one year, possibly electronic.
* Art. 6: a quality management system with documented procedures on eight aspects, verified
  every three years by an accredited body or an EMAS verifier, the importer requiring a verified
  supplier system, and access for competent authorities.
* Art. 7: entry into force on the 20th day following publication, application from 9 October
  2011.
* Annex I, Section 1.2: foreign materials in iron and steel scrap at most 2 % by weight, with
  sampling at least every 6 months.
* Annex II, Section 1.2: foreign materials in aluminium scrap at most 5 % by weight or a metal
  yield of at least 90 %, with sampling at least every 6 months.

Assumptions:
* The Annex criteria other than the percentages are Boolean inputs.
* Amounts are kept in basis points of the weight, so that percentages stay exact natural
  numbers.
-/

namespace EuLaw.Environment.ScrapMetalEndOfWaste

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Kinds of scrap (Arts. 1 and 2) -/

/-- Art. 1: the kinds of scrap covered. -/
inductive ScrapKind where
  /-- Iron and steel scrap. -/
  | ironAndSteel
  /-- Aluminium scrap, including aluminium alloy scrap. -/
  | aluminium
  deriving DecidableEq, Repr

/-- Art. 1: both kinds are covered. -/
def covered (_k : ScrapKind) : Bool := true

/-- Art. 1: aluminium alloy scrap is covered with aluminium scrap. -/
theorem aluminium_covered : covered .aluminium = true := rfl

/-- Art. 2: a holder is a producer when it transfers the scrap first after the end of waste. -/
structure Holder where
  /-- Whether this is the first transfer after the end of waste. -/
  firstTransfer : Bool
  deriving DecidableEq, Repr

/-- Art. 2(d): only the first transferor is the producer. -/
def isProducer (h : Holder) : Bool := h.firstTransfer

/-- Art. 2(d): a later holder is not the producer. -/
theorem later_holder_not_producer : isProducer ⟨false⟩ = false := rfl

/-! ## The four conditions (Arts. 3 and 4) -/

/-- Arts. 3 and 4: the four conditions, which are the same for both kinds of scrap. -/
structure Conditions where
  /-- The input waste meets the Annex Section 2 criteria. -/
  inputMeets : Bool
  /-- The input was treated according to the Annex Section 3 criteria. -/
  treated : Bool
  /-- The resulting scrap meets the Annex Section 1 criteria. -/
  outputMeets : Bool
  /-- The producer meets Arts. 5 and 6. -/
  producerMeets : Bool
  deriving DecidableEq, Repr

/-- Arts. 3 and 4: scrap ceases to be waste only when all four conditions hold. -/
def ceasesToBeWaste (c : Conditions) : Bool :=
  c.inputMeets && c.treated && c.outputMeets && c.producerMeets

/-- Arts. 3 and 4: all four conditions together are necessary and sufficient. -/
theorem ceases_iff (c : Conditions) :
    ceasesToBeWaste c = true ↔
      c.inputMeets = true ∧ c.treated = true ∧ c.outputMeets = true ∧
        c.producerMeets = true := by
  cases c with
  | mk i t o p => cases i <;> cases t <;> cases o <;> cases p <;> simp [ceasesToBeWaste]

/-- Arts. 3 and 4: without the input criteria, the scrap remains waste. -/
theorem no_end_without_input (t o p : Bool) :
    ceasesToBeWaste ⟨false, t, o, p⟩ = false := by
  cases t <;> cases o <;> cases p <;> rfl

/-- Arts. 3 and 4: without the statement and quality management, the scrap remains waste. -/
theorem no_end_without_producer (i t o : Bool) :
    ceasesToBeWaste ⟨i, t, o, false⟩ = false := by
  cases i <;> cases t <;> cases o <;> rfl

/-! ## Annex thresholds (Annexes I and II) -/

/-- Annex I, Section 1.2: 2 % by weight, in basis points. -/
def ironForeignLimitBp : Nat := 200

/-- Annex II, Section 1.2: 5 % by weight, in basis points. -/
def aluminiumForeignLimitBp : Nat := 500

/-- Annex II, Section 1.2: 90 % metal yield, in basis points. -/
def aluminiumYieldMinimumBp : Nat := 9000

/-- Annex I: iron and steel scrap is acceptable when foreign materials are at most 2 %. -/
def ironAcceptable (foreignBp : Nat) : Bool := decide (foreignBp ≤ ironForeignLimitBp)

/-- Annex I: exactly 2 % is acceptable. -/
theorem iron_exactly_two_ok : ironAcceptable 200 = true := by decide

/-- Annex I: 2.1 % is not. -/
theorem iron_above_two_not_ok : ironAcceptable 201 = false := by decide

/-- Annex II: aluminium scrap is acceptable with at most 5 % foreign materials or at least
    90 % metal yield. -/
def aluminiumAcceptable (foreignBp yieldBp : Nat) : Bool :=
  decide (foreignBp ≤ aluminiumForeignLimitBp) || decide (aluminiumYieldMinimumBp ≤ yieldBp)

/-- Annex II: 5 % foreign materials are acceptable. -/
theorem aluminium_exactly_five_ok : aluminiumAcceptable 500 0 = true := by decide

/-- Annex II: 5.1 % foreign materials are acceptable only with a yield of at least 90 %. -/
theorem aluminium_above_five_needs_yield :
    aluminiumAcceptable 501 8999 = false := by decide

/-- Annex II: 5.1 % foreign materials with a 90 % yield are acceptable. -/
theorem aluminium_above_five_with_yield : aluminiumAcceptable 501 9000 = true := by decide

/-! ## Statement of conformity (Art. 5) -/

/-- Art. 5(1): a statement per consignment. -/
structure Consignment where
  /-- Whether a statement was issued. -/
  statementIssued : Bool
  deriving DecidableEq, Repr

/-- Art. 5(2): the statement is transmitted to the next holder. -/
def transmitted (c : Consignment) : Bool := c.statementIssued

/-- Art. 5: without a statement there is nothing to transmit. -/
theorem no_transmission_without_statement : transmitted ⟨false⟩ = false := rfl

/-- Art. 5(2): the copy is kept at least one year. -/
def statementRetentionYears : Nat := 1

/-- Art. 5(3): the statement may be electronic. -/
def mayBeElectronic (_electronic : Bool) : Bool := true

/-- Art. 5(3): a paper statement is as valid as an electronic one. -/
theorem electronic_irrelevant : mayBeElectronic true = mayBeElectronic false := rfl

/-! ## Quality management (Art. 6) -/

/-- Art. 6(2): the eight aspects the documented procedures cover. -/
def documentedAspects : Nat := 8

/-- Art. 6(2): a quality management system is complete only if all eight aspects are documented. -/
def documented (count : Nat) : Bool := decide (documentedAspects ≤ count)

/-- Art. 6(2): seven aspects do not make a complete system. -/
theorem seven_not_complete : documented 7 = false := by decide

/-- Art. 6(2): eight aspects do. -/
theorem eight_complete : documented 8 = true := by decide

/-- Art. 6(5): the verification is carried out every three years. -/
def verificationYears : Nat := 3

/-- Art. 6(5): the verification period. -/
def verificationDue (accreditationYear : Nat) : Nat := accreditationYear + verificationYears

/-- Art. 6(5): a verification is valid for three years. -/
theorem verification_valid_years : verificationDue 2026 = 2029 := rfl

/-- Art. 6(6): the importer requires a verified supplier system. -/
def importerRequiresVerified (verified : Bool) : Bool := verified

/-- Art. 6(6): without verification the importer cannot rely on the supplier. -/
theorem importer_needs_verification : importerRequiresVerified false = false := rfl

/-- Art. 6(7): competent authorities have access on request. -/
def authorityAccess (requested : Bool) : Bool := requested

/-! ## Entry into force and application (Art. 7) -/

/-- Art. 7: entry into force on the twentieth day following publication. -/
def entryRule : Option EntryIntoForceRule := some .twentiethDay

/-- Art. 7: the entry into force date. -/
def entryDate (publication : Date) : Date :=
  entryIntoForce publication entryRule

/-- Art. 7: entry into force is exactly 20 days after publication. -/
theorem entryDate_offset (publication : Date) :
    (entryDate publication).toDays = publication.toDays + 20 :=
  entryIntoForce_offset publication .twentiethDay 20 rfl

/-- Art. 7: application from 9 October 2011. -/
def appliesFrom : Date := ⟨2011, 10, 9⟩

/-- Art. 7: whether the Regulation applies on a given day. -/
def applies (d : Date) : Bool := decide (appliesFrom.toDays ≤ d.toDays)

/-- Art. 7: not before 9 October 2011. -/
theorem not_before : applies ⟨2011, 10, 8⟩ = false := by decide

/-- Art. 7: from 9 October 2011. -/
theorem from_date : applies appliesFrom = true := by decide

end EuLaw.Environment.ScrapMetalEndOfWaste
