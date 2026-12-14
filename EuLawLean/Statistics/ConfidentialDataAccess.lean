import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal

/-!
# Access to confidential data for scientific purposes: Regulation (EU) No 557/2013

Source: Commission Regulation (EU) No 557/2013 of 17 June 2013 implementing Regulation (EC) No
223/2009 on European statistics as regards access to confidential data for scientific purposes,
OJ L 164, 18.6.2013, p. 16, ELI <http://data.europa.eu/eli/reg/2013/557/oj>, original text
32013R0557 (never consolidated), retrieved from CELLAR.

Checked figures and rules:
* Art. 1: conditions of access to confidential data transmitted to Eurostat for scientific
  analyses, and cooperation with the national statistical authorities.
* Art. 2: definitions, including secure-use files and scientific-use files.
* Art. 3: access only on five cumulative conditions (recognised research entity, appropriate
  proposal, type of data indicated, accredited access facility, approval of the national
  statistical authority that provided the data).
* Art. 4: recognition criteria for research entities.
* Art. 5: the content of the research proposal (legitimate purpose, explanation why
  non-confidential data do not suffice, entity, researchers, facilities, data sets and methods,
  intended results).
* Art. 6: approval of the national statistical authority, whose position is submitted within
  four weeks of receiving the assessment report.
* Art. 7: secure-use files only in accredited facilities, with results checked before release;
  scientific-use files under appropriate conditions.
* Art. 8: accredited access facilities located in national statistical authorities, or outside
  with the prior explicit approval of the data provider.
* Art. 9: information of the ESS Committee and publication of guidelines.
* Art. 10: repeal of Regulation 831/2002.
* Art. 11: entry into force on the twentieth day following publication.

Assumptions:
* Each condition is a Boolean input.
* The content of the data files is not modelled.
-/

namespace EuLaw.Statistics.ConfidentialDataAccess

open EuLaw.Time EuLaw.Time.Reg1182_71 EuLaw.Institutions.OfficialJournal

/-! ## Kinds of data (Art. 2) -/

/-- Art. 2: secure-use files (no further disclosure control) or scientific-use files. -/
inductive DataFile where
  /-- Secure-use file. -/
  | secureUse
  /-- Scientific-use file. -/
  | scientificUse
  deriving DecidableEq, Repr

/-- Art. 2: both kinds allow only indirect identification. -/
def indirectOnly (_f : DataFile) : Bool := true

/-- Art. 2: both kinds are indirect only. -/
theorem indirect_both (f : DataFile) : indirectOnly f = true := by cases f <;> rfl

/-! ## The five conditions (Art. 3) -/

/-- Art. 3: the five conditions (a) to (e). -/
structure Conditions where
  /-- (a) A recognised research entity. -/
  recognisedEntity : Bool
  /-- (b) An appropriate research proposal. -/
  proposal : Bool
  /-- (c) The type of data indicated. -/
  typeIndicated : Bool
  /-- (d) An accredited access facility. -/
  accreditedFacility : Bool
  /-- (e) The approval of the data-providing authority. -/
  authorityApproval : Bool

/-- Art. 3: access is granted only if all five conditions hold. -/
def accessGranted (c : Conditions) : Bool :=
  c.recognisedEntity && c.proposal && c.typeIndicated && c.accreditedFacility &&
    c.authorityApproval

/-- Art. 3: all five together are necessary and sufficient. -/
theorem access_iff (c : Conditions) :
    accessGranted c = true ↔
      c.recognisedEntity = true ∧ c.proposal = true ∧ c.typeIndicated = true ∧
        c.accreditedFacility = true ∧ c.authorityApproval = true := by
  cases c with
  | mk a b c d e =>
    cases a <;> cases b <;> cases c <;> cases d <;> cases e <;> simp [accessGranted]

/-- Art. 3: without the national authority's approval there is no access. -/
theorem no_access_without_authority (a b c d : Bool) :
    accessGranted ⟨a, b, c, d, false⟩ = false := by
  cases a <;> cases b <;> cases c <;> cases d <;> rfl

/-- Art. 3: without a recognised entity there is no access. -/
theorem no_access_without_entity (b c d e : Bool) :
    accessGranted ⟨false, b, c, d, e⟩ = false := by
  cases b <;> cases c <;> cases d <;> cases e <;> rfl

