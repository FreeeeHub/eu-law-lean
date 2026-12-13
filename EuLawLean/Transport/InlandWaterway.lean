import EuLawLean.Time.Calendar

/-!
# Inland waterway transport between Member States: Regulation (EC) No 1356/96

Source: Council Regulation (EC) No 1356/96 of 8 July 1996 on common rules applicable to the
transport of goods or passengers by inland waterway between Member States with a view to
establishing freedom to provide such transport services, OJ L 175, 13.7.1996, p. 7, ELI
<http://data.europa.eu/eli/reg/1996/1356/oj>, original text 31996R1356 (never consolidated),
retrieved from CELLAR.

The Regulation opens the market for inland waterway transport of goods and passengers between
Member States, including transit, to any operator established and authorised in a Member State,
without discrimination on grounds of nationality or place of establishment.

Checked figures and rules:
* Art. 1: transport of goods or passengers by inland waterway between Member States and in
  transit through them.
* Art. 2: the operator is established in a Member State under its law, is entitled there to
  carry out international inland waterway transport, uses vessels registered in a Member State
  or holding a certificate of membership of a Member State fleet, and meets the conditions of
  Art. 2 of Regulation 3921/91.
* Art. 3: the rights of third-country operators under the Mannheim and Belgrade Conventions,
  and under the Community's international obligations, are unaffected.
* Art. 4: entry into force on the twentieth day following publication (OJ, 13 July 1996, so
  2 August 1996); binding in its entirety and directly applicable.

Assumptions:
* The facts of an operator are Boolean inputs; the conditions of Regulation 3921/91 are
  summarised by one input.
* Nationality is a String; discrimination is checked as a separate prohibition.
-/

namespace EuLaw.Transport.InlandWaterway

open EuLaw.Time

/-! ## Scope (Art. 1) -/

/-- Art. 1: the transport is by inland waterway, between Member States or in transit. -/
def inScope (inlandWaterway betweenMemberStates transit : Bool) : Bool :=
  inlandWaterway && (betweenMemberStates || transit)

/-- Art. 1: transit is within the scope. -/
theorem transit_in_scope (t : Bool) : inScope true false t = t := by
  simp [inScope]

/-- Art. 1: a non-inland-waterway transport is outside the scope. -/
theorem not_inland_out (a b : Bool) : inScope false a b = false := rfl

/-! ## Access of operators (Art. 2) -/

/-- Art. 2: the facts of an operator seeking to carry out the transport. -/
structure Operator where
  /-- Established in a Member State in accordance with its laws. -/
  established : Bool
  /-- Entitled in that Member State to carry out international inland waterway transport. -/
  entitled : Bool
  /-- Uses vessels registered in a Member State, or with a certificate of fleet membership. -/
  vesselRegisteredOrFleet : Bool
  /-- Meets the conditions of Regulation 3921/91 Art. 2. -/
  meets3921 : Bool
  deriving DecidableEq, Repr

/-- Art. 2: the four conditions of the right of access. -/
def accessAllowed (o : Operator) : Bool :=
  o.established && o.entitled && o.vesselRegisteredOrFleet && o.meets3921

/-- Art. 2: an operator not established in a Member State has no right of access. -/
theorem access_needs_establishment (o : Operator) (h : o.established = false) :
    accessAllowed o = false := by
  simp [accessAllowed, h]

/-- Art. 2: an operator not entitled in its Member State has no right of access. -/
theorem access_needs_entitlement (o : Operator) (h : o.entitled = false) :
    accessAllowed o = false := by
  simp [accessAllowed, h]

/-- Art. 2: an operator without a registered vessel or fleet certificate has no right of
    access. -/
theorem access_needs_vessel (o : Operator) (h : o.vesselRegisteredOrFleet = false) :
    accessAllowed o = false := by
  simp [accessAllowed, h]

/-- Art. 2: an operator not meeting Regulation 3921/91 Art. 2 has no right of access. -/
theorem access_needs_3921 (o : Operator) (h : o.meets3921 = false) :
    accessAllowed o = false := by
  simp [accessAllowed, h]

/-- Art. 2: access is the same whatever the operator's nationality. -/
def accessIgnoresNationality (_nationality : String) (o : Operator) : Bool :=
  accessAllowed o

/-- Art. 2: nationality never changes access. -/
theorem nationality_irrelevant (n m : String) (o : Operator) :
    accessIgnoresNationality n o = accessIgnoresNationality m o := rfl

/-! ## Third-country rights (Art. 3) -/

/-- Art. 3: the rights under the Mannheim or Belgrade Convention, or under international
    obligations, are preserved. -/
def conventionRightsPreserved (convention : Bool) : Bool :=
  convention

/-- Art. 3: a right under a Convention is preserved. -/
theorem convention_right_preserved : conventionRightsPreserved true = true := rfl

/-! ## Entry into force (Art. 4) -/

/-- OJ L 175, 13 July 1996. -/
def published : Date := ⟨1996, 7, 13⟩

/-- Art. 4: the twentieth day following publication. -/
def entryIntoForce : Date := published.addDays 20

/-- Art. 4: 2 August 1996. -/
theorem entryIntoForce_eq : entryIntoForce = ⟨1996, 8, 2⟩ := by decide

/-- Art. 4: entry into force is after publication. -/
theorem published_before_entry : published < entryIntoForce := by decide

/-- Art. 4: directly applicable in every Member State. -/
def directlyApplicable (_memberState : String) : Bool := true

/-- Art. 4: no Member State is excepted from direct applicability. -/
theorem directly_applicable_all (s : String) : directlyApplicable s = true := rfl

end EuLaw.Transport.InlandWaterway
