import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal

/-!
# Transfers of undertakings: Directive 2001/23/EC

## Legal status at 11 December 2026

Council Directive 2001/23/EC of 12 March 2001 on the approximation of the laws of the Member
States relating to the safeguarding of employees' rights in the event of transfers of
undertakings, businesses or parts of undertakings or businesses, OJ L 82, 22.3.2001, p. 16,
ELI <http://data.europa.eu/eli/dir/2001/23/oj>.

Modelled from the latest consolidated version on CELLAR, `02001L0023-20151009` (retrieved on
11 December 2026), which includes:

* M1: Directive (EU) 2015/1794 of 6 October 2015 (OJ L 263, 8.10.2015, p. 1), Art. 5 of which
  replaced Art. 1(3) on seagoing vessels; in force on 9 October 2015 (its Art. 9, day following
  publication), transposition by 10 October 2017 (its Art. 8(1)). The original Art. 1(3) read
  "This Directive shall not apply to seagoing vessels"; only the replaced text is modelled.
* C1: corrigendum, OJ L 181, 9.7.2015, p. 84, to the second subparagraph of Art. 6(1).

The Directive codified Directive 77/187/EEC as amended by Directive 98/50/EC, which it repeals
(Art. 12).

## As modelled

* Art. 1(1)(a) and (b): a legal transfer or merger of an economic entity which retains its
  identity (an organised grouping of resources pursuing an economic activity, central or
  ancillary) to another employer; Art. 1(1)(c): public and private undertakings, for gain or
  not, but not an administrative reorganisation of public administrative authorities or a
  transfer of administrative functions between them; Art. 1(2): territorial scope; Art. 1(3):
  seagoing vessels.
* Art. 2(1): transferor, transferee, representatives, employee; Art. 2(2): no exclusion solely
  because of working hours, a fixed-duration contract or a temporary employment relationship.
* Art. 3(1): automatic transfer of rights and obligations, optional joint and several liability
  for obligations that arose before the transfer; Art. 3(2): a failure to notify does not
  affect the transfer; Art. 3(3): collective agreements observed until termination, expiry or
  replacement, with an optional national limit of at least one year; Art. 3(4): supplementary
  pension schemes.
* Art. 4(1): the transfer is not in itself a ground for dismissal, except for economic,
  technical or organisational reasons entailing changes in the workforce, with the optional
  exclusion of categories not protected against dismissal; Art. 4(2): termination by the
  employee after a substantial change in working conditions to his detriment.
* Art. 5(1) to (3): insolvency and liquidation, debts payable before the transfer, alterations
  agreed to ensure survival, serious economic crisis.
* Art. 6: representation of employees.
* Art. 7(1) to (6): information and consultation, the arbitration-board and threshold options,
  the controlling-undertaking excuse, the fallback of direct information to employees.
* Arts. 10, 12 and 13: dates (review, repeal, entry into force computed with the Treaty rule).

Art. 5(4) (prevention of misuse), Art. 8 (more favourable provisions), Art. 9
(judicial process), Art. 11 (communication of texts), Art. 14 (addressees): simple checks.

## Assumptions

* Evaluative facts are inputs, never computed: whether the entity retains its identity (an
  overall assessment of the facts of the case), whether information is given "in good time",
  whether a change in working conditions is substantial, whether national law protects a person
  as an employee, and the reason for a dismissal.
* Art. 1(3): the proviso (transferee situated, or the undertaking remaining, in the Union) is a
  further condition on top of Art. 1(2) for a transfer that includes seagoing vessels; a
  transfer of nothing but seagoing vessels is outside the Directive whatever else holds.
