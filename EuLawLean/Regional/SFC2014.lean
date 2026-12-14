import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Electronic data exchange between Member States and the Commission: Implementing Regulation
(EU) No 184/2014

Source: Commission Implementing Regulation (EU) No 184/2014 of 28 February 2014 laying down
pursuant to Regulation (EU) No 1303/2013 the terms and conditions for the electronic data
exchange system between the Commission and the Member States, OJ L 57, 28.2.2014, p. 7, ELI
<http://data.europa.eu/eli/reg_impl/2014/184/oj>, consolidated text 02014R0184-20210313,
retrieved from CELLAR.

Checked figures and rules:
* Art. 1: the Commission establishes an electronic data exchange system for all official
  exchanges of information.
* Art. 2: the system (SFC2014) contains at least the information of the models, formats and
  templates of the Common Provisions Regulation and related acts.
* Art. 3: the Commission, the designated authorities and the delegated bodies enter the
  information they are responsible for; any transmission is verified and submitted by a person
  other than the one who entered the data.
* Art. 4: characteristics of SFC2014: interactive or pre-filled forms, automatic calculations,
  embedded controls and the rest.
* Art. 5: access through a web interface or web services; the date of electronic transmission
  is the relevant date.
* Art. 6: the Commission establishes an IT security policy and designates the persons
  responsible for it.
* Art. 7: the nomenclature of categories of intervention for the territorial cooperation goal is
  in the Annex.
* Art. 8: entry into force on the day following publication.

Assumptions:
* The content of the forms and the technical protocols are not modelled.
* The security policy is represented by its existence and by the designation of at least one
  responsible person.
-/

namespace EuLaw.Regional.SFC2014

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Establishment and content (Arts. 1 and 2) -/

/-- Art. 1: the system is established by the Commission. -/
def established (_byCommission : Bool) : Bool := true

/-- Art. 1: all official exchanges go through the system. -/
def usesSystem (_authority : String) : Bool := true

/-- Art. 2: SFC2014 contains at least the information of the models and templates. -/
def containsAtLeast (fields required : Nat) : Bool := decide (required ≤ fields)

/-- Art. 2: the required information is contained. -/
theorem contains_required : containsAtLeast 10 10 = true := by decide

/-- Art. 2: less than required is not. -/
theorem contains_less : containsAtLeast 9 10 = false := by decide

/-! ## Operation and separation of tasks (Art. 3) -/

/-- Art. 3(2): the person submitting is not the person who entered the data. -/
def separationOfTasks (samePerson : Bool) : Bool := !samePerson

/-- Art. 3(2): one person alone cannot enter and submit. -/
theorem same_person_refused : separationOfTasks true = false := rfl

/-- Art. 3(2): two different persons are accepted. -/
theorem two_persons_accepted : separationOfTasks false = true := rfl

/-- Art. 3(1): the authority enters the information it is responsible for. -/
def responsibleAuthority (_authority : String) : Bool := true

/-! ## Characteristics (Art. 4) -/

/-- Art. 4: the characteristics of SFC2014 modelled here. -/
structure Characteristics where
  /-- Interactive or pre-filled forms. -/
  forms : Bool
  /-- Automatic calculations. -/
  calculations : Bool
  /-- Embedded controls. -/
  controls : Bool

/-- Art. 4: the system has the three modelled characteristics. -/
def complete (c : Characteristics) : Bool :=
  c.forms && c.calculations && c.controls

/-- Art. 4: without the embedded controls the system is incomplete. -/
theorem incomplete_without_controls (f k : Bool) : complete ⟨f, k, false⟩ = false := by
  cases f <;> cases k <;> rfl

/-- Art. 4: with all three it is complete. -/
theorem complete_with_all : complete ⟨true, true, true⟩ = true := rfl

/-! ## Transmission (Art. 5) -/

/-- Art. 5(1): access through a web interface or through web services. -/
def accessible (webInterface webServices : Bool) : Bool :=
  webInterface || webServices

/-- Art. 5(1): web services alone suffice. -/
theorem webservices_suffice : accessible false true = true := rfl

/-- Art. 5(1): no access without either. -/
theorem no_access : accessible false false = false := rfl

/-- Art. 5(2): the date of electronic transmission is the relevant date. -/
def transmissionDate (d : Date) : Date := d

/-- Art. 5(2): the transmission date is the date of the electronic transmission. -/
theorem transmission_same (d : Date) : transmissionDate d = d := rfl

/-! ## Security (Art. 6) -/

/-- Art. 6: the security policy is established. -/
def securityPolicy (_established : Bool) : Bool := true

/-- Art. 6: at least one person is responsible for the security policy. -/
def officerDesignated (n : Nat) : Bool := decide (1 ≤ n)

/-- Art. 6: one person suffices. -/
theorem one_officer : officerDesignated 1 = true := by decide

/-- Art. 6: none is not enough. -/
theorem no_officer : officerDesignated 0 = false := by decide

/-! ## Nomenclature and entry into force (Arts. 7 and 8) -/

/-- Art. 7: the nomenclature of categories of intervention is in the Annex. -/
def annexNomenclature : Bool := true

/-- Art. 7: the Annex contains it. -/
theorem annex_contains : annexNomenclature = true := rfl

/-! Art. 8: entry into force on the day following publication, under the Official Journal
model. -/
def entryDate (publication : Date) : Date :=
  entryIntoForce publication (some .dayFollowing)

/-- Art. 8: entry into force is exactly one day after publication. -/
theorem entryDate_offset (publication : Date) :
    (entryDate publication).toDays = publication.toDays + 1 :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce_offset publication .dayFollowing 1 rfl

end EuLaw.Regional.SFC2014
