import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal

/-!
# Special measures of Community interest in employment: Regulation (EEC) No 1888/84

Source: Council Regulation (EEC) No 1888/84 of 26 June 1984 introducing special measures of
Community interest in the field of employment, OJ L 177, 4.7.1984, p. 1, ELI
<http://data.europa.eu/eli/reg/1984/1888/oj>, original text 31984R1888 (never consolidated),
retrieved from CELLAR.

Checked figures and rules:
* Art. 1: measures introduced in 1984 for the United Kingdom, with financial assistance
  estimated at 275 million ECU.
* Art. 2(1): assistance for schemes or measures pursuing employment-policy objectives reflecting
  Community priorities, in particular for the categories most seriously affected by
  unemployment, creating additional job opportunities for the currently unemployed, encouraging
  early retirement and creating opportunities for those categories.
* Art. 2(2) and (3): schemes submitted with all the information needed for assessment, and
  further information on request.
* Art. 3: eligibility where the schemes are financed by public authorities and meet three
  criteria: serving the Community's employment policy objectives, compatible with other
  Community policies, no distortion of competition.
* Art. 4(3): the overall Community contribution may not exceed 60 % of the public expenditure.
* Art. 4(4): only schemes initiated after 1 January 1983, and no contribution for completed
  schemes.
* Art. 4(5): the decisions are published.
* Art. 5: advances of 50 % and 40 %, capped at 90 % in total, and the 10 % balance after checks.
* Art. 6: supervision by the Commission, supporting documents kept for three years from the
  transfer of the balance.
* Art. 7: the Advisory Committee, with weighted votes and a chairman who does not vote.
* Art. 8: the procedure, with a qualified-majority opinion.
* Art. 9: publicity of the assistance.
* Art. 10: reports every six months to the Council and the Parliament.
* Art. 11: entry into force on the day of publication.

Assumptions: the schemes themselves are not modelled; the UK amount is in million ECU.
-/

namespace EuLaw.Social.EmploymentMeasures1984

open EuLaw.Time EuLaw.Time.Reg1182_71 EuLaw.Institutions.OfficialJournal

/-! ## Amount (Art. 1) -/

/-- Art. 1: the assistance for the United Kingdom, in million ECU. -/
def unitedKingdomAmount : Nat := 275

/-- Art. 1: the amount is positive. -/
theorem amount_positive : 0 < unitedKingdomAmount := by decide

/-! ## Schemes and eligibility (Arts. 2 and 3) -/

/-- Art. 2(1): a scheme creates additional job opportunities for the currently unemployed. -/
def createsOpportunities (unemployedBenefit : Bool) : Bool := unemployedBenefit

/-- Art. 2(1): early retirement for older workers is encouraged. -/
def earlyRetirement (_encouraged : Bool) : Bool := true

/-- Art. 3: a scheme is eligible if publicly financed and meeting the three criteria. -/
def eligible (publiclyFinanced objectiveCompatible noDistortion : Bool) : Bool :=
  publiclyFinanced && objectiveCompatible && noDistortion

/-- Art. 3: without public financing the scheme is not eligible. -/
theorem not_eligible_without_public_financing (o d : Bool) :
    eligible false o d = false := by
  cases o <;> cases d <;> rfl

/-- Art. 3: with everything met the scheme is eligible. -/
theorem eligible_when_all : eligible true true true = true := rfl

/-! ## Contribution and time (Art. 4) -/

/-- Art. 4(3): the cap, 60 % in basis points. -/
def contributionCapBp : Nat := 6000

/-- Art. 4(3): exact basis-point comparison `share / total <= cap / 100`. -/
def within (cap share total : Nat) : Bool :=
  decide (share * 10000 ≤ cap * total)

/-- Art. 4(3): 60 % is exactly at the cap. -/
theorem exactly_cap : within contributionCapBp 600 1000 = true := by decide

/-- Art. 4(3): 60.1 % is above it. -/
theorem above_cap : within contributionCapBp 601 1000 = false := by decide

/-- Art. 4(4): schemes must be initiated after 1 January 1983. -/
def initiationCutoff : Date := ⟨1983, 1, 1⟩

