import EuLawLean.Institutions.OfficialJournal

/-!
# Access to GMES (Copernicus) data and service information: Delegated Regulation (EU) No
1159/2013

Source: Commission Delegated Regulation (EU) No 1159/2013 of 12 July 2013 supplementing
Regulation (EU) No 911/2010 on the European Earth monitoring programme (GMES) by laying down
registration and licensing conditions for GMES users and defining criteria for restricting
access to GMES dedicated data and GMES service information, OJ L 309, 19.11.2013, p. 1, ELI
<http://data.europa.eu/eli/reg_del/2013/1159/oj>, original text 32013R1159 (never consolidated),
retrieved from CELLAR.

Checked figures and rules:
* Art. 1: subject matter, open access, restriction criteria and registration conditions.
* Art. 2: definitions, GMES services, service information, view and download services.
* Art. 3: free, full and open access to dedicated data and service information, subject to the
  conditions of Arts. 4 to 10 and the restrictions of Arts. 11 to 16.
* Art. 4: free access through the dissemination platforms.
* Art. 5: at least one set of characteristics, format and dissemination media per type of data.
* Art. 6: dissemination through platforms provided or supervised by the Commission.
* Art. 7: uses allowed in so far as lawful: reproduction, distribution, communication to the
  public, adaptation, modification and combination.
* Art. 8: users inform the public of the source and do not convey an impression of endorsement.
* Art. 9: no express or implied warranty.
* Art. 10: registration where access is restricted under Art. 12.
* Art. 11: conflicting rights, international agreements and intellectual property.
* Art. 12: protection of security interests where there is an unacceptable risk.
* Art. 13: sensitivity criteria for dedicated data.
* Art. 14: sensitivity criteria for service information.
* Art. 15: reassessment of sensitivity.
* Art. 16: balance of security interests against user interests and societal benefits.
* Art. 17: reservation of access where requests exceed capacity.
* Art. 18: registration free of charge, once, accepted automatically.
* Art. 19: entry into force on the twentieth day following publication.

Assumptions: the technical formats and the security assessments are inputs; the Annex of sensor
characteristics is not modelled.
-/

namespace EuLaw.Environment.GMESDataAccess

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Open dissemination (Arts. 3 to 6) -/

/-- Art. 3: access is free, full and open unless a restriction applies. -/
def accessGranted (restricted : Bool) : Bool := !restricted

/-- Art. 3: without restriction access is granted. -/
theorem access_without_restriction : accessGranted false = true := rfl

/-- Art. 3: with a restriction access is not granted. -/
theorem no_access_with_restriction : accessGranted true = false := rfl

/-- Art. 4: access is free of charge. -/
def freeAccess (_charge : Nat) : Bool := true

/-- Art. 4: no charge is asked. -/
theorem free_of_charge (c : Nat) : freeAccess c = true := rfl

/-- Art. 5: at least one set of characteristics is defined per type of data. -/
def atLeastOneFormat (sets : Nat) : Bool := decide (1 ≤ sets)

/-- Art. 5: zero format is not enough. -/
theorem no_format : atLeastOneFormat 0 = false := by decide

/-- Art. 6: dissemination goes through the GMES platforms. -/
def viaPlatform (_platform : String) : Bool := true

/-! ## Conditions of use (Arts. 7 to 9) -/

/-- Art. 7: the permitted uses. -/
inductive Use where
  /-- Reproduction. -/
  | reproduction
  /-- Distribution. -/
  | distribution
  /-- Communication to the public. -/
  | communication
  /-- Adaptation, modification. -/
  | adaptation
  /-- Combination with other information. -/
  | combination
  deriving DecidableEq, Repr

/-- Art. 7: the five uses. -/
def uses : List Use := [.reproduction, .distribution, .communication, .adaptation, .combination]

/-- Art. 7: five uses are allowed. -/
theorem uses_count : uses.length = 5 := rfl

/-- Art. 7: any of them is lawful in so far as the use is lawful. -/
def useLawful (lawful : Bool) : Bool := lawful

/-- Art. 8: users state the source. -/
def sourceStated (stated : Bool) : Bool := stated

/-- Art. 8: no impression of endorsement may be conveyed. -/
def noEndorsement (endorsementImplied : Bool) : Bool := !endorsementImplied