* Employees transferred are those assigned to the transferred entity and employed on the date of
  the transfer (Art. 2(1)(a) and (b): the transferor ceases, and the transferee becomes, the
  employer "in respect of" the entity; Art. 3(1): relationships "existing on the date of a
  transfer"). Assignment is an input. Art. 4 has no condition of employment on the date of
  the transfer and names the transferor expressly, so it protects every covered employee
  assigned to the entity (`Employee.affected`), including one dismissed with effect before the
  transfer; the same holds for Art. 4(2).
* Art. 3(3) applies only to a transfer within Art. 1 and where Art. 3 is not disapplied by
  Art. 5(1) (`mustObserve`); `observedOn` computes the period only. Art. 3(4)(a) also
  disapplies Art. 3(3) for supplementary pension terms of an agreement; the agreement model does
  not single out those terms.
* Art. 3(3): a national limit is given in months and is valid only if at least 12 months
  (`Options.valid`); a shorter limit is a failure to transpose and the theorems assume validity.
  The limit period is computed from the date of the transfer with `Period.lastDay` of
  Regulation 1182/71 (same day of the month, or the last day of a shorter month) without the
  Art. 3(4) and (5) extension to a working day, which concerns acts to be done, not the
  duration of a protection. The agreement is observed up to and including its last day of
  application and up to the day before another agreement applies.
* Art. 3(4)(b) protects old-age benefits, including survivors' benefits, and not invalidity
  benefits, as the text says; it applies whether or not the Member State uses Art. 3(4)(a).
* Art. 4(1): a reason of an economic, technical or organisational kind that does not entail a
  change in the workforce does not fall within the second sentence, so a dismissal for it
  because of the transfer is caught by the first sentence.
* Art. 4(1), second subparagraph, excludes only the first subparagraph; Art. 4(2) still applies
  to the excluded categories.
* Art. 5(1): the three conditions (bankruptcy or analogous insolvency proceedings, instituted
  with a view to the liquidation of the transferor's assets, under the supervision of a
  competent public authority) are cumulative inputs. Art. 5(2) applies to supervised insolvency
  proceedings whether or not with a view to liquidation, but only where Arts. 3 and 4 apply.
* Art. 5(3) refers, in the English Official Journal text and the consolidated text alike, to
  "paragraph 20(b)"; there is no such paragraph, and it is read as paragraph 2(b).
* Art. 5(2)(a): the proviso of protection at least equivalent to Directive 80/987/EEC is a
  Member State input. Points (a) and (b) are independent options ("and, or alternatively").
* Art. 6(1), third subparagraph (liquidation): the option is read as providing interim
  representation where the entity keeps its autonomy but the representation is neither
  preserved nor reconstituted.
* Art. 7: "before" the transfer, the date employees are directly affected, or the change in the
  business is read at day level: information on that same day is late. Art. 7(5) limits only
  paragraphs 1 to 3, so the fallback of Art. 7(6) applies whatever the size of the undertaking.
  Art. 7(6) requires information "in advance" only, not "in good time": it is measured against
  the date of the transfer, for the transferor and the transferee alike.
* Art. 7(3): the option is available only to Member States whose law provides for an
  arbitration board; the input is set only for those Member States. Under it the information
  covers at least the measures envisaged and is due before the change in the business.
* Art. 12: the repeal of Directive 77/187/EEC takes effect on the entry into force of this
  Directive (Art. 13), the article giving no other date.
-/

namespace EuLaw.Social.TransferOfUndertakings

open EuLaw.Time EuLaw.Time.Reg1182_71

/-! ## Member State options -/

/-- The options the Directive leaves to Member States. Defaults are the Directive's own rule
    where it applies "unless Member States provide otherwise", and no use of the other options. -/
structure Options where
  /-- Art. 3(1), second subparagraph: transferor and transferee jointly and severally liable
      for obligations that arose before the date of transfer. -/
  jointLiability : Bool := false
  /-- Art. 3(3), second subparagraph: limit, in months, of the period for observing the terms
      of a collective agreement (`none`: no limit). Must be at least one year. -/
  agreementLimitMonths : Option Nat := none
  /-- Art. 3(4)(a): the Member State provides that Art. 3(1) and (3) also apply to
      supplementary pension schemes. -/
  pensionsTransfer : Bool := false
  /-- Art. 4(1), second subparagraph: categories of employees not protected against dismissal
      under national law are excluded from Art. 4(1), first subparagraph. -/
  excludeUnprotectedCategories : Bool := false
  /-- Art. 5(1): the Member State provides that Arts. 3 and 4 apply in liquidation
      proceedings. -/
  applyInLiquidation : Bool := false
  /-- Art. 5(2)(a): debts payable before the transfer or the opening of insolvency
      proceedings stay with the transferor. -/
  insolvencyDebtsStay : Bool := false
  /-- Art. 5(2)(a) proviso: the proceedings give protection at least equivalent to Directive
      80/987/EEC. -/
  equivalentProtection : Bool := false
  /-- Art. 5(2)(b): alterations of terms and conditions agreed with the representatives in
      insolvency proceedings. -/
  insolvencyAlterations : Bool := false
  /-- Art. 5(3): the Art. 5(2)(b) option extended to a serious economic crisis. -/
  crisisAlterations : Bool := false
  /-- Art. 5(3): such provisions already existed in national law on 17 July 1998. -/
  crisisRuleExisted1998 : Bool := false
  /-- Art. 6(1), third subparagraph: proper representation in liquidation proceedings until a
      new election or designation. -/
  liquidationRepresentation : Bool := false
  /-- Art. 7(3): information and consultation limited to transfers likely to entail serious
      disadvantages for a considerable number of employees (only where national law provides
      for an arbitration board). -/
  arbitrationBoardLimit : Bool := false
  /-- Art. 7(5): Art. 7(1) to (3) limited to undertakings meeting the conditions for a
      collegiate body representing the employees. -/
  collegiateThresholdLimit : Bool := false
  deriving DecidableEq, Repr

/-- Art. 3(3), second subparagraph: a national limit is not less than one year. -/
def Options.valid (o : Options) : Bool :=
  match o.agreementLimitMonths with
  | some m => 12 ≤ m
  | none => true

/-! ## Scope (Arts. 1 and 2) -/

/-- Seagoing vessels in the transfer, for Art. 1(3) as replaced by Directive 2015/1794. -/
inductive Vessels where
  /-- No seagoing vessel is transferred. -/
  | none
  /-- One or more seagoing vessels are transferred as part of a transfer of an undertaking,
      business or part of one (Art. 1(3), first subparagraph). -/
  | partOfUndertaking
  /-- The object of the transfer consists exclusively of seagoing vessels (Art. 1(3), second
      subparagraph). -/
  | exclusively
  deriving DecidableEq, Repr

/-- The facts of a transfer, for Art. 1. -/
structure Transfer where
  /-- Art. 1(1)(a): a legal transfer or merger. -/
  legalTransferOrMerger : Bool := true
  /-- Art. 1(1)(a) and Art. 2(1)(a), (b): the entity passes to another employer. -/
  toAnotherEmployer : Bool := true
  /-- Art. 1(1)(b): an organised grouping of resources which has the objective of pursuing an
      economic activity. -/
  organisedGrouping : Bool := true
  /-- Art. 1(1)(b): that activity is ancillary rather than central (irrelevant). -/
  ancillaryActivity : Bool := false
  /-- Art. 1(1)(b): the economic entity retains its identity (an overall assessment). -/
  retainsIdentity : Bool := true
  /-- Art. 1(1)(c): the undertaking operates for gain (irrelevant). -/
  forGain : Bool := true
  /-- Art. 1(1)(c): an administrative reorganisation of public administrative authorities, or a
      transfer of administrative functions between them. -/
  publicAdministrativeReorganisation : Bool := false
  /-- Art. 1(2): the entity is situated within the territorial scope of the Treaty. -/
  situatedInUnion : Bool := true
  /-- Art. 1(3). -/
  vessels : Vessels := .none
  /-- Art. 1(3): the transferee is situated within the territorial scope of the Treaty. -/
  transfereeInUnion : Bool := true
  /-- Art. 1(3): the transferred entity remains within the territorial scope of the Treaty. -/
  remainsInUnion : Bool := true
  deriving DecidableEq, Repr

/-- Art. 1(3): the vessel condition. -/
def Transfer.vesselsOk (t : Transfer) : Bool :=
  match t.vessels with
  | .none => true
  | .partOfUndertaking => t.transfereeInUnion || t.remainsInUnion
  | .exclusively => false

/-- Art. 1: the transfer is within the scope of the Directive. -/
def Transfer.inScope (t : Transfer) : Bool :=
  t.legalTransferOrMerger && t.toAnotherEmployer && t.organisedGrouping && t.retainsIdentity &&
    !t.publicAdministrativeReorganisation && t.situatedInUnion && t.vesselsOk

/-- Grounds on which national law might exclude an employment relationship from its
    transposing measures, for Art. 2(2). -/
inductive Exclusion where
  /-- Art. 2(2)(a): the number of working hours. -/
  | workingHours
  /-- Art. 2(2)(b): a fixed-duration contract (Directive 91/383/EEC, Art. 1(1)). -/
  | fixedDuration
  /-- Art. 2(2)(c): a temporary employment relationship (Directive 91/383/EEC, Art. 1(2));
      `agencyTransferred` when the entity transferred is, or is part of, the temporary
      employment business which is the employer. -/
  | temporaryAgency (agencyTransferred : Bool)
  /-- Another ground of the national definition of employment (Art. 2(2), first
      subparagraph). -/
  | other
  deriving DecidableEq, Repr

/-- Art. 2(2): the Directive does not stand in the way of the exclusion. -/
def Exclusion.permitted : Exclusion → Bool
  | .workingHours | .fixedDuration => false
  | .temporaryAgency agencyTransferred => !agencyTransferred
  | .other => true

/-- An employee of the transferor. -/
structure Employee where
  /-- Art. 2(1)(d): protected as an employee under national employment law. -/
  protectedAsEmployee : Bool := true
  /-- Art. 2(2): a national rule excluding the relationship, if any. -/
  nationalExclusion : Option Exclusion := none
  /-- Assigned to the transferred entity (see Assumptions). -/
  assigned : Bool := true
  /-- Art. 3(1): the contract or relationship exists on the date of the transfer. -/
  employedOnTransferDate : Bool := true
  /-- Art. 4(1), second subparagraph: in a category not covered by national protection against
      dismissal. -/
  unprotectedCategory : Bool := false
  deriving DecidableEq, Repr

/-- Arts. 2(1)(d) and 2(2): the employee is covered. -/
def Employee.covered (e : Employee) : Bool :=
  e.protectedAsEmployee &&
    match e.nationalExclusion with
    | some x => !x.permitted
    | none => true

/-- Art. 4: a covered employee assigned to the transferred entity, whether or not still
    employed on the date of the transfer. -/
def Employee.affected (e : Employee) : Bool :=
  e.covered && e.assigned

/-- Art. 3(1): the employee's relationship is one that passes with the entity. -/
def Employee.transferred (e : Employee) : Bool :=
  e.affected && e.employedOnTransferDate

/-! ## Insolvency (Art. 5) -/

/-- The situation of the transferor. -/
structure Insolvency where
  /-- Bankruptcy or analogous insolvency proceedings have been opened. -/
  proceedings : Bool := false
  /-- Instituted with a view to the liquidation of the transferor's assets. -/
  withViewToLiquidation : Bool := false
  /-- Under the supervision of a competent public authority (which may be an insolvency
      practitioner). -/
  publicSupervision : Bool := false
  /-- Art. 5(3): a serious economic crisis as defined by national law. -/
  seriousEconomicCrisis : Bool := false
  /-- Art. 5(3): declared by a competent public authority and open to judicial supervision. -/
  crisisDeclaredAndReviewable : Bool := false
  deriving DecidableEq, Repr

/-- No insolvency and no crisis. -/
def Insolvency.solvent : Insolvency := {}

/-- Art. 5(1): the three cumulative conditions. -/
def Insolvency.liquidation (i : Insolvency) : Bool :=
  i.proceedings && i.withViewToLiquidation && i.publicSupervision

/-- Art. 5(2): supervised insolvency proceedings, whether or not with a view to liquidation. -/
def Insolvency.supervised (i : Insolvency) : Bool :=
  i.proceedings && i.publicSupervision

/-- Art. 5(1): Arts. 3 and 4 apply, unless the transferor is in liquidation proceedings and the
    Member State has not provided otherwise. -/
def arts3and4Apply (o : Options) (i : Insolvency) : Bool :=
  !i.liquidation || o.applyInLiquidation

/-- Art. 5(2)(a): debts payable before the transfer or before the opening of the proceedings
    do not pass to the transferee. -/
def debtsStay (o : Options) (i : Insolvency) : Bool :=
  arts3and4Apply o i && i.supervised && o.insolvencyDebtsStay && o.equivalentProtection

/-- An alteration of terms and conditions of employment, for Art. 5(2)(b) and (3). -/
structure Alteration where
  /-- Agreed between the transferee, the transferor or the person exercising his functions and
      the representatives of the employees. -/
  agreedWithRepresentatives : Bool
  /-- In so far as current law or practice permits. -/
  permittedByLawOrPractice : Bool
  /-- Designed to safeguard employment opportunities by ensuring the survival of the entity. -/
  ensuresSurvival : Bool
  deriving DecidableEq, Repr

/-- Art. 5(2)(b) and Art. 5(3): the situation allows agreed alterations. -/
def alterationsAvailable (o : Options) (i : Insolvency) : Bool :=
  (arts3and4Apply o i && i.supervised && o.insolvencyAlterations) ||
    (o.crisisAlterations && o.crisisRuleExisted1998 && i.seriousEconomicCrisis &&
      i.crisisDeclaredAndReviewable)

/-- Art. 5(2)(b) and Art. 5(3): the alteration is allowed. -/
def alterationAllowed (o : Options) (i : Insolvency) (a : Alteration) : Bool :=
  alterationsAvailable o i && a.agreedWithRepresentatives && a.permittedByLawOrPractice &&
    a.ensuresSurvival

/-! ## Transfer of rights and obligations (Art. 3) -/

/-- Benefits under supplementary company or intercompany pension schemes (Art. 3(4)). -/
inductive PensionBenefit where
  | oldAge | invalidity | survivors
  deriving DecidableEq, Repr

/-- Kinds of rights and obligations arising from the employment relationship. -/
inductive RightKind where
  /-- Pay, working conditions, seniority and other rights under the contract or relationship. -/
  | contractual
  /-- Art. 3(4): rights under a supplementary pension scheme outside the statutory schemes. -/
  | supplementaryPension (b : PensionBenefit)
  deriving DecidableEq, Repr

/-- A right or obligation of the transferor towards an employee. -/
structure Obligation where
  kind : RightKind := .contractual
  /-- It arose before the date of transfer. -/
  arosePriorToTransfer : Bool := false
  /-- Art. 5(2)(a): a debt payable before the transfer or before the opening of the insolvency
      proceedings. -/
  payableBeforeTransferOrOpening : Bool := false
  /-- Art. 3(2): the transferor notified it to the transferee. -/
  notified : Bool := true
  deriving DecidableEq, Repr

/-- Art. 3(1) and (4)(a): the kind of right passes (pensions only where the Member State so
    provides). -/
def RightKind.passes (o : Options) : RightKind → Bool
  | .contractual => true
  | .supplementaryPension _ => o.pensionsTransfer

/-- Art. 3(1), first subparagraph: the right or obligation is transferred to the transferee,
    subject to Art. 3(4)(a), Art. 5(1) and Art. 5(2)(a). -/
def passesToTransferee (o : Options) (t : Transfer) (i : Insolvency) (e : Employee)
    (ob : Obligation) : Bool :=
  t.inScope && arts3and4Apply o i && e.transferred && ob.kind.passes o &&
    !(debtsStay o i && ob.payableBeforeTransferOrOpening)

/-- Art. 3(1): the transferee is liable after the transfer. -/
def transfereeLiable (o : Options) (t : Transfer) (i : Insolvency) (e : Employee)
    (ob : Obligation) : Bool :=
  passesToTransferee o t i e ob

/-- Art. 3(1): the transferor stays liable if the obligation does not pass, or, under the
    joint liability option, for obligations that arose before the transfer. -/
def transferorLiable (o : Options) (t : Transfer) (i : Insolvency) (e : Employee)
    (ob : Obligation) : Bool :=
  !passesToTransferee o t i e ob || (o.jointLiability && ob.arosePriorToTransfer)

/-- Art. 3(4)(b): the Member State must protect the interests of employees and former
    employees in respect of old-age benefits, including survivors' benefits, whether or not it
    uses Art. 3(4)(a). -/
def PensionBenefit.protectedByArt3_4b : PensionBenefit → Bool
  | .oldAge | .survivors => true
  | .invalidity => false

/-! ## Collective agreements (Art. 3(3)) -/

/-- A collective agreement applicable to the transferor. -/
structure CollectiveAgreement where
  /-- The last day on which the agreement applies (termination or expiry), if any. -/
  lastDay : Option Date := none
  /-- The day from which another collective agreement enters into force or applies, if any. -/
  otherAppliesFrom : Option Date := none
  deriving DecidableEq, Repr

/-- Minimum of optional day numbers (`none` is no bound). -/
def optMin : Option Nat → Option Nat → Option Nat
  | some a, some b => some (min a b)
  | some a, none => some a
  | none, b => b

/-- The last day of a national limit of `m` months from the transfer (Art. 3(3), second
    subparagraph), as a day number. -/
def limitLastDay (transfer : Date) (m : Nat) : Nat := (Period.months m).lastDay transfer

/-- The last day of one year from the transfer, as a day number. -/
def oneYearLastDay (transfer : Date) : Nat := (Period.years 1).lastDay transfer

/-- Art. 3(3): the last day (day number) on which the transferee must observe the terms of the
    agreement, `none` when no end is set. -/
def observanceLastDay (o : Options) (transfer : Date) (ca : CollectiveAgreement) : Option Nat :=
  optMin (ca.lastDay.map Date.toDays)
    (optMin (ca.otherAppliesFrom.map (fun d => d.toDays - 1))
      (o.agreementLimitMonths.map (limitLastDay transfer)))

/-- Art. 3(3): day `d` falls within the period during which the terms of the agreement are
    observed. This computes the period only; `mustObserve` adds the conditions of Art. 1 and
    Art. 5(1). -/
def observedOn (o : Options) (transfer : Date) (ca : CollectiveAgreement) (d : Date) : Bool :=
  decide (transfer ≤ d) &&
    match observanceLastDay o transfer ca with
    | some e => decide (d.toDays ≤ e)
    | none => true

/-- Art. 3(3) with Art. 1 and Art. 5(1): on day `d`, the transferee must observe the terms of
    the agreement. -/
def mustObserve (o : Options) (t : Transfer) (i : Insolvency) (transfer : Date)
    (ca : CollectiveAgreement) (d : Date) : Bool :=
  t.inScope && arts3and4Apply o i && observedOn o transfer ca d

/-! ## Dismissal (Art. 4) -/

/-- The party dismissing. -/
inductive Party where
  | transferor | transferee
  deriving DecidableEq, Repr

/-- The reason for a dismissal. -/
inductive Reason where
  /-- The transfer itself. -/
  | transfer
  /-- Economic, technical or organisational reasons entailing changes in the workforce. -/
  | etoWorkforceChange
  /-- Reasons of that kind connected with the transfer but entailing no change in the
      workforce (for example harmonising pay after the transfer). -/
  | etoNoWorkforceChange
  /-- A reason unconnected with the transfer (conduct, capability), left to national law. -/
  | unconnected
  deriving DecidableEq, Repr

/-- Art. 4(1), first subparagraph, applies to the employee (Art. 1, Art. 2, Art. 5(1), and the
    second subparagraph option). -/
def art4_1Applies (o : Options) (t : Transfer) (i : Insolvency) (e : Employee) : Bool :=
  t.inScope && arts3and4Apply o i && e.affected &&
    !(o.excludeUnprotectedCategories && e.unprotectedCategory)

/-- Art. 4(1): the Directive precludes the dismissal, whichever party dismisses. -/
def dismissalPrecluded (o : Options) (t : Transfer) (i : Insolvency) (e : Employee)
    (_by : Party) (r : Reason) : Bool :=
  art4_1Applies o t i e &&
    match r with
    | .transfer | .etoNoWorkforceChange => true
    | .etoWorkforceChange | .unconnected => false

/-- A termination of the contract by the employee, for Art. 4(2). -/
structure Termination where
  /-- The transfer involves a substantial change in working conditions. -/
  substantialChange : Bool
  /-- The change is to the detriment of the employee. -/
  toDetriment : Bool
  /-- The contract is terminated because of that change. -/
  becauseOfChange : Bool
  deriving DecidableEq, Repr

/-- Art. 4(2): the employer is regarded as responsible for the termination. The Art. 4(1)
    option for unprotected categories does not reach Art. 4(2). -/
def employerResponsible (o : Options) (t : Transfer) (i : Insolvency) (e : Employee)
    (c : Termination) : Bool :=
  t.inScope && arts3and4Apply o i && e.affected && c.substantialChange && c.toDetriment &&
    c.becauseOfChange

/-! ## Representation of employees (Art. 6) -/

/-- Facts on the representation of the employees affected. -/
structure RepresentationFacts where
  /-- The entity preserves its autonomy. -/
  preservesAutonomy : Bool := true
  /-- The conditions necessary for the constitution of the employees' representation are
      fulfilled. -/
  constitutionConditionsMet : Bool := true
  /-- The conditions for reappointing the representatives or reconstituting the representation
      are fulfilled (Art. 6(1), second subparagraph). -/
  reconstitutionConditionsMet : Bool := false
  /-- The transferred employees were represented before the transfer. -/
  wereRepresented : Bool := true
  /-- The representatives' term of office expires as a result of the transfer. -/
  termExpiresByTransfer : Bool := false
  deriving DecidableEq, Repr

/-- Outcomes of Art. 6(1). -/
inductive Representation where
  /-- First subparagraph: status and function preserved on the same terms. -/
  | preserved
  /-- Second subparagraph: representatives reappointed or representation reconstituted. -/
  | reconstituted
  /-- Third or fourth subparagraph: proper representation until reconstitution or a new
      election. -/
  | interim
  /-- Nothing required by the Directive. -/
  | none
  deriving DecidableEq, Repr

/-- Art. 6(1): the representation of the transferred employees. -/
def representation (o : Options) (t : Transfer) (i : Insolvency) (f : RepresentationFacts) :
    Representation :=
  if !t.inScope then .none
  else if f.preservesAutonomy then
    if f.reconstitutionConditionsMet then .reconstituted
    else if f.constitutionConditionsMet then .preserved
    else if i.liquidation && o.liquidationRepresentation && f.wereRepresented then .interim
    else .none
  else if f.wereRepresented then .interim
  else .none

/-- Art. 6(2): representatives whose term expires as a result of the transfer keep the
    protection of national law. -/
def formerRepresentativeProtected (t : Transfer) (f : RepresentationFacts) : Bool :=
  t.inScope && f.termExpiresByTransfer

/-! ## Information and consultation (Art. 7) -/

/-- The four items of Art. 7(1) and Art. 7(6). -/
structure Information where
  /-- The date or proposed date of the transfer. -/
  date : Bool
  /-- The reasons for the transfer. -/
  reasons : Bool
  /-- The legal, economic and social implications of the transfer for the employees. -/
  implications : Bool
  /-- Any measures envisaged in relation to the employees. -/
  measures : Bool
  deriving DecidableEq, Repr

/-- All four items. -/
def Information.complete (i : Information) : Bool :=
  i.date && i.reasons && i.implications && i.measures

/-- Nothing given. -/
def Information.nothing : Information := ⟨false, false, false, false⟩

/-- All four items given. -/
def Information.full : Information := ⟨true, true, true, true⟩

/-- The facts of the information and consultation of one side (transferor or transferee). -/
structure InfoFacts where
  /-- The date of the transfer. -/
  transferDate : Date
  /-- Art. 7(1), third subparagraph: the date the transferee's employees are directly affected
      as regards their conditions of work and employment. -/
  directlyAffectedOn : Date
  /-- Art. 7(3): the date the change in the business is effected. -/
  changeEffectedOn : Date
  /-- The employees have representatives. -/
  hasRepresentatives : Bool := true
  /-- Art. 7(6): there are no representatives through no fault of the employees. -/
  noRepresentativesThroughNoFault : Bool := false
  /-- Art. 7(5): the undertaking meets the conditions for a collegiate representative body. -/
  meetsCollegiateThreshold : Bool := true
  /-- Art. 7(3): the transfer gives rise to a change in the business likely to entail serious
      disadvantages for a considerable number of the employees. -/
  seriousDisadvantages : Bool := false
  /-- The items given. -/
  given : Information
  /-- The date they were given. -/
  informedOn : Date
  /-- Given "in good time" (an evaluative input). -/
  inGoodTime : Bool := true
  /-- Measures are envisaged in relation to the employees. -/
  measuresEnvisaged : Bool := false
  /-- Art. 7(2): the representatives were consulted in good time on the measures. -/
  consultedInGoodTime : Bool := false
  /-- Art. 7(2): with a view to reaching an agreement. -/
  withViewToAgreement : Bool := false
  /-- Art. 7(4): the decision was taken by an undertaking controlling the employer. -/
  decisionByController : Bool := false
  /-- Art. 7(4): the controlling undertaking did not provide the information. -/
  controllerWithheldInformation : Bool := false
  deriving DecidableEq, Repr

/-- Art. 7(1) to (3) and (5): the employer owes information and consultation to the
    representatives. -/
def dutyToRepresentatives (o : Options) (f : InfoFacts) : Bool :=
  f.hasRepresentatives && (!o.collegiateThresholdLimit || f.meetsCollegiateThreshold) &&
    (!o.arbitrationBoardLimit || f.seriousDisadvantages)

/-- The date before which the information is due: before the transfer (Art. 7(1), second
    subparagraph), before the transferee's employees are directly affected (third
    subparagraph), or before the change in the business under Art. 7(3). -/
