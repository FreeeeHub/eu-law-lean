import EuLawLean.Time.Reg1182_71

/-!
# Framework for judicial cooperation in civil matters: Regulation (EC) No 743/2002

Source: Council Regulation (EC) No 743/2002 of 25 April 2002 establishing a general Community
framework of activities to facilitate the implementation of judicial cooperation in civil
matters, OJ L 115, 1.5.2002, p. 1, ELI <http://data.europa.eu/eli/reg/2002/743/oj>, original
text 32002R0743 (never consolidated), retrieved from CELLAR.

The Regulation financed training, exchanges, studies, meetings and information in civil justice
from 2002 to 2006, through Commission actions, specific projects and non-governmental
organisations.

Checked figures and rules:
* Art. 1: the period from 1 January 2002 to 31 December 2006; Denmark not bound.
* Art. 2: seven objectives, four of them under the first objective (legal certainty and access
  to justice, mutual recognition, approximation, removal of disparities), plus mutual
  knowledge, sound implementation and public information.
* Art. 3: three types of activities, each meeting at least one objective.
* Art. 5: five kinds of specific projects; at least three participating countries.
* Art. 6: four criteria for non-governmental organisations (non-profit, constituted in a
  Member State, European dimension and half of the Member States, aims covering an objective).
* Art. 7: no other Union financing, an equitable share, and a maximum Union support of 60 %
  of costs, or 80 % in exceptional circumstances.
* Art. 8: annual work programme, if possible before 30 June.
* Art. 10: report within three months of completion; documents kept five years from the last
  payment.
* Art. 12: committee procedure, Decision 1999/468/EC Arts. 3 and 7.
* Art. 13: management committee, Arts. 4 and 7, with the period of Art. 4(3) set at three
  months.
* Art. 14: termination, suspension, reduction and recovery with default interest.
* Art. 15: implementation report by 30 June 2004 and evaluation by 31 December 2005.
* Art. 16: entry into force on the day of publication (OJ, 1 May 2002).

Assumptions:
* Project countries and percentages are inputs.
* The qualitative criteria of Art. 8(3) are Boolean inputs.

* Arts. 4, 9 and 11: third countries, financing decisions and grant agreements, dissemination.

Not modelled: the content of the annual work programme (Art. 8(1)) and the detailed
grant-agreement rules (Art. 14), which are inputs.
-/

namespace EuLaw.CivilJustice.JudicialCooperation

open EuLaw.Time EuLaw.Time.Reg1182_71

/-! ## Period and participation (Art. 1) -/

/-- Art. 1(1): the programme runs from 1 January 2002 to 31 December 2006. -/
def programmeStart : Date := ⟨2002, 1, 1⟩

/-- Art. 1(1): the end of the programme. -/
def programmeEnd : Date := ⟨2006, 12, 31⟩

/-- Art. 1(1): the period is not empty. -/
theorem programme_ordered : programmeStart < programmeEnd := by decide

/-- Art. 1(2): Denmark does not take part. -/
def bound (denmark : Bool) : Bool :=
  !denmark

/-- Art. 1(2): Denmark is not bound. -/
theorem denmark_not_bound : bound true = false := rfl

/-- Art. 1(2): other Member States are bound. -/
theorem others_bound : bound false = true := rfl

/-! ## Objectives and activities (Arts. 2 and 3) -/

/-- Art. 2: the objectives. -/
inductive Objective where
  /-- 1(a): legal certainty and access to justice. -/
  | legalCertaintyAccess
  /-- 1(b): mutual recognition of decisions and judgments. -/
  | mutualRecognition
  /-- 1(c): approximation of legislation. -/
  | approximation
  /-- 1(d): removal of obstacles from disparities. -/
  | removeDisparities
  /-- 2: mutual knowledge of legal and judicial systems. -/
  | mutualKnowledge
  /-- 3: sound implementation of Community instruments. -/
  | soundImplementation
  /-- 4: information to the public. -/
  | publicInformation
  deriving DecidableEq, Repr

