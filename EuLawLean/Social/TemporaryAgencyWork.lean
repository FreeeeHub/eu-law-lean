import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Temporary agency work: Directive 2008/104/EC

## Legal status at 11 December 2026

Directive 2008/104/EC of the European Parliament and of the Council of 19 November 2008 on
temporary agency work, OJ L 327, 5.12.2008, p. 9, ELI
<http://data.europa.eu/eli/dir/2008/104/oj>.

The only consolidated identifier CELLAR lists, `02008L0104-20081205`, is dated the day of
publication and is not served, and no amending act appears in it; the Directive is therefore
modelled from the original text, `32008L0104`, retrieved from CELLAR on 11 December 2026.

## As modelled

* Art. 1(1) and (2): workers with a contract or relationship with a temporary-work agency,
  assigned to a user undertaking to work temporarily under its supervision and direction;
  public and private agencies and users engaged in economic activities, whether or not for
  gain. Art. 1(3): the option to exclude contracts under a public or publicly supported
  vocational training, integration or retraining programme.
* Art. 3(1): the definitions (worker, temporary-work agency, temporary agency worker, user
  undertaking, assignment, basic working and employment conditions). Art. 3(2): no exclusion
  solely because the worker is part-time, fixed-term or employed by an agency.
* Art. 4(1): restrictions and prohibitions justified only on grounds of general interest;
  Art. 4(4): registration, licensing, certification, financial guarantees and monitoring of
  agencies are outside Art. 4(1) to (3); Art. 4(2) and (5): review and report dates.
* Art. 5(1): equal treatment in basic working and employment conditions for the duration of the
  assignment, measured against a direct recruit to the same job, and compliance with the
  user undertaking's rules on pregnant women, nursing mothers, children, young people and
  non-discrimination. Art. 5(2): the pay exemption for workers with a permanent contract who
  are paid between assignments. Art. 5(3): collective agreements respecting the overall
  protection. Art. 5(4): arrangements agreed by the social partners at national level in
  Member States without a system for declaring collective agreements universally applicable or
  extending them, including a qualifying period. Art. 5(5): national measures against
  successive assignments designed to circumvent the Directive.
* Art. 6(1): information on vacant posts; Art. 6(2): clauses preventing hiring by the user
  undertaking after the assignment are null and void, without prejudice to reasonable
  recompense; Art. 6(3): no fees charged to workers; Art. 6(4): access to amenities and
  collective facilities.
* Art. 7: counting temporary agency workers for the thresholds of workers' representative
  bodies at the agency (Art. 7(1)) or, as an option, at the user undertaking (Art. 7(2) and (3)).
* Art. 8: information on the use of temporary agency workers given to workers' representatives
  of the user undertaking.
* Art. 9(1): more favourable national rules (the floor of Art. 5(1) is a minimum).
* Arts. 11 to 13: transposition and review dates, entry into force.

Art. 2 (aim), Art. 9(2) (non-regression) and Art. 10 (enforcement, penalties and their
notification by 5 December 2011) are at the end of the module. Not modelled: the content of the
Art. 6(5) measures on training and child care.

## Assumptions

* Evaluative facts are inputs, never computed: whether a person is protected as a worker under
  national employment law (Art. 3(1)(a)), whether work is "temporary" and under the user's
  supervision and direction, whether a ground is one of general interest (Art. 4(1)), whether
  a collective agreement respects the overall protection of temporary agency workers
  (Art. 5(3)), whether an arrangement gives an adequate level of protection (Art. 5(4)),
  whether successive assignments are designed to circumvent the Directive (Art. 5(5)), whether
  a recompense is reasonable (Art. 6(2)), and whether a difference in access to facilities is
  justified by objective reasons (Art. 6(4)).
* The Member State options (Arts. 1(3), 5(2), 5(3), 5(4), 7(2)) are taken to have been
  exercised after the required consultation of the social partners; `Options` holds only the
  options a valid transposition has adopted.
* Art. 1(2): the condition of economic activity applies to both the agency and the user
  undertaking, as the text says; a user not engaged in economic activities is outside the
  Directive.
* Art. 4(1): the three grounds are listed "in particular", so any other ground of general
  interest is accepted; a purely economic or protectionist aim is read as not a ground of
  general interest. Proportionality is not modelled.
