import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal

/-!
# Transparent and predictable working conditions: Directive (EU) 2019/1152

## Legal status at 11 December 2026

Directive (EU) 2019/1152 of the European Parliament and of the Council of 20 June 2019 on
transparent and predictable working conditions in the European Union, OJ L 186, 11.7.2019,
p. 105, ELI <http://data.europa.eu/eli/dir/2019/1152/oj>, CELEX 32019L1152.

CELLAR lists one consolidated version, `02019L1152-20190711`, with no amending act. On
11 December 2026 CELLAR served it in French (version 000.002) but not in English or German
(HTTP 404). The French text records a single corrigendum, OJ L 238, 15.9.2022, p. 5, which
corrects Art. 3 of the French version; the corrected French Art. 3 has the same content as the
English Art. 3 used here. The text used is therefore the original English `32019L1152`, retrieved
from CELLAR (<http://publications.europa.eu/resource/celex/32019L1152>) on 11 December 2026. The
Directive replaced Directive 91/533/EEC, repealed from 1 August 2022 (Art. 24).

## As modelled

* Art. 1: scope (Art. 1(2)); the low-hours option of Art. 1(3) (at most an average of three
  hours a week over a reference period of four consecutive weeks, counted with all employers of
  the same enterprise, group or entity) and its exception for work without guaranteed paid hours
  (Art. 1(4)); the options for public services (Art. 1(6), Chapter III) and household employers
  (Art. 1(7), Arts. 12, 13 and 15(1)(a)); seafarers and sea fishermen (Art. 1(8): no points (m)
  and (o) of Art. 4(2), no Art. 7, Art. 9, Art. 10 or Art. 12).
* Art. 2: work schedule, reference hours and days, work pattern.
* Art. 3: written form, on paper or electronic if accessible, storable, printable and with proof
  of transmission or receipt.
* Art. 4: the fifteen points (a) to (o) of Art. 4(2), when each is required, and the reference
  option of Art. 4(3) for points (g) to (l) and (o).
* Art. 5(1): points (a) to (e), (g), (k), (l) and (m) by the seventh calendar day, the others
  within one month of the first working day.
* Art. 6: changes notified at the latest on the day they take effect, except mere changes of
  the cited laws or collective agreements.
* Art. 7: workers sent abroad, the additional items, delivery before departure, the posted-worker
  items, the reference option of Art. 7(3) and the four-week rule of Art. 7(4).
* Art. 8: probation of at most six months, proportionate for fixed-term contracts, no new
  probation on renewal for the same function, the exceptional longer period and the extension
  for absence.
* Art. 9: parallel employment and incompatibility restrictions.
* Art. 10: minimum predictability (reference hours and days, notice), the right to refuse and
  compensation for late cancellation.
* Art. 11: the measures against abuse of on-demand contracts and the presumption of paid hours.
* Art. 12: the request for another form of employment, eligibility (six months' service,
  probation completed), the reasoned written reply within one month, the extension to no more
  than three months for natural persons and micro, small and medium enterprises, oral replies to
  repeated requests.
* Art. 13: free mandatory training counting as working time.
* Art. 14: collective agreements differing from Arts. 8 to 13.
* Art. 15: favourable presumptions and complaints, with the notification condition of
  Art. 15(2).
* Arts. 16 and 17: redress also after the end of the relationship, protection against
  adverse treatment for complaints and proceedings.
* Art. 18: prohibition of dismissal for exercising rights, written grounds on request, burden of
  proof and its exceptions.
* Arts. 21 to 25: dates, the transitional rule for existing relationships (Art. 22).

* Arts. 19 and 20: penalty adequacy, non-regression and more favourable provisions.

Not modelled: Art. 1(5) (persons responsible for the obligations), Art. 5(2) and (3) (templates
and national websites), Art. 10(4) (national modalities), Art. 21(2) to (5) (reference to the Directive,
communication, social partners) and Art. 26 (addressees).

## Assumptions

* Evaluative facts are inputs: whether a worker has an employment relationship (Art. 1(2)),
  whether a work pattern is predictable, whether a probation on a fixed-term contract is
  proportionate (Art. 8(2)), whether a longer probation is justified (Art. 8(3)), whether a
  restriction rests on objective grounds (Art. 9(2)), whether a collective agreement respects
  the overall protection of workers (Art. 14), and the real ground of a dismissal (Art. 18).
* Art. 1(3): working time is counted in minutes; an average of three hours a week over four
  weeks is 720 minutes. Both the predetermined and the actual time must stay within it. A
  reference period is any four consecutive weeks of the relationship so far (and, before four
  weeks have passed, the weeks so far); following recital 11, once the actual time in one
  reference period exceeds 720 minutes the exclusion is lost for good. The weekly time is the
  sum over the employers of the same enterprise, group or entity (`addWeekly`).
* Art. 1(7) and Art. 15(1): a Member State that disapplies point (a) of Art. 15(1) for household
  employers must still give those workers the complaint route of point (b), since Art. 15(1)
  requires "one or both" mechanisms (`Options.valid`).
* Art. 4(2) points (g), (h) and (n) are required only if there is a probation, a training
  entitlement or a collective agreement; point (o) only where social security is the employer's
  responsibility; point (f) only for temporary agency workers and once the user undertaking is
  known.
* A work pattern is either entirely or mostly predictable or entirely or mostly unpredictable.
* Art. 5(1): the first period "starts on the first working day and ends no later than the
  seventh calendar day", so the first working day is day one and the last day is six days later
  (`Period.lastDay first (.days 6)`). The reading under Art. 3(1) of Regulation 1182/71, where
  the day of the event does not count, gives one day more; `seventh_day_reading_stricter` proves
  that the reading used is the stricter one. The one-month period ends on the same date of the
  next month (`Period.lastDay first (.months 1)`, Art. 3(2)(c) of Regulation 1182/71). The text
  speaks of calendar days and periods binding employers under national law, so the extension of
  Art. 3(4) of Regulation 1182/71 to a working day is not applied; that extension only ever
  lengthens a period (`Reg1182_71.lastDay_le_periodEnd`), so compliance here implies compliance
  under it.
* Art. 4(2)(f): the identity of the user undertakings is due by the later of the one-month
  deadline and the day it becomes known.
* Art. 7(1): documents are due "before the worker's departure"; time within a day is not
  modelled, so a document handed over on the day of departure is in time. Art. 7(4): a work
  period of "four consecutive weeks or less" is 28 days or less.
* Art. 8: a probation runs from its first day; six months end on the eve of the same date six
  months later (`Period.lastDay start (.months 6) - 1`, the month-end rule of `addMonths`
  applying). The extension for absence adds at most the calendar days of absence. The renewal
  rule of Art. 8(2), second sentence, concerns fixed-term contracts. The Directive sets no cap
  on a longer probation under Art. 8(3), first sentence.
* Art. 9(2): an incompatibility restriction is lawful only on an objective ground and within the
  conditions laid down by the Member State; without such conditions, Art. 9(1) applies in full.
* Art. 10: moments are a date and a minute of the day; the notice period and the cancellation
  deadline are national parameters in minutes. A cancellation "after" the deadline is one
  strictly later than the start of the assignment minus the deadline.
* Art. 11(b): the presumed paid time is the average weekly time over the given period, rounded
  down to the minute.
* Art. 12(1): six months' service are complete at the end of the eve of the same date six months
  after service started, so a request on that date qualifies; a probation is completed if its
  last day is before the request. Art. 12(2): the reply is due by the end of the period of one
  month (or of the Member State's extension, from one to three months) from the request.
* Art. 14: an agreement under Art. 14 displaces the minimum requirements of Arts. 8 to 13 for the
  workers it covers, and its own content is not modelled. The employer's duties under those
  Articles are then treated as met (`probationCompliant`, `parallelCompliant`,
  `trainingCompliant`, `replyCompliant` return `true`), and the worker's rights under them are
  treated as not arising from the Directive (`mayRefuse`, `compensationDue` and `eligible`
  return `false`).
* Art. 18: Art. 18(5) (inquisitorial proceedings) and 18(6) (criminal proceedings) are Member
  State options; by default the shift of the burden applies in the former and not in the latter.
* Art. 22: a worker "already employed" on 1 August 2022 is one whose first working day is before
  that date. For such a worker the documents of Arts. 5(1), 6 and 7 are due only on request; the
  periods of Art. 5(1) are then counted from the request. The Directive sets no period for that
  case; this is a reading.
-/

namespace EuLaw.Social.WorkingConditions

open EuLaw.Time
open EuLaw.Time.Reg1182_71

/-! ## Dates (Arts. 21 to 25) -/

/-- Art. 25: publication in the Official Journal, OJ L 186, 11.7.2019, p. 105. -/
def publication : Date := ⟨2019, 7, 11⟩

/-- Art. 25: entry into force on the twentieth day following publication. -/
def entryIntoForce : Date :=
  Institutions.OfficialJournal.entryIntoForce publication (some .twentiethDay)

/-- Art. 21(1): transposition by 1 August 2022. -/
def transpositionDeadline : Date := ⟨2022, 8, 1⟩

/-- Art. 22: the rights and obligations apply to all employment relationships by
    1 August 2022. -/
def applicationToAll : Date := ⟨2022, 8, 1⟩

/-- Art. 24: Directive 91/533/EEC is repealed with effect from 1 August 2022. -/
def repealOf91_533 : Date := ⟨2022, 8, 1⟩

/-- Art. 23: Commission review by 1 August 2027. -/
def reviewDeadline : Date := ⟨2027, 8, 1⟩

/-- Art. 25: the Directive entered into force on 31 July 2019. -/
theorem entryIntoForce_eq : entryIntoForce = ⟨2019, 7, 31⟩ := by decide

/-- Arts. 21 to 25: the dates are in order, and transposition, application to all relationships
    and repeal of Directive 91/533/EEC coincide. -/
theorem dates_in_order :
    publication < entryIntoForce ∧ entryIntoForce < transpositionDeadline ∧
      transpositionDeadline = applicationToAll ∧ applicationToAll = repealOf91_533 ∧
      transpositionDeadline < reviewDeadline := by decide

/-! ## Member State options -/

/-- The choices the Directive leaves to the Member State. -/
structure Options where
  /-- Art. 1(3): the low-hours exclusion is used. -/
  lowHoursExclusion : Bool := false
  /-- Art. 1(6): Chapter III is disapplied, on objective grounds, for civil servants, public
      emergency services, the armed forces, police, judges, prosecutors, investigators and other
      law enforcement services. -/
  publicServiceExclusion : Bool := false
  /-- Art. 1(7): Arts. 12, 13 and 15(1)(a) are disapplied for households acting as employers. -/
  householdExclusion : Bool := false
  /-- Art. 7(4): the Member State provides that Art. 7(1) and (2) apply even where each work
      period abroad is four consecutive weeks or less. -/
  shortPeriodsAbroadCovered : Bool := false
  /-- Art. 8(3), first sentence: longer probation on an exceptional basis. -/
  longerProbation : Bool := false
  /-- Art. 8(3), second sentence: probation extended for absence. -/
  absenceExtension : Bool := false
  /-- Art. 9(2): the Member State has laid down conditions for incompatibility restrictions. -/
  incompatibilityConditions : Bool := false
  /-- Art. 10(3): an employer may cancel a work assignment without compensation. -/
  cancellationWithoutCompensation : Bool := false
  /-- Art. 12(2): reply period in months for natural persons and micro, small and medium
      enterprises (1 when the option is not used). -/
  smallEmployerReplyMonths : Nat := 1
  /-- Art. 12(2): oral reply to a subsequent similar request by the same worker. -/
  oralReplyToRepeatRequest : Bool := false
  /-- Art. 12(1): the Member State limits the frequency of requests. -/
  requestFrequencyLimit : Bool := false
  /-- Art. 14: social partners may conclude agreements differing from Arts. 8 to 13. -/
  collectiveDerogation : Bool := false
  /-- Art. 15(1)(a): favourable presumptions. -/
  presumptions : Bool := true
  /-- Art. 15(1)(b): complaint to a competent authority or body. -/
  complaintRoute : Bool := true
  /-- Art. 15(2): the mechanisms apply only after notification of the employer and its failure
      to provide the missing information in time. -/
  notificationFirst : Bool := false
  /-- Art. 18(5): the burden-of-proof rule is not applied in proceedings where the court or body
      investigates the facts. -/
  inquisitorialExempt : Bool := false
  /-- Art. 18(6): the Member State applies the burden-of-proof rule to criminal proceedings. -/
  criminalShift : Bool := false
  deriving Repr

/-- The options are within what the Directive allows: Art. 12(2) extends the reply period to "no
    more than three months", and Art. 15(1) requires at least one mechanism for every worker, so
    household workers keep the complaint route where Art. 1(7) removes the presumptions. -/
def Options.valid (o : Options) : Bool :=
  decide (1 ≤ o.smallEmployerReplyMonths) && decide (o.smallEmployerReplyMonths ≤ 3) &&
    (o.complaintRoute || (o.presumptions && !o.householdExclusion))

/-! ## Scope (Arts. 1 and 2) -/

/-- Categories of workers singled out by Art. 1. -/
inductive Category where
  | ordinary
  /-- Art. 1(6): civil servants, public emergency services, armed forces, police, judges,
      prosecutors, investigators, other law enforcement services. -/
  | publicService
  /-- Art. 1(7): work performed for a household whose members act as employers. -/
  | household
  /-- Art. 1(8): seafarers (Directive 2009/13/EC). -/
  | seafarer
  /-- Art. 1(8): sea fishermen (Directive (EU) 2017/159). -/
  | seaFisherman
  deriving DecidableEq, Repr

/-- Art. 1(8): seafarers and sea fishermen. -/
def Category.maritime : Category → Bool
  | .seafarer | .seaFisherman => true
  | _ => false

/-- Art. 2(c): the work pattern, either entirely or mostly predictable or entirely or mostly
    unpredictable (Art. 4(2)(l) and (m)). -/
inductive Pattern where
  | predictable
  | unpredictable
  deriving DecidableEq, Repr

/-- Art. 12(2): the employer, for the extension of the reply period. -/
inductive EmployerSize where
  | naturalPerson
  | micro
  | small
  | medium
  | large
  deriving DecidableEq, Repr

/-- Art. 12(2): natural persons and micro, small and medium enterprises. -/
def EmployerSize.mayHaveLongerReply : EmployerSize → Bool
  | .large => false
  | _ => true

/-- Art. 1(3): 720 minutes over four consecutive weeks, an average of three hours a week. -/
def lowHoursLimit : Nat := 4 * 3 * 60

/-- Art. 1(3): the limit is 720 minutes. -/
theorem lowHoursLimit_eq : lowHoursLimit = 720 := rfl

/-- Art. 1(3): actual weekly minutes, in order, exceed 720 minutes in some reference period of
    four consecutive weeks (or in the weeks so far, if fewer). -/
def thresholdCrossed : List Nat → Bool
  | [] => false
  | w :: ws => decide (lowHoursLimit < ((w :: ws).take 4).sum) || thresholdCrossed ws

/-- Art. 1(3), second sentence: weekly minutes with two employers of the same enterprise, group
    or entity, week by week. -/
def addWeekly : List Nat → List Nat → List Nat
  | [], ys => ys
  | xs, [] => xs
  | x :: xs, y :: ys => (x + y) :: addWeekly xs ys

/-- Art. 4(2)(g) and Art. 8: a probationary period. -/
structure Probation where
  /-- First day of the probation (normally the first working day). -/
  start : Date
  /-- Last day of the probation, any extension included. -/
  lastDay : Date
  /-- Art. 8(3): calendar days of absence during the probation. -/
  absenceDays : Nat := 0
  /-- Art. 8(3): a longer probation justified by the nature of the employment or in the interest
      of the worker. -/
  justifiedLonger : Bool := false
  /-- Art. 8(2): for a fixed-term relationship, proportionate to the expected duration and the
      nature of the work. -/
  proportionate : Bool := true
  /-- Art. 8(2): the contract is a renewal for the same function and tasks. -/
  renewalSameFunction : Bool := false
  deriving Repr

/-- Art. 7: an assignment abroad. -/
structure Abroad where
  /-- Day of departure. -/
  departure : Date
  /-- Length in days of each work period outside the Member State of habitual work. -/
  workPeriodDays : List Nat
  /-- Art. 7(2): a posted worker covered by Directive 96/71/EC. -/
  posted : Bool := false
  /-- Art. 7(1)(c): benefits in cash or kind relating to the assignments exist. -/
  benefits : Bool := false
  /-- Art. 7(2)(b): allowances specific to posting or reimbursement arrangements exist. -/
  postingAllowances : Bool := false
  deriving Repr

/-- Arts. 1(1), (2) and 2: a worker and the facts of the employment relationship. -/
structure Worker where
  /-- Art. 1(2): an employment contract or relationship as defined in the Member State, with
      consideration to the case law of the Court of Justice. -/
  employmentRelationship : Bool := true
  category : Category := .ordinary
  /-- Art. 1(4): a guaranteed amount of paid work is predetermined before the employment
      starts. -/
  guaranteedPaidWork : Bool := true
  /-- Art. 1(3): predetermined working time over four consecutive weeks, in minutes. -/
  predeterminedMinutesPerFourWeeks : Nat := 4 * 40 * 60
  /-- Art. 1(3): actual weekly working time, in minutes, with all employers of the same
      enterprise, group or entity, from the first week on. -/
  actualWeeklyMinutes : List Nat := []
  /-- Recital 23: the actual start of performance of work. -/
  firstWorkingDay : Date
  /-- Art. 22: day on which a worker already employed on 1 August 2022 asked for the
      documents. -/
  documentsRequested : Option Date := none
  /-- Art. 4(2)(e): fixed-term relationship. -/
  fixedTerm : Bool := false
  /-- Art. 4(2)(f): temporary agency worker. -/
  agencyWorker : Bool := false
  /-- Art. 4(2)(f): day on which the user undertaking became known. -/
  userUndertakingKnown : Option Date := none
  /-- Art. 4(2)(g) and Art. 8. -/
  probation : Option Probation := none
  /-- Art. 4(2)(h): training entitlement provided by the employer. -/
  trainingEntitlement : Bool := false
  /-- Art. 2(c), Art. 4(2)(l) and (m). -/
  pattern : Pattern := .predictable
  /-- Art. 4(2)(n): collective agreements govern the conditions of work. -/
  collectiveAgreements : Bool := false
  /-- Art. 4(2)(o): social contributions are the employer's responsibility. -/
  employerPaysSocialSecurity : Bool := true
  /-- Art. 7. -/
  abroad : Option Abroad := none
  /-- Art. 14: covered by a collective agreement differing from Arts. 8 to 13 that respects the
      overall protection of workers. -/
  art14Agreement : Bool := false
  /-- Art. 12(2). -/
  employer : EmployerSize := .large
  /-- Art. 4(2)(m)(iii) and Art. 10(1)(b): minimum notice period, in minutes. -/
  noticeMinutes : Nat := 0
  /-- Art. 10(3): cancellation deadline before the start of an assignment, in minutes. -/
  cancellationDeadlineMinutes : Option Nat := none
  deriving Repr

/-- Art. 1(3) and (4): the worker falls within the low-hours exclusion, if the Member State uses
    it: guaranteed paid work is predetermined, the predetermined time is at most 720 minutes over
    four weeks, and the actual time has never exceeded 720 minutes in four consecutive weeks. -/
def Worker.lowHours (w : Worker) : Bool :=
  w.guaranteedPaidWork && decide (w.predeterminedMinutesPerFourWeeks ≤ lowHoursLimit) &&
    !thresholdCrossed w.actualWeeklyMinutes

/-- The provisions whose application Art. 1 lets depend on the worker. -/
inductive Provision where
  /-- Arts. 4 and 5. -/
  | information
  /-- Art. 6. -/
  | changes
  /-- Art. 7. -/
  | abroad
  /-- Art. 8. -/
  | probation
  /-- Art. 9. -/
  | parallelEmployment
  /-- Art. 10. -/
  | predictability
  /-- Art. 12. -/
  | transition
  /-- Art. 13. -/
  | training
  /-- Art. 15(1)(a). -/
  | presumptions
  /-- Art. 15(1)(b). -/
  | complaint
  /-- Arts. 16 to 18. -/
  | redress
  deriving DecidableEq, Repr

/-- Chapter III: Arts. 8 to 13. -/
def Provision.chapterIII : Provision → Bool
  | .probation | .parallelEmployment | .predictability | .transition | .training => true
  | _ => false

/-- Art. 1(7): Arts. 12, 13 and 15(1)(a). -/
def Provision.householdOptional : Provision → Bool
  | .transition | .training | .presumptions => true
  | _ => false

/-- Art. 1(8): Arts. 7, 9, 10 and 12 do not apply to seafarers and sea fishermen. -/
def Provision.maritimeExcluded : Provision → Bool
  | .abroad | .parallelEmployment | .predictability | .transition => true
  | _ => false

/-- Art. 1: whether a provision applies to the worker. -/
def applies (o : Options) (w : Worker) (p : Provision) : Bool :=
  w.employmentRelationship && !(o.lowHoursExclusion && w.lowHours) &&
    !(o.publicServiceExclusion && w.category == .publicService && p.chapterIII) &&
    !(o.householdExclusion && w.category == .household && p.householdOptional) &&
    !(w.category.maritime && p.maritimeExcluded)

/-- Art. 14: a collective agreement displaces the minimum requirements of Arts. 8 to 13. -/
def derogated (o : Options) (w : Worker) : Bool := o.collectiveDerogation && w.art14Agreement

/-! ## Information (Arts. 3 to 5 and 22) -/

/-- Art. 4(2): the points of information. -/
inductive Item where
  /-- (a) identities of the parties. -/
  | parties
  /-- (b) place of work. -/
  | place
  /-- (c) title, grade, nature or category of work, or a description. -/
  | work
  /-- (d) date of commencement. -/
  | commencement
  /-- (e) end date or expected duration of a fixed-term relationship. -/
  | fixedTermEnd
  /-- (f) identity of the user undertakings, for temporary agency workers. -/
  | userUndertakings
  /-- (g) duration and conditions of the probation. -/
  | probation
  /-- (h) training entitlement. -/
  | training
  /-- (i) paid leave. -/
  | paidLeave
  /-- (j) termination procedure and notice periods. -/
  | termination
  /-- (k) remuneration. -/
  | remuneration
  /-- (l) predictable work pattern: standard working day or week, overtime, shift changes. -/
  | predictableSchedule
  /-- (m) unpredictable work pattern: variable schedule, guaranteed paid hours, reference hours
      and days, minimum notice, cancellation deadline. -/
  | unpredictableSchedule
  /-- (n) collective agreements. -/
  | collectiveAgreements
  /-- (o) social security institutions and protection. -/
  | socialSecurity
  deriving DecidableEq, Repr

/-- All points of Art. 4(2), in the order of the text. -/
def Item.all : List Item :=
  [.parties, .place, .work, .commencement, .fixedTermEnd, .userUndertakings, .probation,
    .training, .paidLeave, .termination, .remuneration, .predictableSchedule,
    .unpredictableSchedule, .collectiveAgreements, .socialSecurity]

/-- Art. 5(1), first sentence: points (a) to (e), (g), (k), (l) and (m), due by the seventh
    calendar day; the others are due within one month. -/
def Item.early : Item → Bool
  | .parties | .place | .work | .commencement | .fixedTermEnd | .probation | .remuneration
  | .predictableSchedule | .unpredictableSchedule => true
  | _ => false

/-- Art. 4(3): points (g) to (l) and (o) may be given by reference to laws, regulations,
    administrative or statutory provisions or collective agreements. -/
def Item.byReferenceAllowed : Item → Bool
  | .probation | .training | .paidLeave | .termination | .remuneration | .predictableSchedule
  | .socialSecurity => true
  | _ => false

/-- Art. 4(2) and Art. 1(8): whether a point is required for the worker. -/
def Worker.requires (w : Worker) : Item → Bool
  | .fixedTermEnd => w.fixedTerm
  | .userUndertakings => w.agencyWorker && w.userUndertakingKnown.isSome
  | .probation => w.probation.isSome
  | .training => w.trainingEntitlement
  | .predictableSchedule => w.pattern == .predictable
  | .unpredictableSchedule => w.pattern == .unpredictable && !w.category.maritime
  | .collectiveAgreements => w.collectiveAgreements
  | .socialSecurity => w.employerPaysSocialSecurity && !w.category.maritime
  | _ => true

/-- Art. 3: the form of a document. -/
inductive Form where
  | paper
  /-- Electronic form, with the conditions of Art. 3: accessible to the worker, can be stored
      and printed, the employer keeps proof of transmission or receipt. -/
  | electronic (accessible storableAndPrintable proofRetained : Bool)
  /-- Oral information: never sufficient under Art. 3 (but see Art. 12(2) for replies). -/
  | oral
  deriving DecidableEq, Repr

/-- Art. 3: written information on paper or in a compliant electronic form. -/
def Form.valid : Form → Bool
  | .paper => true
  | .electronic a s p => a && s && p
  | .oral => false

/-- Art. 22: a worker already employed on 1 August 2022. -/
def Worker.existing (w : Worker) : Bool := decide (w.firstWorkingDay < applicationToAll)

/-- Art. 22: the documents of Arts. 5(1), 6 and 7 are due (for an existing worker, only on
    request). -/
def documentsDue (o : Options) (w : Worker) : Bool :=
  applies o w .information && (!w.existing || w.documentsRequested.isSome)

/-- The day from which the periods of Art. 5(1) run: the first working day, or the request
    under Art. 22. -/
def Worker.periodStart (w : Worker) : Date :=
  if w.existing then w.documentsRequested.getD w.firstWorkingDay else w.firstWorkingDay

/-- Art. 5(1), first sentence: the seventh calendar day of a period starting on the first
    working day, which is day one. -/
def seventhCalendarDay (first : Date) : Nat := Period.lastDay first (.days 6)

/-- Art. 5(1), second sentence: one month from the first working day. -/
def oneMonthDeadline (first : Date) : Nat := Period.lastDay first (.months 1)

/-- Art. 7(1) and (4): Art. 7 applies to the assignment. -/
def abroadApplies (o : Options) (w : Worker) : Bool :=
  match w.abroad with
  | none => false
  | some a => applies o w .abroad && (o.shortPeriodsAbroadCovered || a.workPeriodDays.any (28 < ·))

/-- Art. 5(1), with Art. 4(2)(f) and Art. 7(1): day number of the last day on which a point may
    be delivered. -/
def deadline (o : Options) (w : Worker) (i : Item) : Nat :=
  let s := w.periodStart
  let base :=
    if i.early then seventhCalendarDay s
    else if i == .userUndertakings then
      max (oneMonthDeadline s) ((w.userUndertakingKnown.map Date.toDays).getD 0)
    else oneMonthDeadline s
  match w.abroad with
  | some a => if abroadApplies o w then min base a.departure.toDays else base
  | none => base

/-- Arts. 3 to 5: a document delivering one point of information. -/
structure Delivery where
  item : Item
  date : Date
  form : Form := .paper
  /-- Art. 4(3): the point is given by reference to laws or collective agreements. -/
  byReference : Bool := false
  deriving Repr

/-- Arts. 3, 4(3) and 5(1): the delivery gives point `i` in a valid form by its deadline. -/
def Delivery.inTime (o : Options) (w : Worker) (i : Item) (d : Delivery) : Bool :=
  d.item == i && d.form.valid && (!d.byReference || i.byReferenceAllowed) &&
    decide (d.date.toDays ≤ deadline o w i)

/-- Arts. 4 and 5(1): every required point is delivered in time, where documents are due. -/
def infoCompliant (o : Options) (w : Worker) (ds : List Delivery) : Bool :=
  !documentsDue o w || Item.all.all fun i => !w.requires i || ds.any (Delivery.inTime o w i)

/-! ### Theorems on information -/

/-- Art. 5(1): the two groups of points partition Art. 4(2), nine early points and six others. -/
theorem early_partition :
    (Item.all.filter Item.early).length = 9 ∧
      (Item.all.filter (fun i => !i.early)).length = 6 ∧ Item.all.length = 15 := by decide

/-- Art. 5(1): the reading "the first working day is day one" ends the first period one day
    before the reading of Art. 3(1) of Regulation 1182/71, so it is the stricter one. -/
theorem seventh_day_reading_stricter (first : Date) :
    seventhCalendarDay first + 1 = Period.lastDay first (.days 7) := by
  simp [seventhCalendarDay, Period.lastDay]

private theorem daysInMonth_ge (y m : Nat) (h1 : 1 ≤ m) (h2 : m ≤ 12) : 28 ≤ daysInMonth y m := by
  unfold daysInMonth; repeat' split
  all_goals omega

/-- Helper for Arts. 5 and 12: one month from a valid date is at least 28 days later. -/
theorem toDays_add_28_le_addMonths_one {d : Date} (hd : d.Valid) :
    d.toDays + 28 ≤ (d.addMonths 1).toDays := by
  obtain ⟨hy, hm1, hm2, _, hd2⟩ := hd
  by_cases h12 : d.month = 12
  · have e1 : (d.year * 12 + (d.month - 1) + 1) / 12 = d.year + 1 := by omega
    have e2 : (d.year * 12 + (d.month - 1) + 1) % 12 + 1 = 1 := by omega
    have hs := daysBeforeYear_succ d.year hy
    have ht := daysBeforeMonth_twelve d.year
    have h31 : daysInMonth d.year 12 = 31 := by simp [daysInMonth]
    have j1 : daysBeforeMonth (d.year + 1) 1 = 0 := by simp [daysBeforeMonth, daysInMonth]
    have j2 : daysInMonth (d.year + 1) 1 = 31 := by simp [daysInMonth]
    simp only [Date.addMonths, Date.toDays, e1, e2, j1, j2]
    rw [h12] at hd2 ⊢
    omega
  · have e1 : (d.year * 12 + (d.month - 1) + 1) / 12 = d.year := by omega
    have e2 : (d.year * 12 + (d.month - 1) + 1) % 12 + 1 = d.month + 1 := by omega
    have j : daysBeforeMonth d.year (d.month + 1) =
        daysBeforeMonth d.year d.month + daysInMonth d.year d.month := rfl
    have g1 := daysInMonth_ge d.year d.month hm1 hm2
    have g2 := daysInMonth_ge d.year (d.month + 1) (by omega) (by omega)
    simp only [Date.addMonths, Date.toDays, e1, e2, j]
    omega

/-- Art. 5(1): for a valid first day, the seventh calendar day comes before the end of the
    one-month period. -/
theorem seventh_le_oneMonth {s : Date} (hs : s.Valid) :
    seventhCalendarDay s ≤ oneMonthDeadline s := by
  have := toDays_add_28_le_addMonths_one hs
  simp only [seventhCalendarDay, oneMonthDeadline, Period.lastDay]
  omega

/-- Arts. 4 and 5(1): information given within the deadlines is compliant. If every required
    point is delivered in a valid form, by reference only where Art. 4(3) allows it, and on or
    before its deadline, the employer complies. -/
theorem infoCompliant_of_within (o : Options) (w : Worker) (ds : List Delivery)
    (h : ∀ i ∈ Item.all, w.requires i = true →
      ∃ d ∈ ds, d.item = i ∧ d.form.valid = true ∧
        (d.byReference = false ∨ i.byReferenceAllowed = true) ∧
        d.date.toDays ≤ deadline o w i) :
    infoCompliant o w ds = true := by
  unfold infoCompliant
  rw [Bool.or_eq_true]
  right
  rw [List.all_eq_true]
  intro i hi
  cases hr : w.requires i
  · rfl
  · obtain ⟨d, hd, h1, h2, h3, h4⟩ := h i hi hr
    simp only [Bool.not_true, Bool.false_or, List.any_eq_true]
    refine ⟨d, hd, ?_⟩
    simp only [Delivery.inTime, h1, h2, beq_self_eq_true, Bool.true_and, Bool.and_eq_true,
      decide_eq_true_eq]
    refine ⟨?_, h4⟩
    rcases h3 with h3 | h3 <;> simp [h3]

/-- Art. 5(1): for a worker not sent abroad under Art. 7, every point is due no earlier than the
    seventh calendar day. -/
theorem seventh_le_deadline (o : Options) (w : Worker) (i : Item) (hs : w.periodStart.Valid)
    (ha : abroadApplies o w = false) : seventhCalendarDay w.periodStart ≤ deadline o w i := by
  have h7 := seventh_le_oneMonth hs
  have hb : seventhCalendarDay w.periodStart ≤
      (if i.early then seventhCalendarDay w.periodStart
       else if i == .userUndertakings then
         max (oneMonthDeadline w.periodStart) ((w.userUndertakingKnown.map Date.toDays).getD 0)
       else oneMonthDeadline w.periodStart) := by
    split
    · exact Nat.le_refl _
    · split
      · exact Nat.le_trans h7 (Nat.le_max_left _ _)
      · exact h7
  unfold deadline
  cases hw : w.abroad with
  | none => exact hb
  | some a => simp only [ha]; exact hb

/-- Arts. 4 and 5(1): everything delivered in valid form by the seventh calendar day is in time,
    for a worker not sent abroad. -/
theorem infoCompliant_of_by_seventh_day (o : Options) (w : Worker) (ds : List Delivery)
    (hs : w.periodStart.Valid) (ha : abroadApplies o w = false)
    (h : ∀ i ∈ Item.all, w.requires i = true →
      ∃ d ∈ ds, d.item = i ∧ d.form.valid = true ∧
        (d.byReference = false ∨ i.byReferenceAllowed = true) ∧
        d.date.toDays ≤ seventhCalendarDay w.periodStart) :
    infoCompliant o w ds = true := by
  apply infoCompliant_of_within
  intro i hi hr
  obtain ⟨d, hd, h1, h2, h3, h4⟩ := h i hi hr
  exact ⟨d, hd, h1, h2, h3, Nat.le_trans h4 (seventh_le_deadline o w i hs ha)⟩

/-- Art. 7(1): being sent abroad never postpones a deadline of Art. 5(1). -/
theorem abroad_never_later (o : Options) (w : Worker) (i : Item) :
    deadline o w i ≤ deadline o { w with abroad := none } i := by
  unfold deadline
  simp only [Worker.periodStart, Worker.existing]
  cases w.abroad with
  | none => exact Nat.le_refl _
  | some a =>
    simp only
    split
    · exact Nat.min_le_left _ _
    · exact Nat.le_refl _

/-- Art. 1(4): the low-hours exclusion never reaches work without guaranteed paid hours. -/
theorem noGuarantee_not_lowHours (w : Worker) (h : w.guaranteedPaidWork = false) :
    w.lowHours = false := by
  simp [Worker.lowHours, h]

private theorem sum_take_le_append (n : Nat) (l m : List Nat) :
    (l.take n).sum ≤ ((l ++ m).take n).sum := by
  induction l generalizing n with
  | nil => simp
  | cons x l ih =>
    cases n with
    | zero => simp
    | succ n => simp only [List.cons_append, List.take_succ_cons, List.sum_cons]; have := ih n; omega

/-- Art. 1(3) and recital 11: once the threshold is crossed in a reference period, later weeks
    never bring the worker back under the exclusion. -/
theorem crossed_append (ws more : List Nat) (h : thresholdCrossed ws = true) :
    thresholdCrossed (ws ++ more) = true := by
  induction ws with
  | nil => simp [thresholdCrossed] at h
  | cons w ws ih =>
    simp only [thresholdCrossed, Bool.or_eq_true, decide_eq_true_eq] at h
    simp only [List.cons_append, thresholdCrossed, Bool.or_eq_true, decide_eq_true_eq]
    rcases h with h | h
    · left
      have := sum_take_le_append 4 (w :: ws) more
      simp only [List.cons_append] at this
      omega
    · right; exact ih h

/-- Art. 1(3): the latest four weeks do not decide alone. A worker who once did 25 hours in a week
    and now works one hour a week is not excluded. -/
theorem lowHours_counterexample :
    ({ firstWorkingDay := ⟨2025, 1, 6⟩, predeterminedMinutesPerFourWeeks := 240,
       actualWeeklyMinutes := [1500, 60, 60, 60, 60] } : Worker).lowHours = false ∧
      (([60, 60, 60, 60].take 4).sum ≤ lowHoursLimit) := by decide

/-- Art. 22: a worker employed before 1 August 2022 who has not asked for the documents is owed
    none. -/
theorem existing_without_request (o : Options) (w : Worker)
    (he : w.firstWorkingDay < applicationToAll) (hr : w.documentsRequested = none) :
    documentsDue o w = false := by
  simp [documentsDue, Worker.existing, he, hr]

/-- Art. 22, last sentence: whether a request was made never changes which provisions apply. -/
theorem applies_independent_of_request (o : Options) (w : Worker) (r : Option Date)
    (p : Provision) : applies o { w with documentsRequested := r } p = applies o w p := rfl

/-! ## Changes (Art. 6) -/

/-- A change in the aspects of Art. 4(2) or the additional information of Art. 7. -/
structure Change where
  takesEffect : Date
  /-- Art. 6(2): the change merely reflects a change in the laws, regulations, administrative or
      statutory provisions or collective agreements cited in the documents. -/
  merelyReflectsCitedRules : Bool := false
  /-- Day on which the document was provided, and its form. -/
  notified : Option (Date × Form) := none
  deriving Repr

/-- Art. 6(1): the document is provided at the latest on the day the change takes effect. -/
def changeCompliant (o : Options) (w : Worker) (c : Change) : Bool :=
  !documentsDue o w || c.merelyReflectsCitedRules ||
    match c.notified with
    | some (d, f) => f.valid && decide (d ≤ c.takesEffect)
    | none => false

/-- Art. 6(1): a written notice on or before the day the change takes effect complies. -/
theorem change_on_effect_day (o : Options) (w : Worker) (c : Change) (d : Date) (f : Form)
    (hn : c.notified = some (d, f)) (hf : f.valid = true) (hd : d ≤ c.takesEffect) :
    changeCompliant o w c = true := by
  simp [changeCompliant, hn, hf, hd]

/-- Art. 6(1): a notice after the day the change takes effect is late, unless Art. 6(2) applies
    or no documents are due. -/
theorem change_late (o : Options) (w : Worker) (c : Change) (d : Date) (f : Form)
    (hdue : documentsDue o w = true) (hm : c.merelyReflectsCitedRules = false)
    (hn : c.notified = some (d, f)) (hd : c.takesEffect < d) :
    changeCompliant o w c = false := by
  have : ¬ d.toDays ≤ c.takesEffect.toDays := by
    have h' : c.takesEffect.toDays < d.toDays := hd
    omega
  simp only [changeCompliant, hdue, hm, hn, Bool.not_true, Bool.false_or]
  cases f.valid <;> simp only [Bool.false_and, Bool.true_and, decide_eq_false_iff_not]
  exact this

/-! ## Workers sent abroad (Art. 7) -/

/-- Art. 7(1) and (2): the additional points for work abroad. -/
inductive AbroadItem where
  /-- 7(1)(a): countries and anticipated duration. -/
  | countriesAndDuration
  /-- 7(1)(b): currency of remuneration. -/
  | currency
  /-- 7(1)(c): benefits in cash or kind, where applicable. -/
  | benefits
  /-- 7(1)(d): repatriation. -/
  | repatriation
  /-- 7(2)(a): remuneration under the law of the host Member State. -/
  | hostRemuneration
  /-- 7(2)(b): allowances specific to posting and reimbursement, where applicable. -/
  | postingAllowances
  /-- 7(2)(c): link to the host Member State's single official national website. -/
  | hostWebsite
  deriving DecidableEq, Repr

/-- Art. 7(2): all points of information for work abroad. -/
def AbroadItem.all : List AbroadItem :=
  [.countriesAndDuration, .currency, .benefits, .repatriation, .hostRemuneration,
    .postingAllowances, .hostWebsite]

/-- Art. 7(1) and (2): whether a point is required for the assignment. -/
def Abroad.requires (a : Abroad) : AbroadItem → Bool
  | .benefits => a.benefits
  | .hostRemuneration | .hostWebsite => a.posted
  | .postingAllowances => a.posted && a.postingAllowances
  | _ => true

/-- Art. 7(3): points 7(1)(b) and 7(2)(a) may be given by reference. -/
def AbroadItem.byReferenceAllowed : AbroadItem → Bool
  | .currency | .hostRemuneration => true
  | _ => false

/-- A document giving one point of Art. 7. -/
structure AbroadDelivery where
  item : AbroadItem
  date : Date
  form : Form := .paper
  byReference : Bool := false
  deriving Repr

/-- Art. 7: every required additional point is given in valid form before departure, where
    Art. 7 applies and documents are due. -/
def abroadCompliant (o : Options) (w : Worker) (ds : List AbroadDelivery) : Bool :=
  match w.abroad with
  | none => true
  | some a =>
    !(abroadApplies o w && documentsDue o w) ||
      AbroadItem.all.all fun i => !a.requires i || ds.any fun d =>
        d.item == i && d.form.valid && (!d.byReference || i.byReferenceAllowed) &&
          decide (d.date ≤ a.departure)

/-- Art. 7(4): by default, short work periods abroad are outside Art. 7. -/
theorem short_periods_outside (o : Options) (w : Worker) (a : Abroad)
    (hw : w.abroad = some a) (ho : o.shortPeriodsAbroadCovered = false)
    (hp : ∀ n ∈ a.workPeriodDays, n ≤ 28) : abroadApplies o w = false := by
  simp only [abroadApplies, hw, ho, Bool.false_or, Bool.and_eq_false_iff]
  right
  rw [List.any_eq_false]
  intro n hn
  have := hp n hn
  simp only [decide_eq_true_eq]
  omega

/-- Art. 1(8): Art. 7 never applies to seafarers and sea fishermen. -/
theorem maritime_not_abroad (o : Options) (w : Worker) (h : w.category.maritime = true) :
    abroadApplies o w = false := by
  unfold abroadApplies
  cases w.abroad with
  | none => rfl
  | some a => simp [applies, h, Provision.maritimeExcluded]

/-! ## Probation (Art. 8) -/

/-- Art. 8(1): day number of the last day of a six-month probation from `start`. -/
def sixMonthsLastDay (start : Date) : Nat := Period.lastDay start (.months 6) - 1

/-- Art. 8(1) and (3): latest permitted last day, with the extension for absence. -/
def maxProbationLastDay (o : Options) (p : Probation) : Nat :=
  sixMonthsLastDay p.start + (if o.absenceExtension then p.absenceDays else 0)

/-- Art. 8 (with Arts. 1(6) and 14): the probation complies. -/
def probationCompliant (o : Options) (w : Worker) (p : Probation) : Bool :=
  !applies o w .probation || derogated o w ||
    ((!w.fixedTerm || (p.proportionate && !p.renewalSameFunction)) &&
      (decide (p.lastDay.toDays ≤ maxProbationLastDay o p) ||
        (o.longerProbation && p.justifiedLonger)))

/-- Art. 8(1): a probation that runs beyond six months never complies, unless a duly justified
    exception applies: the exceptional longer period of Art. 8(3), first sentence, the extension
    for absence of Art. 8(3), second sentence, a collective agreement under Art. 14, or a
    category disapplied under Art. 1 (`applies`). -/
theorem probation_over_six_months (o : Options) (w : Worker) (p : Probation)
    (happ : applies o w .probation = true) (h14 : derogated o w = false)
    (hexc : (o.longerProbation && p.justifiedLonger) = false)
    (habs : o.absenceExtension = false ∨ p.absenceDays = 0)
    (hover : sixMonthsLastDay p.start < p.lastDay.toDays) :
    probationCompliant o w p = false := by
  have hmax : maxProbationLastDay o p = sixMonthsLastDay p.start := by
    unfold maxProbationLastDay
    rcases habs with h | h <;> simp [h]
  have hle : ¬ p.lastDay.toDays ≤ maxProbationLastDay o p := by rw [hmax]; omega
  simp only [probationCompliant, happ, h14, hexc, Bool.not_true, Bool.false_or, Bool.or_false,
    Bool.and_eq_false_iff, decide_eq_false_iff_not]
  right; exact hle

/-- Art. 8(2), second sentence: a renewed fixed-term contract for the same function and tasks
    admits no new probation, whatever its length, unless Art. 14 applies. -/
theorem renewal_no_probation (o : Options) (w : Worker) (p : Probation)
    (happ : applies o w .probation = true) (h14 : derogated o w = false)
    (hft : w.fixedTerm = true) (hr : p.renewalSameFunction = true) :
    probationCompliant o w p = false := by
  simp [probationCompliant, happ, h14, hft, hr]

/-- A sample employment starting on 3 March 2025. -/
private def sampleWorker : Worker := { firstWorkingDay := ⟨2025, 3, 3⟩ }

/-- Art. 8(1): six months from 3 March 2025 end on 2 September 2025. -/
theorem sixMonths_example : Date.ofDays (sixMonthsLastDay ⟨2025, 3, 3⟩) = ⟨2025, 9, 2⟩ := by
  decide

/-- Art. 8(3), second sentence (counterexample to "never beyond six months"): with the absence
    extension, a probation to 12 September 2025 after 10 days of sick leave complies. -/
theorem absence_extension_example :
    probationCompliant { absenceExtension := true } sampleWorker
      { start := ⟨2025, 3, 3⟩, lastDay := ⟨2025, 9, 12⟩, absenceDays := 10 } = true ∧
    probationCompliant {} sampleWorker
      { start := ⟨2025, 3, 3⟩, lastDay := ⟨2025, 9, 12⟩, absenceDays := 10 } = false := by
  decide

/-- Art. 8(3), first sentence (counterexample to "never beyond six months"): the Directive sets
    no cap on a justified longer probation; twelve months comply. -/
theorem longer_probation_uncapped :
    probationCompliant { longerProbation := true } sampleWorker
      { start := ⟨2025, 3, 3⟩, lastDay := ⟨2026, 3, 2⟩, justifiedLonger := true } = true := by
  decide

/-- Art. 8(2) (counterexample to "within six months is enough"): a two-month probation on a
    three-month fixed-term contract that is not proportionate does not comply. -/
theorem fixedTerm_short_but_disproportionate :
    probationCompliant {} { sampleWorker with fixedTerm := true }
      { start := ⟨2025, 3, 3⟩, lastDay := ⟨2025, 5, 2⟩, proportionate := false } = false := by
  decide

/-- Art. 22, last sentence: the absence of a request does not exclude the worker from Art. 8;
    whether a request was made never changes the probation result. -/
theorem probation_independent_of_request (o : Options) (w : Worker) (r : Option Date)
    (p : Probation) :
    probationCompliant o { w with documentsRequested := r } p = probationCompliant o w p := rfl

/-- Art. 22 (counterexample to "no documents, no rights"): a bookkeeper hired in 2018 who never
    asked is owed no documents, yet a probation of seven months on a new contract from
    3 March 2025 still fails Art. 8. -/
theorem existing_keeps_probation_rule :
    infoCompliant {} { firstWorkingDay := ⟨2018, 4, 9⟩ } [] = true ∧
      probationCompliant {} { firstWorkingDay := ⟨2018, 4, 9⟩ }
        { start := ⟨2025, 3, 3⟩, lastDay := ⟨2025, 10, 2⟩ } = false := by decide

/-! ## Parallel employment (Art. 9) -/

/-- Art. 9(2): objective grounds for incompatibility restrictions. -/
inductive IncompatibilityGround where
  | healthAndSafety
  | businessConfidentiality
  | publicServiceIntegrity
  | conflictOfInterest
  | otherObjective
  deriving DecidableEq, Repr

/-- Art. 9(1): an employer's restriction of work for other employers. -/
structure ParallelRestriction where
  /-- Art. 9(1): the employer prohibits employment with other employers outside the work
      schedule. -/
  prohibits : Bool
  /-- Art. 9(1): the worker is treated adversely for such employment. -/
  adverseTreatment : Bool := false
  /-- Art. 9(2): objective ground relied on. -/
  ground : Option IncompatibilityGround := none
  /-- Art. 9(2): the restriction meets the national conditions. -/
  meetsNationalConditions : Bool := false
  deriving Repr

/-- Art. 9(2): a lawful incompatibility restriction. -/
def ParallelRestriction.lawfulIncompatibility (o : Options) (r : ParallelRestriction) : Bool :=
  r.ground.isSome && o.incompatibilityConditions && r.meetsNationalConditions

/-- Art. 9: the employer complies. -/
def parallelCompliant (o : Options) (w : Worker) (r : ParallelRestriction) : Bool :=
  !applies o w .parallelEmployment || derogated o w ||
    !(r.prohibits || r.adverseTreatment) || r.lawfulIncompatibility o

/-- Art. 9(1): without an objective ground, a prohibition never complies where Art. 9 applies. -/
theorem prohibition_without_ground (o : Options) (w : Worker) (r : ParallelRestriction)
    (happ : applies o w .parallelEmployment = true) (h14 : derogated o w = false)
    (hp : r.prohibits = true) (hg : r.ground = none) :
    parallelCompliant o w r = false := by
  simp [parallelCompliant, ParallelRestriction.lawfulIncompatibility, happ, h14, hp, hg]

/-! ## Minimum predictability (Art. 10) -/

/-- Art. 10: a moment, a date and a minute of the day (0 to 1439). -/
structure Moment where
  date : Date
  minute : Nat
  deriving DecidableEq, Repr

/-- Helper for Art. 10: a moment as minutes since day 0. -/
def Moment.toMinutes (m : Moment) : Nat := m.date.toDays * 1440 + m.minute

/-- Art. 10: a work assignment for a worker with an unpredictable work pattern. -/
structure Assignment where
  /-- When the worker was informed. -/
  informed : Moment
  /-- When the assignment starts. -/
  start : Moment
  /-- Art. 10(1)(a): within the reference hours and days (Art. 2(b), Art. 4(2)(m)(ii)). -/
  withinReferenceHours : Bool
  /-- Art. 10(3): when the employer cancelled it, if it did. -/
  cancelled : Option Moment := none
  deriving Repr

/-- Art. 10(1)(b): the worker was informed at least the minimum notice before the start. -/
def Assignment.enoughNotice (w : Worker) (a : Assignment) : Bool :=
  decide (a.informed.toMinutes + w.noticeMinutes ≤ a.start.toMinutes)

/-- Art. 10(1): the employer may require the worker to work. -/
def mayRequire (w : Worker) (a : Assignment) : Bool := a.withinReferenceHours && a.enoughNotice w

/-- Art. 10(2): the worker may refuse the assignment without adverse consequences. -/
def mayRefuse (o : Options) (w : Worker) (a : Assignment) : Bool :=
  applies o w .predictability && !derogated o w && w.pattern == .unpredictable &&
    !mayRequire w a

/-- Art. 10(3): where cancellation without compensation is allowed, compensation is due for a
    cancellation after the deadline. -/
def compensationDue (o : Options) (w : Worker) (a : Assignment) : Bool :=
  applies o w .predictability && !derogated o w && w.pattern == .unpredictable &&
    o.cancellationWithoutCompensation &&
    match a.cancelled, w.cancellationDeadlineMinutes with
    | some c, some dl => decide (a.start.toMinutes < c.toMinutes + dl)
    | _, _ => false

/-- Art. 10(1)(a) and (2): outside the reference hours and days the worker may always refuse,
    however long the notice. -/
theorem refuse_outside_reference (o : Options) (w : Worker) (a : Assignment)
    (happ : applies o w .predictability = true) (h14 : derogated o w = false)
    (hp : w.pattern = .unpredictable) (hr : a.withinReferenceHours = false) :
    mayRefuse o w a = true := by
  simp [mayRefuse, mayRequire, happ, h14, hp, hr]

/-- Art. 10(1)(b): informing the worker earlier never takes away the employer's right to
    require the work. -/
theorem earlier_notice_still_required (w : Worker) (a : Assignment) (m : Moment)
    (h : m.toMinutes ≤ a.informed.toMinutes) (hreq : mayRequire w a = true) :
    mayRequire w { a with informed := m } = true := by
  simp only [mayRequire, Assignment.enoughNotice, Bool.and_eq_true, decide_eq_true_eq] at hreq ⊢
  exact ⟨hreq.1, by omega⟩

/-- Art. 10 concerns only unpredictable work patterns: a worker on a predictable pattern has no
    right to refuse under it, even at no notice. -/
theorem predictable_no_refusal (o : Options) (w : Worker) (a : Assignment)
    (hp : w.pattern = .predictable) : mayRefuse o w a = false := by
  simp [mayRefuse, hp]

/-! ## On-demand contracts (Art. 11) -/

/-- Art. 11: a Member State's regime for on-demand or similar contracts. -/
structure OnDemandRegime where
  allowsOnDemand : Bool
  /-- Art. 11(a): limits on use and duration. -/
  limitations : Bool := false
  /-- Art. 11(b): rebuttable presumption of a contract with minimum paid hours. -/
  presumption : Bool := false
  /-- Art. 11(c): other equivalent measures. -/
  equivalentMeasures : Bool := false
  /-- Art. 11, last subparagraph: the Commission is informed. -/
  commissionInformed : Bool := false
  deriving Repr

/-- Art. 11: a Member State allowing on-demand contracts takes at least one measure and informs
    the Commission. -/
def OnDemandRegime.compliant (r : OnDemandRegime) : Bool :=
  !r.allowsOnDemand ||
    ((r.limitations || r.presumption || r.equivalentMeasures) && r.commissionInformed)

/-- Art. 11(b): presumed weekly paid minutes, the average over the given weeks, rounded down. -/
def presumedWeeklyMinutes (weeks : List Nat) : Nat := weeks.sum / weeks.length

/-- Art. 11: allowing on-demand contracts without any measure never complies. -/
theorem onDemand_needs_measure (r : OnDemandRegime) (ha : r.allowsOnDemand = true)
    (hl : r.limitations = false) (hp : r.presumption = false) (he : r.equivalentMeasures = false) :
    r.compliant = false := by
  simp [OnDemandRegime.compliant, ha, hl, hp, he]

/-! ## Transition to another form of employment (Art. 12) -/

/-- A request under Art. 12(1). -/
structure Request where
  date : Date
  /-- Start of service with the same employer. -/
  serviceStart : Date
  /-- Art. 12(1): a national frequency limit is exceeded by this request. -/
  overFrequencyLimit : Bool := false
  /-- Art. 12(2): a subsequent similar request, the justification for the reply being
      unchanged. -/
  repeatWithSameJustification : Bool := false
  deriving Repr

/-- Art. 12(2): a reply by the employer. -/
structure Reply where
  date : Date
  reasoned : Bool := true
  written : Bool := true
  deriving Repr

/-- Art. 12(1): the probation, if any, is completed before the request. -/
def probationCompleted (w : Worker) (r : Request) : Bool :=
  match w.probation with
  | none => true
  | some p => decide (p.lastDay < r.date)

/-- Art. 12(1): the request triggers the employer's obligations. -/
def eligible (o : Options) (w : Worker) (r : Request) : Bool :=
  applies o w .transition && !derogated o w &&
    !(o.requestFrequencyLimit && r.overFrequencyLimit) &&
    decide (Period.lastDay r.serviceStart (.months 6) ≤ r.date.toDays) && probationCompleted w r

/-- Art. 12(2): the reply period in months. -/
def replyMonths (o : Options) (e : EmployerSize) : Nat :=
  if e.mayHaveLongerReply then o.smallEmployerReplyMonths else 1

/-- Art. 12(2): day number of the last day for the reply. -/
def replyDeadline (o : Options) (e : EmployerSize) (r : Request) : Nat :=
  Period.lastDay r.date (.months (replyMonths o e))

/-- Art. 12: the employer replies in time, reasoned and in writing (or orally to a repeated
    request, where the Member State allows it for small employers). -/
def replyCompliant (o : Options) (w : Worker) (r : Request) (reply : Option Reply) : Bool :=
  !eligible o w r ||
    match reply with
    | none => false
    | some rp =>
      rp.reasoned &&
        (rp.written || (o.oralReplyToRepeatRequest && w.employer.mayHaveLongerReply &&
          r.repeatWithSameJustification)) &&
        decide (rp.date.toDays ≤ replyDeadline o w.employer r)

/-- Art. 12(2): under valid options the reply period is never more than three months. -/
theorem replyMonths_le_three (o : Options) (e : EmployerSize) (h : o.valid = true) :
    replyMonths o e ≤ 3 := by
  simp only [Options.valid, Bool.and_eq_true, decide_eq_true_eq] at h
  unfold replyMonths
  split <;> omega

/-- Art. 12(2): a large employer always has exactly one month. -/
theorem large_one_month (o : Options) : replyMonths o .large = 1 := rfl

private theorem addMonths_key_mono_n (d : Date) {a b : Nat} (h : a ≤ b) :
    (d.addMonths a).key ≤ (d.addMonths b).key := by
  by_cases hab : a = b
  · subst hab; exact Nat.le_refl _
  · have h1 := daysInMonth_le ((d.year * 12 + (d.month - 1) + a) / 12)
      ((d.year * 12 + (d.month - 1) + a) % 12 + 1)
    have h2 := Nat.min_le_right d.day (daysInMonth ((d.year * 12 + (d.month - 1) + a) / 12)
      ((d.year * 12 + (d.month - 1) + a) % 12 + 1))
    simp only [Date.addMonths, Date.key]
    generalize min d.day (daysInMonth ((d.year * 12 + (d.month - 1) + a) / 12)
      ((d.year * 12 + (d.month - 1) + a) % 12 + 1)) = x at *
    generalize min d.day (daysInMonth ((d.year * 12 + (d.month - 1) + b) / 12)
      ((d.year * 12 + (d.month - 1) + b) % 12 + 1)) = y
    omega

/-- Helper for Arts. 5 and 12: more months from the same valid date never give an earlier day. -/
theorem addMonths_mono_n {d : Date} (hd : d.Valid) {a b : Nat} (h : a ≤ b) :
    (d.addMonths a).toDays ≤ (d.addMonths b).toDays :=
  Date.toDays_le_of_key_le (Date.addMonths_valid hd a) (Date.addMonths_valid hd b)
    (addMonths_key_mono_n d h)

/-- Art. 12(2): under valid options the reply is never due later than three months after the
    request. -/
theorem replyDeadline_le_three_months (o : Options) (e : EmployerSize) (r : Request)
    (h : o.valid = true) (hd : r.date.Valid) :
    replyDeadline o e r ≤ Period.lastDay r.date (.months 3) :=
  addMonths_mono_n hd (replyMonths_le_three o e h)

/-- Art. 12(2) (counterexample): an option of four months, outside the Directive, breaks the
    bound. -/
theorem four_months_invalid :
    ({ smallEmployerReplyMonths := 4 } : Options).valid = false ∧
      Period.lastDay ⟨2025, 6, 2⟩ (.months 3) <
        replyDeadline { smallEmployerReplyMonths := 4 } .small
          { date := ⟨2025, 6, 2⟩, serviceStart := ⟨2024, 1, 8⟩ } := by decide

/-- A justified probation from 6 January to 5 September 2025. -/
private def eightMonthProbation : Probation :=
  { start := ⟨2025, 1, 6⟩, lastDay := ⟨2025, 9, 5⟩, justifiedLonger := true }

/-- Art. 12(1) (counterexample to "six months' service suffice"): a justified probation of eight
    months keeps a worker with seven months' service from making a request. -/
theorem service_not_enough :
    eligible { longerProbation := true }
      { firstWorkingDay := ⟨2025, 1, 6⟩, probation := some eightMonthProbation }
      { date := ⟨2025, 8, 6⟩, serviceStart := ⟨2025, 1, 6⟩ } = false := by decide

/-! ## Mandatory training (Art. 13) -/

/-- Art. 13: training the employer must provide. -/
structure Training where
  /-- Required by Union or national law or by collective agreements to carry out the work. -/
  requiredByLaw : Bool
  /-- Cost charged, withheld or deducted, in cents. -/
  costToWorkerCents : Nat := 0
  countsAsWorkingTime : Bool := true
  duringWorkingHours : Bool := true
  /-- Whether training during working hours is possible. -/
  duringHoursPossible : Bool := true
  deriving Repr

/-- Art. 13: mandatory training is free, counts as working time and, where possible, takes place
    during working hours. -/
def trainingCompliant (o : Options) (w : Worker) (t : Training) : Bool :=
  !applies o w .training || derogated o w || !t.requiredByLaw ||
    (t.costToWorkerCents == 0 && t.countsAsWorkingTime &&
      (t.duringWorkingHours || !t.duringHoursPossible))

/-- Art. 13: charging the worker any amount for mandatory training never complies where
    Art. 13 applies. -/
theorem training_cost_not_compliant (o : Options) (w : Worker) (t : Training)
    (happ : applies o w .training = true) (h14 : derogated o w = false)
    (hr : t.requiredByLaw = true) (hc : 0 < t.costToWorkerCents) :
    trainingCompliant o w t = false := by
  have : (t.costToWorkerCents == 0) = false := by
    cases h : t.costToWorkerCents with
    | zero => omega
    | succ n => rfl
  simp [trainingCompliant, happ, h14, hr, this]

/-- Art. 1(7): a household employer may be relieved of Arts. 12 and 13. -/
theorem household_relief (o : Options) (w : Worker) (ho : o.householdExclusion = true)
    (hc : w.category = .household) :
    applies o w .transition = false ∧ applies o w .training = false := by
  simp [applies, ho, hc, Provision.householdOptional]

/-! ## Presumptions and complaints (Art. 15) -/

/-- Art. 15(1): the mechanisms. -/
inductive Remedy where
  | favourablePresumption
  | complaint
  deriving DecidableEq, Repr

/-- Art. 15: the mechanisms available to a worker who did not receive in due time all or part of
    the documents of Art. 5(1) or Art. 6 (`missed`). With Art. 15(2), only after notification of
    the employer and its failure to provide the missing information in time
    (`failedAfterNotice`). -/
def remedies (o : Options) (w : Worker) (missed failedAfterNotice : Bool) : List Remedy :=
  if !missed || (o.notificationFirst && !failedAfterNotice) then []
  else
    (if o.presumptions && applies o w .presumptions then [.favourablePresumption] else []) ++
      (if o.complaintRoute && applies o w .complaint then [.complaint] else [])

/-- Art. 15(1): under valid options, a worker within the Directive who missed documents always
    has at least one mechanism (after the notification step of Art. 15(2), if any). -/
theorem remedy_exists (o : Options) (w : Worker) (h : o.valid = true)
    (happ : applies o w .complaint = true) (hf : o.notificationFirst = false) :
    remedies o w true false ≠ [] := by
  simp only [Options.valid, Bool.and_eq_true, Bool.or_eq_true, decide_eq_true_eq] at h
  rcases h.2 with hc | ⟨hp, hh⟩
  · simp [remedies, hf, hc, happ]
  · have he : applies o w .presumptions = applies o w .complaint := by
      simp [applies, Provision.householdOptional, Provision.chapterIII,
        Provision.maritimeExcluded, hh]
    simp [remedies, hf, hp, he, happ]

/-! ## Redress and protection (Arts. 16 to 18) -/

/-- Art. 16: access to dispute resolution and redress, including after the relationship has
    ended. -/
def redressAvailable (o : Options) (w : Worker) (_relationshipEnded : Bool) : Bool :=
  applies o w .redress

/-- Art. 16: the end of the relationship does not remove redress. -/
theorem redress_after_end (o : Options) (w : Worker) :
    redressAvailable o w true = redressAvailable o w false := rfl

/-- Art. 17: adverse treatment or consequences resulting from a complaint to the employer or
    proceedings to enforce the Directive are prohibited, for any worker including workers'
    representatives. -/
def adverseTreatmentLawful (o : Options) (w : Worker) (becauseOfComplaintOrProceedings : Bool) :
    Bool :=
  !(applies o w .redress && becauseOfComplaintOrProceedings)

/-- Art. 18(1): measures the employer may take. -/
inductive Measure where
  | dismissal
  | equivalent
  | preparation
  deriving DecidableEq, Repr

/-- Art. 18(3), (5) and (6): kinds of proceedings. -/
inductive Proceedings where
  | adversarial
  /-- Art. 18(5): the court or body investigates the facts. -/
  | inquisitorial
  | criminal
  deriving DecidableEq, Repr

/-- Art. 18(1): a dismissal, an equivalent measure or a preparation for dismissal is prohibited
    if its ground is the exercise of rights under the Directive. -/
def measureLawful (o : Options) (w : Worker) (_m : Measure) (groundIsExerciseOfRights : Bool) :
    Bool :=
  !(applies o w .redress && groundIsExerciseOfRights)

/-- Art. 18(2): on request, the employer gives duly substantiated grounds in writing. -/
def groundsCompliant (requested givenInWriting : Bool) : Bool := !requested || givenInWriting

/-- Art. 18(3), (5) and (6): the employer bears the burden of proving other grounds once the
    worker establishes facts from which the prohibited ground may be presumed. -/
def burdenOnEmployer (o : Options) (w : Worker) (k : Proceedings) (factsEstablished : Bool) :
    Bool :=
  applies o w .redress && factsEstablished &&
    match k with
    | .adversarial => true
    | .inquisitorial => !o.inquisitorialExempt
    | .criminal => o.criminalShift

/-- Art. 18(3): in adversarial proceedings the burden shifts whenever the worker establishes the
    facts. -/
theorem burden_shifts (o : Options) (w : Worker) (happ : applies o w .redress = true) :
    burdenOnEmployer o w .adversarial true = true := by
  simp [burdenOnEmployer, happ]

/-- Art. 18(6) (counterexample to "the burden always shifts"): by default, not in criminal
    proceedings. -/
theorem no_shift_in_criminal_by_default (w : Worker) :
    burdenOnEmployer {} w .criminal true = false := by
  simp [burdenOnEmployer]

/-! ## Seafarers and sea fishermen (Art. 1(8)) -/

/-- Art. 1(8): Arts. 7, 9, 10 and 12 never apply to seafarers and sea fishermen, and neither do
    points (m) and (o) of Art. 4(2). -/
theorem maritime_exclusions (o : Options) (w : Worker) (h : w.category.maritime = true) :
    applies o w .abroad = false ∧ applies o w .parallelEmployment = false ∧
      applies o w .predictability = false ∧ applies o w .transition = false ∧
      w.requires .unpredictableSchedule = false ∧ w.requires .socialSecurity = false := by
  simp [applies, Worker.requires, h, Provision.maritimeExcluded]

/-- Art. 26 of 32019L1152: the act is addressed to the Member States, which are bound by it;
    individuals are reached through the national measures. -/
def art26Addressees : List String := ["Member States"]

/-! ## Redress, protection, penalties and non-regression (Arts. 16, 17, 19 and 20) -/

/-- Art. 16: the dispute resolution offered must be effective and impartial. -/
def disputeResolutionCompliant (effective impartial : Bool) : Bool := effective && impartial

/-- Art. 16: redress is owed for infringements of the Directive's rights, also to a worker
    whose relationship has ended. -/
def redressOwed (o : Options) (w : Worker) (infringement _relationshipEnded : Bool) : Bool :=
  redressAvailable o w false && infringement

/-- Art. 17: who is protected. Workers' representatives are workers. -/
inductive ProtectedRole where
  | worker
  | workersRepresentative
  deriving DecidableEq, Repr

/-- Art. 17: what triggers the protection. -/
inductive Trigger where
  | complaintToEmployer
  | enforcementProceedings
  deriving DecidableEq, Repr

/-- Art. 17: adverse treatment by the employer or adverse consequences resulting from either
    trigger are prohibited, whatever the role of the worker. -/
def adverseConsequenceLawful (o : Options) (w : Worker) (_r : ProtectedRole) (_t : Trigger)
    (resultsFromTrigger : Bool) : Bool :=
  adverseTreatmentLawful o w resultsFromTrigger

/-- Art. 17: a representative is protected exactly as any other worker. -/
theorem representative_protected (o : Options) (w : Worker) (t : Trigger) (b : Bool) :
    adverseConsequenceLawful o w .workersRepresentative t b =
      adverseConsequenceLawful o w .worker t b := rfl

/-- Art. 19: penalties for infringements of the national provisions (or those already in force)
    must be effective, proportionate and dissuasive. -/
structure Penalties where
  laidDown : Bool
  effective : Bool
  proportionate : Bool
  dissuasive : Bool
  deriving DecidableEq, Repr

/-- Art. 19: compliance of the national penalty rules. -/
def Penalties.compliant (p : Penalties) : Bool :=
  p.laidDown && p.effective && p.proportionate && p.dissuasive

/-- Art. 20(1): transposition may not lower the general level of protection already afforded
    (levels are ordinal scores supplied as inputs). -/
def transpositionCompliant (levelBefore levelAfter : Nat) : Bool := levelBefore ≤ levelAfter

/-- Art. 20(2): more favourable national rules or collective agreements are allowed: the level
    applied is the most favourable of the Directive minimum and those sources. -/
def appliedProtection (directiveMinimum nationalLaw collectiveAgreement : Nat) : Nat :=
  max directiveMinimum (max nationalLaw collectiveAgreement)

/-- Art. 20(2): the applied level never falls below the Directive minimum. -/
theorem applied_ge_minimum (d n c : Nat) : d ≤ appliedProtection d n c := Nat.le_max_left _ _

/-- Art. 20(3): rights under other Union acts are kept alongside those of this Directive. -/
def otherUnionRightsKept (_rightsUnderOtherActs : List String) : Bool := true

end EuLaw.Social.WorkingConditions