/-- Art. 2: the seven objectives. -/
def objectives : List Objective :=
  [.legalCertaintyAccess, .mutualRecognition, .approximation, .removeDisparities,
   .mutualKnowledge, .soundImplementation, .publicInformation]

/-- Art. 2: seven objectives. -/
theorem objectives_length : objectives.length = 7 := rfl

/-- Art. 3: the three types of activities. -/
inductive ActivityType where
  /-- 1: specific actions of the Commission. -/
  | commissionAction
  /-- 2: financial support for specific projects. -/
  | specificProject
  /-- 3: financial support for non-governmental organisations. -/
  | ngoActivity
  deriving DecidableEq, Repr

/-- Art. 3: an activity is eligible when it meets at least one objective. -/
def activityEligible (met : List Objective) : Bool :=
  !met.isEmpty

/-- Art. 3: an activity meeting no objective is not eligible. -/
theorem no_objective_not_eligible : activityEligible [] = false := rfl

/-- Art. 3: an activity meeting an objective is eligible. -/
theorem one_objective_eligible (o : Objective) : activityEligible [o] = true := rfl

/-! ## Specific projects (Art. 5) -/

/-- Art. 5(1): the kinds of specific projects. -/
inductive ProjectKind where
  | training
  | exchanges
  | studies
  | meetings
  | dissemination
  deriving DecidableEq, Repr

/-- Art. 5(1): the five kinds (a) to (e). -/
def projectKinds : List ProjectKind :=
  [.training, .exchanges, .studies, .meetings, .dissemination]

/-- Art. 5(1): five kinds. -/
theorem projectKinds_length : projectKinds.length = 5 := rfl

/-- Art. 5(3): a project must involve at least three participating countries. -/
def minProjectCountries : Nat := 3

/-- Art. 5(3): co-financing requires at least three countries. -/
def projectEligible (countries : Nat) : Bool :=
  decide (minProjectCountries ≤ countries)

/-- Art. 5(3): two countries do not suffice. -/
theorem two_countries_not_eligible : projectEligible 2 = false := by decide

/-- Art. 5(3): three countries suffice. -/
theorem three_countries_eligible : projectEligible 3 = true := by decide

/-! ## Non-governmental organisations (Art. 6) -/

/-- Art. 6: the facts about an organisation. -/
structure NGO where
  nonProfit : Bool
  constitutedInMemberState : Bool
  europeanDimension : Bool
  halfMemberStates : Bool
  pursuesObjective : Bool
  deriving DecidableEq, Repr

/-- Art. 6: all five conditions are required. -/
def ngoEligible (n : NGO) : Bool :=
  n.nonProfit && n.constitutedInMemberState && n.europeanDimension && n.halfMemberStates &&
    n.pursuesObjective

/-- Art. 6(1): a for-profit organisation is never eligible. -/
theorem ngo_needs_non_profit (n : NGO) (h : n.nonProfit = false) : ngoEligible n = false := by
  simp [ngoEligible, h]

/-- Art. 6(4): an organisation without an objective of Art. 2 is never eligible. -/
theorem ngo_needs_objective (n : NGO) (h : n.pursuesObjective = false) :
    ngoEligible n = false := by
  simp [ngoEligible, h]

/-! ## Financing (Art. 7) -/

/-- Art. 7(1): no other Union financing. -/
def cofinancingExclusive (otherUnionFinancing : Bool) : Bool :=
  !otherUnionFinancing

/-- Art. 7(3): the maximum Union share of the costs, in per cent, 60 or 80. -/
def maxSupportPct (exceptional : Bool) : Nat :=
  if exceptional then 80 else 60

/-- Art. 7(3): the Union share never exceeds 80 %. -/
theorem max_support_le_80 (e : Bool) : maxSupportPct e ≤ 80 := by
  cases e <;> decide

