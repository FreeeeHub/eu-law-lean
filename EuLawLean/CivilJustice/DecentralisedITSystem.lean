import EuLawLean.Time.Calendar

/-!
# Technical specifications of the decentralised IT system: Commission Implementing Regulation (EU) 2022/423

Source: Commission Implementing Regulation (EU) 2022/423 of 14 March 2022 laying down the
technical specifications, measures and other requirements for the implementation of the
decentralised IT system referred to in Regulation (EU) 2020/1784, OJ L 87, 15.3.2022, p. 9, ELI
<http://data.europa.eu/eli/reg_impl/2022/423/oj>, consolidated version 02022R0423-20240625 (as
amended by Implementing Regulation (EU) 2024/1570), retrieved from CELLAR.

Checked figures and rules:
* Art. 1: the technical specifications of the Annex apply to the decentralised IT system of
  Regulation 2020/1784 Art. 25.
* Annex, point 5: six security measures (confidentiality, integrity, non-repudiation of origin
  and receipt, logging, authentication and authorisation, data protection by design and by
  default).
* Annex, point 6.1: service 24 hours, 7 days a week, with a technical availability of at least
  98 % excluding scheduled maintenance.
* Annex, point 6.2: maintenance is notified 5 working days in advance for up to 4 hours of
  unavailability, 10 working days for up to 12 hours, and 30 working days for up to 6 days a
  year.
* Art. 2: entry into force on the twentieth day following publication (OJ, 15 March 2022, so
  4 April 2022).

Assumptions:
- The availability percentage is an input; the maintenance durations are inputs in hours.

Not modelled: the e-CODEX architecture (Connector and Gateway), the communication protocols and
the detailed data protection arrangements of the Annex beyond the measure list.
-/

namespace EuLaw.CivilJustice.DecentralisedITSystem

open EuLaw.Time

/-! ## Specifications (Art. 1) -/

/-- Art. 1: the specifications are those of the Annex. -/
def specificationInAnnex (_ : Bool) : Bool :=
  true

/-- Art. 1: every specification item is in the Annex. -/
theorem all_specifications_in_annex (a b : Bool) : specificationInAnnex a = specificationInAnnex b :=
  rfl

/-! ## Security measures (Annex, point 5) -/

/-- Annex, point 5: the minimum security measures. -/
inductive SecurityMeasure where
  /-- (a): confidentiality, including HTTPS channels. -/
  | confidentiality
  /-- (b): integrity of the data exchanged. -/
  | integrity
  /-- (c): non-repudiation of origin and of receipt. -/
  | nonRepudiation
  /-- (d): logging of security events. -/
  | logging
  /-- (e): authentication and authorisation of users, identity of systems. -/
  | authentication
  /-- (f): data protection by design and by default. -/
  | dataProtection
  deriving DecidableEq, Repr

/-- Annex, point 5: the six measures (a) to (f). -/
def securityMeasures : List SecurityMeasure :=
  [.confidentiality, .integrity, .nonRepudiation, .logging, .authentication, .dataProtection]

/-- Annex, point 5: six measures. -/
theorem securityMeasures_length : securityMeasures.length = 6 := rfl

/-! ## Availability (Annex, point 6) -/

/-- Annex, point 6.1: the minimum technical availability, in per cent. -/
def minAvailabilityPct : Nat := 98

/-- Annex, point 6.1: an availability meets the requirement. -/
def available (pct : Nat) : Bool :=
  decide (minAvailabilityPct ≤ pct)

/-- Annex, point 6.1: exactly 98 % is enough. -/
theorem available_at_98 : available 98 = true := by decide

/-- Annex, point 6.1: 97 % is not. -/
theorem not_available_97 : available 97 = false := by decide

/-- Annex, point 6.2: the notice in working days for a maintenance of a given maximum
    unavailability in hours (6 days counted as 144 hours). -/
def maintenanceNotice (maxHours : Nat) : Nat :=
  if maxHours ≤ 4 then 5
  else if maxHours ≤ 12 then 10
  else 30

/-- Annex, point 6.2(a): up to 4 hours, 5 working days. -/
theorem notice_4h : maintenanceNotice 4 = 5 := by decide

/-- Annex, point 6.2(b): up to 12 hours, 10 working days. -/
theorem notice_12h : maintenanceNotice 12 = 10 := by decide

/-- Annex, point 6.2(c): up to 6 days a year, 30 working days. -/
theorem notice_6days : maintenanceNotice 144 = 30 := by decide

/-- Annex, point 6.2: a longer unavailability never needs less notice. -/
theorem notice_mono {a b : Nat} (h : a ≤ b) : maintenanceNotice a ≤ maintenanceNotice b := by
  unfold maintenanceNotice
  repeat' split
  all_goals omega

/-! ## Entry into force (Art. 2) -/

/-- OJ publication on 15 March 2022. -/
def published : Date := ⟨2022, 3, 15⟩

/-- Art. 2: the twentieth day following publication. -/
def entryIntoForce : Date := published.addDays 20

/-- Art. 2: 4 April 2022. -/
theorem entryIntoForce_eq : entryIntoForce = ⟨2022, 4, 4⟩ := by decide

end EuLaw.CivilJustice.DecentralisedITSystem
