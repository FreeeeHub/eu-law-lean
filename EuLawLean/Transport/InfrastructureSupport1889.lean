import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal

/-!
# Special measures of Community interest for transport infrastructure: Regulation (EEC) No
1889/84

Source: Council Regulation (EEC) No 1889/84 of 26 June 1984 introducing special measures of
Community interest relating to transport infrastructure, OJ L 177, 4.7.1984, p. 4, ELI
<http://data.europa.eu/eli/reg/1984/1889/oj>, original text 31984R1889 (never consolidated),
retrieved from CELLAR.

Checked figures and rules:
* Art. 1: measures introduced in 1984 for Germany and the United Kingdom, with financial
  assistance estimated at 461 million ECU for the United Kingdom and 10 million ECU for
  Germany.
* Art. 2: projects contributing to the common transport policy and to the elimination of
  bottlenecks or the improvement of important routes, submitted with the information needed for
  assessment.
* Art. 3: eligibility criteria (international traffic, bottlenecks, access to ports and
  airports, compatibility with other policies, no distortion of competition).
* Art. 4(1) and (2): the Commission examines the projects, informs the Committee and decides on
  them.
* Art. 4(3): the overall Community contribution may not exceed 60 % of the public expenditure
  for each project or measure.
* Art. 4(4): only projects initiated after 1 January 1983, and no contribution for projects
  completed before entry into force.
* Art. 4(5): decisions are published.
* Art. 5: appropriations in the budget, advances (90 % maximum of the Community contribution,
  50 % advance, 40 % further advance after 50 % of expenditure, 10 % balance after checks).
* Art. 6: supervision by the Commission and information from the Member States.
* Art. 7: the Advisory Committee with weighted votes, the chairman not voting.
* Art. 8: the procedure with a qualified-majority opinion.
* Art. 9: publicity of the assistance.
* Art. 10: reports every six months to the Council and the Parliament.
* Art. 11: entry into force on the day of publication; binding and directly applicable.

Assumptions:
* The amounts are in million ECU as data; the projects are not listed.
* The advances are shares of the Community contribution.
-/

namespace EuLaw.Transport.InfrastructureSupport1889

open EuLaw.Time EuLaw.Time.Reg1182_71 EuLaw.Institutions.OfficialJournal

/-! ## Amounts (Art. 1) -/

/-- Art. 1: the assistance for the United Kingdom, in million ECU. -/
def unitedKingdomAmount : Nat := 461

/-- Art. 1: the assistance for the Federal Republic of Germany, in million ECU. -/
def germanyAmount : Nat := 10

/-- Art. 1: the total assistance, in million ECU. -/
def totalAmount : Nat := unitedKingdomAmount + germanyAmount

/-- Art. 1: the total is 471 million ECU. -/
theorem total_eq : totalAmount = 471 := rfl

/-- Art. 1: the United Kingdom receives the larger share. -/
theorem uk_larger : germanyAmount < unitedKingdomAmount := by decide

/-! ## Objectives and criteria (Arts. 2 and 3) -/

/-- Art. 2(1): a project qualifies if it meets a bottleneck or a route objective. -/
def qualifies (bottleneck route : Bool) : Bool := bottleneck || route

/-- Art. 2(1): either objective suffices. -/
theorem bottleneck_qualifies : qualifies true false = true := rfl

/-- Art. 2(1): without either objective it does not qualify. -/
theorem not_qualifying : qualifies false false = false := rfl

/-- Art. 3: the eligibility criteria are five. -/
def eligibilityCriteria : List String :=
  ["international and transit traffic", "bottlenecks and improvements", "access to ports and airports",
   "compatibility with other policies", "absence of distortions of competition"]

/-- Art. 3: five criteria are listed. -/
theorem criteria_count : eligibilityCriteria.length = 5 := rfl

/-- Art. 3: the project is financed wholly or in part by public authorities. -/
def publiclyFinanced (byPublicAuthority : Bool) : Bool := byPublicAuthority

/-- Art. 3: without public financing the project is not eligible. -/
theorem not_eligible_without_public_financing : publiclyFinanced false = false := rfl

/-! ## Contribution and eligibility in time (Art. 4) -/

/-- Art. 4(3): the cap, 60 % in basis points. -/
def contributionCapBp : Nat := 6000

/-- Art. 4(3): exact basis-point comparison `share / total <= cap / 100`. -/
def within (cap share total : Nat) : Bool :=
  decide (share * 10000 ≤ cap * total)