* Art. 5(1): the basic working and employment conditions of Art. 3(1)(f) are reduced to hourly
  pay in cents, weekly working hours and paid holidays in days; the remaining items of
  Art. 3(1)(f)(i) (overtime, breaks, rest periods, night work, public holidays) are one input,
  `otherTimeNoLessFavourable`. Equal treatment means each item is at least as favourable as for
  the direct recruit: pay and holidays no lower, weekly working hours no longer (fewer hours for
  the same hourly pay are read as no less favourable). The comparison is a fact on a given day of the assignment.
* Art. 5(1), second subparagraph: the user undertaking's rules on the protection of pregnant
  women, nursing mothers, children and young people and on non-discrimination must be complied
  with under every derogation, since Art. 5(2) to (4) derogate from the level of the basic
  conditions only.
* Art. 5(2) concerns pay only: the worker must have a permanent contract with the agency and be
  paid between assignments; working time and holidays stay under Art. 5(1).
* Art. 5(3) and (4): where a derogation applies, the worker's conditions are measured against
  the floor set by the agreement or the arrangement instead of the direct recruit. Under
  Art. 5(4) the qualifying period is a national parameter in days (the Directive fixes no
  length); from its end the worker is back under Art. 5(1).
* Art. 5(5): aggregation of successive assignments with the same user undertaking is a
  national measure (`Options.aggregateSuccessive`), not a rule of the Directive; when adopted
  and the assignments are designed to circumvent the Directive, the qualifying period runs from
  the start of the first of them.
* Art. 6(2): a clause is null and void (or may be declared so; the model does not distinguish)
  when it prohibits, or has the effect of preventing, the employment of the worker by the user
  after the assignment. A recompense to the agency that is not reasonable is read as having
  that effect; a reasonable one is preserved by the second subparagraph.
* Art. 6(3): the ban covers fees charged to workers for being recruited by the user, or for
  concluding a contract with the user after an assignment; other charges are outside it.
* Art. 7(1) and (3): a Member State must count temporary agency workers at the agency unless it
  uses the Art. 7(2) option.
-/

namespace EuLaw.Social.TemporaryAgencyWork

open EuLaw.Time

/-! ## Member State options -/

/-- The basic working and employment conditions of Art. 3(1)(f). -/
structure Conditions where
  /-- Art. 3(1)(f)(ii): pay, per hour, in cents. -/
  hourlyPayCents : Nat
  /-- Art. 3(1)(f)(i): duration of working time, hours per week. -/
  weeklyHours : Nat
  /-- Art. 3(1)(f)(i): paid holidays, days per year. -/
  holidayDays : Nat
  deriving DecidableEq, Repr

/-- Each item of `c` is at least as favourable to the worker as in `ref`, pay apart. -/
def Conditions.timeAtLeast (c ref : Conditions) : Bool :=
  c.weeklyHours ≤ ref.weeklyHours && ref.holidayDays ≤ c.holidayDays

/-- Each item of `c` is at least as favourable to the worker as in `ref`. -/
def Conditions.atLeast (c ref : Conditions) : Bool :=
  ref.hourlyPayCents ≤ c.hourlyPayCents && c.timeAtLeast ref

/-- An arrangement under Art. 5(4), concluded by the social partners at national level. -/
structure Arrangement where
  /-- The minimum conditions the arrangement guarantees before equal treatment applies. -/
  floor : Option Conditions := none
  /-- The qualifying period for equal treatment, in days (Art. 5(4), first subparagraph, last
      sentence). -/
  qualifyingDays : Nat := 0
  /-- An adequate level of protection is provided for temporary agency workers. -/
  adequateProtection : Bool := true
  /-- Concluded by the social partners at national level. -/
  agreedNationally : Bool := true
  deriving DecidableEq, Repr

/-- The options the Directive leaves to Member States. Defaults: no option used. -/
structure Options where
  /-- Art. 1(3): the Directive does not apply to contracts under a public or publicly supported
      vocational training, integration or retraining programme. -/
  excludeTrainingSchemes : Bool := false
  /-- Art. 5(2): pay exemption for workers with a permanent contract paid between
      assignments. -/
  permanentContractExemption : Bool := false
  /-- Art. 5(3): the social partners may uphold or conclude collective agreements that differ
      from Art. 5(1). -/
  collectiveAgreements : Bool := false
  /-- Art. 5(4): the Member State has no system in law for declaring collective agreements
      universally applicable, or no system in law or practice for extending them to all
      similar undertakings in a sector or area. -/
  noExtensionSystem : Bool := false
  /-- Art. 5(4): the arrangement established, if any. -/
  arrangement : Option Arrangement := none
  /-- Art. 5(5): national measure counting successive assignments with the same user, designed
      to circumvent the Directive, as one. -/
  aggregateSuccessive : Bool := false
  /-- Art. 7(1): temporary agency workers count at the agency. -/
  countAtAgency : Bool := true
  /-- Art. 7(2): temporary agency workers count at the user undertaking. -/
  countAtUser : Bool := false
  deriving DecidableEq, Repr

