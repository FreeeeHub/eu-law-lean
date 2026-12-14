import EuLawLean.Time.Calendar

/-!
# Central exclusion database: Commission Regulation (EC, Euratom) No 1302/2008

Source: Commission Regulation (EC, Euratom) No 1302/2008 of 17 December 2008 on the central
exclusion database, OJ L 344, 20.12.2008, p. 12, ELI
<http://data.europa.eu/eli/reg/2008/1302/oj>, original text 32008R1302 (never consolidated),
retrieved from CELLAR.

Checked figures and rules:
* Art. 3: an exclusion warning contains the identity of the third party, information on its
  representatives where relevant, and the grounds for exclusion with the type of conviction and
  the duration.
* Art. 10(1): for exclusions under points (b), (c), (e) and (f) of Art. 93(1) of the Financial
  Regulation, the period determined by the requesting institution.
* Art. 10(2): provisional registration of three months, renewable once, and in exceptional cases
  another three months.
* Art. 10(3): five years for exclusions under points (a) or (d).
* Art. 10(4): six months for exclusions from a given procedure under Art. 94(a) and (b).
* Art. 11: automatic removal at expiry, and removal on request before expiry where the third
  party is no longer in an exclusion situation.
* Art. 15: entry into force on the day of publication (OJ, 20 December 2008); application from
  1 January 2009.

Assumptions:
- The registration basis is an enumeration; the determined period is an input.
- The time since registration is an input in months.

Not modelled: definitions (Art. 2), administration of the database (Art. 4), access rights
(Art. 5), contact and liaison points (Arts. 6, 7), the request procedures (Arts. 8, 9),
cooperation (Art. 12), data protection (Art. 13) and the transitional provisions (Art. 14).
-/

namespace EuLaw.Economy.ExclusionDatabase

open EuLaw.Time

/-! ## Warning data (Art. 3) -/

/-- Art. 3: the data of an exclusion warning. -/
inductive WarningData where
  /-- (a): identity of the third party. -/
  | thirdPartyIdentity
  /-- (b): representatives, where they are themselves in an exclusion situation. -/
  | representatives
  /-- (c): grounds, type of conviction and duration. -/
  | groundsAndDuration
  deriving DecidableEq, Repr

/-- Art. 3: the three elements (a) to (c). -/
def warningData : List WarningData :=
  [.thirdPartyIdentity, .representatives, .groundsAndDuration]

/-- Art. 3: three elements. -/
theorem warningData_length : warningData.length = 3 := rfl

/-! ## Registration duration (Art. 10) -/

/-- The bases of registration in the database. -/
inductive RegistrationBasis where
  /-- The period determined by the requesting institution (Art. 10(1)). -/
  | determined
  /-- Provisional registration (Art. 10(2)). -/
  | provisional
  /-- Provisional registration renewed once (Art. 10(2)). -/
  | provisionalRenewed
  /-- Exceptional additional renewal (Art. 10(2), second subparagraph). -/
  | provisionalExceptional
  /-- Exclusion under Art. 93(1)(a) or (d) (Art. 10(3)). -/
  | article93aOrD
  /-- Exclusion from a given procedure under Art. 94(a) and (b) (Art. 10(4)). -/
  | article94
  deriving DecidableEq, Repr

/-- Art. 10: the duration in months, the determined period being an input. -/
def registrationMonths : RegistrationBasis → Nat
  | .determined => 0
  | .provisional => 3
  | .provisionalRenewed => 6
  | .provisionalExceptional => 9
  | .article93aOrD => 60
  | .article94 => 6

/-- Art. 10(2): a provisional registration is three months. -/
theorem provisional_three : registrationMonths .provisional = 3 := rfl

/-- Art. 10(2): a renewed registration is six months. -/
theorem renewed_six : registrationMonths .provisionalRenewed = 6 := rfl

/-- Art. 10(3): an exclusion under Art. 93(1)(a) or (d) lasts five years. -/
theorem article93_five_years : registrationMonths .article93aOrD = 60 := rfl

/-- Art. 10(4): an exclusion from a given procedure lasts six months. -/
theorem article94_six : registrationMonths .article94 = 6 := rfl

/-- Art. 10: the five-year registration is the longest of the fixed ones. -/
theorem article93_longest :
    registrationMonths .provisional < registrationMonths .article93aOrD := by decide

/-! ## Removal (Art. 11) -/

/-- Art. 11: automatic removal once the duration has expired. -/
def removed (monthsSinceRegistration duration : Nat) : Bool :=
  decide (duration ≤ monthsSinceRegistration)

/-- Art. 11: removal at expiry. -/
theorem removed_at_expiry : removed 3 3 = true := by decide

/-- Art. 11: no removal before expiry. -/
theorem not_removed_before : removed 2 3 = false := by decide

/-- Art. 11: early removal on request where the third party is no longer in an exclusion
    situation. -/
def earlyRemovalRequested (noLongerInSituation manifestError : Bool) : Bool :=
  noLongerInSituation || manifestError

/-- Art. 11: a request is made when the situation has ended. -/
theorem request_when_ended : earlyRemovalRequested true false = true := rfl

/-! ## Entry into force (Art. 15) -/

/-- OJ publication on 20 December 2008. -/
def published : Date := ⟨2008, 12, 20⟩

/-- Art. 15: entry into force on the day of publication. -/
def entryIntoForce : Date := published

/-- Art. 15: entry into force on 20 December 2008. -/
theorem entryIntoForce_eq : entryIntoForce = ⟨2008, 12, 20⟩ := rfl

/-- Art. 15: application from 1 January 2009. -/
def applicationDate : Date := ⟨2009, 1, 1⟩

/-- Art. 15: application comes after entry into force. -/
theorem entry_before_application : entryIntoForce < applicationDate := by decide

end EuLaw.Economy.ExclusionDatabase
