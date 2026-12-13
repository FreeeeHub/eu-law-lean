import EuLawLean.Time.Calendar

/-!
# EEC-Switzerland direct insurance: Regulation (EEC) No 2155/91

Source: Council Regulation (EEC) No 2155/91 of 20 June 1991 laying down particular provisions
for the application of Articles 37, 39 and 40 of the Agreement between the European Economic
Community and the Swiss Confederation on direct insurance other than life assurance, OJ L 205,
27.7.1991, p. 1, ELI <http://data.europa.eu/eli/reg/1991/2155/oj>, original text 31991R2155
(never consolidated), retrieved from CELLAR.

The Regulation fixes how the Community is represented in the Joint Committee set up by the
Agreement and how the Community position is decided.

Checked figures and rules:
* Art. 1: the Community is represented on the Joint Committee by the Commission, assisted by
  representatives of the Member States.
* Art. 2: the Community position is adopted by the Council by qualified majority on a
  Commission proposal, including for decisions of the Joint Committee under Arts. 37, 39 and 40
  of the Agreement.
* Art. 3: entry into force on the day following publication (OJ, 27 July 1991, so 28 July
  1991); binding in its entirety and directly applicable in all Member States.

Assumptions:
* The number of Member State representatives is an input; the Commission alone represents the
  Community, so their assistance never replaces it.
* The voting rule is an enumerated input; the Regulation prescribes qualified majority.
-/

namespace EuLaw.InternalMarket.SwissInsurance

open EuLaw.Time

/-! ## Representation and position (Arts. 1 and 2) -/

/-- Art. 1: the Community's representation on the Joint Committee. -/
structure Representation where
  /-- The Commission is present. -/
  commission : Bool
  /-- Number of Member State representatives assisting it. -/
  memberStates : Nat
  deriving DecidableEq, Repr

/-- Art. 1: the Community is represented by the Commission, assisted by Member States. -/
def represented (r : Representation) : Bool :=
  r.commission

/-- Art. 1: Member State representatives never replace the Commission. -/
theorem no_representation_without_commission (n : Nat) :
    represented ⟨false, n⟩ = false := rfl

/-- Art. 1: with the Commission, the Community is represented. -/
theorem represented_with_commission (n : Nat) : represented ⟨true, n⟩ = true := rfl

/-- The voting rules of the Council that the Regulation could require. -/
inductive VotingRule where
  | qualifiedMajority
  | unanimity
  | simpleMajority
  deriving DecidableEq, Repr

/-- Art. 2: the Council acts by qualified majority, for the Community position and for the
    Joint Committee decisions under Arts. 37, 39 and 40 of the Agreement. -/
def councilAdopts : VotingRule → Bool
  | .qualifiedMajority => true
  | _ => false

/-- Art. 2: qualified majority suffices. -/
theorem qualified_majority_adopts : councilAdopts .qualifiedMajority = true := rfl

/-- Art. 2: unanimity is not required. -/
theorem unanimity_not_required : councilAdopts .unanimity = false := rfl

/-- Art. 2: a simple majority is not the rule. -/
theorem simple_majority_not_the_rule : councilAdopts .simpleMajority = false := rfl

/-! ## Entry into force (Art. 3) -/

/-- OJ L 205, 27 July 1991. -/
def published : Date := ⟨1991, 7, 27⟩

/-- Art. 3: the day following publication. -/
def entryIntoForce : Date := published.addDays 1

/-- Art. 3: 28 July 1991. -/
theorem entryIntoForce_eq : entryIntoForce = ⟨1991, 7, 28⟩ := by decide

/-- Art. 3: the entry into force is after publication. -/
theorem published_before_entry : published < entryIntoForce := by decide

/-- Art. 3: the Regulation binds every Member State and is directly applicable there. -/
def directlyApplicable (_memberState : String) : Bool := true

/-- Art. 3: no Member State is excepted from direct applicability. -/
theorem directly_applicable_all (s : String) : directlyApplicable s = true := rfl

end EuLaw.InternalMarket.SwissInsurance