/-- Art. 7(1) and (3): workers must count at the agency unless the Art. 7(2) option is used. -/
def Options.valid (o : Options) : Bool := o.countAtAgency || o.countAtUser

/-! ## Scope (Arts. 1 and 3) -/

/-- An agency or a user undertaking, for Art. 1(2). -/
structure Undertaking where
  /-- Public (true) or private (false); irrelevant. -/
  isPublic : Bool := false
  /-- Operating for gain; irrelevant. -/
  forGain : Bool := true
  /-- Engaged in economic activities. -/
  economicActivity : Bool := true
  deriving DecidableEq, Repr

/-- Grounds on which national law might exclude a worker; Art. 3(2), second subparagraph, bars
    an exclusion based solely on any of them. -/
inductive Status where
  | partTime | fixedTerm | agencyContract
  deriving DecidableEq, Repr

/-- The derogation from Art. 5(1) relied on, if any. -/
inductive Derogation where
  | none
  /-- Art. 5(2): permanent contract with the agency, pay between assignments. -/
  | permanentContract
  /-- Art. 5(3): a collective agreement setting `terms`; `overallProtection` when it respects
      the overall protection of temporary agency workers. -/
  | collectiveAgreement (terms : Conditions) (overallProtection : Bool)
  /-- Art. 5(4): the national arrangement in `Options.arrangement`. -/
  | nationalArrangement
  deriving DecidableEq, Repr

/-- A temporary agency worker on an assignment. -/
structure Assignment where
  /-- Art. 3(1)(a): protected as a worker under national employment law. -/
  isWorker : Bool := true
  /-- Art. 1(1) and 3(1)(c): a contract of employment or employment relationship with the
      agency. -/
  contractWithAgency : Bool := true
  /-- Art. 1(1) and 3(1)(d), (e): the worker works temporarily at the user undertaking under
      its supervision and direction. -/
  temporaryUnderUserDirection : Bool := true
  agency : Undertaking := {}
  user : Undertaking := {}
  /-- Art. 1(3): the contract is concluded under a public or publicly supported vocational
      training, integration or retraining programme. -/
  trainingScheme : Bool := false
  /-- Art. 3(2): a national rule that would exclude the worker solely on this status. -/
  status : Option Status := none
  /-- Art. 3(1)(e): first day of the assignment. -/
  start : Date
  /-- Last day of the assignment, if fixed. -/
  lastDay : Option Date := none
  /-- Art. 5(5): first day of the first of successive assignments with the same user. -/
  chainStart : Option Date := none
  /-- Art. 5(5): the successive assignments are designed to circumvent the Directive. -/
  designedToCircumvent : Bool := false
  /-- Art. 5(2): permanent contract of employment with the agency. -/
  permanentContract : Bool := false
  /-- Art. 5(2): paid in the time between assignments. -/
  paidBetweenAssignments : Bool := false
  /-- The worker's conditions on the assignment. -/
  actual : Conditions
  /-- Art. 5(1): what would apply to a direct recruit of the user to the same job. -/
  directRecruit : Conditions
  /-- Art. 3(1)(f)(i): overtime, breaks, rest periods, night work and public holidays at least
      as favourable as for the direct recruit. -/
  otherTimeNoLessFavourable : Bool := true
  /-- Art. 5(1), second subparagraph: the user's rules on pregnant women, nursing mothers,
      children, young people and non-discrimination are complied with. -/
  userRulesComplied : Bool := true
  derogation : Derogation := .none
  deriving DecidableEq, Repr

/-- Arts. 1(1), 1(2), 1(3), 3(1) and 3(2): the assignment is within the Directive. The
    worker's `status` and the public or private, profit or non-profit character of the
    undertakings play no part. -/
def Assignment.inScope (o : Options) (a : Assignment) : Bool :=
  a.isWorker && a.contractWithAgency && a.temporaryUnderUserDirection &&
    a.agency.economicActivity && a.user.economicActivity &&
    !(o.excludeTrainingSchemes && a.trainingScheme)

/-- Art. 5(1): `d` falls within the assignment. -/
def Assignment.onAssignment (a : Assignment) (d : Date) : Bool :=
  decide (a.start ≤ d) &&
    match a.lastDay with
    | some l => decide (d ≤ l)
    | none => true

