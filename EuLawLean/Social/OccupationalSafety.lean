import EuLawLean.Time.Calendar

/-!
# Directive 89/391/EEC: the OSH Framework Directive

Source: Council Directive 89/391/EEC of 12 June 1989 on the introduction of measures to
encourage improvements in the safety and health of workers at work, OJ L 183, 29.6.1989, p. 1,
ELI <http://data.europa.eu/eli/dir/1989/391/oj>, CELEX 31989L0391. Version used: the
consolidated text 01989L0391-20081211 (<https://eur-lex.europa.eu/eli/dir/1989/391/2008-12-11/eng>),
retrieved from CELLAR on 11 December 2026
(<http://publications.europa.eu/resource/celex/01989L0391-20081211>), the latest
consolidated version listed by CELLAR. It incorporates Regulation (EC) No 1882/2003 (M1, as
listed in the consolidated text), Directive 2007/30/EC (M2: Art. 17a inserted by its Art. 1,
Art. 18(3) and (4) repealed with effect from 27 June 2007 by its Art. 3) and Regulation (EC) No
1137/2008 (M3: Art. 17, regulatory procedure with scrutiny), and the corrigendum OJ L 275,
5.10.1990, p. 42. Regulation (EU) 2019/1243 does not amend this Directive (its text was checked):
it replaces the committee procedure in several individual directives (89/654, 89/656, 90/269,
90/270, 92/57, 92/58, 92/85, 98/24, 2002/44, 2003/10, 2004/37, 2006/25) by delegated acts, so
Art. 17 has lost most of its practical field. No later amending act or pending proposal to
amend this Directive was identified; this was not searched exhaustively.

Checked figures and rules:
* Art. 2(1): all sectors of activity, public and private. Art. 2(2): not applicable where
  characteristics peculiar to certain specific public service activities (armed forces, police)
  or to certain specific civil protection activities inevitably conflict with it; then safety
  and health must still be ensured as far as possible.
* Art. 3(a): worker: any person employed by an employer, including trainees and apprentices,
  excluding domestic servants. Art. 3(b) to (d): employer, workers' representative with
  specific responsibility for safety and health, prevention.
* Art. 5(1) to (3): duty of the employer in every aspect related to the work; not discharged by
  enlisting external services (Art. 7(3)) or by the workers' obligations. Art. 5(4): Member
  State option to exclude or limit employers' responsibility for unusual and unforeseeable
  circumstances beyond the employer's control, or exceptional events whose consequences could
  not have been avoided despite all due care; the option need not be exercised.
* Art. 6(2)(a) to (i): the nine general principles of prevention. Art. 6(3)(a): evaluation of
  the risks; (d) access to areas of serious and specific danger only for instructed workers.
  Art. 6(5): measures may in no circumstances involve the workers in financial cost.
* Art. 7: designation of workers (1), no disadvantage and adequate time (2), competent external
  services if the measures cannot be organised for lack of competent personnel (3), Art. 7(5)
  requirements, Art. 7(7) competent employer acting himself where national law allows.
* Art. 8: first aid, fire-fighting and evacuation (1), (2); serious and imminent danger (3);
  leaving in serious, imminent and unavoidable danger without disadvantage (4); acting in
  danger when the superior cannot be contacted, without disadvantage unless careless or
  negligent (5).
* Art. 9(1): (a) risk assessment in the employer's possession; (c) list of occupational
  accidents resulting in a worker being unfit for work for more than three working days.
* Arts. 10 and 11: information, access, consultation, balanced participation, no disadvantage
  for representatives, time off without loss of pay, appeal.
* Art. 12: training on recruitment, transfer or change of job, new or changed equipment, new
  technology; never at the expense of workers or representatives; workers' training during
  working hours, representatives' training during working hours or as national practice allows.
* Art. 13: workers' obligations (a) to (f). Art. 14: health surveillance at regular intervals
  if the worker so wishes, possibly within a national health system. Art. 15: risk groups.
* Art. 16 and the Annex: individual directives; seven areas listed; the Framework Directive
  applies in full to their areas, without prejudice to more stringent or specific provisions.
* Art. 17a: a single report every five years; structure and questionnaire at least six months
  before the end of the period; report within 12 months of its end; Commission evaluation
  within 36 months; first report for 2007 to 2012.
* Art. 18(1): transposition by 31 December 1992.

Case law of the Court of Justice (judgments read on CELLAR):
* C-303/98 SIMAP, paras. 34 to 37: the Directive is broad in scope and the Art. 2(2) exception,
  concerning specific public service activities intended to uphold public order and security,
  is interpreted restrictively; primary care doctors are covered.
* C-49/00 Commission v Italy: Art. 6(3)(a) requires the evaluation of all risks, not only the
  three examples it names (paras. 12 to 14); under Art. 7(3) enlisting external services is an
  obligation, not an option, when internal capabilities are insufficient (paras. 23 to 32);
  Member States must define the capabilities and aptitudes of Art. 7(5) and (8).
* C-441/01 Commission v Netherlands, paras. 20 to 23 and 45 to 46: Art. 7 lays down an order of
  precedence; external services are subsidiary to designated workers; Art. 1(3) (more
  favourable national provisions) does not allow departing from that order.
* C-5/00 Commission v Germany, paras. 24 and 35 to 37: every employer, including those with 10
  or fewer workers, must be in possession of a documented risk assessment (Arts. 9(1)(a) and
  10(3)(a)).
* C-127/05 Commission v United Kingdom, paras. 41 to 49: Art. 5(1) lays down a general duty of
  safety, specified by Arts. 6 to 12, without requiring a no-fault liability regime; Art. 5(2)
  and (3) explain its scope; Art. 5(4) is an option for the Member States. The action against
  the "so far as is reasonably practicable" clause was dismissed for lack of proof (para. 58),
  not on a finding that the clause is compatible.

Arts. 1, 4, 11(1), (3), (4), (6) and 17 are modelled in the last section. Not modelled:
Art. 19 (addressees), Art. 6(3)(b) and (c), Art. 6(4) (cooperation of employers
sharing a workplace), Art. 18(2).

## Assumptions

* Art. 2(2): the exclusion needs a public service activity of the kind named and an inevitable
  conflict with the Directive; both are inputs. The sector of activity plays no role (Art. 2(1)).
* Art. 3(a): trainees and apprentices are workers even without an employment contract.
* Art. 5: "responsibility" is the employer's duty and its scope, not a form of civil or criminal
  liability, which C-127/05 leaves to the Member States. The two limbs of Art. 5(4) are read as
  (unusual and unforeseeable and beyond the employer's control) or (exceptional events whose
  consequences could not have been avoided despite all due care).
* Art. 6(2): the text lists the principles without ranking them; only point (h) states a
  priority (collective over individual protection). The measure ladder used here (eliminate,
  then combat at source including substitution under point (f), then collective, then
  individual protection) is a reading of points (a) to (c), (f) and (h): point (b) concerns only
  the risks that cannot be avoided, and point (c) comes before point (h). Instructions under
  point (i) accompany every level and are not a rung of the ladder.
* Art. 7: where competent personnel are available, designation is required and external
  services may only complement it; where they are not, external services are required. The
  Art. 7(7) route needs a national category, a competent employer and his choice to act.
* Art. 8(2): at least one worker is designated for each of first aid, fire-fighting and
  evacuation, whatever the size of the undertaking; the adequate numbers are inputs.
* Art. 8(4) carries no carelessness proviso, unlike Art. 8(5): a worker who leaves in serious,
  imminent and unavoidable danger is protected whatever his conduct before leaving.
* Art. 9(1)(c): "more than three working days" is strict; the day of the accident is not
  counted.
* Art. 17a: the first period covers the calendar years 2007 to 2012 and each later period the
  following five calendar years (2013 to 2017, 2018 to 2022, ...). Deadlines are computed by
  calendar months from 31 December of the last year (`Date.addMonths`).
-/

namespace EuLaw.Social.OccupationalSafety

open EuLaw.Time

/-! ## Art. 2: scope -/

/-- Art. 2(1): the sectors of activity listed (the list ends with "etc."). -/
inductive Sector where
  | industrial | agricultural | commercial | administrative | service | educational
  | cultural | leisure | other
  deriving DecidableEq, Repr

/-- Art. 2(2): the specific activities that may fall outside the Directive. -/
inductive SpecificActivity where
  /-- An ordinary activity. -/
  | none
  /-- Art. 2(2): armed forces. -/
  | armedForces
  /-- Art. 2(2): police. -/
  | police
  /-- Art. 2(2): certain specific activities in the civil protection services. -/
  | civilProtection
  /-- Art. 2(2): another specific public service activity upholding public order and security
      ("such as"; C-303/98 SIMAP, para. 36). -/
  | otherPublicOrder
  deriving DecidableEq, Repr

/-- Art. 2(2): whether the activity is one of the specific activities named. -/
def SpecificActivity.isSpecific : SpecificActivity → Bool
  | .none => false
  | _ => true

/-- An activity in which workers are employed (Art. 2). -/
structure Activity where
  /-- Art. 2(1): the sector. -/
  sector : Sector := .other
  /-- Art. 2(1): public sector. -/
  isPublic : Bool := false
  /-- Art. 2(2): the specific activity, if any. -/
  specific : SpecificActivity := .none
  /-- Art. 2(2): characteristics peculiar to it inevitably conflict with the Directive. -/
  inevitablyConflicts : Bool := false
  deriving DecidableEq, Repr

/-- Art. 2: the Directive applies unless a specific public service activity inevitably
    conflicts with it (Art. 2(2), interpreted restrictively, C-303/98 SIMAP). -/
def Activity.applies (a : Activity) : Bool :=
  !(a.isPublic && a.specific.isSpecific && a.inevitablyConflicts)

/-- Art. 2(2), second subparagraph: where the Directive does not apply, safety and health must
    still be ensured as far as possible in the light of its objectives. -/
def Activity.residualDuty (a : Activity) : Bool := !a.applies

/-- Art. 2(1): every private activity is covered, whatever its sector. -/
theorem private_applies (a : Activity) (h : a.isPublic = false) : a.applies = true := by
  simp [Activity.applies, h]

/-- Art. 2(2): the exclusion requires a public specific activity and an inevitable conflict. -/
theorem excluded_iff (a : Activity) :
    a.applies = false ↔
      a.isPublic = true ∧ a.specific.isSpecific = true ∧ a.inevitablyConflicts = true := by
  cases a with
  | mk s p sp c => cases p <;> cases c <;> cases sp <;> simp [Activity.applies,
      SpecificActivity.isSpecific]

/-- Art. 2(2), C-303/98 SIMAP: police work without an inevitable conflict is covered;
    belonging to the police is not enough. -/
theorem police_without_conflict_applies :
    ({ isPublic := true, specific := .police } : Activity).applies = true := by decide

/-- Art. 2(1): the sector of activity never decides coverage ("all sectors of activity"). -/
theorem sector_irrelevant (a : Activity) (s : Sector) :
    ({ a with sector := s } : Activity).applies = a.applies := rfl

/-! ## Art. 3: definitions -/

/-- A person working for someone (Art. 3(a)). -/
structure Person where
  /-- Employed by an employer. -/
  employed : Bool := false
  /-- A trainee or apprentice. -/
  traineeOrApprentice : Bool := false
  /-- A domestic servant. -/
  domesticServant : Bool := false
  deriving DecidableEq, Repr

/-- Art. 3(a): worker: any person employed by an employer, including trainees and apprentices,
    but excluding domestic servants. -/
def Person.isWorker (p : Person) : Bool :=
  (p.employed || p.traineeOrApprentice) && !p.domesticServant

/-- Art. 3(a): a domestic servant is never a worker within the Directive. -/
theorem domestic_not_worker (p : Person) (h : p.domesticServant = true) :
    p.isWorker = false := by
  simp [Person.isWorker, h]

/-- Art. 3(a): an apprentice who is not a domestic servant is a worker. -/
theorem apprentice_worker (p : Person) (h1 : p.traineeOrApprentice = true)
    (h2 : p.domesticServant = false) : p.isWorker = true := by
  simp [Person.isWorker, h1, h2]

/-- A natural or legal person who may be an employer (Art. 3(b)). -/
structure EmployerFacts where
  /-- Has an employment relationship with the worker. -/
  employmentRelationship : Bool
  /-- Has responsibility for the undertaking and/or establishment. -/
  responsibleForUndertaking : Bool
  deriving DecidableEq, Repr

/-- Art. 3(b): employer. -/
def EmployerFacts.isEmployer (e : EmployerFacts) : Bool :=
  e.employmentRelationship && e.responsibleForUndertaking

/-- Art. 3(c): a workers' representative with specific responsibility for safety and health is
    elected, chosen or designated in accordance with national laws or practices. -/
def isSafetyRepresentative (electedChosenOrDesignated representsOnSafety : Bool) : Bool :=
  electedChosenOrDesignated && representsOnSafety

/-! ## Art. 5: the employer's responsibility -/

/-- An occurrence affecting workers' safety or health, with the facts relevant to Art. 5. -/
structure Occurrence where
  /-- Art. 5(2): the employer had enlisted external services or persons (Art. 7(3)). -/
  externalServicesEnlisted : Bool := false
  /-- Art. 5(3): workers failed in their own obligations (Art. 13). -/
  workersBreachedObligations : Bool := false
  /-- Art. 5(4), first limb: unusual and unforeseeable circumstances. -/
  unusualUnforeseeable : Bool := false
  /-- Art. 5(4), first limb: beyond the employer's control. -/
  beyondControl : Bool := false
  /-- Art. 5(4), second limb: exceptional events. -/
  exceptionalEvent : Bool := false
  /-- Art. 5(4), second limb: consequences unavoidable despite the exercise of all due care. -/
  unavoidableDespiteDueCare : Bool := false
  deriving DecidableEq, Repr

/-- Art. 5(4): the circumstances in which a Member State may exclude or limit responsibility. -/
def Occurrence.forceMajeure (o : Occurrence) : Bool :=
  (o.unusualUnforeseeable && o.beyondControl) || (o.exceptionalEvent && o.unavoidableDespiteDueCare)

/-- Art. 5(4): how a Member State uses its option (it need not exercise it). -/
inductive NationalOption where
  /-- Option not exercised. -/
  | none
  /-- Responsibility limited. -/
  | limitation
  /-- Responsibility excluded. -/
  | exclusion
  deriving DecidableEq, Repr

/-- Art. 5: the employer's responsibility for an occurrence. -/
inductive Responsibility where
  | full | limited | excluded
  deriving DecidableEq, Repr

/-- Art. 5(1) to (4): the employer is fully responsible unless the Member State has used the
    Art. 5(4) option and the occurrence is one it describes. -/
def responsibility (opt : NationalOption) (o : Occurrence) : Responsibility :=
  if o.forceMajeure then
    match opt with
    | .none => .full
    | .limitation => .limited
    | .exclusion => .excluded
  else .full

/-- Art. 5(2): enlisting external services never changes the employer's responsibility. -/
theorem responsibility_external (opt : NationalOption) (o : Occurrence) (b : Bool) :
    responsibility opt { o with externalServicesEnlisted := b } = responsibility opt o := by
  simp [responsibility, Occurrence.forceMajeure]

/-- Art. 5(3): the workers' obligations never affect the employer's responsibility. -/
theorem responsibility_workers (opt : NationalOption) (o : Occurrence) (b : Bool) :
    responsibility opt { o with workersBreachedObligations := b } = responsibility opt o := by
  simp [responsibility, Occurrence.forceMajeure]

/-- Art. 5: the employer's responsibility is reduced only under Art. 5(4): the occurrence
    meets its conditions and the Member State has used the option. -/
theorem reduced_only_forceMajeure (opt : NationalOption) (o : Occurrence)
    (h : responsibility opt o ≠ .full) : o.forceMajeure = true ∧ opt ≠ .none := by
  unfold responsibility at h
  cases hf : o.forceMajeure <;> cases opt <;> simp_all

/-- Art. 5(4), second subparagraph: without national use of the option the employer remains
    fully responsible even for an occurrence meeting its conditions (counterexample to "force
    majeure always releases the employer"). -/
theorem no_option_full (o : Occurrence) : responsibility .none o = .full := by
  unfold responsibility; cases o.forceMajeure <;> rfl

/-- Art. 5(4): non-vacuity witness: an exceptional event whose consequences no due care could
    avoid, in a Member State excluding responsibility. -/
theorem exclusion_witness :
    responsibility .exclusion { exceptionalEvent := true, unavoidableDespiteDueCare := true }
      = .excluded := by decide

/-- Art. 5(4): an unusual event within the employer's control does not qualify. -/
theorem within_control_full :
    responsibility .exclusion { unusualUnforeseeable := true } = .full := by decide

/-! ## Art. 6(2): general principles of prevention -/

/-- Art. 6(2)(a) to (i): the general principles of prevention. -/
inductive Principle where
  /-- Art. 6(2)(a): avoiding risks. -/
  | avoid
  /-- Art. 6(2)(b): evaluating the risks which cannot be avoided. -/
  | evaluate
  /-- Art. 6(2)(c): combating the risks at source. -/
  | combatAtSource
  /-- Art. 6(2)(d): adapting the work to the individual. -/
  | adaptToIndividual
  /-- Art. 6(2)(e): adapting to technical progress. -/
  | technicalProgress
  /-- Art. 6(2)(f): replacing the dangerous by the non-dangerous or the less dangerous. -/
  | substitute
  /-- Art. 6(2)(g): developing a coherent overall prevention policy. -/
  | preventionPolicy
  /-- Art. 6(2)(h): giving collective protective measures priority over individual ones. -/
  | collectiveOverIndividual
  /-- Art. 6(2)(i): giving appropriate instructions to the workers. -/
  | instructions
  deriving DecidableEq, Repr

/-- Art. 6(2): the principles in the order of the text. -/
def principles : List Principle :=
  [.avoid, .evaluate, .combatAtSource, .adaptToIndividual, .technicalProgress, .substitute,
   .preventionPolicy, .collectiveOverIndividual, .instructions]

/-- Art. 6(2): position of a principle in the list (0 for point (a)). -/
def Principle.position : Principle → Nat
  | .avoid => 0 | .evaluate => 1 | .combatAtSource => 2 | .adaptToIndividual => 3
  | .technicalProgress => 4 | .substitute => 5 | .preventionPolicy => 6
  | .collectiveOverIndividual => 7 | .instructions => 8

/-- Art. 6(2): nine principles, each at its position. -/
theorem principles_positions : principles.map Principle.position = List.range 9 := by decide

/-- Art. 6(2): combating risks at source (c) comes before the priority of collective over
    individual protection (h), and avoiding risks (a) comes first. -/
theorem source_before_individual :
    Principle.avoid.position < Principle.combatAtSource.position ∧
      Principle.combatAtSource.position < Principle.collectiveOverIndividual.position := by
  decide

/-- Art. 6(2)(a), (c), (f), (h): the levels of protective measures (see Assumptions). -/
inductive Control where
  /-- Art. 6(2)(a): the risk is avoided altogether. -/
  | eliminate
  /-- Art. 6(2)(c) and (f): the risk is combated at source, including substitution. -/
  | atSource
  /-- Art. 6(2)(h): a collective protective measure. -/
  | collective
  /-- Art. 6(2)(h): an individual protective measure. -/
  | individual
  deriving DecidableEq, Repr

/-- Art. 6(2): rank of a control level (0 is preferred). -/
def Control.level : Control → Nat
  | .eliminate => 0 | .atSource => 1 | .collective => 2 | .individual => 3

/-- Art. 6(2): all control levels, in order. -/
def controls : List Control := [.eliminate, .atSource, .collective, .individual]

/-- Which control levels are feasible for a given risk (Art. 6(2)(a) to (c), (h)). -/
structure Feasible where
  /-- Art. 6(2)(a): the risk can be avoided. -/
  eliminate : Bool
  /-- Art. 6(2)(c), (f): the risk can be combated at source. -/
  atSource : Bool
  /-- Art. 6(2)(h): a collective measure is available. -/
  collective : Bool
  /-- Art. 6(2)(h): an individual measure is available. -/
  individual : Bool
  deriving DecidableEq, Repr

/-- Art. 6(2): whether a control level is feasible. -/
def Feasible.get (f : Feasible) : Control → Bool
  | .eliminate => f.eliminate
  | .atSource => f.atSource
  | .collective => f.collective
  | .individual => f.individual

/-- Art. 6(2)(h), as written: an individual measure may be relied on only if no collective
    measure is feasible. -/
def respectsPointH (f : Feasible) (c : Control) : Bool :=
  f.get c && (c != .individual || !f.collective)

/-- Art. 6(2), ladder reading: the chosen measure is feasible and no higher level is. -/
def choiceCompliant (f : Feasible) (c : Control) : Bool :=
  f.get c && controls.all (fun d => !(d.level < c.level) || !f.get d)

/-- Art. 6(2): the preferred feasible level, if any. -/
def bestControl (f : Feasible) : Option Control := controls.find? f.get

/-- Art. 6(2): a choice is compliant exactly when it is the preferred feasible level. -/
theorem choiceCompliant_iff (f : Feasible) (c : Control) :
    choiceCompliant f c = true ↔ bestControl f = some c := by
  cases f with
  | mk a b d e => cases a <;> cases b <;> cases d <;> cases e <;> cases c <;> decide

/-- Art. 6(2)(c) and (h): relying on individual protection is compliant only if neither a
    measure at source nor a collective measure is feasible. -/
theorem individual_only_as_last_resort (f : Feasible)
    (h : choiceCompliant f .individual = true) :
    f.atSource = false ∧ f.collective = false ∧ f.eliminate = false := by
  cases f with
  | mk a b d e => cases a <;> cases b <;> cases d <;> cases e <;> simp_all [choiceCompliant,
      controls, Feasible.get, Control.level]

/-- Art. 6(2): the ladder reading is at least as strict as point (h) alone. -/
theorem choiceCompliant_respectsPointH (f : Feasible) (c : Control)
    (h : choiceCompliant f c = true) : respectsPointH f c = true := by
  cases f with
  | mk a b d e => cases a <;> cases b <;> cases d <;> cases e <;> cases c <;> simp_all [
      choiceCompliant, respectsPointH, controls, Feasible.get, Control.level]

/-- Art. 6(2)(c) and (h), counterexample: point (h) alone does not rank a collective measure below one at source;
    the ladder of the Assumptions does. -/
theorem pointH_weaker :
    respectsPointH ⟨false, true, true, true⟩ .collective = true ∧
      choiceCompliant ⟨false, true, true, true⟩ .collective = false := by decide

/-! ## Art. 6(3) and (5): risk evaluation and no cost to workers -/

/-- Risks to safety and health (Art. 6(3)(a)). The first three are the examples it names. -/
inductive Risk where
  /-- Art. 6(3)(a): choice of work equipment. -/
  | workEquipment
  /-- Art. 6(3)(a): chemical substances or preparations used. -/
  | chemical
  /-- Art. 6(3)(a): fitting-out of work places. -/
  | workplaceFitting
  /-- Other risks, for example psychosocial or ergonomic ones, numbered. -/
  | other (n : Nat)
  deriving DecidableEq, Repr

/-- Art. 6(3)(a): the three examples named in the text. -/
def exampleRisks : List Risk := [.workEquipment, .chemical, .workplaceFitting]

/-- Art. 6(3)(a), C-49/00: the evaluation covers all risks present, not only the examples. -/
def evaluationComplete (present evaluated : List Risk) : Bool :=
  present.all evaluated.contains

/-- Art. 6(3)(a), C-49/00, para. 14: evaluating only the three named examples is not enough as
    soon as another risk is present. -/
theorem examples_not_enough (n : Nat) :
    evaluationComplete [.other n] exampleRisks = false := by
  simp [evaluationComplete, exampleRisks]

/-- Art. 6(3)(a): evaluating more risks never makes a complete evaluation incomplete. -/
theorem evaluation_mono (present evaluated extra : List Risk)
    (h : evaluationComplete present evaluated = true) :
    evaluationComplete present (evaluated ++ extra) = true := by
  simp only [evaluationComplete, List.all_eq_true, List.contains_iff_mem, List.mem_append] at *
  intro x hx; exact Or.inl (h x hx)

/-- Art. 6(3)(d): only workers who have received adequate instructions may access areas of
    serious and specific danger. -/
def mayAccessDangerArea (seriousSpecificDanger adequatelyInstructed : Bool) : Bool :=
  !seriousSpecificDanger || adequatelyInstructed

/-- Art. 6(5): measures related to safety, hygiene and health at work may in no circumstances
    involve the workers in financial cost (amounts in cents). -/
def noCostToWorkers (costToWorkersCents : Nat) : Bool := costToWorkersCents == 0

/-! ## Art. 7: protective and preventive services -/

/-- The organisation of protective and preventive services in an undertaking (Art. 7). -/
structure ServiceFacts where
  /-- Art. 7(3): the measures can be organised with competent personnel of the undertaking. -/
  competentPersonnelInside : Bool
  /-- Art. 7(1): the number of workers designated. -/
  designatedWorkers : Nat := 0
  /-- Art. 7(3): competent external services or persons are enlisted. -/
  externalEnlisted : Bool := false
  /-- Art. 7(5): the external services have the necessary aptitudes and means. -/
  externalCompetent : Bool := true
  /-- Art. 7(7): national law puts the undertaking in a category where the employer may act
      himself. -/
  selfPermitted : Bool := false
  /-- Art. 7(7): the employer is competent. -/
  employerCompetent : Bool := false
  /-- Art. 7(7): the employer takes responsibility himself. -/
  employerActsHimself : Bool := false
  deriving DecidableEq, Repr

/-- Art. 7(7): the employer may and does take responsibility himself. -/
def ServiceFacts.selfRoute (s : ServiceFacts) : Bool :=
  s.employerActsHimself && s.selfPermitted && s.employerCompetent

/-- Art. 7(1), (3), (5), (7): the organisation complies. Designated workers come first;
    external services are required, and suffice, only where competent personnel are lacking
    (C-441/01, paras. 20 and 21; C-49/00, para. 23). -/
def ServiceFacts.compliant (s : ServiceFacts) : Bool :=
  s.selfRoute ||
    (if s.competentPersonnelInside then 1 ≤ s.designatedWorkers
     else s.externalEnlisted && s.externalCompetent)

/-- Art. 7(3), C-49/00: where internal capability is lacking, external services are
    mandatory: without them (and outside Art. 7(7)) the organisation never complies. -/
theorem external_mandatory (s : ServiceFacts) (h1 : s.competentPersonnelInside = false)
    (h2 : s.externalEnlisted = false) (h3 : s.selfRoute = false) : s.compliant = false := by
  simp [ServiceFacts.compliant, h1, h2, h3]

/-- Art. 7(1) and (3), C-441/01: external services cannot replace designated workers where
    competent personnel are available. -/
theorem external_not_substitute (s : ServiceFacts) (h1 : s.competentPersonnelInside = true)
    (h2 : s.designatedWorkers = 0) (h3 : s.selfRoute = false) : s.compliant = false := by
  simp [ServiceFacts.compliant, h1, h2, h3]

/-- Art. 7: a compliant organisation uses one of the three routes. -/
theorem compliant_routes (s : ServiceFacts) (h : s.compliant = true) :
    s.selfRoute = true ∨ 1 ≤ s.designatedWorkers ∨
      (s.externalEnlisted = true ∧ s.externalCompetent = true) := by
  unfold ServiceFacts.compliant at h
  cases hs : s.selfRoute <;> cases hc : s.competentPersonnelInside <;> simp_all

/-- Art. 7(7): non-vacuity witness: a competent craftsman in a category allowed by national
    law acts himself without designating anyone. -/
theorem self_route_witness :
    ({ competentPersonnelInside := false, selfPermitted := true, employerCompetent := true,
       employerActsHimself := true } : ServiceFacts).compliant = true := by decide

/-- Art. 7(2): designated workers are allowed adequate time to fulfil their obligations. -/
def designatedWorkerTimeOk (timeNeededMinutes timeAllowedMinutes : Nat) : Bool :=
  timeNeededMinutes ≤ timeAllowedMinutes

/-! ## Art. 8: first aid, fire-fighting, evacuation and serious and imminent danger -/

/-- Art. 8(2): the workers designated to implement the emergency measures. -/
structure EmergencyDesignation where
  /-- Workers designated for first aid. -/
  firstAid : Nat
  /-- Workers designated for fire-fighting. -/
  fireFighting : Nat
  /-- Workers designated for evacuation. -/
  evacuation : Nat
  deriving DecidableEq, Repr

/-- Art. 8(2): workers are designated for first aid, fire-fighting and evacuation, in numbers
    at least those adequate for the size and hazards of the undertaking (`needed`). -/
def EmergencyDesignation.adequate (d needed : EmergencyDesignation) : Bool :=
  needed.firstAid ≤ d.firstAid && needed.fireFighting ≤ d.fireFighting &&
    needed.evacuation ≤ d.evacuation && 1 ≤ d.firstAid && 1 ≤ d.fireFighting &&
    1 ≤ d.evacuation

/-- Art. 8(3)(c): the employer may ask workers to resume work in a situation of serious and
    imminent danger only in exceptional cases for reasons duly substantiated. -/
def mayAskToResume (dangerPersists exceptionalSubstantiated : Bool) : Bool :=
  !dangerPersists || exceptionalSubstantiated

/-- A danger as qualified in Art. 8(3) to (5). -/
structure Danger where
  /-- Serious. -/
  serious : Bool
  /-- Imminent. -/
  imminent : Bool
  /-- Unavoidable (Art. 8(3)(b) and (4)). -/
  unavoidable : Bool := false
  deriving DecidableEq, Repr

/-- What a worker did in a danger (Art. 8(4) and (5)). -/
structure DangerConduct where
  /-- The danger. -/
  danger : Danger
  /-- Art. 8(4): left the workstation and/or the dangerous area. -/
  left : Bool := false
  /-- Art. 8(5): took steps himself to avoid the consequences of the danger. -/
  tookSteps : Bool := false
  /-- Art. 8(5): the immediate superior could not be contacted. -/
  superiorUnreachable : Bool := false
  /-- Art. 8(5): acted carelessly. -/
  careless : Bool := false
  /-- Art. 8(5): negligence on his part. -/
  negligent : Bool := false
  deriving DecidableEq, Repr

/-- Art. 8(4): protection of a worker who leaves in serious, imminent and unavoidable danger. -/
def DangerConduct.art8_4 (c : DangerConduct) : Bool :=
  c.left && c.danger.serious && c.danger.imminent && c.danger.unavoidable

/-- Art. 8(5): protection of a worker who acts in serious and imminent danger when the
    superior cannot be contacted, unless careless or negligent. -/
def DangerConduct.art8_5 (c : DangerConduct) : Bool :=
  c.tookSteps && c.danger.serious && c.danger.imminent && c.superiorUnreachable &&
    !c.careless && !c.negligent

/-- Art. 8(4) and (5): the worker may not be placed at any disadvantage because of his action. -/
def DangerConduct.isProtected (c : DangerConduct) : Bool := c.art8_4 || c.art8_5

/-- Art. 8(4): a worker who leaves in serious, imminent and unavoidable danger is never placed
    at a disadvantage, whatever the other facts. -/
theorem leaving_never_disadvantaged (c : DangerConduct) (hl : c.left = true)
    (hs : c.danger.serious = true) (hi : c.danger.imminent = true)
    (hu : c.danger.unavoidable = true) : c.isProtected = true := by
  simp [DangerConduct.isProtected, DangerConduct.art8_4, hl, hs, hi, hu]

/-- Art. 8(4): protection for leaving does not depend on carelessness or negligence, unlike
    Art. 8(5). -/
theorem leaving_negligent_protected :
    ({ danger := ⟨true, true, true⟩, left := true, careless := true, negligent := true } :
      DangerConduct).isProtected = true := by decide

/-- Art. 8(5): counterexample: acting carelessly in a danger (without leaving) loses the
    protection. -/
theorem careless_action_unprotected :
    ({ danger := ⟨true, true, false⟩, tookSteps := true, superiorUnreachable := true,
       careless := true } : DangerConduct).isProtected = false := by decide

/-- Art. 8(4): counterexample: leaving when the danger was avoidable is not covered by
    Art. 8(4). -/
theorem avoidable_leaving_unprotected :
    ({ danger := ⟨true, true, false⟩, left := true } : DangerConduct).isProtected = false := by
  decide

/-! ## Art. 9: documentation and accident records -/

/-- Art. 9(1)(c): an occupational accident is listed if the worker is unfit for work for more
    than three working days. -/
def accidentListed (workingDaysUnfit : Nat) : Bool := 3 < workingDaysUnfit

/-- Art. 9(1)(c): listing is monotone in the length of the incapacity. -/
theorem accidentListed_mono {a b : Nat} (hab : a ≤ b) (h : accidentListed a = true) :
    accidentListed b = true := by
  simp only [accidentListed, decide_eq_true_eq] at *; omega

/-- A national rule on the risk assessment documents (Art. 9(2)): employers with fewer than
    `exemptBelow` workers need not possess a documented assessment. -/
structure DocumentationRule where
  /-- Employers with fewer workers than this are exempted (0 or 1: nobody). -/
  exemptBelow : Nat
  deriving DecidableEq, Repr

/-- Art. 9(1)(a) under a national rule: whether an employer with `workers` workers must possess
    a documented risk assessment. -/
def DocumentationRule.requiresDocument (r : DocumentationRule) (workers : Nat) : Bool :=
  r.exemptBelow ≤ workers

/-- Art. 9(1)(a) and (2), C-5/00: Member States may adapt the form of the documents to the size
    of undertakings but may not exempt any employer from possessing a documented assessment. -/
def DocumentationRule.compliant (r : DocumentationRule) : Bool := r.exemptBelow ≤ 1

/-- Art. 9(1)(a), C-5/00: under a compliant rule every employer of at least one worker must
    possess the documented assessment. -/
theorem compliant_requires_all (r : DocumentationRule) (h : r.compliant = true) (n : Nat)
    (hn : 1 ≤ n) : r.requiresDocument n = true := by
  simp only [DocumentationRule.compliant, DocumentationRule.requiresDocument,
    decide_eq_true_eq] at *
  omega

/-- C-5/00, para. 37: a rule exempting employers with 10 or fewer workers is not compliant. -/
theorem small_employer_exemption_fails : (⟨11⟩ : DocumentationRule).compliant = false := by
  decide

/-! ## Art. 10: worker information -/

/-- The information items of Arts. 9 and 10. -/
inductive InfoItem where
  /-- Art. 10(1)(a): risks and protective and preventive measures. -/
  | risksAndMeasures
  /-- Art. 10(1)(b): the measures taken under Art. 8(2). -/
  | emergencyMeasures
  /-- Art. 10(3)(a): the risk assessment and protective measures of Art. 9(1)(a), (b). -/
  | riskAssessment
  /-- Art. 10(3)(b): the accident list and reports of Art. 9(1)(c), (d). -/
  | accidentRecords
  /-- Art. 10(3)(c): information from protective measures and inspection bodies. -/
  | inspectionInformation
  deriving DecidableEq, Repr

/-- Who receives information under Art. 10. -/
inductive Recipient where
  /-- Art. 10(1): workers and/or their representatives. -/
  | workers
  /-- Art. 10(2): employers of workers from outside undertakings. -/
  | outsideEmployer
  /-- Art. 10(3): workers with specific safety functions and safety representatives. -/
  | safetyFunction
  deriving DecidableEq, Repr

/-- Art. 10(1) to (3): whether the recipient must receive, or have access to, the item. -/
def entitled : Recipient → InfoItem → Bool
  | .workers, .risksAndMeasures | .workers, .emergencyMeasures => true
  | .outsideEmployer, .risksAndMeasures | .outsideEmployer, .emergencyMeasures => true
  | .safetyFunction, _ => true
  | _, _ => false

/-- Art. 10(3)(a), C-5/00: safety representatives have access to the risk assessment. -/
theorem representatives_see_assessment : entitled .safetyFunction .riskAssessment = true := rfl

/-- Art. 10: safety representatives are entitled to everything workers are. -/
theorem safetyFunction_dominates (i : InfoItem) (h : entitled .workers i = true) :
    entitled .safetyFunction i = true := by
  cases i <;> rfl

/-- Art. 10(2) and (3): outside employers have no right of access to the accident records. -/
theorem outsideEmployer_no_records : entitled .outsideEmployer .accidentRecords = false := rfl

/-! ## Art. 11: consultation and participation -/

/-- A measure or decision of the employer, with the features listed in Art. 11(2). -/
structure EmployerDecision where
  /-- Art. 11(2)(a): may substantially affect safety and health. -/
  substantialEffect : Bool := false
  /-- Art. 11(2)(b): designation of workers under Arts. 7(1) and 8(2), or their activities. -/
  designation : Bool := false
  /-- Art. 11(2)(c): information referred to in Arts. 9(1) and 10. -/
  information : Bool := false
  /-- Art. 11(2)(d): enlistment of external services under Art. 7(3). -/
  externalEnlistment : Bool := false
  /-- Art. 11(2)(e): planning and organisation of the training of Art. 12. -/
  trainingPlanning : Bool := false
  deriving DecidableEq, Repr

/-- Art. 11(2): balanced participation or consultation in advance and in good time required. -/
def EmployerDecision.consultationRequired (d : EmployerDecision) : Bool :=
  d.substantialEffect || d.designation || d.information || d.externalEnlistment ||
    d.trainingPlanning

/-- Art. 11(2)(b), (d): recourse to external services, like designation, always calls for
    consultation. -/
theorem external_needs_consultation (d : EmployerDecision) (h : d.externalEnlistment = true) :
    d.consultationRequired = true := by
  simp [EmployerDecision.consultationRequired, h]

/-- Art. 11(5): representatives get adequate time off without loss of pay (cents). -/
def representativeTimeOffOk (timeNeededMinutes timeGrantedMinutes payLossCents : Nat) : Bool :=
  timeNeededMinutes ≤ timeGrantedMinutes && payLossCents == 0

/-- Art. 11(5): compliant time off never costs the representative any pay. -/
theorem timeOff_no_pay_loss (n g p : Nat) (h : representativeTimeOffOk n g p = true) :
    p = 0 := by
  simp only [representativeTimeOffOk, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] at h
  exact h.2

/- Art. 11(1), (3), (4) and (6): see `RepresentativeRights` in the last section. -/

/-! ## Art. 12: training -/

/-- Events of working life (Art. 12(1)). -/
inductive WorkEvent where
  /-- Art. 12(1): recruitment. -/
  | recruitment
  /-- Art. 12(1): transfer. -/
  | transfer
  /-- Art. 12(1): change of job. -/
  | changeOfJob
  /-- Art. 12(1): introduction of new work equipment. -/
  | newEquipment
  /-- Art. 12(1): change in equipment. -/
  | changeInEquipment
  /-- Art. 12(1): introduction of any new technology. -/
  | newTechnology
  /-- Any other event (training then only if periodic repetition is necessary). -/
  | other
  deriving DecidableEq, Repr

/-- Art. 12(1): the event calls for adequate safety and health training. -/
def trainingRequired : WorkEvent → Bool
  | .other => false
  | _ => true

/-- A training session given under Art. 12(1) or (3). -/
structure Training where
  /-- Art. 12(3): the trainee is a safety representative. -/
  forRepresentative : Bool := false
  /-- Art. 12(4): cost borne by the trainee, in cents. -/
  costToTraineeCents : Nat := 0
  /-- Art. 12(4): takes place during working hours. -/
  duringWorkingHours : Bool := true
  /-- Art. 12(4), third subparagraph: organised in accordance with national practice. -/
  nationalPractice : Bool := false
  deriving DecidableEq, Repr

/-- Art. 12(4): never at the expense of workers or representatives; workers' training during
    working hours; representatives' training during working hours or as national practice
    allows, within or outside the undertaking. -/
def Training.compliant (t : Training) : Bool :=
  t.costToTraineeCents == 0 &&
    (t.duringWorkingHours || (t.forRepresentative && t.nationalPractice))

/-- Art. 12(4): compliant training never costs the trainee anything. -/
theorem training_free (t : Training) (h : t.compliant = true) : t.costToTraineeCents = 0 := by
  simp only [Training.compliant, Bool.and_eq_true, beq_iff_eq] at h
  exact h.1

/-- Art. 12(4), second subparagraph: a worker's compliant training is during working hours. -/
theorem worker_training_in_hours (t : Training) (hr : t.forRepresentative = false)
    (h : t.compliant = true) : t.duringWorkingHours = true := by
  simp only [Training.compliant, hr, Bool.false_and, Bool.or_false, Bool.and_eq_true] at h
  exact h.2

/-- Art. 12(4), third subparagraph: counterexample to "all training during working hours": a
    representative's course outside hours, as national practice allows, complies. -/
theorem representative_outside_hours :
    ({ forRepresentative := true, duringWorkingHours := false, nationalPractice := true } :
      Training).compliant = true := by decide

/-- Art. 12(4): cost is decisive: free training during hours complies, a fee of 1 cent does
    not. -/
theorem fee_breaks_training :
    ({} : Training).compliant = true ∧ ({ costToTraineeCents := 1 } : Training).compliant = false :=
  by decide

/-! ## Art. 13: workers' obligations -/

/-- Art. 13(2)(a) to (f): the workers' obligations. -/
inductive WorkerDuty where
  /-- Art. 13(2)(a): correct use of machinery, tools, substances and equipment. -/
  | correctUseOfEquipment
  /-- Art. 13(2)(b): correct use and return of personal protective equipment. -/
  | correctUseOfPPE
  /-- Art. 13(2)(c): not disconnecting safety devices, and using them correctly. -/
  | keepSafetyDevices
  /-- Art. 13(2)(d): informing of serious and immediate danger and of shortcomings. -/
  | reportDanger
  /-- Art. 13(2)(e): cooperating to meet the requirements of the competent authority. -/
  | cooperateWithAuthorityTasks
  /-- Art. 13(2)(f): cooperating so the employer can ensure a safe working environment. -/
  | cooperateWithEmployer
  deriving DecidableEq, Repr

/-- Art. 13(2): the list of obligations. -/
def workerDuties : List WorkerDuty :=
  [.correctUseOfEquipment, .correctUseOfPPE, .keepSafetyDevices, .reportDanger,
   .cooperateWithAuthorityTasks, .cooperateWithEmployer]

/-- Art. 13(1) and (2): the worker complies if he fulfils every duty in `fulfilled`. -/
def workerCompliant (fulfilled : List WorkerDuty) : Bool :=
  workerDuties.all fulfilled.contains

/-- Arts. 5(3) and 13: an occurrence in which a worker failed in his obligations leaves the
    employer with the same responsibility as one in which he did not. -/
theorem worker_breach_irrelevant (opt : NationalOption) (o : Occurrence) :
    responsibility opt { o with workersBreachedObligations := true } =
      responsibility opt { o with workersBreachedObligations := false } := by
  simp [responsibility, Occurrence.forceMajeure]

/-! ## Arts. 14 and 15: health surveillance and risk groups -/

/-- The national health surveillance arrangement (Art. 14). -/
structure Surveillance where
  /-- Art. 14(2): available to the worker if he so wishes. -/
  availableOnRequest : Bool
  /-- Art. 14(2): at regular intervals. -/
  regularIntervals : Bool
  /-- Art. 14(3): provided as part of a national health system. -/
  nationalHealthSystem : Bool := false
  deriving DecidableEq, Repr

/-- Art. 14(1), (2): each worker who so wishes may receive surveillance at regular intervals. -/
def Surveillance.compliant (s : Surveillance) : Bool :=
  s.availableOnRequest && s.regularIntervals

/-- Art. 14(3): providing surveillance through a national health system is neutral. -/
theorem nhs_neutral (s : Surveillance) (b : Bool) :
    ({ s with nationalHealthSystem := b } : Surveillance).compliant = s.compliant := rfl

/-- Art. 15: particularly sensitive risk groups are protected against the dangers which
    specifically affect them (see Directives 92/85/EEC and 94/33/EC). -/
def riskGroupsProtected (sensitive specificDangersAddressed : Bool) : Bool :=
  !sensitive || specificDangersAddressed

/-! ## Art. 16 and the Annex: individual directives -/

/-- Annex (Art. 16(1)): the areas listed for individual directives. -/
inductive AnnexArea where
  | workPlaces | workEquipment | personalProtectiveEquipment | visualDisplayUnits
  | heavyLoads | temporaryMobileSites | fisheriesAndAgriculture
  deriving DecidableEq, Repr

/-- Annex: the seven areas in the order of the text. -/
def annexAreas : List AnnexArea :=
  [.workPlaces, .workEquipment, .personalProtectiveEquipment, .visualDisplayUnits, .heavyLoads,
   .temporaryMobileSites, .fisheriesAndAgriculture]

/-- An individual directive within the meaning of Art. 16(1). The ordinal and act number are
    read from each directive's own title on CELLAR (not from this Directive). -/
structure IndividualDirective where
  /-- Ordinal ("first", "second", ...). -/
  ordinal : Nat
  /-- The act now in force for it (a codification where there is one), e.g. "2009/104/EC". -/
  act : String
  /-- Still in force. -/
  inForce : Bool := true
  deriving DecidableEq, Repr

/-- Art. 16(1): the twenty individual directives. The 2nd (89/655), 6th (90/394) and 7th
    (90/679) were codified by 2009/104, 2004/37 and 2000/54; the 18th (2004/40) was repealed by
    the 20th (2013/35). -/
def individualDirectives : List IndividualDirective :=
  [⟨1, "89/654/EEC", true⟩, ⟨2, "2009/104/EC", true⟩, ⟨3, "89/656/EEC", true⟩,
   ⟨4, "90/269/EEC", true⟩, ⟨5, "90/270/EEC", true⟩, ⟨6, "2004/37/EC", true⟩,
   ⟨7, "2000/54/EC", true⟩, ⟨8, "92/57/EEC", true⟩, ⟨9, "92/58/EEC", true⟩,
   ⟨10, "92/85/EEC", true⟩, ⟨11, "92/91/EEC", true⟩, ⟨12, "92/104/EEC", true⟩,
   ⟨13, "93/103/EC", true⟩, ⟨14, "98/24/EC", true⟩, ⟨15, "1999/92/EC", true⟩,
   ⟨16, "2002/44/EC", true⟩, ⟨17, "2003/10/EC", true⟩, ⟨18, "2004/40/EC", false⟩,
   ⟨19, "2006/25/EC", true⟩, ⟨20, "2013/35/EU", true⟩]

/-- Art. 16(1): the ordinals run from 1 to 20 without gap. -/
theorem ordinals_complete :
    individualDirectives.map (·.ordinal) = (List.range 20).map (· + 1) := by decide

/-- Art. 16(1): 19 individual directives are in force. -/
theorem nineteen_in_force : (individualDirectives.filter (·.inForce)).length = 19 := by decide

/-- Art. 16(3): the Framework Directive applies in full to the areas of the individual
    directives, without prejudice to their more stringent provisions: the required level of
    protection (on one ordinal scale) is the higher of the two. -/
def requiredLevel (frameworkLevel individualLevel : Nat) : Nat :=
  max frameworkLevel individualLevel

/-- Art. 16(3): an individual directive never lowers the framework level. -/
theorem individual_never_lowers (f i : Nat) : f ≤ requiredLevel f i := Nat.le_max_left _ _

/-! ## Arts. 17a and 18: dates -/

/-- Art. 18(1): transposition deadline. -/
def transpositionDeadline : Date := ⟨1992, 12, 31⟩

/-- Art. 17a(1), (5): first year of the `k`-th reporting period (from 0): 2007 for the first,
    then 2013, 2018, ... (see Assumptions). -/
def periodStartYear (k : Nat) : Nat := if k = 0 then 2007 else 2008 + 5 * k

/-- Art. 17a(1), (5): last day of the `k`-th reporting period (from 0): 2012, 2017, ... -/
def periodEnd (k : Nat) : Date := ⟨2012 + 5 * k, 12, 31⟩

/-- Art. 17a(1): every period after the first covers exactly five calendar years. -/
theorem later_periods_five_years (k : Nat) (hk : 0 < k) :
    (periodEnd k).year + 1 - periodStartYear k = 5 := by
  simp only [periodEnd, periodStartYear, Nat.pos_iff_ne_zero.mp hk, ite_false]; omega

/-- Art. 17a(3): the Commission sends the structure and questionnaire at least six months
    before the end of the period. -/
def structureInTime (k : Nat) (sent : Date) : Bool := sent.addMonths 6 ≤ periodEnd k

/-- Art. 17a(3): the Member States' report is due within 12 months of the end of the period. -/
def reportDeadline (k : Nat) : Date := (periodEnd k).addMonths 12

/-- Art. 17a(4): the Commission informs the institutions within 36 months of the end of the
    period. -/
def evaluationDeadline (k : Nat) : Date := (periodEnd k).addMonths 36

/-- Helper (Art. 17a): the end of each period is a valid date. -/
theorem periodEnd_valid (k : Nat) : (periodEnd k).Valid := by
  simp [periodEnd, Date.Valid, daysInMonth] <;> omega

/-- Helper (Art. 17a): adding whole years to 31 December gives 31 December. -/
theorem dec31_addMonths (y n : Nat) :
    (⟨y, 12, 31⟩ : Date).addMonths (12 * n) = ⟨y + n, 12, 31⟩ := by
  show (⟨(y * 12 + 11 + 12 * n) / 12, (y * 12 + 11 + 12 * n) % 12 + 1,
    min 31 (daysInMonth ((y * 12 + 11 + 12 * n) / 12) ((y * 12 + 11 + 12 * n) % 12 + 1))⟩ :
      Date) = _
  have h1 : (y * 12 + 11 + 12 * n) / 12 = y + n := by omega
  have h2 : (y * 12 + 11 + 12 * n) % 12 + 1 = 12 := by omega
  rw [h1, h2]
  simp [daysInMonth]

/-- Art. 17a(3): the report falls due on 31 December of the year after the period. -/
theorem reportDeadline_eq (k : Nat) : reportDeadline k = ⟨2013 + 5 * k, 12, 31⟩ := by
  have h := dec31_addMonths (2012 + 5 * k) 1
  rw [show 12 * 1 = 12 from rfl, show 2012 + 5 * k + 1 = 2013 + 5 * k by omega] at h
  exact h

/-- Art. 17a(4): the evaluation falls due on 31 December three years after the period. -/
theorem evaluationDeadline_eq (k : Nat) : evaluationDeadline k = ⟨2015 + 5 * k, 12, 31⟩ := by
  have h := dec31_addMonths (2012 + 5 * k) 3
  rw [show 12 * 3 = 36 from rfl, show 2012 + 5 * k + 3 = 2015 + 5 * k by omega] at h
  exact h

/-- Art. 17a(3), (4): for every period, the period ends before the report is due, and the
    report is due before the Commission's evaluation. -/
theorem deadlines_ordered (k : Nat) :
    periodEnd k ≤ reportDeadline k ∧ reportDeadline k ≤ evaluationDeadline k := by
  refine ⟨Date.toDays_le_addMonths (periodEnd_valid k) 12, ?_⟩
  rw [reportDeadline_eq, evaluationDeadline_eq]
  apply Date.toDays_le_of_key_le
  · simp [Date.Valid, daysInMonth] <;> omega
  · simp [Date.Valid, daysInMonth] <;> omega
  · simp only [Date.key]; omega

/-- Art. 19 of 31989L0391: the act is addressed to the Member States, which are bound by it;
    individuals are reached through the national measures. -/
def art19Addressees : List String := ["Member States"]

/-! ## Object, enforcement, the rest of Art. 11 and the committee (Arts. 1, 4, 11 and 17) -/

/-- Art. 1(1), (2): the Directive encourages improvements in safety and health through general
    principles (prevention, protection, elimination of risk factors, information, consultation,
    balanced participation, training) and guidelines; Art. 1(3): without prejudice to more
    favourable national or Union provisions. The protection applied is the higher level. -/
def protectionApplied (directiveLevel moreFavourable : Nat) : Nat := max directiveLevel moreFavourable

theorem protection_not_below (d f : Nat) : d ≤ protectionApplied d f := Nat.le_max_left _ _

/-- Art. 4(1), (2): Member States make employers, workers and workers' representatives subject
    to the necessary legal provisions and ensure adequate controls and supervision. -/
def memberStateCompliant (employersBound workersBound representativesBound adequateControls :
    Bool) : Bool :=
  employersBound && workersBound && representativesBound && adequateControls

/-- Art. 11(1): consultation presupposes the consultation of workers, their right to make
    proposals and balanced participation. -/
def consultationGeneral (consulted mayPropose balancedParticipation : Bool) : Bool :=
  consulted && mayPropose && balancedParticipation

/-- Art. 11(3): the safety representative's right to ask for measures and to make proposals;
    Art. 11(4): no disadvantage because of these activities; Art. 11(6): appeal to the
    authority, and observations during inspection visits. -/
structure RepresentativeRights where
  mayRequestMeasures : Bool
  mayPropose : Bool
  disadvantaged : Bool
  mayAppealToAuthority : Bool
  heardDuringInspection : Bool
  deriving DecidableEq, Repr

/-- Art. 11(3), (4), (6). -/
def RepresentativeRights.respected (r : RepresentativeRights) : Bool :=
  r.mayRequestMeasures && r.mayPropose && !r.disadvantaged && r.mayAppealToAuthority &&
    r.heardDuringInspection

/-- Art. 11(4): any disadvantage breaches the Directive, whatever else is respected. -/
theorem disadvantage_breaches (a b c d : Bool) :
    (RepresentativeRights.mk a b true c d).respected = false := by
  simp [RepresentativeRights.respected]

/-- Art. 17(1): grounds for purely technical adjustments of the individual directives. -/
inductive AdjustmentGround where
  | harmonisationOrStandardisation | technicalProgress
  deriving DecidableEq, Repr

/-- Art. 17(2), (3): the procedure used, under Decision 1999/468/EC. -/
inductive Procedure where
  /-- Art. 17(2): Art. 5a(1) to (4) and Art. 7 (regulatory procedure with scrutiny). -/
  | regulatoryWithScrutiny
  /-- Art. 17(3): Art. 5a(1), (2), (4) and (6) and Art. 7 (urgency). -/
  | urgency
  deriving DecidableEq, Repr

/-- Art. 17(1): only purely technical adjustments amending non-essential elements; urgency only
    on imperative grounds. -/
def adjustmentProcedure (purelyTechnical imperativeUrgency : Bool) : Option Procedure :=
  if !purelyTechnical then none
  else if imperativeUrgency then some .urgency else some .regulatoryWithScrutiny

theorem nonTechnical_excluded (u : Bool) : adjustmentProcedure false u = none := rfl

end EuLaw.Social.OccupationalSafety