def deadline (o : Options) (side : Party) (f : InfoFacts) : Date :=
  if o.arbitrationBoardLimit then f.changeEffectedOn
  else match side with
    | .transferor => f.transferDate
    | .transferee => f.directlyAffectedOn

/-- Art. 7(1) and (3): the items required (all four, or at least the measures envisaged under
    Art. 7(3)). -/
def itemsOk (o : Options) (f : InfoFacts) : Bool :=
  if o.arbitrationBoardLimit then f.given.measures else f.given.complete

/-- Art. 7(1) and (3): information to the representatives. -/
def informationOk (o : Options) (side : Party) (f : InfoFacts) : Bool :=
  itemsOk o f && f.inGoodTime && decide (f.informedOn < deadline o side f)

/-- Art. 7(2): consultation where measures are envisaged. -/
def consultationOk (f : InfoFacts) : Bool :=
  !f.measuresEnvisaged || (f.consultedInGoodTime && f.withViewToAgreement)

/-- Art. 7(6): employees without representatives through no fault of their own are informed in
    advance of the four items. -/
def fallbackOk (f : InfoFacts) : Bool :=
  f.given.complete && decide (f.informedOn < f.transferDate)

/-- Art. 7: for a transfer within Art. 1, the side complies with its information and
    consultation obligations. Art. 7(4): the
    facts that the decision was taken, or the information withheld, by a controlling
    undertaking play no part. -/
