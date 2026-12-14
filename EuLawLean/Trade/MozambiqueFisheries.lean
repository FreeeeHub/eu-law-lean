import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71

/-!
# Fisheries relations with Mozambique: Regulation (EEC) No 2143/87

Source: Council Regulation (EEC) No 2143/87 of 13 July 1987 concerning the conclusion of the
Agreement between the European Economic Community and the Government of the People's Republic of
Mozambique on fisheries relations, OJ L 201, 22.7.1987, p. 1, ELI
<http://data.europa.eu/eli/reg/1987/2143/oj>, original text 31987R2143 (never consolidated),
retrieved from CELLAR.

Checked figures and rules:
* Art. 1: the Agreement on fisheries relations with Mozambique is approved on behalf of the
  Community, and its text is attached.
* Art. 2: the President of the Council designates the persons empowered to sign the Agreement in
  order to bind the Community; the date of entry into force is published by the General
  Secretariat of the Council.
* Art. 3: entry into force on the third day following publication; binding in its entirety and
  directly applicable in all Member States.

Assumption: the Agreement is not modelled, only the rules of the Regulation.
-/

namespace EuLaw.Trade.MozambiqueFisheries

open EuLaw.Time EuLaw.Time.Reg1182_71

/-! ## Approval (Art. 1) -/

/-- Art. 1: the Agreement is approved on behalf of the Community. -/
def agreementApproved : Bool := true

/-- Art. 1: the text is attached. -/
def textAttached : Bool := true

/-- Art. 1: the text is attached. -/
theorem text_attached : textAttached = true := rfl

/-! ## Signature (Art. 2) -/

/-- Art. 2: only the persons designated by the President of the Council sign for the
    Community. -/
def maySign (designated : Bool) : Bool := designated

/-- Art. 2: without designation no one signs. -/
theorem no_signature_without_designation : maySign false = false := rfl

/-- Art. 2: a designated person signs. -/
theorem designated_person_signs : maySign true = true := rfl

/-! ## Entry into force (Art. 3) -/

/-- Art. 3: the third day following publication. -/
def entryIntoForceDays : Nat := 3

/-- Art. 3: the day of entry into force, under Regulation 1182/71. -/
def entryIntoForce (hol : List Date) (publication : Date) : Nat :=
  periodEnd hol publication (.days entryIntoForceDays)

/-- Art. 3: entry into force is at least three days after publication. -/
theorem entryIntoForce_ge (hol : List Date) (publication : Date) :
    publication.toDays + 3 ≤ entryIntoForce hol publication := by
  unfold entryIntoForce entryIntoForceDays
  exact days_le_periodEnd hol publication 3

/-- Art. 3: entry into force comes after publication. -/
theorem entry_after_publication (hol : List Date) (publication : Date) :
    publication.toDays < entryIntoForce hol publication := by
  have := entryIntoForce_ge hol publication
  omega

/-- Art. 3: the Regulation is directly applicable, so no national transposition is needed. -/
def needsTransposition (_memberState : String) : Bool := false

/-- Art. 3: no Member State transposes the Regulation. -/
theorem no_transposition (s : String) : needsTransposition s = false := rfl

end EuLaw.Trade.MozambiqueFisheries