/-! ## Equal treatment (Art. 5) -/

/-- Art. 5(5): the day from which the Art. 5(4) qualifying period is counted. -/
def Assignment.countFrom (o : Options) (a : Assignment) : Date :=
  if o.aggregateSuccessive && a.designedToCircumvent then a.chainStart.getD a.start else a.start

/-- Art. 5(4): on day `d` the qualifying period of `arr` is still running. -/
def inQualifyingPeriod (o : Options) (arr : Arrangement) (a : Assignment) (d : Date) : Bool :=
  d.toDays < (a.countFrom o).toDays + arr.qualifyingDays

/-- Art. 5(2): the pay exemption applies. -/
def payExemption (o : Options) (a : Assignment) : Bool :=
  o.permanentContractExemption && a.permanentContract && a.paidBetweenAssignments

/-- Art. 5(1) without derogation: the basic conditions are at least those of the direct
    recruit. -/
def equalTreatment (a : Assignment) : Bool :=
  a.actual.atLeast a.directRecruit && a.otherTimeNoLessFavourable

/-- Art. 5(1) to (5): on day `d` the basic conditions of the worker comply. -/
def basicConditionsOk (o : Options) (a : Assignment) (d : Date) : Bool :=
  match a.derogation with
  | .none => equalTreatment a
  | .permanentContract =>
      if payExemption o a then a.actual.timeAtLeast a.directRecruit && a.otherTimeNoLessFavourable
      else equalTreatment a
  | .collectiveAgreement terms overall =>
      if o.collectiveAgreements && overall then a.actual.atLeast terms else equalTreatment a
  | .nationalArrangement =>
      match o.arrangement with
      | some arr =>
          if o.noExtensionSystem && arr.adequateProtection && arr.agreedNationally &&
              inQualifyingPeriod o arr a d then
            match arr.floor with
            | some f => a.actual.atLeast f
            | none => true
          else equalTreatment a
      | none => equalTreatment a

/-- Art. 5: on day `d` the worker's treatment complies with the Directive. Outside the scope or
    outside the assignment, Art. 5 imposes nothing. -/
def compliesArt5 (o : Options) (a : Assignment) (d : Date) : Bool :=
  !(a.inScope o && a.onAssignment d) || (a.userRulesComplied && basicConditionsOk o a d)

/-! ## Restrictions and prohibitions (Art. 4) -/

/-- The ground given for a national prohibition or restriction on temporary agency work. -/
inductive Ground where
  /-- Art. 4(1): protection of temporary agency workers. -/
  | protectionOfWorkers
  /-- Art. 4(1): requirements of health and safety at work. -/
  | healthAndSafety
  /-- Art. 4(1): proper functioning of the labour market and prevention of abuse. -/
  | labourMarket
  /-- Another ground of general interest (the Art. 4(1) list is "in particular"). -/
  | otherGeneralInterest
  /-- A ground that is not one of general interest. -/
  | notGeneralInterest
  deriving DecidableEq, Repr

/-- The kind of national measure. -/
inductive Measure where
  /-- A prohibition or restriction on the use of temporary agency work (Art. 4(1)). -/
  | restriction (g : Ground)
  /-- Art. 4(4): registration, licensing, certification, financial guarantees or monitoring
      of agencies. -/
  | agencyRequirement
  deriving DecidableEq, Repr

/-- Art. 4(1) and (4): the measure is compatible with Art. 4. -/
def Measure.compatible : Measure → Bool
  | .restriction .notGeneralInterest => false
  | .restriction _ => true
  | .agencyRequirement => true

/-! ## Access to employment and facilities (Art. 6) -/

/-- A clause in the agency's contract with the user or with the worker, for Art. 6(2). -/
inductive Clause where
  /-- Prohibits employment of the worker by the user after the assignment. -/
  | prohibitsHire
  /-- Has the effect of preventing such employment (for example a penalty). -/
  | preventsHire
  /-- A recompense to the agency for assignment, recruitment and training services;
      `reasonable` when its level is reasonable. -/
  | recompense (reasonable : Bool)
  /-- Any other clause. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 6(2): the clause is null and void, or may be declared so. -/
def Clause.void : Clause → Bool
  | .prohibitsHire | .preventsHire => true
  | .recompense reasonable => !reasonable
  | .other => false

/-- What a fee charged by an agency to a worker is for, for Art. 6(3). -/
inductive FeePurpose where
  /-- Arranging for the worker to be recruited by a user undertaking. -/
  | recruitmentByUser
  /-- Concluding a contract with the user after an assignment there. -/
  | hireAfterAssignment
  /-- Anything else. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 6(3): the agency may charge the worker this fee. -/