def complies (o : Options) (side : Party) (f : InfoFacts) : Bool :=
  if f.hasRepresentatives then
    !dutyToRepresentatives o f || (informationOk o side f && consultationOk f)
  else if f.noRepresentativesThroughNoFault then fallbackOk f
  else true

/-! ## Final provisions (Arts. 10, 12, 13) -/

/-- Publication in the Official Journal: OJ L 82, 22.3.2001. -/
def published : Date := ⟨2001, 3, 22⟩

/-- Art. 13: entry into force on the 20th day following publication. -/
def inForce : Date :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce published
    (some .twentiethDay)

/-- Art. 12: Directive 77/187/EEC, as amended by Directive 98/50/EC, is repealed, taken to be
    from the entry into force of this Directive (Art. 13). -/
def repealOf77_187 : Date := inForce

/-- Art. 12 and Annex I, Part B: transposition deadline of Directive 77/187/EEC. -/
def transposition77_187 : Date := ⟨1979, 2, 16⟩

/-- Art. 12 and Annex I, Part B: transposition deadline of Directive 98/50/EC. -/
def transposition98_50 : Date := ⟨2001, 7, 17⟩

/-- Art. 10: the Commission's analysis is due before this date. -/
def commissionAnalysisBefore : Date := ⟨2006, 7, 17⟩

