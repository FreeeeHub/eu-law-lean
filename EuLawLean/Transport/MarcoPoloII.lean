import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71

/-!
# Second Marco Polo programme: Regulation (EC) No 1692/2006

Source: Regulation (EC) No 1692/2006 of the European Parliament and of the Council of
24 October 2006 establishing the second Marco Polo programme for the granting of Community
financial assistance to improve the environmental performance of the freight transport system,
OJ L 328, 24.11.2006, p. 1, ELI <http://data.europa.eu/eli/reg/2006/1692/oj>, consolidated text
02006R1692-20091010 (amended by Regulation (EC) No 923/2009), retrieved from CELLAR.

Checked figures and rules:
* Art. 1: the Programme runs from 1 January 2007 to 31 December 2013, seven calendar years, to
  shift a substantial part of the expected growth of international road freight to short sea
  shipping, rail and inland waterways.
* Art. 2: definitions, an action reducing congestion or improving environmental performance.
* Art. 3: scope, actions involving at least two Member States, or one Member State and a close
  third country.
* Art. 4: applicants established in Member States or participating countries.
* Art. 5: eligible actions (catalyst, modal shift, common learning) and funding conditions.
* Art. 6: detailed rules.
* Art. 7: State aid may be cumulated within the Treaty limits.
* Art. 8: submission to the Commission.
* Art. 9: selection criteria.
* Art. 10: the committee, with the three-month period of Decision 1999/468/EC.
* Art. 11: the financial envelope of EUR 450 million for 2007-2013.
* Art. 12: up to 5 % of the budget for accompanying measures and evaluation.
* Art. 13: protection of the Communities' financial interests.
* Art. 14: mid-term and final evaluations, and information of the Committee at least twice a year.
* Art. 15: repeal of Regulation 1382/2003 with effect from 14 December 2006, contracts continuing.
* Art. 16: entry into force on 14 December 2006.

Assumptions:
* Amounts are in million EUR as data.
* Whether an action is eligible is an input; the Annex of selection criteria is not modelled.
-/

namespace EuLaw.Transport.MarcoPoloII

open EuLaw.Time EuLaw.Time.Reg1182_71

/-! ## Programme and scope (Arts. 1 to 3) -/

/-- Art. 1: the Programme starts on 1 January 2007. -/
def startDate : Date := ⟨2007, 1, 1⟩

/-- Art. 1: it ends on 31 December 2013. -/
def endDate : Date := ⟨2013, 12, 31⟩

/-- Art. 1: the start precedes the end. -/
theorem start_before_end : startDate.toDays < endDate.toDays := by decide

/-- Art. 1: the Programme lasts seven calendar years, 2007 to 2013. -/
theorem seven_years : endDate.year - startDate.year + 1 = 7 := rfl

/-- Art. 2: an action reduces congestion or improves environmental performance. -/
def isAction (reducesCongestion improvesEnvironment : Bool) : Bool :=
  reducesCongestion || improvesEnvironment

/-- Art. 2: an action improving the environment alone qualifies. -/
theorem environment_action : isAction false true = true := rfl

/-- Art. 2: neither gives no action. -/
theorem no_action : isAction false false = false := rfl

/-- Art. 3: an action is in scope with at least two Member States, or one and a close third
    country. -/
def inScope (memberStates : Nat) (closeThirdCountry : Bool) : Bool :=
  decide (2 ≤ memberStates) || (decide (1 ≤ memberStates) && closeThirdCountry)

/-- Art. 3: two Member States suffice. -/
theorem scope_two_states : inScope 2 false = true := by decide

/-- Art. 3: one Member State and a close third country suffice. -/
theorem scope_one_state_third_country : inScope 1 true = true := by decide

/-- Art. 3: one Member State alone does not. -/
theorem scope_one_state_alone : inScope 1 false = false := by decide

/-- Art. 3: no Member State does not. -/
theorem scope_no_state (b : Bool) : inScope 0 b = false := by
  cases b <;> decide

/-! ## Applicants and actions (Arts. 4 and 5) -/

/-- Art. 4: applicants are established in a participating country. -/
def applicantEligible (established : Bool) : Bool := established

/-- Art. 4: an unestablished applicant is not eligible. -/
theorem applicant_not_eligible : applicantEligible false = false := rfl

/-- Art. 5: the kinds of eligible action. -/
inductive ActionKind where
  /-- Catalyst actions. -/
  | catalyst
  /-- Modal shift actions. -/
  | modalShift
  /-- Common learning actions. -/
  | commonLearning
  deriving DecidableEq, Repr

