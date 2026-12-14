import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Fishing off Angola: Regulation (EEC) No 3620/87

Source: Council Regulation (EEC) No 3620/87 of 30 November 1987 concerning the conclusion of the
Agreement between the European Economic Community and the Government of the People's Republic of
Angola on fishing off Angola, OJ L 341, 3.12.1987, p. 1, ELI
<http://data.europa.eu/eli/reg/1987/3620/oj>, original text 31987R3620 (never consolidated),
retrieved from CELLAR.

Checked figures and rules:
* Art. 1: the Agreement on fishing off Angola is approved on behalf of the Community, and its
  text is attached.
* Art. 2: the President of the Council designates the persons empowered to sign the Agreement in
  order to bind the Community; the date of entry into force is published by the General
  Secretariat of the Council.
* Art. 3: entry into force on the day of publication in the Official Journal (not the third day
  as in many other regulations of the series); binding in its entirety and directly applicable.

Assumption: the Agreement is not modelled, only the rules of the Regulation.
-/

namespace EuLaw.Trade.AngolaFisheries

open EuLaw.Time EuLaw.Institutions.OfficialJournal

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

/-! ## Entry into force on the day of publication (Art. 3) -/

/-- Art. 3: entry into force on the day of publication, under the Official Journal model. -/
def entryOnPublication (publication : Date) : Date :=
  entryIntoForce publication (some .dayOfPublication)

/-- Art. 3: the entry into force is the publication day itself. -/
theorem entry_eq_publication (d : Date) : entryOnPublication d = d := rfl

/-- Art. 3: for the OJ of 3 December 1987, entry into force on 3 December 1987. -/
theorem entry_1987 : entryOnPublication ⟨1987, 12, 3⟩ = ⟨1987, 12, 3⟩ := rfl

/-- Art. 3: the Regulation enters into force without any delay after publication, unlike a
    third-day rule. -/
theorem same_day (d : Date) : (entryOnPublication d).toDays = d.toDays := rfl

/-- Art. 3: the Regulation is directly applicable, so no national transposition is needed. -/
def needsTransposition (_memberState : String) : Bool := false

/-- Art. 3: no Member State transposes the Regulation. -/
theorem no_transposition (s : String) : needsTransposition s = false := rfl

end EuLaw.Trade.AngolaFisheries
