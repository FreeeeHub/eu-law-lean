import EuLawLean.Time.Calendar

/-!
# The European Insurance and Occupational Pensions Committee: Directive 91/675/EEC

Source: Council Directive 91/675/EEC of 19 December 1991 setting up the European Insurance and
Occupational Pensions Committee, OJ L 374, 31.12.1991, p. 32, ELI
<http://data.europa.eu/eli/dir/1991/675/oj>, consolidated version 01991L0675-20080320
(amendments by Regulation 1882/2003 and Directives 2005/1/EC and 2008/21/EC), retrieved from
CELLAR.

The Directive is a comitology act: it sets up the committee that assists the Commission in
insurance and occupational pensions matters and refers to the procedures of Decision
1999/468/EC.

Checked figures and rules:
* Art. 1(1): the Commission is assisted by the European Insurance and Occupational Pensions
  Committee.
* Art. 1(2): the chairperson of the Committee of European Insurance and Occupational Pensions
  Supervisors (now EIOPA) participates as an observer.
* Art. 1(3): the Committee may invite experts and observers.
* Art. 1(4): the Commission provides the secretariat.
* Art. 2: regulatory procedure with scrutiny, Decision 1999/468/EC Art. 5a(1) to (4) and Art. 7,
  with Art. 8.
* Art. 2a: advisory procedure, Decision 1999/468/EC Arts. 5 and 7, with Art. 8; the period of
  Art. 5(6) is three months.
* Art. 5: addressed to the Member States.
* Arts. 3 and 4 were repealed (the consolidated text shows them deleted).

Assumptions:
* The procedure attached to a reference is modelled as an enumerated type.
* Whether experts or observers are invited is an input, as the text leaves it optional.
-/

namespace EuLaw.Institutions.InsuranceCommittee

open EuLaw.Time

/-! ## The committee (Art. 1) -/

/-- Art. 1: the facts of the committee's operation. -/
structure CommitteeSetup where
  /-- The Commission assists the committee. -/
  commissionAssists : Bool
  /-- The EIOPA chairperson attends as an observer. -/
  eiopaObserver : Bool
  /-- Number of experts or observers invited (Art. 1(3)). -/
  invited : Nat
  /-- The Commission provides the secretariat. -/
  secretariatByCommission : Bool
  deriving DecidableEq, Repr

/-- Art. 1(1), (2) and (4): the Commission assists and provides the secretariat, and the EIOPA
    chairperson observes. -/
def setupLawful (s : CommitteeSetup) : Bool :=
  s.commissionAssists && s.eiopaObserver && s.secretariatByCommission

/-- Art. 1(4): the secretariat is provided by the Commission. -/
theorem secretariat_needed (s : CommitteeSetup) (h : s.secretariatByCommission = false) :
    setupLawful s = false := by
  simp [setupLawful, h]

/-- Art. 1(2): the EIOPA chairperson participates as an observer. -/
theorem observer_needed (s : CommitteeSetup) (h : s.eiopaObserver = false) :
    setupLawful s = false := by
  simp [setupLawful, h]

/-- Art. 1(3): inviting experts and observers is optional, so it never changes lawfulness. -/
theorem invited_optional (commission observer secretariat : Bool) (n m : Nat) :
    setupLawful ⟨commission, observer, n, secretariat⟩ =
      setupLawful ⟨commission, observer, m, secretariat⟩ := rfl

/-! ## The comitology procedures (Arts. 2 and 2a) -/

/-- The committee procedures of Decision 1999/468/EC used by this Directive. -/
inductive ComitologyProcedure where
  /-- Art. 2: regulatory procedure with scrutiny. -/
  | regulatoryWithScrutiny
  /-- Art. 2a: advisory procedure. -/
  | advisory
  deriving DecidableEq, Repr

/-- The article that refers to a procedure. -/
inductive ProcedureReference where
  | art2
  | art2a
  deriving DecidableEq, Repr

/-- Arts. 2 and 2a: the procedure attached to each reference. -/
def procedureFor : ProcedureReference → ComitologyProcedure
  | .art2 => .regulatoryWithScrutiny
  | .art2a => .advisory

/-- Art. 2a: the period of Decision 1999/468/EC Art. 5(6) is three months. -/
def advisoryPeriodMonths : Nat := 3

/-- Art. 2a: the advisory procedure has a three-month period. -/
theorem advisoryPeriod_eq : advisoryPeriodMonths = 3 := rfl

/-- Art. 2: reference to Art. 2 means the regulatory procedure with scrutiny. -/
theorem art2_is_scrutiny : procedureFor .art2 = .regulatoryWithScrutiny := rfl

/-- Art. 2a: reference to Art. 2a means the advisory procedure. -/
theorem art2a_is_advisory : procedureFor .art2a = .advisory := rfl

/-- Art. 2a: the two procedures are distinct. -/
theorem procedures_distinct : procedureFor .art2 ≠ procedureFor .art2a := by decide

/-! ## Addressees (Art. 5) -/

/-- Art. 5: the addressees are the Member States alone. -/
def addressed (target : String) : Bool := target == "Member States"

/-- Art. 5: a Member State is an addressee. -/
theorem addressed_member_state : addressed "Member States" = true := rfl

end EuLaw.Institutions.InsuranceCommittee
