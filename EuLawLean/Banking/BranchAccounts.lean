import EuLawLean.Time.Calendar

/-!
# Annual accounting documents of bank branches: Directive 89/117/EEC

Source: Council Directive 89/117/EEC of 13 February 1989 on the obligations of branches
established in a Member State of credit institutions and financial institutions having their
head offices outside that Member State regarding the publication of annual accounting
documents, OJ L 44, 16.2.1989, p. 40, ELI <http://data.europa.eu/eli/dir/1989/117/oj>,
original text 31989L0117 (never consolidated), retrieved from CELLAR.

The Directive replaces the publication of annual accounts of the branch itself by the
publication of the annual accounting documents of the institution as a whole, as required by
Directive 86/635/EEC. A branch of an institution from another Member State publishes the
institution's documents; a branch of a third-country institution publishes equivalent
documents, and only where equivalence and reciprocity are not met may the Member State require
branch accounts.

Checked figures and rules:
* Art. 1(1): scope, branches of credit institutions and financial institutions with head
  office outside the Member State; for third-country institutions, a comparable legal form.
* Art. 2(1): branches of institutions from other Member States publish the documents of
  Directive 86/635/EEC Art. 44. Art. 2(2): drawn up and audited under the law of the home
  Member State. Art. 2(3): no branch annual accounts may be required. Art. 2(4): additional
  information may be required (income and costs, average staff, claims and liabilities, assets
  and off-balance-sheet items), checked by an authorised auditor.
* Art. 3(1): third-country branches publish the documents of Art. 2(1), drawn up under the law
  of the head office. Art. 3(2): if equivalent and reciprocity, Art. 2(3) applies.
  Art. 3(3): otherwise branch annual accounts may be required. Art. 3(4): the Art. 2(4)
  information and the endowment capital may be required.
* Art. 4: a Member State may require publication in its official language(s), with certified
  translations.
* Art. 5: the Contact Committee of Directive 78/660/EEC facilitates harmonised application and
  advises the Commission.
* Art. 6: transposition by 1 January 1991, first application to the financial year from
  1 January 1993 or during 1993.
* Art. 7: five years after the Art. 6(2) date, the Council examines Art. 2(4) with a view to
  eliminating the additional information.
* Art. 8: addressed to the Member States.

Assumptions:
* Equivalence of documents and reciprocity are Boolean inputs.
* The documents listed in Art. 2(1) are summarised by a Boolean duty.
-/

namespace EuLaw.Banking.BranchAccounts

open EuLaw.Time

/-! ## Scope (Art. 1) -/

/-- Where the head office of the institution is. -/
inductive HeadOffice where
  /-- In the Member State of the branch. -/
  | sameMemberState
  /-- In another Member State. -/
  | otherMemberState
  /-- In a third country. -/
  | thirdCountry
  deriving DecidableEq, Repr

/-- Art. 1(1): branches whose head office is outside the Member State, in another Member State
    or in a third country. -/
def inScope : HeadOffice → Bool
  | .sameMemberState => false
  | .otherMemberState => true
  | .thirdCountry => true

/-- Art. 1(1): a branch of a domestic institution is outside the Directive. -/
theorem same_member_state_out : inScope .sameMemberState = false := rfl

/-! ## Publication (Arts. 2 and 3) -/

/-- Arts. 2(1) and 3(1): the documents of the institution must be published. -/
def institutionDocumentsRequired (h : HeadOffice) : Bool :=
  inScope h

/-- Arts. 2(3), 3(2) and 3(3): whether the Member State may require annual accounts of the
    branch itself. Equivalence and reciprocity only matter for a third-country institution. -/
def branchAccountsMayBeRequired (h : HeadOffice) (equivalent reciprocity : Bool) : Bool :=
  match h with
  | .sameMemberState => false
  | .otherMemberState => false
  | .thirdCountry => !(equivalent && reciprocity)