/-- Art. 4(4): eligibility of a start date, strictly after the cutoff. -/
def initiatedAfter (d : Date) : Bool := decide (initiationCutoff.toDays < d.toDays)

/-- Art. 4(4): the cutoff day itself is not eligible. -/
theorem cutoff_not_eligible : initiatedAfter ⟨1983, 1, 1⟩ = false := by decide

/-- Art. 4(4): the next day is. -/
theorem next_day_eligible : initiatedAfter ⟨1983, 1, 2⟩ = true := by decide

/-- Art. 4(5): the decisions are published. -/
def decisionsPublished : Bool := true

/-! ## Advances (Art. 5) -/

/-- Art. 5(2): the maximum advance, 90 %. -/
def advanceMaxBp : Nat := 9000

/-- Art. 5(2): the first advance, 50 %. -/
def firstAdvanceBp : Nat := 5000

/-- Art. 5(2): the further advance, 40 %. -/
def furtherAdvanceBp : Nat := 4000

/-- Art. 5(3): the balance, 10 %. -/
def balanceBp : Nat := 1000

/-- Art. 5: the advances add up to the maximum of 90 %. -/
theorem advances_sum : firstAdvanceBp + furtherAdvanceBp = advanceMaxBp := rfl

/-- Art. 5: the shares add up to the whole contribution. -/
theorem shares_total : firstAdvanceBp + furtherAdvanceBp + balanceBp = 10000 := rfl

/-- Art. 5(3): the balance is paid only after the checks. -/
def balancePaid (checksCarriedOut : Bool) : Bool := checksCarriedOut

/-- Art. 5(3): without checks no balance. -/
theorem no_balance_without_checks : balancePaid false = false := rfl

/-! ## Supervision (Art. 6) -/

/-- Art. 6(1): the supporting documents are kept three years from the transfer of the balance. -/
def documentYears : Nat := 3

/-- Art. 6(1): the year after which documents may be discarded. -/
def documentDeadline (transferYear : Nat) : Nat := transferYear + documentYears

/-- Art. 6(1): documents are kept beyond the transfer year. -/
theorem kept_beyond_transfer (y : Nat) : y < documentDeadline y := by
  unfold documentDeadline documentYears
  omega

/-! ## Committee and procedure (Arts. 7 and 8) -/

/-- Art. 7(2): the chairman of the Advisory Committee does not vote. -/
def voteCount (memberStatesVotes _chairmanVotes : Nat) : Nat := memberStatesVotes

/-- Art. 7(2): the chairman's votes are never counted. -/
theorem chairman_not_counted (m c : Nat) : voteCount m c = m := rfl

/-- Art. 8(2): an opinion is adopted by qualified majority. -/
def opinionAdopted (qualifiedMajority : Bool) : Bool := qualifiedMajority

/-- Art. 8(2): without a qualified majority the opinion is not adopted. -/
theorem no_opinion_without_qualified_majority : opinionAdopted false = false := rfl

/-! ## Publicity, reports and entry into force (Arts. 9 to 11) -/

/-- Art. 9: the assistance is publicised. -/
def publicised (_memberState : String) : Bool := true

/-- Art. 10: the Commission reports every six months. -/
def reportMonths : Nat := 6

/-- Art. 10: the end of a report period, under Regulation 1182/71. -/
def reportDeadline (hol : List Date) (start : Date) : Nat :=
  periodEnd hol start (.months reportMonths)

/-- Art. 10: the report period is at least six months. -/
theorem report_ge (hol : List Date) (d : Date) :
    (d.addMonths 6).toDays ≤ reportDeadline hol d := by
  unfold reportDeadline reportMonths
  exact lastDay_le_periodEnd hol d (.months 6)

/-- Art. 11: entry into force on the day of publication, under the Official Journal model. -/
def entryOn (d : Date) : Date :=
  entryIntoForce d (some .dayOfPublication)

/-- Art. 11: entry into force is the publication day itself. -/
theorem entry_eq (d : Date) : entryOn d = d := rfl

end EuLaw.Social.EmploymentMeasures1984