/-- Art. 7(3): the Union share is at most 60 % unless exceptional circumstances are shown. -/
theorem max_support_60 (exceptional : Bool) (h : exceptional = false) :
    maxSupportPct exceptional = 60 := by
  simp [maxSupportPct, h]

/-- Art. 7(3): a requested share is within the limit. -/
def supportWithinLimit (requestedPct : Nat) (exceptional : Bool) : Bool :=
  decide (requestedPct ≤ maxSupportPct exceptional)

/-- Art. 7(3): 61 % needs exceptional circumstances. -/
theorem support_61 : supportWithinLimit 61 false = false ∧ supportWithinLimit 61 true = true := by
  decide

/-! ## Work programme and selection (Art. 8) -/

/-- Art. 8(1): the annual work programme, if possible before 30 June. -/
def workProgrammeDeadline (year : Nat) : Date := ⟨year, 6, 30⟩

/-- Art. 8(3): the selection criteria (a) to (f) as Boolean inputs. -/
structure Selection where
  contributesObjectives : Bool
  problemSolving : Bool
  europeanDimension : Bool
  dissemination : Bool
  complementarity : Bool
  costEffectiveness : Bool
  deriving DecidableEq, Repr

/-- Art. 8(3): all the criteria are taken into account; a proposal failing the first is
    rejected. -/
def selectionEligible (s : Selection) : Bool :=
  s.contributesObjectives

/-- Art. 8(3)(a): a proposal not contributing to an objective is rejected. -/
theorem selection_needs_objective (s : Selection) (h : s.contributesObjectives = false) :
    selectionEligible s = false := by
  simp [selectionEligible, h]

/-! ## Monitoring and retention (Art. 10) -/

/-- Art. 10(2): the report is due within three months of completion. -/
def reportDeadline (hol : List Date) (completion : Date) : Nat :=
  periodEnd hol completion (.months 3)

/-- Art. 10(2): the deadline is at least three months after completion. -/
theorem reportDeadline_ge (hol : List Date) (c : Date) :
    (c.addMonths 3).toDays ≤ reportDeadline hol c := by
  unfold reportDeadline
  exact lastDay_le_periodEnd hol c (.months 3)

/-- Art. 10(3): documents are kept five years from the last payment. -/
def retentionEnd (lastPayment : Date) : Date :=
  lastPayment.addMonths 60

/-- Art. 10(3): the retention period is five years. -/
theorem retention_five_years (p : Date) : retentionEnd p = p.addMonths 60 := rfl

/-! ## Committees and sanctions (Arts. 12 to 14) -/

/-- The two committees of the Regulation. -/
inductive Committee where
  /-- Art. 12: advisory committee. -/
  | art12
  /-- Art. 13: management committee. -/
  | art13
  deriving DecidableEq, Repr

/-- Art. 13(2): the period of Decision 1999/468/EC Art. 4(3) is three months. -/
def managementPeriodMonths : Nat := 3

/-- The procedures of Decision 1999/468/EC used by the Regulation. -/
inductive ComitologyProcedure where
  /-- Art. 12(2): Arts. 3 and 7 of the Decision (advisory). -/
  | advisory
  /-- Art. 13(2): Arts. 4 and 7 of the Decision (management). -/
  | management
  deriving DecidableEq, Repr

/-- Arts. 12(2) and 13(2): the procedure of each committee. -/
def procedureFor : Committee → ComitologyProcedure
  | .art12 => .advisory
  | .art13 => .management

/-- Art. 12(2): the Article 12 Committee is advisory. -/
theorem art12_advisory : procedureFor .art12 = .advisory := rfl

/-- Art. 13(2): the Article 13 Committee is a management committee. -/
theorem art13_management : procedureFor .art13 = .management := rfl

/-- Art. 13(2): three months. -/
theorem managementPeriod_eq : managementPeriodMonths = 3 := rfl

/-- Art. 14: the Commission may terminate the grant agreement on an irregularity or a failure
    to meet obligations. -/