def feeLawful (p : FeePurpose) (cents : Nat) : Bool :=
  match p with
  | .other => true
  | _ => cents == 0

/-- Art. 6(1): the worker is informed of vacant posts in the user undertaking, individually or
    by a general announcement in a suitable place. -/
def vacanciesOk (individual generalAnnouncement : Bool) : Bool :=
  individual || generalAnnouncement

/-- Art. 6(4): access to amenities or collective facilities (canteen, child care, transport). -/
def facilitiesOk (sameConditions objectivelyJustified : Bool) : Bool :=
  sameConditions || objectivelyJustified

/-! ## Representation and information (Arts. 7 and 8) -/

/-- Art. 7(1): headcount at the agency for the thresholds of representative bodies. -/
def agencyHeadcount (o : Options) (ownStaff agencyWorkers : Nat) : Nat :=
  ownStaff + if o.countAtAgency then agencyWorkers else 0

/-- Art. 7(2): headcount at the user undertaking, agency workers counted as direct employees
    for the same period. -/
def userHeadcount (o : Options) (directStaff agencyWorkers : Nat) : Nat :=
  directStaff + if o.countAtUser then agencyWorkers else 0

/-- Art. 8: when the user undertaking informs the workers' representative bodies of its
    employment situation, it includes suitable information on its use of temporary agency
    workers. -/
def art8Complies (informsOnEmployment includesAgencyWork : Bool) : Bool :=
  !informsOnEmployment || includesAgencyWork

/-! ## Dates (Arts. 4, 10 to 13) -/

/-- Publication in the Official Journal: OJ L 327, 5.12.2008. -/
def published : Date := ⟨2008, 12, 5⟩

/-- Art. 13: entry into force on the day of publication. -/
def inForce : Date :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce published (some .dayOfPublication)

/-- Art. 11(1): transposition deadline; also Art. 4(2) and (5) (review of restrictions and
    report) and Art. 10(2) (notification of penalties). -/
def transposition : Date := ⟨2011, 12, 5⟩

/-- Art. 12: review by the Commission. -/
def commissionReview : Date := ⟨2013, 12, 5⟩

#guard inForce == ⟨2008, 12, 5⟩

/-- The deadlines are in order: entry into force, transposition, Commission review. -/
theorem dates_ordered : inForce < transposition ∧ transposition < commissionReview := by
  decide

/-! ## Theorems: scope (Arts. 1 and 3) -/

/-- Art. 1(2): whether the user undertaking is public or private does not matter. -/
theorem inScope_user_public (o : Options) (a : Assignment) (b : Bool) :
    ({ a with user := { a.user with isPublic := b } } : Assignment).inScope o = a.inScope o := rfl

/-- Art. 1(2): whether the agency operates for gain does not matter. -/
theorem inScope_agency_forGain (o : Options) (a : Assignment) (b : Bool) :
    ({ a with agency := { a.agency with forGain := b } } : Assignment).inScope o =
      a.inScope o := rfl

/-- Art. 3(2), second subparagraph: being part-time, fixed-term or employed by an agency never
    takes a worker out of the Directive. -/
theorem inScope_status (o : Options) (a : Assignment) (s : Option Status) :
    ({ a with status := s } : Assignment).inScope o = a.inScope o := rfl

/-- Art. 1(3): without the option, a training-scheme contract is covered like any other. -/
theorem trainingScheme_covered_by_default (a : Assignment) (b : Bool) :
    ({ a with trainingScheme := b } : Assignment).inScope {} = a.inScope {} := by
  simp [Assignment.inScope]

/-- Art. 1(2): a user undertaking not engaged in economic activities is outside the
    Directive. -/
theorem no_economic_activity_out (o : Options) (a : Assignment)
    (h : a.user.economicActivity = false) : a.inScope o = false := by
  simp [Assignment.inScope, h]

/-! ## Theorems: equal treatment (Art. 5) -/

/-- Art. 5(1): without a derogation, pay below the pay of a direct recruit to the same job
    breaches the Directive on any day of an assignment within its scope. -/
theorem pay_below_breach (o : Options) (a : Assignment) (d : Date)
    (hs : a.inScope o = true) (hd : a.onAssignment d = true) (hn : a.derogation = .none)
    (hp : a.actual.hourlyPayCents < a.directRecruit.hourlyPayCents) :
    compliesArt5 o a d = false := by
  have : ¬ a.directRecruit.hourlyPayCents ≤ a.actual.hourlyPayCents := by omega
  simp [compliesArt5, basicConditionsOk, equalTreatment, Conditions.atLeast, hs, hd, hn, this]