/-- Art. 5(3): national provisions on the serious economic crisis must already have existed on
    this date (`Options.crisisRuleExisted1998`). -/
def crisisReferenceDate : Date := ⟨1998, 7, 17⟩

/-- Art. 5(3): the report on the serious economic crisis option is due before this date. -/
def crisisReportBefore : Date := ⟨2003, 7, 17⟩

/-- Art. 1(3) as replaced by Art. 5 of Directive 2015/1794: in force on 9 October 2015. -/
def seafarersAmendmentInForce : Date :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce ⟨2015, 10, 8⟩ (some .dayFollowing)

/-- Art. 8(1) of Directive 2015/1794: transposition of the new Art. 1(3) by this date. -/
def seafarersTransposition : Date := ⟨2017, 10, 10⟩

#guard inForce == ⟨2001, 4, 11⟩
#guard seafarersAmendmentInForce == ⟨2015, 10, 9⟩

/-! ## Theorems: scope -/

/-- Art. 1(3), second subparagraph: a transfer consisting exclusively of seagoing vessels is
    never within the Directive. -/
theorem vessels_only_out (t : Transfer) (h : t.vessels = .exclusively) : t.inScope = false := by
  simp [Transfer.inScope, Transfer.vesselsOk, h]

/-- Art. 1(3), first subparagraph: adding seagoing vessels to a transfer of an undertaking whose
    transferee is in the Union does not take it out of the Directive. -/
theorem vessels_part_in (t : Transfer) (hv : t.vessels = .partOfUndertaking)
    (ht : t.transfereeInUnion = true) : t.inScope = { t with vessels := .none }.inScope := by
  simp [Transfer.inScope, Transfer.vesselsOk, hv, ht]