/-- Art. 2(3): a branch of an institution from another Member State is never required to
    publish its own annual accounts. -/
theorem other_member_state_no_branch_accounts (e r : Bool) :
    branchAccountsMayBeRequired .otherMemberState e r = false := rfl

/-- Art. 3(2): an equivalent third-country document with reciprocity also escapes branch
    accounts. -/
theorem third_country_equivalent_no_branch_accounts :
    branchAccountsMayBeRequired .thirdCountry true true = false := rfl

/-- Art. 3(3): without equivalence, the Member State may require branch accounts. -/
theorem third_country_no_equivalence_branch_accounts (r : Bool) :
    branchAccountsMayBeRequired .thirdCountry false r = true := rfl

/-- Art. 3(3): without reciprocity, the Member State may require branch accounts. -/
theorem third_country_no_reciprocity_branch_accounts (e : Bool) :
    branchAccountsMayBeRequired .thirdCountry e false = true := by
  cases e <;> rfl

/-- Art. 2(4) and 3(4): additional information may be required of a branch in scope. -/
def additionalInformationMayBeRequired (h : HeadOffice) : Bool :=
  inScope h

/-- Art. 3(4): the endowment capital may be required only of a third-country branch. -/
def endowmentCapitalMayBeRequired (h : HeadOffice) : Bool :=
  match h with
  | .thirdCountry => true
  | _ => false

/-- Art. 3(4): no endowment capital for a branch of another Member State institution. -/
theorem no_endowment_other_member_state :
    endowmentCapitalMayBeRequired .otherMemberState = false := rfl

/-- Art. 2(4): additional information, when required, is checked by an authorised auditor. -/
def additionalInformationAudited (required auditorAuthorised : Bool) : Bool :=
  !required || auditorAuthorised

/-- Art. 2(4): required additional information is audited. -/
theorem additional_information_needs_auditor (h : auditorAuthorised = false) :
    additionalInformationAudited true auditorAuthorised = false := by
  simp [additionalInformationAudited, h]

/-! ## Language (Art. 4) -/

/-- Art. 4: a Member State may require its official language and certified translations. -/
def languageMayBeRequired : Bool := true

/-- Art. 4: the language requirement is optional. -/
theorem language_requirement_allowed : languageMayBeRequired = true := rfl

/-! ## Contact Committee (Art. 5) -/

/-- Art. 5: the tasks given to the Contact Committee of Directive 78/660/EEC. -/
inductive ContactTask where
  /-- (a): facilitate harmonised application. -/
  | harmonisedApplication
  /-- (b): advise the Commission on additions or amendments. -/
  | adviseCommission
  deriving DecidableEq, Repr

/-- Art. 5: the two tasks. -/
def contactTasks : List ContactTask := [.harmonisedApplication, .adviseCommission]

/-- Art. 5: exactly two tasks. -/
theorem contactTasks_length : contactTasks.length = 2 := rfl

/-! ## Dates (Arts. 6 and 7) -/

/-- Art. 6(1): transposition by 1 January 1991. -/
def transpositionDate : Date := ⟨1991, 1, 1⟩

/-- Art. 6(2): first application to the financial year beginning on 1 January 1993. -/
def firstApplicationDate : Date := ⟨1993, 1, 1⟩

/-- Art. 7: five years after the Art. 6(2) date. -/
def reviewDate : Date := ⟨1998, 1, 1⟩

/-- Arts. 6 and 7: transposition, first application and review are in order. -/
theorem dates_ordered : transpositionDate < firstApplicationDate ∧
    firstApplicationDate < reviewDate := by decide

/-! ## Addressees (Art. 8) -/

/-- Art. 8: the addressees are the Member States alone. -/
def addressed (target : String) : Bool := target == "Member States"

/-- Art. 8: a Member State is an addressee. -/
theorem addressed_member_state : addressed "Member States" = true := rfl

end EuLaw.Banking.BranchAccounts
