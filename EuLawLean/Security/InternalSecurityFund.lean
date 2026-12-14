import EuLawLean.Time.Calendar

/-!
# Internal Security Fund, police cooperation: Regulation (EU) No 513/2014

Source: Regulation (EU) No 513/2014 of the European Parliament and of the Council of 16 April
2014 establishing, as part of the Internal Security Fund, the instrument for financial support
for police cooperation, preventing and combating crime, and crisis management and repealing
Council Decision 2007/125/JHA, OJ L 150, 20.5.2014, p. 93, ELI
<http://data.europa.eu/eli/reg/2014/513/oj>, original text 32014R0513 (never consolidated),
retrieved from CELLAR.

The Instrument finances police cooperation, crime prevention and crisis management from 2014 to
2020, with national programmes under shared management and Union actions, technical assistance
and emergency assistance under direct and indirect management.

Checked figures and rules:
* Art. 1: the Instrument is part of the Internal Security Fund, with Regulation 515/2014, for
  1 January 2014 to 31 December 2020; no double funding of the same purpose.
* Art. 3: two specific objectives (crime and coordination; risk and crisis management) and
  seven operational objectives (a) to (g).
* Art. 5(1): EUR 1 004 million; Art. 5(5): EUR 662 million for national programmes and
  EUR 342 million for Union actions, emergency and technical assistance.
* Art. 5(6): each Member State allocates at least 20 % to specific objective (a) and at least
  10 % to objective (b), unless the national programme explains why a lower share does not
  jeopardise the objective.
* Art. 12: Regulation 514/2014 applies.
* Art. 13: Decision 2007/125/JHA is repealed from 1 January 2014.
* Art. 14: automatic decommitment by 31 December 2017 and ex-post evaluation by 31 December
  2015.
* Art. 15: review by 30 June 2020.
* Art. 16: entry into force on the day following publication (OJ, 20 May 2014, so 21 May 2014),
  application from 1 January 2014.

Assumptions:
* Amounts are in millions of euros.
* The reasons of a national programme for a lower share are a Boolean input.

Not modelled: the eligible actions of Art. 4, the national programme procedure of Art. 7, the Union
actions of Art. 8, technical and emergency assistance (Arts. 9, 10), delegation (Art. 11).
-/

namespace EuLaw.Security.InternalSecurityFund

open EuLaw.Time

/-! ## Purpose and period (Art. 1) -/

/-- Art. 1(1): the period runs from 1 January 2014 to 31 December 2020. -/
def programmeStart : Date := ⟨2014, 1, 1⟩

/-- Art. 1(1): the end of the period. -/
def programmeEnd : Date := ⟨2020, 12, 31⟩

/-- Art. 1(1): the period is not empty. -/
theorem programme_ordered : programmeStart < programmeEnd := by decide

/-- Art. 1(5): an action is funded once, not twice. -/
def noDoubleFunding (otherUnionSupport : Bool) : Bool :=
  !otherUnionSupport

/-- Art. 1(5): no funding with another Union instrument for the same purpose. -/
theorem no_double_funding : noDoubleFunding true = false := rfl

/-! ## Objectives (Art. 3) -/

/-- Art. 3(2): the specific objectives. -/
inductive SpecificObjective where
  /-- (a): crime prevention, cross-border and organised crime, coordination. -/
  | crimeAndCoordination
  /-- (b): risk and crisis management, critical infrastructure. -/
  | riskAndCrisis
  deriving DecidableEq, Repr

/-- Art. 3(2): the two specific objectives. -/
def specificObjectives : List SpecificObjective := [.crimeAndCoordination, .riskAndCrisis]

/-- Art. 3(2): two specific objectives. -/
theorem specificObjectives_length : specificObjectives.length = 2 := rfl

/-- Art. 3(3): the operational objectives. -/
inductive OperationalObjective where
  /-- (a): capability against crime, public-private partnerships, information. -/
  | capability
  /-- (b): coordination, cooperation and exchange of information. -/
  | coordination
  /-- (c): training schemes. -/
  | training
  /-- (d): witnesses and victims, in particular children. -/
  | victims
  /-- (e): critical infrastructure. -/
  | criticalInfrastructure
  /-- (f): early warning and crisis coordination. -/
  | crisisCoordination
  /-- (g): threat and risk assessments. -/
  | riskAssessment
  deriving DecidableEq, Repr

/-- Art. 3(3): the seven operational objectives (a) to (g). -/
def operationalObjectives : List OperationalObjective :=
  [.capability, .coordination, .training, .victims, .criticalInfrastructure,
   .crisisCoordination, .riskAssessment]