/-- Art. 1(1)(c): whether the undertaking operates for gain does not matter. -/
theorem inScope_forGain (t : Transfer) (b : Bool) :
    { t with forGain := b }.inScope = t.inScope := rfl

/-- Art. 1(1)(b): whether the activity is central or ancillary does not matter. -/
theorem inScope_ancillary (t : Transfer) (b : Bool) :
    { t with ancillaryActivity := b }.inScope = t.inScope := rfl

/-- Art. 1(1)(c): an administrative reorganisation of public authorities is never a transfer. -/
theorem public_reorganisation_out (t : Transfer) (h : t.publicAdministrativeReorganisation = true) :
    t.inScope = false := by
  simp [Transfer.inScope, h]

/-- Art. 1(1)(b): without identity retained there is no transfer. -/
theorem identity_needed (t : Transfer) (h : t.retainsIdentity = false) : t.inScope = false := by
  simp [Transfer.inScope, h]

/-- Art. 2(2)(a) and (b): part-time and fixed-term employees protected as employees are always
    covered. -/
theorem part_time_covered (x : Exclusion) (hx : x = .workingHours ∨ x = .fixedDuration) :
    ({ nationalExclusion := some x } : Employee).covered = true := by
  rcases hx with rfl | rfl <;> rfl

/-! ## Theorems: rights and obligations (Art. 3) -/

/-- Art. 3(2): a failure by the transferor to notify the transferee does not affect the transfer
    of the right or obligation. -/
theorem passes_notified_irrelevant (o : Options) (t : Transfer) (i : Insolvency) (e : Employee)
    (ob : Obligation) (b : Bool) :
    passesToTransferee o t i e { ob with notified := b } = passesToTransferee o t i e ob := rfl

/-- Art. 3(1): there is always someone liable: if the obligation does not pass, the transferor
    keeps it. -/
theorem someone_liable (o : Options) (t : Transfer) (i : Insolvency) (e : Employee)
    (ob : Obligation) :
    (transferorLiable o t i e ob || transfereeLiable o t i e ob) = true := by
  unfold transferorLiable transfereeLiable
  cases passesToTransferee o t i e ob <;> simp

/-- Art. 3(1): without the joint liability option, the transferor is released from what
    passes to the transferee. -/
theorem transferor_released (o : Options) (t : Transfer) (i : Insolvency) (e : Employee)
    (ob : Obligation) (hj : o.jointLiability = false)
    (hp : passesToTransferee o t i e ob = true) : transferorLiable o t i e ob = false := by
  simp [transferorLiable, hj, hp]

/-- Art. 3(1): with the option, the transferor stays liable, together with the transferee, for
    obligations that arose before the transfer. -/
theorem joint_liability (o : Options) (t : Transfer) (i : Insolvency) (e : Employee)
    (ob : Obligation) (hj : o.jointLiability = true) (ha : ob.arosePriorToTransfer = true) :
    transferorLiable o t i e ob = true := by
  simp [transferorLiable, hj, ha]

/-- Art. 3(1) outside insolvency: every contractual right of a transferred employee passes. -/
theorem contractual_passes (o : Options) (t : Transfer) (e : Employee) (ob : Obligation)
    (ht : t.inScope = true) (he : e.transferred = true) (hk : ob.kind = .contractual) :
    passesToTransferee o t .solvent e ob = true := by
  simp [passesToTransferee, ht, he, hk, RightKind.passes, arts3and4Apply, debtsStay,
    Insolvency.liquidation, Insolvency.supervised, Insolvency.solvent]

/-- Art. 3(4)(a): by default, supplementary pension rights do not pass. -/
theorem pension_not_by_default (o : Options) (t : Transfer) (i : Insolvency) (e : Employee)
    (ob : Obligation) (b : PensionBenefit) (hp : o.pensionsTransfer = false)
    (hk : ob.kind = .supplementaryPension b) : passesToTransferee o t i e ob = false := by
  simp [passesToTransferee, hk, RightKind.passes, hp]

/-- Counterexample to "pension rights are either transferred or protected": by default,
    invalidity benefits under a supplementary scheme neither pass (Art. 3(4)(a)) nor fall under
    the protection duty of Art. 3(4)(b). -/
theorem invalidity_gap :
    passesToTransferee {} {} .solvent {} { kind := .supplementaryPension .invalidity } = false ∧
      PensionBenefit.invalidity.protectedByArt3_4b = false := by
  decide

/-- Art. 5(2)(a): with the option and equivalent protection, arrears payable before the
    opening of supervised insolvency proceedings stay with the transferor. -/
theorem insolvency_arrears_stay (o : Options) (t : Transfer) (i : Insolvency) (e : Employee)
    (ob : Obligation) (hd : debtsStay o i = true) (hp : ob.payableBeforeTransferOrOpening = true) :
    passesToTransferee o t i e ob = false ∧ transferorLiable o t i e ob = true := by
  have : passesToTransferee o t i e ob = false := by simp [passesToTransferee, hd, hp]
  simp [transferorLiable, this]

/-! ## Theorems: collective agreements (Art. 3(3)) -/

/-- A lower bound on both arguments is a lower bound on their minimum. -/
theorem optMin_bound {n : Nat} {x y : Option Nat} (hx : ∀ a, x = some a → n ≤ a)
    (hy : ∀ b, y = some b → n ≤ b) : ∀ c, optMin x y = some c → n ≤ c := by
  intro c hc
  cases x with
  | none =>
    cases y with
    | none => simp [optMin] at hc
    | some b => simp only [optMin, Option.some.injEq] at hc; subst hc; exact hy b rfl
  | some a =>
    cases y with
    | none => simp only [optMin, Option.some.injEq] at hc; subst hc; exact hx a rfl
    | some b =>
      simp only [optMin, Option.some.injEq] at hc
      subst hc
      exact Nat.le_min.mpr ⟨hx a rfl, hy b rfl⟩

/-- Adding months moves a date forward monotonically (on the key). -/
theorem addMonths_key_le_of_le (d : Date) {a b : Nat} (h : a ≤ b) :
    (d.addMonths a).key ≤ (d.addMonths b).key := by
  rcases Nat.lt_or_eq_of_le h with h | rfl
  · simp only [Date.addMonths, Date.key]
    have h1 := Nat.min_le_right d.day
      (daysInMonth ((d.year * 12 + (d.month - 1) + a) / 12)
        ((d.year * 12 + (d.month - 1) + a) % 12 + 1))
    have h2 := daysInMonth_le ((d.year * 12 + (d.month - 1) + a) / 12)
      ((d.year * 12 + (d.month - 1) + a) % 12 + 1)
    omega
  · exact Nat.le_refl _