/-- Art. 5: the three kinds. -/
def actionKinds : List ActionKind := [.catalyst, .modalShift, .commonLearning]

/-- Art. 5: three kinds are eligible. -/
theorem action_kinds_count : actionKinds.length = 3 := rfl

/-- Art. 5: an eligible action needs its funding conditions. -/
def eligible (kindListed conditionsMet : Bool) : Bool :=
  kindListed && conditionsMet

/-- Art. 5: without the funding conditions the action is not eligible. -/
theorem not_eligible_without_conditions (k : Bool) : eligible k false = false := by
  cases k <;> rfl

/-! ## Rules and State aid (Arts. 6 to 8) -/

/-- Art. 7: Community assistance does not prevent national State aid. -/
def stateAidAllowed (_compatibleWithTreaty : Bool) : Bool := true

/-- Art. 7: State aid is not excluded by the Programme. -/
theorem state_aid_not_excluded (b : Bool) : stateAidAllowed b = true := rfl

/-- Art. 8: submission to the Commission with all the information needed. -/
def completeSubmission (information : Bool) : Bool := information

/-- Art. 8: an incomplete submission is not complete. -/
theorem incomplete_submission : completeSubmission false = false := rfl

/-! ## Selection and committee (Arts. 9 and 10) -/

/-- Art. 9: selection follows the objectives and conditions. -/
def selected (objectivesMet conditionsMet : Bool) : Bool :=
  objectivesMet && conditionsMet

/-- Art. 9: both are needed. -/
theorem selection_needs_both (o : Bool) : selected o false = false := by
  cases o <;> rfl

/-- Art. 10: the committee period of three months, under Regulation 1182/71. -/
def committeeMonths : Nat := 3

/-- Art. 10: the end of that period. -/
def committeeDeadline (hol : List Date) (start : Date) : Nat :=
  periodEnd hol start (.months committeeMonths)

/-- Art. 10: the period lasts at least three months. -/
theorem committeeDeadline_ge (hol : List Date) (d : Date) :
    (d.addMonths 3).toDays ≤ committeeDeadline hol d := by
  unfold committeeDeadline committeeMonths
  exact lastDay_le_periodEnd hol d (.months 3)

/-! ## Budget and reserve (Arts. 11 and 12) -/

/-- Art. 11: the financial envelope, in million EUR. -/
def envelopeMillion : Nat := 450

/-- Art. 12: the reserve for accompanying measures and evaluation, 5 % in basis points. -/
def reserveBp : Nat := 500

/-- Art. 12: the reserve amount for a budget, exact in million EUR. -/
def reserveAmount (budget : Nat) : Nat := budget * reserveBp / 10000

/-- Art. 12: the reserve on the envelope is 22.5 million EUR, kept in tenths of a million. -/
theorem reserve_on_envelope : reserveAmount (envelopeMillion * 10) = 225 := by decide

/-- Art. 12: the reserve grows with the budget. -/
theorem reserve_mono {a b : Nat} (h : a ≤ b) : reserveAmount a ≤ reserveAmount b := by
  unfold reserveAmount
  exact Nat.div_le_div_right (Nat.mul_le_mul_right _ h)

/-! ## Protection, evaluation and final provisions (Arts. 13 to 16) -/

/-- Art. 13: irregularities are recovered. -/
def recovered (irregularity : Bool) : Bool := irregularity

/-- Art. 14: two evaluations, mid-term and final. -/
def evaluations : List String := ["mid-term", "final"]

/-- Art. 14: two evaluations are provided. -/
theorem evaluations_count : evaluations.length = 2 := rfl

/-- Art. 14: the Committee is informed at least twice a year. -/
def informationPerYear : Nat := 2

/-- Art. 14: whether the information is sufficient. -/
def informationSufficient (n : Nat) : Bool := decide (informationPerYear ≤ n)

/-- Art. 14: one information a year is not enough. -/
theorem one_information_not_enough : informationSufficient 1 = false := by decide

/-- Art. 15: Regulation 1382/2003 is repealed with effect from 14 December 2006. -/
def repealDate : Date := ⟨2006, 12, 14⟩

/-- Art. 16: entry into force on 14 December 2006. -/
def entryDate : Date := ⟨2006, 12, 14⟩

/-- Arts. 15 and 16: repeal and entry into force on the same day. -/
theorem repeal_eq_entry : repealDate = entryDate := rfl

/-- Art. 16: the Regulation applies from 1 January 2007, after its entry into force. -/
theorem entry_before_application : entryDate.toDays < startDate.toDays := by decide

end EuLaw.Transport.MarcoPoloII