/-- Art. 3(3): seven operational objectives. -/
theorem operationalObjectives_length : operationalObjectives.length = 7 := rfl

/-- Art. 3(5): actions respect fundamental rights, the Charter, data protection law and the ECHR. -/
def fundamentalRightsRespected (charter dataProtection echr : Bool) : Bool :=
  charter && dataProtection && echr

/-- Art. 3(5): an action contrary to the Charter is not lawful. -/
theorem charter_needed (d e : Bool) : fundamentalRightsRespected false d e = false := rfl

/-- Art. 3(5): vulnerable persons, in particular children, receive special attention where
    possible. -/
def vulnerableAttention (vulnerablePerson possible addressed : Bool) : Bool :=
  !(vulnerablePerson && possible) || addressed

/-- Art. 3(5): a vulnerable person is not ignored when attention is possible. -/
theorem vulnerable_addressed (h : addressed = false) :
    vulnerableAttention true true addressed = false := by
  simp [vulnerableAttention, h]

/-! ## Resources (Art. 5) -/

/-- Art. 5(1): total resources, in millions of euros. -/
def totalResources : Nat := 1004

/-- Art. 5(5)(a): national programmes. -/
def nationalProgrammesAmount : Nat := 662

/-- Art. 5(5)(b): Union actions, emergency and technical assistance. -/
def unionActionsAmount : Nat := 342

/-- Art. 5(5): the two amounts exhaust the total. -/
theorem resources_add_up : nationalProgrammesAmount + unionActionsAmount = totalResources := by
  decide

/-- Art. 5(6)(a): at least 20 % for specific objective (a). -/
def minShareA : Nat := 20

/-- Art. 5(6)(b): at least 10 % for specific objective (b). -/
def minShareB : Nat := 10

/-- Art. 5(6): the shares are respected, or the national programme explains a lower one. -/
def allocationLawful (shareA shareB : Nat) (explained : Bool) : Bool :=
  (decide (minShareA ≤ shareA) && decide (minShareB ≤ shareB)) || explained

/-- Art. 5(6)(a): 19 % for objective (a) needs an explanation. -/
theorem below_20_needs_explanation : allocationLawful 19 10 false = false := by decide

/-- Art. 5(6)(b): 9 % for objective (b) needs an explanation. -/
theorem below_10_needs_explanation : allocationLawful 20 9 false = false := by decide

/-- Art. 5(6): with an explanation, the minimum may be departed from. -/
theorem explanation_allows_departure : allocationLawful 19 9 true = true := by decide

/-- Art. 5(6): the minima themselves are lawful. -/
theorem minima_lawful : allocationLawful 20 10 false = true := by decide

/-! ## Application and dates (Arts. 12 to 16) -/

/-- Art. 12: Regulation 514/2014 applies. -/
def horizontalRegulationApplies (_ : Bool) : Bool := true

/-- Art. 12: the horizontal rules apply whatever the action. -/
theorem horizontal_always (a b : Bool) : horizontalRegulationApplies a = horizontalRegulationApplies b :=
  rfl

/-- Art. 13: Decision 2007/125/JHA applies only before its repeal. -/
def oldDecisionApplies (repealed : Bool) : Bool :=
  !repealed

/-- Art. 13: after 1 January 2014 the old Decision does not apply. -/
theorem old_decision_repealed : oldDecisionApplies true = false := rfl

/-- Art. 14(3): automatic decommitment by 31 December 2017. -/
def decommitmentDate : Date := ⟨2017, 12, 31⟩

/-- Art. 14(4): ex-post evaluation of the 2007-2013 programme by 31 December 2015. -/
def exPostEvaluationDate : Date := ⟨2015, 12, 31⟩

/-- Art. 15: review by 30 June 2020. -/
def reviewDate : Date := ⟨2020, 6, 30⟩

/-- Art. 14 and 15: the ex-post evaluation comes before the decommitment, and the review before
    the end of the period. -/
theorem dates_ordered : exPostEvaluationDate < decommitmentDate ∧ reviewDate < programmeEnd := by
  decide

/-- OJ publication on 20 May 2014. -/
def published : Date := ⟨2014, 5, 20⟩

/-- Art. 16: entry into force on the day following publication. -/
def entryIntoForce : Date := published.addDays 1

/-- Art. 16: 21 May 2014. -/
theorem entryIntoForce_eq : entryIntoForce = ⟨2014, 5, 21⟩ := by decide

/-- Art. 16: the Regulation applies from 1 January 2014, before its entry into force. -/
theorem applies_retroactively : programmeStart < entryIntoForce := by decide

end EuLaw.Security.InternalSecurityFund