/-- Art. 4(3): 60 % is exactly at the cap. -/
theorem exactly_cap : within contributionCapBp 600 1000 = true := by decide

/-- Art. 4(3): 60.1 % is above it. -/
theorem above_cap : within contributionCapBp 601 1000 = false := by decide

/-- Art. 4(4): projects must be initiated after 1 January 1983. -/
def initiationCutoff : Date := ⟨1983, 1, 1⟩

/-- Art. 4(4): whether a project start date is eligible, strictly after the cutoff. -/
def initiatedAfter (d : Date) : Bool := decide (initiationCutoff.toDays < d.toDays)

/-- Art. 4(4): a project started on 1 January 1983 itself is not eligible. -/
theorem cutoff_day_not_eligible : initiatedAfter ⟨1983, 1, 1⟩ = false := by decide

/-- Art. 4(4): a project started on 2 January 1983 is eligible. -/
theorem day_after_eligible : initiatedAfter ⟨1983, 1, 2⟩ = true := by decide

/-- Art. 4(4): a project started in 1984 is eligible. -/
theorem project_1984_eligible : initiatedAfter ⟨1984, 3, 1⟩ = true := by decide

/-- Art. 4(5): decisions are published. -/
def decisionsPublished : Bool := true

/-! ## Advances (Art. 5) -/

/-- Art. 5(2): the maximum advance share of the Community contribution, 90 % in basis points. -/
def advanceMaxBp : Nat := 9000

/-- Art. 5(2): the first advance share when already started, 50 %. -/
def firstAdvanceBp : Nat := 5000

/-- Art. 5(2): the further advance, 40 %. -/
def furtherAdvanceBp : Nat := 4000

/-- Art. 5(3): the balance, 10 %. -/
def balanceBp : Nat := 1000

/-- Art. 5(2): the advances add up to 90 %, within the maximum. -/
theorem advances_sum : firstAdvanceBp + furtherAdvanceBp = advanceMaxBp := rfl

/-- Art. 5(2) and (3): with the balance the shares add up to the whole contribution. -/
theorem shares_total : firstAdvanceBp + furtherAdvanceBp + balanceBp = 10000 := rfl

/-- Art. 5(3): the balance is paid after the on-the-spot checks. -/
def balancePaid (checksCarriedOut : Bool) : Bool := checksCarriedOut

/-- Art. 5(3): without checks the balance is not paid. -/
theorem no_balance_without_checks : balancePaid false = false := rfl

/-! ## Supervision and committee (Arts. 6 to 8) -/

/-- Art. 6(1): the Commission supervises the implementation. -/
def supervised (_project : String) : Bool := true

/-- Art. 7(2): the chairman of the Advisory Committee does not vote. -/
def voteCount (memberStatesVotes _chairmanVotes : Nat) : Nat := memberStatesVotes

/-- Art. 7(2): the chairman's votes are never counted. -/
theorem chairman_not_counted (m c : Nat) : voteCount m c = m := rfl

/-- Art. 8(2): an opinion is adopted by a qualified majority. -/
def opinionAdopted (qualifiedMajority : Bool) : Bool := qualifiedMajority

/-- Art. 8(2): without a qualified majority the opinion is not adopted. -/
theorem no_opinion_without_qualified_majority : opinionAdopted false = false := rfl

/-! ## Publicity, reports and entry into force (Arts. 9 to 11) -/

/-- Art. 9: the assistance is publicised. -/
def publicised (_memberState : String) : Bool := true

/-- Art. 10: the Commission reports every six months. -/
def reportMonths : Nat := 6

/-- Art. 10: the report period, under Regulation 1182/71. -/
def reportDeadline (hol : List Date) (start : Date) : Nat :=
  periodEnd hol start (.months reportMonths)

/-- Art. 10: the report period is at least six months. -/
theorem report_ge (hol : List Date) (d : Date) :
    (d.addMonths 6).toDays ≤ reportDeadline hol d := by
  unfold reportDeadline reportMonths
  exact lastDay_le_periodEnd hol d (.months 6)

/-- Art. 11: entry into force on the day of publication, under the Official Journal model. -/
def entryOn (publication : Date) : Date :=
  entryIntoForce publication (some .dayOfPublication)

/-- Art. 11: entry into force is the publication day itself. -/
theorem entry_eq (d : Date) : entryOn d = d := rfl

end EuLaw.Transport.InfrastructureSupport1889
