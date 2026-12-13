import EuLawLean.Time.Reg1182_71

/-!
# Transitional measures for toxic products: Directive 74/556/EEC

Source: Council Directive 74/556/EEC of 4 June 1974 laying down detailed provisions concerning
transitional measures relating to activities, trade in and distribution of toxic products and
activities entailing the professional use of such products including activities of
intermediaries, OJ L 307, 18.11.1974, p. 1, ELI
<http://data.europa.eu/eli/dir/1974/556/oj>, original text 31974L0556 (never consolidated),
retrieved from CELLAR.

The Directive lets a Member State that regulates the taking up of the trade in, distribution
or professional use of toxic products accept professional experience acquired in another
Member State as sufficient qualification, pending the coordination of national rules and the
mutual recognition of diplomas.

Checked figures and rules:
* Art. 1: beneficiaries (natural persons, companies and firms of Title I of the General
  Programmes); activities of Directive 74/557/EEC (trade in and distribution) and professional
  use of toxic products in the liberalised sectors; paid employees included.
* Art. 2, trade in and distribution of packaged products intended for the final user:
  (a) five consecutive years independent or managerial, not ceased more than two years before
  the application; (b) two years with a certificate of ability and competence; (c) three years
  with previous training attested by a recognised certificate; (d) three years non-independent
  with the certificate; (e) four years non-independent with the training certificate.
* Art. 3, professional use: (a) six years; (b) three years with the certificate; (c) four years
  with the training certificate; (d) four years non-independent with the certificate;
  (e) five years non-independent with the training certificate. Routes (a), (c) and (e) are
  excluded for eleven highly toxic products (hydrocyanic acid, hydrofluoric acid,
  acrylonitrile, liquid compressed ammonium, methyl bromide, chloropicrin, hydrogen phosphide,
  ethylene oxide, carbon disulphide, carbon tetrachloride, trichloroacetonitrile); for those,
  the certificate must name the products and the activity must not have ceased more than two
  years before the application.
* Art. 4(1): managerial capacity, as manager, deputy with equivalent responsibility, or
  head of a department or of product use.
* Art. 4(2): proof by an attestation of the Member State of origin, stating any limitation.
* Art. 5: the host Member State may apply the same limitations and extend them to products
  with the same active material or similar risks.
* Art. 6: the Directive applies until coordination provisions enter into force.
* Art. 7: national measures within six months of notification.
* Art. 8: addressed to the Member States.

Assumptions:
* Years of experience, capacity, certificates and training are inputs of a route.
* The "not ceased more than two years" condition is a Boolean input.
-/

namespace EuLaw.InternalMarket.ToxicProducts

open EuLaw.Time EuLaw.Time.Reg1182_71

/-! ## Activities (Art. 1) -/

/-- The two kinds of activity: trade in and distribution, or professional use. -/
inductive Activity where
  /-- Trade in and distribution of toxic products (Art. 2). -/
  | distribution
  /-- Professional use of toxic products (Art. 3). -/
  | professionalUse
  deriving DecidableEq, Repr

/-- Art. 1(3): paid employees are covered as well as self-employed beneficiaries. -/
def coversEmployees (_paidEmployee : Bool) : Bool := true

/-- Art. 1(3): coverage does not depend on employee status. -/
theorem employees_covered (a b : Bool) : coversEmployees a = coversEmployees b := rfl

/-! ## Routes by experience (Arts. 2 and 3) -/

/-- The capacity in which the experience was acquired. -/
inductive Capacity where
  /-- Independent or managerial capacity. -/
  | independentOrManagerial
  /-- Non-independent capacity. -/
  | nonIndependent
  deriving DecidableEq, Repr

/-- A route of experience: consecutive years, capacity, certificate of ability and competence,
    previous training. -/
structure Route where
  years : Nat
  capacity : Capacity
  certificate : Bool
  training : Bool
  deriving DecidableEq, Repr

/-- Art. 2 (trade in and distribution): the five routes of the first table. -/
def distributionSuffices (r : Route) : Bool :=
  match r.capacity with
  | .independentOrManagerial =>
    (5 ≤ r.years) || (2 ≤ r.years && r.certificate) || (3 ≤ r.years && r.training)
  | .nonIndependent =>
    (3 ≤ r.years && r.certificate) || (4 ≤ r.years && r.training)

/-- Art. 3 (professional use): the five routes of the second table. `highlyToxic` removes
    routes (a), (c) and (e). -/
def professionalUseSuffices (highlyToxic : Bool) (r : Route) : Bool :=
  match r.capacity with
  | .independentOrManagerial =>
    (!highlyToxic && 6 ≤ r.years) || (3 ≤ r.years && r.certificate) ||
      (!highlyToxic && 4 ≤ r.years && r.training)
  | .nonIndependent =>
    (4 ≤ r.years && r.certificate) || (!highlyToxic && 5 ≤ r.years && r.training)