/-- Art. 5(1) and (2): pay below the direct recruit's breaches the Directive whenever the pay
    exemption does not apply, whatever other derogation is claimed under Art. 5(2). -/
theorem pay_below_breach_without_exemption (o : Options) (a : Assignment) (d : Date)
    (hs : a.inScope o = true) (hd : a.onAssignment d = true)
    (hn : a.derogation = .permanentContract) (he : payExemption o a = false)
    (hp : a.actual.hourlyPayCents < a.directRecruit.hourlyPayCents) :
    compliesArt5 o a d = false := by
  have : ¬ a.directRecruit.hourlyPayCents ≤ a.actual.hourlyPayCents := by omega
  simp [compliesArt5, basicConditionsOk, equalTreatment, Conditions.atLeast, hs, hd, hn, he,
    this]

/-- Art. 5(1): conditions identical to those of the direct recruit always comply without a
    derogation, if the user's protective rules are respected. -/
theorem identical_complies (o : Options) (a : Assignment) (d : Date)
    (hn : a.derogation = .none) (hc : a.actual = a.directRecruit)
    (ho : a.otherTimeNoLessFavourable = true) (hu : a.userRulesComplied = true) :
    compliesArt5 o a d = true := by
  simp [compliesArt5, basicConditionsOk, equalTreatment, Conditions.atLeast,
    Conditions.timeAtLeast, hn, hc, ho, hu]

/-- Art. 9(1) with Art. 5(1): the Directive sets a floor, so paying more than the direct
    recruit keeps a compliant assignment compliant. -/
theorem raise_pay_keeps_compliance (o : Options) (a : Assignment) (d : Date) (p : Nat)
    (hn : a.derogation = .none) (hp : a.actual.hourlyPayCents ≤ p)
    (h : compliesArt5 o a d = true) :
    compliesArt5 o { a with actual := { a.actual with hourlyPayCents := p } } d = true := by
  have hs : ({ a with actual := { a.actual with hourlyPayCents := p } } : Assignment).inScope o =
      a.inScope o := rfl
  have hd : ({ a with actual := { a.actual with hourlyPayCents := p } } : Assignment).onAssignment
      d = a.onAssignment d := rfl
  unfold compliesArt5 at h ⊢
  rw [hs, hd]
  simp only [basicConditionsOk, hn, equalTreatment, Conditions.atLeast,
    Conditions.timeAtLeast, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq] at h ⊢
  rcases h with h | ⟨h1, ⟨h2, h3⟩, h4⟩
  · exact Or.inl h
  · exact Or.inr ⟨h1, ⟨by omega, h3⟩, h4⟩

/-- Art. 5(2) concerns pay only: a worker with a permanent contract paid between assignments
    still breaches the Directive with fewer holidays than the direct recruit. -/
theorem permanent_contract_not_holidays (o : Options) (a : Assignment) (d : Date)
    (hs : a.inScope o = true) (hd : a.onAssignment d = true)
    (hn : a.derogation = .permanentContract)
    (hh : a.actual.holidayDays < a.directRecruit.holidayDays) :
    compliesArt5 o a d = false := by
  have : ¬ a.directRecruit.holidayDays ≤ a.actual.holidayDays := by omega
  by_cases he : payExemption o a = true <;>
    simp [compliesArt5, basicConditionsOk, equalTreatment, Conditions.atLeast,
      Conditions.timeAtLeast, hs, hd, hn, he, this]

/-- Art. 5(4): once the qualifying period is over, the national arrangement no longer
    derogates and full equal treatment applies. -/
theorem after_qualifying_equal_treatment (o : Options) (arr : Arrangement) (a : Assignment)
    (d : Date) (hn : a.derogation = .nationalArrangement) (ha : o.arrangement = some arr)
    (hq : (a.countFrom o).toDays + arr.qualifyingDays ≤ d.toDays) :
    basicConditionsOk o a d = equalTreatment a := by
  have : inQualifyingPeriod o arr a d = false := by
    simp [inQualifyingPeriod]; omega
  simp [basicConditionsOk, hn, ha, this]

/-- Art. 5(4): where the Member State has a system to extend collective agreements, a national
    arrangement never derogates from Art. 5(1). -/
