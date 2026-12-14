import EuLawLean.Time.Calendar

/-!
# Responsible and Audit Authorities: Commission Delegated Regulation (EU) No 1042/2014

Source: Commission Delegated Regulation (EU) No 1042/2014 of 25 July 2014 supplementing
Regulation (EU) No 514/2014 with regard to the designation and management and control
responsibilities of Responsible Authorities and with regard to status and obligations of Audit
Authorities, OJ L 289, 3.10.2014, p. 3, ELI
<http://data.europa.eu/eli/reg_del/2014/1042/oj>, consolidated version 02014R1042-20181016,
retrieved from CELLAR.

Checked figures and rules:
* Art. 5(1): the Responsible Authority may delegate tasks, with sound financial management,
  non-discrimination, visibility and no conflict of interest.
* Art. 5(2): the Act of Delegation mentions at least six elements (a) to (f): the Specific
  Regulation, the delegated tasks, verification of compliance, an organisation and control
  system, information and deadlines, and the supervision mechanism.
* Art. 5(3): communication with the Commission is never delegated; it goes through the
  Responsible Authority.
* Art. 5(4): executive powers involving a large measure of discretion and political choices are
  not delegated to a body that is not a public administration or a private body with a public
  service mission.
* Art. 5(5): the Responsible Authority remains responsible and reviews the delegated work.
* Art. 12(1): the Audit Authority is functionally independent from the Responsible Authority,
  which means no direct hierarchical relation and full autonomy in its opinions.
* Art. 13: audit work may be outsourced to a functionally independent audit body, but the Audit
  Authority remains responsible.
* Art. 15: entry into force on the day following publication (OJ, 3 October 2014, so 4 October
  2014).

Assumptions:
- The nature of the delegated authority and the list of elements are inputs.
- Independence is described by Boolean facts.

Not modelled: the designation criteria of the Annex and the detailed audit methods of Art. 14.
-/

namespace EuLaw.Migration.ResponsibleAuthorities

open EuLaw.Time

/-! ## Delegation (Art. 5) -/

/-- Art. 5(2): the elements of the Act of Delegation. -/
inductive DelegationElement where
  /-- (a): the relevant Specific Regulation. -/
  | specificRegulation
  /-- (b): the delegated tasks. -/
  | tasks
  /-- (c): verification of the beneficiaries' compliance. -/
  | verifyCompliance
  /-- (d): an organisation and management and control system. -/
  | organisationStructure
  /-- (e): information, supporting documents and time limits. -/
  | informationAndDeadlines
  /-- (f): the supervision mechanism. -/
  | supervisionMechanism
  deriving DecidableEq, Repr

/-- Art. 5(2): the six elements (a) to (f). -/
def delegationElements : List DelegationElement :=
  [.specificRegulation, .tasks, .verifyCompliance, .organisationStructure,
   .informationAndDeadlines, .supervisionMechanism]

/-- Art. 5(2): six elements. -/
theorem delegationElements_length : delegationElements.length = 6 := rfl

/-- Art. 5: the facts of a delegation. -/
structure Delegation where
  /-- The Act of Delegation is signed by both authorities. -/
  actSigned : Bool
  /-- Number of the Art. 5(2) elements included. -/
  elementsIncluded : Nat
  /-- The delegated body is a public administration or a body with a public service mission. -/
  publicOrServiceMission : Bool
  /-- The delegated powers involve a large measure of discretion and political choices. -/
  politicalDiscretion : Bool
  deriving DecidableEq, Repr

/-- Art. 5(2) and (4): a delegation is lawful with a signed act, all six elements, and no
    political discretion delegated to a non-public body. -/
def delegationLawful (d : Delegation) : Bool :=
  d.actSigned && decide (6 ≤ d.elementsIncluded) &&
    (!d.politicalDiscretion || d.publicOrServiceMission)

/-- Art. 5(2): without a signed Act of Delegation, no lawful delegation. -/
theorem no_delegation_without_act (n : Nat) (p x : Bool) :
    delegationLawful ⟨false, n, p, x⟩ = false := rfl

/-- Art. 5(4): political discretion is not delegated to a private body. -/
theorem no_political_discretion_private :
    delegationLawful ⟨true, 6, false, true⟩ = false := by decide

/-- Art. 5(4): political discretion may be delegated to a public body. -/
theorem political_discretion_public :
    delegationLawful ⟨true, 6, true, true⟩ = true := by decide

/-- Art. 5(3): communication with the Commission is never delegated. -/
def communicationDelegable (_ : Bool) : Bool :=
  false

/-- Art. 5(3): no delegation of communication with the Commission. -/
theorem communication_not_delegated : communicationDelegable true = false := rfl

/-- Art. 5(5): the Responsible Authority remains responsible for delegated tasks. -/
def remainsResponsible (_delegated : Bool) : Bool :=
  true

/-- Art. 5(5): responsibility stays with the Responsible Authority. -/
theorem responsible_always (b : Bool) : remainsResponsible b = true := rfl

/-! ## Audit Authority (Arts. 12 and 13) -/

/-- Art. 12(1): the facts about the Audit Authority's independence. -/
structure AuditAuthority where
  /-- A direct hierarchical relation with the Responsible Authority. -/
  hierarchicalRelation : Bool
  /-- Full autonomy in its opinions and declarations. -/
  fullAutonomy : Bool
  deriving DecidableEq, Repr

/-- Art. 12(1): functional independence means no hierarchical relation and full autonomy. -/
def functionallyIndependent (a : AuditAuthority) : Bool :=
  !a.hierarchicalRelation && a.fullAutonomy

/-- Art. 12(1): a hierarchical relation defeats independence. -/
theorem hierarchy_defeats (au : Bool) :
    functionallyIndependent ⟨true, au⟩ = false := rfl

/-- Art. 12(1): without autonomy, no independence. -/
theorem autonomy_needed (h : Bool) : functionallyIndependent ⟨h, false⟩ = false := by
  cases h <;> rfl

/-- Art. 13: audit work may be outsourced only to a functionally independent body. -/
def mayOutsourceAudit (auditBodyIndependent : Bool) : Bool :=
  auditBodyIndependent

/-- Art. 13: no outsourcing to a dependent body. -/
theorem no_outsourcing_dependent : mayOutsourceAudit false = false := rfl

/-- Art. 13: the Audit Authority remains responsible for outsourced work. -/
def auditAuthorityResponsible (_outsourced : Bool) : Bool :=
  true

/-- Art. 13: responsibility is never transferred. -/
theorem audit_responsibility (b : Bool) : auditAuthorityResponsible b = true := rfl

/-! ## Entry into force (Art. 15) -/

/-- OJ publication on 3 October 2014. -/
def published : Date := ⟨2014, 10, 3⟩

/-- Art. 15: entry into force on the day following publication. -/
def entryIntoForce : Date := published.addDays 1

/-- Art. 15: 4 October 2014. -/
theorem entryIntoForce_eq : entryIntoForce = ⟨2014, 10, 4⟩ := by decide

end EuLaw.Migration.ResponsibleAuthorities