/-- Adding more months gives a later day. -/
theorem addMonths_toDays_le_of_le {d : Date} (hd : d.Valid) {a b : Nat} (h : a ≤ b) :
    (d.addMonths a).toDays ≤ (d.addMonths b).toDays :=
  Date.toDays_le_of_key_le (Date.addMonths_valid hd a) (Date.addMonths_valid hd b)
    (addMonths_key_le_of_le d h)

/-- Art. 3(3), second subparagraph: a valid national limit never ends before one year from the
    transfer. -/
theorem limit_at_least_one_year {transfer : Date} (hd : transfer.Valid) (m : Nat)
    (hm : 12 ≤ m) : oneYearLastDay transfer ≤ limitLastDay transfer m := by
  simp only [oneYearLastDay, limitLastDay, Period.lastDay]
  exact addMonths_toDays_le_of_le hd hm

/-- Art. 3(3): if the agreement neither ends nor is replaced within the year, and the national
    limit is valid, its terms are observed on every day of the first year after the transfer. -/
theorem observed_first_year (o : Options) (ho : o.valid = true) {transfer : Date}
    (hd : transfer.Valid) (ca : CollectiveAgreement)
    (hl : ∀ e, ca.lastDay = some e → oneYearLastDay transfer ≤ e.toDays)
    (hr : ∀ r, ca.otherAppliesFrom = some r → oneYearLastDay transfer < r.toDays)
    (d : Date) (h1 : transfer ≤ d) (h2 : d.toDays ≤ oneYearLastDay transfer) :
    observedOn o transfer ca d = true := by
  have hA : ∀ a, ca.lastDay.map Date.toDays = some a → oneYearLastDay transfer ≤ a := by
    intro a ha
    cases hx : ca.lastDay with
    | none => simp [hx] at ha
    | some e =>
      simp only [hx, Option.map, Option.some.injEq] at ha
      subst ha
      exact hl e hx
  have hB : ∀ a, ca.otherAppliesFrom.map (fun r => r.toDays - 1) = some a →
      oneYearLastDay transfer ≤ a := by
    intro a ha
    cases hx : ca.otherAppliesFrom with
    | none => simp [hx] at ha
    | some r =>
      simp only [hx, Option.map, Option.some.injEq] at ha
      subst ha
      have := hr r hx
      omega
  have hC : ∀ a, o.agreementLimitMonths.map (limitLastDay transfer) = some a →
      oneYearLastDay transfer ≤ a := by
    intro a ha
    cases hx : o.agreementLimitMonths with
    | none => simp [hx] at ha
    | some m =>
      simp only [hx, Option.map, Option.some.injEq] at ha
      subst ha
      simp only [Options.valid, hx] at ho
      exact limit_at_least_one_year hd m (of_decide_eq_true ho)
  have hE := optMin_bound hA (optMin_bound hB hC)
  have h1' : decide (transfer ≤ d) = true := decide_eq_true h1
  simp only [observedOn, h1', Bool.true_and]
  cases hx : observanceLastDay o transfer ca with
  | none => rfl
  | some x =>
    have := hE x hx
    exact decide_eq_true (Nat.le_trans h2 this)

/-- Art. 3(3): with no national limit, an agreement that neither ends nor is replaced is
    observed indefinitely. -/
theorem observed_indefinitely (o : Options) (ho : o.agreementLimitMonths = none)
    (transfer d : Date) (h : transfer ≤ d) : observedOn o transfer {} d = true := by
  simp [observedOn, observanceLastDay, ho, optMin, h]

/-- Counterexample to "collective agreement terms survive at least one year": an agreement
    expiring three months after the transfer ends the duty then, whatever the Member State's
    option. -/
theorem agreement_can_end_within_year :
    ∃ (transfer d : Date) (ca : CollectiveAgreement),
      ({} : Options).valid = true ∧ transfer ≤ d ∧ d.toDays ≤ oneYearLastDay transfer ∧
        observedOn {} transfer ca d = false :=
  ⟨⟨2026, 1, 1⟩, ⟨2026, 6, 1⟩, { lastDay := some ⟨2026, 3, 31⟩ }, by decide⟩

/-- Art. 5(1): in liquidation proceedings, unless the Member State provides otherwise, the
    transferee need not observe the transferor's collective agreement at all. -/
theorem liquidation_no_agreement (o : Options) (t : Transfer) (i : Insolvency) (transfer : Date)
    (ca : CollectiveAgreement) (d : Date) (ho : o.applyInLiquidation = false)
    (hi : i.liquidation = true) : mustObserve o t i transfer ca d = false := by
  simp [mustObserve, arts3and4Apply, ho, hi]

/-! ## Theorems: dismissal (Art. 4) -/

/-- Art. 4(1): where Art. 4 applies, the transfer itself is never a valid ground for dismissal,
    by the transferor or the transferee. -/
theorem transfer_never_ground (o : Options) (t : Transfer) (i : Insolvency) (e : Employee)
    (p : Party) (h : art4_1Applies o t i e = true) :
    dismissalPrecluded o t i e p .transfer = true := by
  simp [dismissalPrecluded, h]

/-- Art. 4(1), from the facts: a transfer in scope, outside liquidation proceedings, of a
    covered employee in a protected category. -/
theorem transfer_never_ground' (o : Options) (t : Transfer) (i : Insolvency) (e : Employee)
    (p : Party) (ht : t.inScope = true) (hi : i.liquidation = false)
    (he : e.affected = true) (hc : e.unprotectedCategory = false) :
    dismissalPrecluded o t i e p .transfer = true := by
  simp [dismissalPrecluded, art4_1Applies, arts3and4Apply, ht, hi, he, hc]

/-- Art. 4(1): a dismissal by the transferor taking effect before the transfer is caught too;
    the protection does not depend on still being employed on the date of transfer. -/
theorem dismissal_before_transfer (o : Options) (t : Transfer) (i : Insolvency) (e : Employee)
    (p : Party) (r : Reason) (b : Bool) :
    dismissalPrecluded o t i { e with employedOnTransferDate := b } p r =
      dismissalPrecluded o t i e p r := rfl

/-- Art. 4(1): the dismissing party makes no difference. -/
theorem dismissal_party_irrelevant (o : Options) (t : Transfer) (i : Insolvency) (e : Employee)
    (r : Reason) : dismissalPrecluded o t i e .transferor r =
      dismissalPrecluded o t i e .transferee r := rfl

/-- Art. 4(1), second sentence: dismissals for economic, technical or organisational reasons
    entailing changes in the workforce are never precluded by the Directive. -/
theorem eto_not_precluded (o : Options) (t : Transfer) (i : Insolvency) (e : Employee)
    (p : Party) : dismissalPrecluded o t i e p .etoWorkforceChange = false := by
  simp [dismissalPrecluded]

/-- Counterexample to "the transfer is never a ground for dismissal" in general: in liquidation
    proceedings, unless the Member State provides otherwise, Art. 4 does not apply (Art. 5(1)). -/
theorem liquidation_dismissal_not_precluded (o : Options) (t : Transfer) (i : Insolvency)
    (e : Employee) (p : Party) (ho : o.applyInLiquidation = false)
    (hi : i.liquidation = true) : dismissalPrecluded o t i e p .transfer = false := by
  simp [dismissalPrecluded, art4_1Applies, arts3and4Apply, ho, hi]

/-- Art. 4(1), second subparagraph: the option removes the protection of excluded categories. -/
theorem excluded_category_not_protected (o : Options) (t : Transfer) (i : Insolvency)
    (e : Employee) (p : Party) (ho : o.excludeUnprotectedCategories = true)
    (he : e.unprotectedCategory = true) : dismissalPrecluded o t i e p .transfer = false := by
  simp [dismissalPrecluded, art4_1Applies, ho, he]

/-- Art. 4(2) is not affected by the Art. 4(1) option for unprotected categories. -/
theorem art4_2_unaffected_by_category_option (o : Options) (t : Transfer) (i : Insolvency)
    (e : Employee) (c : Termination) (b : Bool) :
    employerResponsible { o with excludeUnprotectedCategories := b } t i e c =
      employerResponsible o t i e c := rfl

/-! ## Theorems: insolvency (Art. 5) -/

/-- Art. 5(2)(a): without equivalent protection, the arrears option is not available. -/
theorem debts_need_equivalent_protection (o : Options) (i : Insolvency)
    (h : o.equivalentProtection = false) : debtsStay o i = false := by
  simp [debtsStay, h]

/-- Art. 5(2)(b) and (3): outside insolvency and crisis, no alteration is allowed. -/
theorem no_alteration_when_solvent (o : Options) (a : Alteration) :
    alterationAllowed o .solvent a = false := by
  simp [alterationAllowed, alterationsAvailable, Insolvency.solvent, Insolvency.supervised]

/-- Art. 5(3): the crisis option needs national provisions existing on 17 July 1998. -/
theorem crisis_needs_1998_rule (o : Options) (i : Insolvency) (a : Alteration)
    (hi : i.proceedings = false) (h : o.crisisRuleExisted1998 = false) :
    alterationAllowed o i a = false := by
  simp [alterationAllowed, alterationsAvailable, Insolvency.supervised, hi, h]

/-! ## Theorems: representation (Art. 6) -/

/-- Art. 6(1), fourth subparagraph: when the entity loses its autonomy, represented employees
    are never left without representation. -/
theorem represented_after_merger (o : Options) (t : Transfer) (i : Insolvency)
    (f : RepresentationFacts) (ht : t.inScope = true) (ha : f.preservesAutonomy = false)
    (hw : f.wereRepresented = true) : representation o t i f = .interim := by
  simp [representation, ht, ha, hw]

/-- Art. 6(1), first subparagraph: an autonomous entity keeps its representation when the
    conditions are met and no reconstitution takes place. -/
theorem autonomy_preserved (o : Options) (t : Transfer) (i : Insolvency)
    (f : RepresentationFacts) (ht : t.inScope = true) (ha : f.preservesAutonomy = true)
    (hr : f.reconstitutionConditionsMet = false) (hc : f.constitutionConditionsMet = true) :
    representation o t i f = .preserved := by
  simp [representation, ht, ha, hr, hc]

/-! ## Theorems: information and consultation (Art. 7) -/

/-- Art. 7(4): that a controlling undertaking took the decision or withheld the information is
    no excuse. -/
theorem controller_no_excuse (o : Options) (p : Party) (f : InfoFacts) (b c : Bool) :
    complies o p { f with decisionByController := b, controllerWithheldInformation := c } =
      complies o p f := rfl

/-- Art. 7(1), second subparagraph: information to the transferor's representatives given on or
    after the day of the transfer never complies. -/
theorem transferor_late (o : Options) (f : InfoFacts) (hd : dutyToRepresentatives o f = true)
    (ha : o.arbitrationBoardLimit = false) (hl : f.transferDate ≤ f.informedOn) :
    complies o .transferor f = false := by
  have hr : f.hasRepresentatives = true := by
    simp only [dutyToRepresentatives, Bool.and_eq_true] at hd
    exact hd.1.1
  have hlt : ¬ f.informedOn < f.transferDate := by
    show ¬ f.informedOn.toDays < f.transferDate.toDays
    have : f.transferDate.toDays ≤ f.informedOn.toDays := hl
    omega
  simp [complies, hr, hd, informationOk, deadline, ha, hlt]

/-- Art. 7(6) and (5): the fallback of direct information is not affected by the threshold
    option, which limits only Art. 7(1) to (3). -/
theorem fallback_ignores_threshold (o : Options) (p : Party) (f : InfoFacts) (b : Bool)
    (h : f.hasRepresentatives = false) :
    complies { o with collegiateThresholdLimit := b } p f = complies o p f := by
  simp [complies, h]

/-- Art. 7(6): employees without representatives through no fault of their own who are told
    nothing are not properly informed. -/
theorem fallback_needs_information (o : Options) (p : Party) (f : InfoFacts)
    (h : f.hasRepresentatives = false) (hn : f.noRepresentativesThroughNoFault = true)
    (hg : f.given = .nothing) : complies o p f = false := by
  simp [complies, h, hn, fallbackOk, hg, Information.complete, Information.nothing]

/-! ## Arts. 5(4), 8, 9, 11 and 14 -/

/-- Art. 5(4): proceedings misused to deprive employees of their rights do not count as the
    insolvency of Art. 5 (the Member State's preventive measures, read as their effect). -/
def Insolvency.effective (i : Insolvency) (misused : Bool) : Insolvency :=
  if misused then Insolvency.solvent else i

/-- Art. 5(4): a misused proceeding never removes the protection of Arts. 3 and 4. -/
theorem misuse_keeps_protection (o : Options) (i : Insolvency) :
    arts3and4Apply o (i.effective true) = true := by
  simp [Insolvency.effective, arts3and4Apply, Insolvency.liquidation, Insolvency.solvent]

/-- Art. 8: the Directive is a floor: national law, collective or social partner agreements may
    give employees more, never less. Levels of protection are compared as numbers. -/
def protectionApplied (directiveLevel nationalLevel : Nat) : Nat :=
  max directiveLevel nationalLevel

theorem art8_floor (d n : Nat) : d ≤ protectionApplied d n := Nat.le_max_left d n

/-- Art. 9: employees and their representatives who consider themselves wronged may pursue
    their claims by judicial process, possibly after recourse to other authorities. -/
def judicialRouteAvailable (claimant : String) (_afterOtherRecourse : Bool) : Bool :=
  claimant == "employee" || claimant == "representative"

/-- Art. 11: the Member State communicates its texts in the field to the Commission. -/
def art11Met (textsCommunicated : Bool) : Bool := textsCommunicated

/-- Art. 14: the Directive is addressed to the Member States. -/
def addressees : String := "Member States"

end EuLaw.Social.TransferOfUndertakings