theorem extension_system_no_arrangement (o : Options) (a : Assignment) (d : Date)
    (hn : a.derogation = .nationalArrangement) (he : o.noExtensionSystem = false) :
    basicConditionsOk o a d = equalTreatment a := by
  cases h : o.arrangement <;> simp [basicConditionsOk, hn, h, he]

/-- Art. 5(3): a collective agreement that does not respect the overall protection of
    temporary agency workers does not derogate. -/
theorem agreement_without_overall_protection (o : Options) (a : Assignment) (d : Date)
    (t : Conditions) (hn : a.derogation = .collectiveAgreement t false) :
    basicConditionsOk o a d = equalTreatment a := by
  simp [basicConditionsOk, hn]

/-- Art. 5(1), second subparagraph: no derogation excuses a breach of the user's rules on
    pregnant women, nursing mothers, young people and non-discrimination. -/
theorem user_rules_always_required (o : Options) (a : Assignment) (d : Date)
    (hs : a.inScope o = true) (hd : a.onAssignment d = true)
    (hu : a.userRulesComplied = false) : compliesArt5 o a d = false := by
  simp [compliesArt5, hs, hd, hu]

/-- Art. 5(5): where the national measure applies, the qualifying period of an arrangement is
    counted from the start of the chain of successive assignments. -/
theorem aggregation_counts_from_chain (o : Options) (a : Assignment) (c : Date)
    (ho : o.aggregateSuccessive = true) (hc : a.designedToCircumvent = true)
    (hch : a.chainStart = some c) : a.countFrom o = c := by
  simp [Assignment.countFrom, ho, hc, hch]

/-! ## Theorems: restrictions, access to employment, representation (Arts. 4, 6, 7) -/

/-- Art. 4(1): a prohibition or restriction is compatible exactly when its ground is one of
    general interest. -/
theorem restriction_compatible_iff (g : Ground) :
    (Measure.restriction g).compatible = true ↔ g ≠ .notGeneralInterest := by
  cases g <;> simp [Measure.compatible]

/-- Art. 4(4): licensing and similar requirements on agencies are never caught by Art. 4(1). -/
theorem agency_requirement_compatible : Measure.agencyRequirement.compatible = true := rfl

/-- Art. 6(2): a clause prohibiting or having the effect of preventing hiring by the user
    after the assignment is null and void (or may be declared so). -/
theorem hire_ban_void (c : Clause) (h : c = .prohibitsHire ∨ c = .preventsHire) :
    c.void = true := by
  rcases h with h | h <;> simp [h, Clause.void]

/-- Art. 6(3): any non-zero fee charged to the worker for being hired by the user is
    unlawful. -/
theorem worker_fee_unlawful (p : FeePurpose) (h : p ≠ .other) (cents : Nat) (hc : 0 < cents) :
    feeLawful p cents = false := by
  cases p with
  | other => exact absurd rfl h
  | _ => simp [feeLawful]; omega

/-- Art. 7(1) to (3): under valid options, temporary agency workers count towards the
    thresholds at the agency or at the user undertaking. -/
theorem counted_somewhere (o : Options) (hv : o.valid = true) (own direct n : Nat) :
    agencyHeadcount o own n = own + n ∨ userHeadcount o direct n = direct + n := by
  simp [Options.valid] at hv
  rcases hv with h | h <;> simp [agencyHeadcount, userHeadcount, h]

/-! ## Counterexamples -/

/-- A worker with a permanent agency contract, paid between assignments, earning 18 euros an
    hour against 21 euros for the direct recruit. -/
def permanentWorker : Assignment :=
  { start := ⟨2026, 3, 2⟩, permanentContract := true, paidBetweenAssignments := true,
    actual := ⟨1800, 38, 25⟩, directRecruit := ⟨2100, 38, 25⟩,
    derogation := .permanentContract }

/-- Art. 5(2): where the Member State uses the option, pay below the direct recruit's does not
    breach the Directive, so "pay below always breaches" fails once a derogation applies. -/
theorem counterexample_pay_exemption :
    compliesArt5 { permanentContractExemption := true } permanentWorker ⟨2026, 6, 1⟩ = true := by
  decide

/-- Art. 5(2): the same worker, if not paid between assignments, is in breach. -/
theorem counterexample_not_paid_between :
    compliesArt5 { permanentContractExemption := true }
      { permanentWorker with paidBetweenAssignments := false } ⟨2026, 6, 1⟩ = false := by
  decide

/-- Options with a 12-week (84-day) qualifying period, no floor, no aggregation measure. -/
def qualifyingOptions : Options :=
  { noExtensionSystem := true, arrangement := some { qualifyingDays := 84 } }