def mayTerminate (irregularity obligationsMet : Bool) : Bool :=
  irregularity || !obligationsMet

/-- Art. 14(2): an irregularity always allows termination. -/
theorem terminate_irregularity (o : Bool) : mayTerminate true o = true := by
  simp [mayTerminate]

/-- Art. 14(3): a partial failure allows a reduction of the balance. -/
def mayReduce (partialFailure : Bool) : Bool :=
  partialFailure

/-! ## Report, evaluation and entry into force (Arts. 15 and 16) -/

/-- Art. 15(1): implementation report by 30 June 2004. -/
def implementationReportDate : Date := ⟨2004, 6, 30⟩

/-- Art. 15(2): evaluation by 31 December 2005. -/
def evaluationDate : Date := ⟨2005, 12, 31⟩

/-- Art. 15: the implementation report comes before the evaluation, both before the end of the
    programme. -/
theorem report_dates : implementationReportDate < evaluationDate ∧
    evaluationDate < programmeEnd := by decide

/-- Art. 16: OJ publication on 1 May 2002. -/
def published : Date := ⟨2002, 5, 1⟩

/-- Art. 16: entry into force on the day of publication. -/
def entryIntoForce : Date := published

/-- Art. 16: entry into force on 1 May 2002. -/
theorem entryIntoForce_eq : entryIntoForce = ⟨2002, 5, 1⟩ := rfl

/-! ## Third countries, financing decisions and dissemination (Arts. 4, 9 and 11) -/

/-- Art. 4: the third countries that may participate, and on what basis. -/
inductive ThirdCountry where
  /-- Point 1: candidate countries of central and eastern Europe, under the Europe Agreements,
      their additional protocols and Association Council decisions. -/
  | ceec
  /-- Point 2: Cyprus, Malta and Turkey, under bilateral agreements to be concluded. -/
  | cyprusMaltaTurkey
  /-- Point 3: other countries, where agreements and procedures so allow. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 4: participation needs the legal basis named for each group. -/
def mayParticipate : ThirdCountry → (legalBasisInPlace : Bool) → Bool
  | _, b => b

/-- Art. 4, point 2: without a concluded bilateral agreement Cyprus, Malta and Turkey cannot
    participate. -/
theorem cmt_needs_agreement : mayParticipate .cyprusMaltaTurkey false = false := rfl

/-- Art. 9(1): a financing decision under Art. 3(2) or (3) is followed by a grant agreement with
    the beneficiary; Art. 9(2): both are subject to Commission financial control and Court of
    Auditors audits. -/
structure Financing where
  underArt3_2or3 : Bool
  grantAgreement : Bool
  commissionControl : Bool
  courtOfAuditorsAudit : Bool
  deriving DecidableEq, Repr

/-- Art. 9. -/
def Financing.compliant (f : Financing) : Bool :=
  !f.underArt3_2or3 || (f.grantAgreement && f.commissionControl && f.courtOfAuditorsAudit)

theorem financing_needs_agreement (c a : Bool) : (Financing.mk true false c a).compliant = false := by
  simp [Financing.compliant]

/-- Art. 11(1): the yearly list of beneficiaries and activities, with the amount of support. -/
structure BeneficiaryEntry where
  beneficiary : String
  activity : String
  amountEuro : Nat
  deriving DecidableEq, Repr

/-- Art. 11(2): the Commission may take dissemination measures for an Art. 3(2) project that
    does not provide for it, where this contributes to an Art. 2 objective. -/
def commissionMayDisseminate (art3_2Project providesDissemination contributesToObjective : Bool) :
    Bool :=
  art3_2Project && !providesDissemination && contributesToObjective

/-- Art. 11(3): at the beginning of each year, information to the Art. 12 Committee on the
    Art. 3(1) activities of the previous year. -/
def committeeInformationYear (reportingYear : Nat) : Nat := reportingYear - 1

end EuLaw.CivilJustice.JudicialCooperation