/-- Art. 2 or 3: whether a route suffices for an activity. -/
def routeSuffices (highlyToxic : Bool) : Activity → Route → Bool
  | .distribution, r => distributionSuffices r
  | .professionalUse, r => professionalUseSuffices highlyToxic r

/-- Art. 2(a): five years of independent or managerial experience suffice for distribution. -/
theorem distribution_five_years :
    distributionSuffices ⟨5, .independentOrManagerial, false, false⟩ = true := by decide

/-- Art. 2(b): two years with the certificate suffice. -/
theorem distribution_two_years_certificate :
    distributionSuffices ⟨2, .independentOrManagerial, true, false⟩ = true := by decide

/-- Art. 2: one year alone never suffices. -/
theorem distribution_one_year (c t : Bool) :
    distributionSuffices ⟨1, .independentOrManagerial, c, t⟩ = false := by
  cases c <;> cases t <;> decide

/-- Art. 3(a): six years suffice for professional use of non-highly-toxic products. -/
theorem professional_six_years :
    professionalUseSuffices false ⟨6, .independentOrManagerial, false, false⟩ = true := by decide

/-- Art. 3: for highly toxic products, the six-year route (a) is excluded. -/
theorem highly_toxic_excludes_six_years :
    professionalUseSuffices true ⟨6, .independentOrManagerial, false, false⟩ = false := by decide

/-- Art. 3(b): with the certificate, three years suffice even for highly toxic products. -/
theorem highly_toxic_certificate :
    professionalUseSuffices true ⟨3, .independentOrManagerial, true, false⟩ = true := by decide

/-! ## Packaged products (Art. 2) -/

/-- Art. 2, last paragraph: the Article concerns packaged products in their original packaging
    for the final user. -/
def art2Applies (packagedOriginal : Bool) : Bool :=
  packagedOriginal

/-- Art. 2: no application to unpackaged products. -/
theorem art2_not_unpackaged : art2Applies false = false := rfl

/-! ## Managerial capacity and proof (Art. 4) -/

/-- Art. 4(1): the managerial posts. -/
inductive ManagerialPost where
  /-- (a): manager of the undertaking or of a branch. -/
  | manager
  /-- (b): deputy to the proprietor or manager with equivalent responsibility. -/
  | deputy
  /-- (c): head of a department, or responsible for the use of the products. -/
  | departmentHead
  deriving DecidableEq, Repr

/-- Art. 4(1): every listed post is a managerial capacity. -/
def managerialCapacity (_post : ManagerialPost) : Bool := true

/-- Art. 4(2): proof is by an attestation of the Member State of origin. -/
def proofEstablished (attestation : Bool) : Bool :=
  attestation

/-- Art. 4(2): without an attestation, the conditions are not proved. -/
theorem no_proof_without_attestation : proofEstablished false = false := rfl

/-! ## Limitations of the host Member State (Art. 5) -/

/-- Art. 5: the host Member State may exclude a product excluded at origin, or one with the
    same active material or similar risks. -/
def mayExclude (excludedAtOrigin sameActiveMaterial similarRisk : Bool) : Bool :=
  excludedAtOrigin || sameActiveMaterial || similarRisk

/-- Art. 5: a product excluded at origin may always be excluded. -/
theorem may_exclude_origin (a b : Bool) : mayExclude true a b = true := by
  simp [mayExclude]

/-- Art. 5: a product neither excluded at origin nor similar is not excluded. -/
theorem may_exclude_only (h1 : sameActiveMaterial = false) (h2 : similarRisk = false) :
    mayExclude false sameActiveMaterial similarRisk = false := by
  simp [mayExclude, h1, h2]

/-! ## Application in time and dates (Arts. 6 and 7) -/

/-- Art. 6: the Directive applies until coordination provisions enter into force. -/
def stillApplies (coordinationInForce : Bool) : Bool :=
  !coordinationInForce

/-- Art. 6: once coordination is in force, the Directive no longer applies. -/
theorem not_after_coordination : stillApplies true = false := rfl

/-- Art. 7(1): six months from notification. -/
def transpositionMonths : Nat := 6

/-- Art. 7(1): the last day of transposition, under Regulation 1182/71. -/
def transpositionDeadline (hol : List Date) (notified : Date) : Nat :=
  periodEnd hol notified (.months transpositionMonths)

/-- Art. 7(1): the deadline is at least six months after notification. -/
theorem transpositionDeadline_ge (hol : List Date) (notified : Date) :
    (notified.addMonths 6).toDays ≤ transpositionDeadline hol notified := by
  unfold transpositionDeadline transpositionMonths
  exact lastDay_le_periodEnd hol notified (.months 6)

/-- Art. 8: the addressees are the Member States alone. -/
def addressed (target : String) : Bool := target == "Member States"

/-- Art. 8: a Member State is an addressee. -/
theorem addressed_member_state : addressed "Member States" = true := rfl

end EuLaw.InternalMarket.ToxicProducts