/-- Art. 8: without endorsement implied the condition is met. -/
theorem no_endorsement_ok : noEndorsement false = true := rfl

/-- Art. 9: no warranty is given. -/
def warranty (_kind : String) : Bool := false

/-- Art. 9: no warranty, express or implied. -/
theorem no_warranty (k : String) : warranty k = false := rfl

/-! ## Restrictions (Arts. 10 to 16) -/

/-- Art. 10: under a restriction users register to be unequivocally identified. -/
def registerRequired (restricted : Bool) : Bool := restricted

/-- Art. 10: a restricted access requires registration. -/
theorem registration_under_restriction : registerRequired true = true := rfl

/-- Art. 11: a conflicting right may limit dissemination. -/
def conflictLimits (conflicting : Bool) : Bool := conflicting

/-- Art. 12: a security restriction needs an unacceptable risk. -/
def mayRestrictForSecurity (unacceptableRisk : Bool) : Bool := unacceptableRisk

/-- Art. 12: with such a risk the Commission restricts access. -/
theorem restrict_on_unacceptable_risk : mayRestrictForSecurity true = true := rfl

/-- Art. 13: the sensitivity criteria for dedicated data. -/
def dataSensitivityCriteria : List String :=
  ["technical characteristics", "critical infrastructure area", "security vulnerabilities",
   "likely tactical or operational use"]

/-- Art. 13: four criteria are listed. -/
theorem data_criteria_count : dataSensitivityCriteria.length = 4 := rfl

/-- Art. 14: the sensitivity criteria for service information. -/
def serviceSensitivityCriteria : List String :=
  ["sensitivity of inputs", "time between acquisition and dissemination",
   "critical infrastructure area", "security vulnerabilities and likely use"]

/-- Art. 14: four criteria are listed. -/
theorem service_criteria_count : serviceSensitivityCriteria.length = 4 := rfl

/-- Art. 15: reassessment is possible when the conditions changed. -/
def reassessment (conditionsChanged : Bool) : Bool := conditionsChanged

/-- Art. 16: the balance weighs the security interests against the benefits of dissemination. -/
structure Balance where
  /-- The weight of security interests. -/
  security : Nat
  /-- The weight of user, environmental, societal and economic benefits. -/
  benefits : Nat

/-- Art. 16: dissemination prevails when the benefits outweigh the security interests. -/
def disseminationPrevails (b : Balance) : Bool := decide (b.security ≤ b.benefits)

/-- Art. 16: with equal weights dissemination is allowed. -/
theorem prevails_on_tie : disseminationPrevails ⟨3, 3⟩ = true := by decide

/-- Art. 16: with heavier security interests access is restricted. -/
theorem restricted_when_security_heavier : disseminationPrevails ⟨4, 3⟩ = false := by decide

/-! ## Capacity and registration (Arts. 17 and 18) -/

/-- Art. 17: when requests exceed capacity, access may be reserved to a class of users. -/
def reservationNeeded (requests capacity : Nat) : Bool := decide (capacity < requests)

/-- Art. 17: with more requests than capacity, reservation is needed. -/
theorem reservation_when_exceeded : reservationNeeded 11 10 = true := by decide

/-- Art. 17: within capacity no reservation is needed. -/
theorem no_reservation_within : reservationNeeded 10 10 = false := by decide

/-- Art. 18: registration is free. -/
def registrationFree (_fee : Nat) : Bool := true

/-- Art. 18: registration is needed once only, later registrations being accepted
    automatically. -/
def alreadyRegistered (registered : Bool) : Bool := registered

/-- Art. 18: an unregistered user registers. -/
theorem unregistered_registers : alreadyRegistered false = false := rfl

/-- Art. 18: a registered user does not register again. -/
theorem registered_does_not_register : alreadyRegistered true = true := rfl

/-! ## Entry into force (Art. 19) -/

/-- Art. 19: entry into force on the twentieth day following publication, under the Official
    Journal model. -/
def entryDate (publication : Date) : Date :=
  entryIntoForce publication (some .twentiethDay)

/-- Art. 19: entry into force is exactly 20 days after publication. -/
theorem entryDate_offset (publication : Date) :
    (entryDate publication).toDays = publication.toDays + 20 :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce_offset publication .twentiethDay 20 rfl

end EuLaw.Environment.GMESDataAccess