/-! ## Research entities and proposals (Arts. 4 and 5) -/

/-- Art. 4: an entity is recognised only if its purpose includes research and it has a record of
    quality research. -/
def entityRecognised (purposeIncludesResearch qualityRecord : Bool) : Bool :=
  purposeIncludesResearch && qualityRecord

/-- Art. 4: both are needed. -/
theorem entity_needs_both (q : Bool) : entityRecognised false q = false := by
  cases q <;> rfl

/-- Art. 5: the elements of the proposal, (a) to (g). -/
def proposalElements : List String :=
  ["legitimate purpose", "why non-confidential data do not suffice", "requesting entity",
   "individual researchers", "access facilities", "data sets and methods", "intended results"]

/-- Art. 5: seven elements are required. -/
theorem proposal_count : proposalElements.length = 7 := rfl

/-- Art. 5: a proposal is complete with all its elements. -/
def proposalComplete (provided : Nat) : Bool := decide (proposalElements.length ≤ provided)

/-- Art. 5: six elements are not enough. -/
theorem proposal_incomplete : proposalComplete 6 = false := by decide

/-- Art. 5: seven suffice. -/
theorem proposal_full : proposalComplete 7 = true := by decide

/-! ## Position of the national authorities (Art. 6) -/

/-- Art. 6(1): the authority submits its position within four weeks. -/
def positionWeeks : Nat := 4

/-- Art. 6(1): four weeks in days. -/
def positionDays : Nat := 7 * positionWeeks

/-- Art. 6(1): twenty-eight days. -/
theorem position_days : positionDays = 28 := rfl

/-- Art. 6(1): the deadline under Regulation 1182/71. -/
def positionDeadline (hol : List Date) (received : Date) : Nat :=
  periodEnd hol received (.days positionDays)

/-- Art. 6(1): the position period is at least 28 days. -/
theorem positionDeadline_ge (hol : List Date) (d : Date) :
    d.toDays + 28 ≤ positionDeadline hol d := by
  unfold positionDeadline positionDays positionWeeks
  exact days_le_periodEnd hol d 28

/-- Art. 6(1): access requires the authority's approval. -/
def authorityApproved (approved : Bool) : Bool := approved

/-- Art. 6(1): without approval access is refused. -/
theorem refused_without_approval : authorityApproved false = false := rfl

/-! ## Files and facilities (Arts. 7 and 8) -/

/-- Art. 7(1): results of research on secure-use files are checked before release. -/
def mayRelease (checked : Bool) : Bool := checked

/-- Art. 7(1): unchecked results are never released. -/
theorem no_release_unchecked : mayRelease false = false := rfl

/-- Art. 8(2): a facility is inside a national statistical authority, or outside with explicit
    approval. -/
def facilityAllowed (withinAuthority explicitApproval : Bool) : Bool :=
  withinAuthority || explicitApproval

/-- Art. 8(2): outside without approval is not allowed. -/
theorem outside_not_allowed : facilityAllowed false false = false := rfl

/-- Art. 8(2): outside with approval is allowed. -/
theorem outside_with_approval : facilityAllowed false true = true := rfl

/-! ## Organisation, repeal and entry into force (Arts. 9 to 11) -/

/-- Art. 9: the ESS Committee is informed. -/
def committeeInformed (_informed : Bool) : Bool := true

/-- Art. 9: guidelines are published. -/
def guidelinesPublished : Bool := true

/-- Art. 10: the repealed Regulation. -/
def repealedRegulation : String := "831/2002"

/-- Art. 10: Regulation 831/2002 is repealed. -/
theorem repealed : repealedRegulation = "831/2002" := rfl

/-- Art. 11: entry into force on the twentieth day following publication, under the Official
    Journal model. -/
def entryDate (publication : Date) : Date :=
  entryIntoForce publication (some .twentiethDay)

/-- Art. 11: entry into force is exactly 20 days after publication. -/
theorem entryDate_offset (publication : Date) :
    (entryDate publication).toDays = publication.toDays + 20 :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce_offset publication .twentiethDay 20 rfl

end EuLaw.Statistics.ConfidentialDataAccess