/-- A worker on a fresh assignment after a short gap, the earlier one with the same user having
    started on 5 January 2026. -/
def rotated : Assignment :=
  { start := ⟨2026, 3, 30⟩, chainStart := some ⟨2026, 1, 5⟩, designedToCircumvent := true,
    actual := ⟨1500, 38, 20⟩, directRecruit := ⟨2000, 38, 25⟩,
    derogation := .nationalArrangement }

/-- Art. 5(5): without a national aggregation measure, splitting an assignment restarts the
    qualifying period: on 1 May 2026 the lower pay still complies. -/
theorem counterexample_rotation_resets :
    compliesArt5 qualifyingOptions rotated ⟨2026, 5, 1⟩ = true := by decide

/-- Art. 5(5): with the aggregation measure, the period counted from 5 January is over and the
    lower pay breaches the Directive. -/
theorem rotation_aggregated_breach :
    compliesArt5 { qualifyingOptions with aggregateSuccessive := true } rotated ⟨2026, 5, 1⟩ =
      false := by decide

/-- Art. 6(2), second subparagraph: a reasonable recompense to the agency is not void, so not
    every clause attached to hiring by the user falls. -/
theorem counterexample_reasonable_recompense : (Clause.recompense true).void = false := rfl

/-- Art. 7(2) and (3): a Member State counting agency workers at the user need not count them
    at the agency too; counting "at both" is not required. -/
theorem counterexample_not_counted_twice :
    ({ countAtAgency := false, countAtUser := true } : Options).valid = true ∧
      agencyHeadcount { countAtAgency := false, countAtUser := true } 10 40 = 10 := by
  decide

/-- Art. 14 of 32008L0104: the act is addressed to the Member States, which are bound by it;
    individuals are reached through the national measures. -/
def art14Addressees : List String := ["Member States"]

/-! ## Aim, minimum requirements and penalties (Arts. 2, 9(2) and 10) -/

/-- Art. 2: the aims of the Directive, the protection of temporary agency workers and the
    quality of temporary agency work, pursued by the equal treatment principle of Art. 5 and by
    recognising agencies as employers, within a suitable framework for job creation and flexible
    working. -/
inductive Aim where
  | protectWorkers | improveQuality | equalTreatment | agenciesAsEmployers | suitableFramework
  deriving DecidableEq, Repr

def aims : List Aim :=
  [.protectWorkers, .improveQuality, .equalTreatment, .agenciesAsEmployers, .suitableFramework]

/-- Art. 9(2): a reduction of the general level of protection may not be justified by the
    implementation of the Directive; other changes remain possible if the minimum requirements
    are respected. Levels are an ordinal index of protection. -/
def reductionLawful (levelBefore levelAfter : Nat) (justifiedByImplementation
    minimumRequirementsRespected : Bool) : Bool :=
  minimumRequirementsRespected &&
    (decide (levelBefore ≤ levelAfter) || !justifiedByImplementation)

/-- Art. 9(2): a reduction justified by implementation is never lawful. -/
theorem nonRegression (b a : Nat) (h : a < b) (m : Bool) :
    reductionLawful b a true m = false := by
  simp [reductionLawful]; intro; omega

/-- Art. 10(1) and (2): the Member State's enforcement duties. -/
structure Enforcement where
  /-- Art. 10(1): measures against non-compliance by agencies or user undertakings. -/
  measuresAgainstAgenciesAndUsers : Bool
  /-- Art. 10(1): administrative or judicial procedures to enforce the obligations. -/
  procedures : Bool
  /-- Art. 10(2): effective, proportionate and dissuasive penalties. -/
  effective : Bool
  proportionate : Bool
  dissuasive : Bool
  /-- Art. 10(2): adequate means for workers or their representatives. -/
  workersMeans : Bool
  /-- Art. 10(2): day the penalty provisions were notified to the Commission. -/
  notifiedOn : Option Date
  deriving Repr

/-- Art. 10(2): notification of the penalty provisions by 5 December 2011. -/
def penaltyNotificationDeadline : Date := ⟨2011, 12, 5⟩

/-- Art. 10: all duties met, notification on time. -/
def Enforcement.compliant (e : Enforcement) : Bool :=
  e.measuresAgainstAgenciesAndUsers && e.procedures && e.effective && e.proportionate &&
    e.dissuasive && e.workersMeans &&
    (match e.notifiedOn with
     | some d => decide (d ≤ penaltyNotificationDeadline)
     | none => false)

end EuLaw.Social.TemporaryAgencyWork
