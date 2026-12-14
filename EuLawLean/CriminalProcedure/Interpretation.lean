import EuLawLean.Time.Calendar
import EuLawLean.CriminalProcedure.RightToInformation
import EuLawLean.CriminalProcedure.PresumptionOfInnocence

/-!
# Directive 2010/64/EU: the right to interpretation and translation in criminal proceedings

Source: Directive 2010/64/EU of the European Parliament and of the Council of 20 October 2010
on the right to interpretation and translation in criminal proceedings, OJ L 280, 26.10.2010,
p. 1, retrieved from CELLAR (<http://publications.europa.eu/resource/celex/32010L0064>), ELI
<http://data.europa.eu/eli/dir/2010/64/oj>.

## Legal status on 11 December 2026

In force. CELLAR records no amending act and no corrigendum: the text used is the original
(CELLAR version `32010L0064`, 12 articles). Ireland and the United Kingdom notified their wish to
take part under Art. 3 of Protocol No 21 (recital 35); Denmark does not take part and is not
bound (Protocol No 22, recital 36). The United Kingdom is no longer a Member State, so only
Denmark is outside (`boundBy`). The phase and step types are reused from
`RightToInformation` (Directive 2012/13, whose Art. 2 copies Art. 1(2) and (3) of this
Directive) and the Member State type from `PresumptionOfInnocence`.

## Checked figures and rules

* Art. 1: criminal proceedings and proceedings for the execution of a European arrest warrant
  (1(1)); from awareness of suspicion or accusation until the final determination, sentencing
  and appeal included (1(2)); minor offences sanctioned by a non-criminal authority: only the
  proceedings before the court on appeal (1(3)).
* Art. 2: interpretation without delay for persons who do not speak or understand the language,
  before investigative and judicial authorities, including police questioning, all court
  hearings and necessary interim hearings (2(1)); communication with legal counsel where
  necessary for fairness and in direct connection with questioning, a hearing, an appeal or
  another procedural application (2(2)); hearing or speech impediments (2(3)); a mechanism to
  ascertain the need (2(4)); challenge of a no-need decision and complaint about quality (2(5));
  remote interpretation unless physical presence is required for fairness (2(6)); EAW
  proceedings (2(7)); quality (2(8)).
* Art. 3: written translation within a reasonable period for persons who do not understand the
  language (3(1)); essential documents always include decisions depriving of liberty, charges or
  indictments, and judgments (3(2)); other documents decided case by case, on a reasoned request
  of the person or counsel (3(3)); irrelevant passages need not be translated (3(4)); challenge
  and complaint (3(5)); the European arrest warrant itself (3(6)); oral translation or summary
  only if it does not prejudice fairness (3(7)); waiver only after prior legal advice or
  otherwise full knowledge of the consequences, unequivocal and voluntary (3(8)); quality (3(9)).
* Art. 4: the Member State meets the costs of Arts. 2 and 3 irrespective of the outcome.
* Art. 5: concrete quality measures (5(1)), registers on a best-efforts basis (5(2)),
  confidentiality (5(3)).
* Art. 6: request to those responsible for training judges, prosecutors and judicial staff.
* Art. 7: recording of interpreted questioning or hearings, oral translations or summaries given
  before an authority, and waivers.
* Art. 8: non-regression (ECHR, Charter, international law, more protective national law).
* Arts. 9 to 12: transposition by 27 October 2013, Commission report by 27 October 2014, entry
  into force on the 20th day following publication (26 October 2010, so 15 November 2010),
  addressees.

## Assumptions

* "Without delay", "within a reasonable period", "necessary for fairness", "direct connection",
  "prejudice the fairness" and "quality sufficient" are open concepts: Booleans assessed by the
  national authority or court.
* Art. 2(1) covers persons who do not speak OR do not understand the language; Art. 3(1) only
  persons who do not understand it. Speech or hearing impediments (Art. 2(3)) are read as
  triggering interpretation even where the person knows the language.
* In EAW proceedings (Art. 1(1)) the Directive is read as applying while those proceedings are
  pending (`Phase.ongoing`); the minor-offence carve-out of Art. 1(3) concerns criminal
  proceedings only.
* Art. 3(6) is read as requiring a written translation of the warrant whenever the person does
  not understand the language in which it is drawn up or into which it was translated; the
  person is described by a single flag (`understandsWarrant`), which callers must set: it
  defaults to `true` (understood).
* Art. 4 covers only the costs "resulting from the application of Articles 2 and 3"; other
  costs of the proceedings follow national law (a caller-supplied rule, which may depend on
  the outcome).
* Art. 5(2) is a best-efforts duty ("shall endeavour"), so the absence of a register is not by
  itself a breach.
* Art. 8 is modelled as protection levels on a numeric scale: the applicable level is never
  below that of the more protective source.

Not modelled: Art. 1(4) (national law on counsel and access to documents is left untouched),
the national
procedures for challenges and complaints, and the case law of the Court of Justice (no judgment
was read for this module, so none is cited).
-/

namespace EuLaw.CriminalProcedure.Interpretation

open EuLaw.Time
open EuLaw.CriminalProcedure.RightToInformation (Phase Step)

/-! ## Art. 1: scope -/

/-- Kind of proceedings, Art. 1(1): criminal proceedings or proceedings for the execution of a
    European arrest warrant. -/
inductive Proceeding where
  /-- Art. 1(1): criminal proceedings. -/
  | criminal
  /-- Art. 1(1), Art. 2(7), Art. 3(6): execution of a European arrest warrant. -/
  | eaw
  deriving DecidableEq, Repr

/-- Art. 1(2) and (3): the Directive applies from awareness until the conclusion of the
    proceedings; for a minor offence sanctioned by a non-criminal authority only before the
    court on appeal. EAW proceedings are covered while pending (Art. 1(1)). -/
def inScope (proc : Proceeding) (p : Phase) (s : Step) : Bool :=
  match proc with
  | .criminal => RightToInformation.applies p s
  | .eaw => p == .ongoing

/-! ## Art. 2: right to interpretation -/

/-- The person's linguistic situation, Arts. 2(1), 2(3) and 3(1). -/
structure Person where
  /-- Art. 2(1): speaks the language of the proceedings. -/
  speaks : Bool
  /-- Arts. 2(1) and 3(1): understands the language of the proceedings. -/
  understands : Bool
  /-- Art. 2(3): has a hearing or speech impediment. -/
  impediment : Bool := false
  /-- Art. 3(6): understands the language of the European arrest warrant (as drawn up or as
      translated by the issuing State). -/
  understandsWarrant : Bool := true
  deriving DecidableEq, Repr

/-- Arts. 2(1) and 2(3): the person needs interpretation if they do not speak or do not
    understand the language of the proceedings, or have a hearing or speech impediment. -/
def needsInterpretation (p : Person) : Bool :=
  !p.speaks || !p.understands || p.impediment

/-- Art. 3(1): the person needs translation of documents if they do not understand the
    language of the proceedings. -/
def needsTranslation (p : Person) : Bool := !p.understands

/-- Occasion for interpretation, Arts. 2(1) and 2(2). -/
inductive Occasion where
  /-- Art. 2(1): police questioning. -/
  | policeQuestioning
  /-- Art. 2(1): any court hearing. -/
  | courtHearing
  /-- Art. 2(1): a necessary interim hearing. -/
  | interimHearing
  /-- Art. 2(1): any other step before an investigative or judicial authority. -/
  | otherBeforeAuthority
  /-- Art. 2(2): communication between the person and legal counsel. -/
  | counselCommunication
  deriving DecidableEq, Repr

/-- Art. 2(2): conditions for interpretation of communication with legal counsel. -/
structure CounselContext where
  /-- Art. 2(2): interpretation is necessary to safeguard the fairness of the proceedings. -/
  necessaryForFairness : Bool := false
  /-- Art. 2(2): the communication is in direct connection with questioning, a hearing, the
      lodging of an appeal or another procedural application. -/
  directConnection : Bool := false
  deriving DecidableEq, Repr

/-- Arts. 2(1) to 2(3): whether interpretation is required on a given occasion. Before an
    authority it follows the need; for communication with counsel the two conditions of
    Art. 2(2) must also hold. -/
def interpretationRequired (p : Person) (o : Occasion) (c : CounselContext) : Bool :=
  match o with
  | .counselCommunication => needsInterpretation p && c.necessaryForFairness && c.directConnection
  | _ => needsInterpretation p

/-- Arts. 1 and 2(7): interpretation is due if the case is in scope and Art. 2 requires it; in
    EAW proceedings the executing State provides it under the same rules. -/
def interpretationDue (proc : Proceeding) (ph : Phase) (s : Step) (p : Person) (o : Occasion)
    (c : CounselContext) : Bool :=
  inScope proc ph s && interpretationRequired p o c

/-- Arts. 2(8) and 3(9): quality sufficient to safeguard fairness, in particular knowledge of
    the case and the ability to exercise the rights of the defence. -/
structure Quality where
  /-- Arts. 2(8), 3(9): the person has knowledge of the case against them. -/
  knowledgeOfCase : Bool
  /-- Arts. 2(8), 3(9): the person is able to exercise the right of defence. -/
  canDefend : Bool
  deriving DecidableEq, Repr

/-- Arts. 2(8) and 3(9): the quality test. -/
def Quality.sufficient (q : Quality) : Bool := q.knowledgeOfCase && q.canDefend

/-- Interpretation as actually provided on an occasion, Art. 2. -/
structure InterpretationGiven where
  /-- Art. 2(1): interpretation was provided. -/
  provided : Bool
  /-- Art. 2(1): it was provided without delay. -/
  withoutDelay : Bool
  /-- Art. 2(8): its quality. -/
  quality : Quality
  deriving DecidableEq, Repr

/-- Arts. 2(1), 2(2) and 2(8): compliance on one occasion. Nothing is owed when interpretation
    is not due; otherwise it must be provided, without delay, with sufficient quality. -/
def interpretationCompliant (due : Bool) (g : InterpretationGiven) : Bool :=
  !due || (g.provided && g.withoutDelay && g.quality.sufficient)

/-- Art. 2(6): remote interpretation (videoconference, telephone, Internet) may be used where
    appropriate, unless physical presence is required to safeguard fairness. -/
def remoteAllowed (appropriate physicalPresenceRequired : Bool) : Bool :=
  appropriate && !physicalPresenceRequired

/-- Remedies of Arts. 2(5) and 3(5). -/
inductive Remedy where
  /-- Arts. 2(5), 3(5): challenge a decision that there is no need. -/
  | challengeNoNeed
  /-- Arts. 2(5), 3(5): complain that the quality is insufficient. -/
  | complainQuality
  deriving DecidableEq, Repr

/-- Arts. 2(5) and 3(5): the remedy available depends on whether interpretation or translation
    was refused as unnecessary or was provided. -/
def remedyAvailable (provided : Bool) : Remedy :=
  if provided then .complainQuality else .challengeNoNeed

/-- Art. 2(4): the national framework must include a procedure or mechanism to ascertain
    whether the person speaks and understands the language and needs an interpreter; Arts. 2(5)
    and 3(5) require the challenge and complaint procedures. -/
structure Framework where
  /-- Art. 2(4): ascertainment mechanism in place. -/
  ascertainmentMechanism : Bool
  /-- Arts. 2(5), 3(5): challenge of no-need decisions possible. -/
  challengePossible : Bool
  /-- Arts. 2(5), 3(5): complaints about quality possible. -/
  complaintPossible : Bool
  deriving DecidableEq, Repr

/-- Arts. 2(4), 2(5) and 3(5): the framework is complete. -/
def Framework.complete (f : Framework) : Bool :=
  f.ascertainmentMechanism && f.challengePossible && f.complaintPossible

/-! ## Art. 3: translation of essential documents -/

/-- Document in the proceedings, Arts. 3(2), 3(3) and 3(6). -/
inductive Document where
  /-- Art. 3(2): a decision depriving the person of liberty. -/
  | decisionDepriving
  /-- Art. 3(2): a charge or indictment. -/
  | chargeOrIndictment
  /-- Art. 3(2): a judgment. -/
  | judgment
  /-- Art. 3(6): the European arrest warrant. -/
  | arrestWarrant
  /-- Art. 3(3): any other document, identified by a number. -/
  | other (id : Nat)
  deriving DecidableEq, Repr

/-- Art. 3(2): the three categories that are always essential. -/
def art32Documents : List Document := [.decisionDepriving, .chargeOrIndictment, .judgment]

/-- Arts. 3(2) and 3(3): a document is essential if it is in the Art. 3(2) list, or if the
    competent authority decided it is (`decided`). The authority cannot remove the Art. 3(2)
    categories. -/
def isEssential (decided : Document → Bool) (d : Document) : Bool :=
  match d with
  | .decisionDepriving | .chargeOrIndictment | .judgment => true
  | _ => decided d

/-- Art. 3(3): who may submit a reasoned request that a document is essential. -/
inductive Requester where
  /-- Art. 3(3): the suspected or accused person. -/
  | person
  /-- Art. 3(3): legal counsel. -/
  | counsel
  /-- Anyone else (not mentioned in Art. 3(3)). -/
  | thirdParty
  deriving DecidableEq, Repr

/-- Art. 3(3): a request is within the Article if it comes from the person or counsel and is
    reasoned. The decision stays with the authority. -/
def validRequest (r : Requester) (reasoned : Bool) : Bool :=
  r != .thirdParty && reasoned

/-- Arts. 3(1), 3(2), 3(3) and 3(6): written translation of the document is required. In
    criminal proceedings: a person who does not understand the language and an essential
    document; in EAW proceedings: the warrant, for a person who does not understand its
    language. -/
def translationRequired (proc : Proceeding) (p : Person) (decided : Document → Bool)
    (d : Document) : Bool :=
  match proc with
  | .criminal => needsTranslation p && isEssential decided d
  | .eaw => d == .arrestWarrant && !p.understandsWarrant

/-- Arts. 1 and 3: translation is due if the case is in scope and Art. 3 requires it. -/
def translationDue (proc : Proceeding) (ph : Phase) (s : Step) (p : Person)
    (decided : Document → Bool) (d : Document) : Bool :=
  inScope proc ph s && translationRequired proc p decided d

/-- Art. 3(4): only the passages relevant to knowledge of the case must be translated. -/
def passageRequired (relevant : Bool) : Bool := relevant

/-- Form of translation, Arts. 3(1) and 3(7). -/
inductive Form where
  /-- Art. 3(1): written translation. -/
  | written
  /-- Art. 3(7): oral translation. -/
  | oralTranslation
  /-- Art. 3(7): oral summary. -/
  | oralSummary
  deriving DecidableEq, Repr

/-- Art. 3(7): an oral translation or summary may replace the written one (also under
    Art. 3(6)) only if it does not prejudice the fairness of the proceedings. -/
def formAcceptable (f : Form) (prejudicesFairness : Bool) : Bool :=
  f == .written || !prejudicesFairness

/-- Art. 3(8): a waiver of the right to translation. -/
structure Waiver where
  /-- Art. 3(8): prior legal advice received. -/
  priorLegalAdvice : Bool
  /-- Art. 3(8): full knowledge of the consequences otherwise obtained. -/
  fullKnowledgeOtherwise : Bool
  /-- Art. 3(8): the waiver was unequivocal. -/
  unequivocal : Bool
  /-- Art. 3(8): the waiver was given voluntarily. -/
  voluntary : Bool
  deriving DecidableEq, Repr

/-- Art. 3(8): validity of the waiver. -/
def Waiver.valid (w : Waiver) : Bool :=
  (w.priorLegalAdvice || w.fullKnowledgeOtherwise) && w.unequivocal && w.voluntary

/-- Translation as actually provided for one document, Art. 3. -/
structure TranslationGiven where
  /-- Art. 3(1): a translation was provided. -/
  provided : Bool
  /-- Arts. 3(1), 3(7): its form. -/
  form : Form := .written
  /-- Art. 3(7): an oral form prejudiced the fairness of the proceedings. -/
  prejudicesFairness : Bool := false
  /-- Art. 3(1): provided within a reasonable period. -/
  reasonableTime : Bool
  /-- Art. 3(9): its quality. -/
  quality : Quality
  /-- Art. 3(8): any waiver. -/
  waiver : Option Waiver := none
  deriving DecidableEq, Repr

/-- Arts. 3(1), 3(7), 3(8) and 3(9): compliance for one document. Nothing is owed if not
    required or validly waived; otherwise a translation in an acceptable form, in time and of
    sufficient quality. -/
def translationCompliant (required : Bool) (g : TranslationGiven) : Bool :=
  !required || (match g.waiver with | some w => w.valid | none => false) ||
    (g.provided && formAcceptable g.form g.prejudicesFairness && g.reasonableTime &&
      g.quality.sufficient)

/-! ## Art. 4: costs -/

/-- Outcome of the proceedings, Art. 4. -/
inductive Outcome where
  /-- Acquittal. -/
  | acquitted
  /-- Conviction. -/
  | convicted
  /-- Discontinuance. -/
  | discontinued
  deriving DecidableEq, Repr

/-- Source of a cost item, Art. 4. -/
inductive CostSource where
  /-- Art. 4: interpretation under Art. 2. -/
  | art2Interpretation
  /-- Art. 4: translation under Art. 3. -/
  | art3Translation
  /-- Other costs of the proceedings, governed by national law. -/
  | national
  deriving DecidableEq, Repr

/-- A cost item in cents, Art. 4. -/
structure CostItem where
  /-- Art. 4: the source of the cost. -/
  source : CostSource
  /-- Amount in cents. -/
  amountCents : Nat
  deriving DecidableEq, Repr

/-- Art. 4: the amount charged to the person. Costs of Arts. 2 and 3 are met by the Member
    State; other costs are charged if the national rule `recoverable` allows it for the
    outcome. -/
def personCharge (recoverable : Outcome → Bool) (o : Outcome) : List CostItem → Nat
  | [] => 0
  | i :: is =>
    (if i.source == .national && recoverable o then i.amountCents else 0) +
      personCharge recoverable o is

/-! ## Art. 5: quality; Art. 6: training -/

/-- Arts. 5 and 6: the Member State's institutional measures. -/
structure Measures where
  /-- Art. 5(1): concrete measures to ensure quality. -/
  qualityMeasures : Bool
  /-- Art. 5(2): a register of independent qualified translators and interpreters
      (best efforts). -/
  register : Bool := false
  /-- Art. 5(3): interpreters and translators are bound to confidentiality. -/
  confidentiality : Bool
  /-- Art. 6: those responsible for training judges, prosecutors and judicial staff were
      requested to pay attention to interpreted communication. -/
  trainingRequest : Bool
  deriving DecidableEq, Repr

/-- Arts. 5 and 6: compliance. The register of Art. 5(2) is a best-efforts duty and is not
    required. -/
def measuresCompliant (m : Measures) : Bool :=
  m.qualityMeasures && m.confidentiality && m.trainingRequest

/-! ## Art. 7: record-keeping -/

/-- Event in the proceedings, Art. 7. -/
inductive Event where
  /-- Art. 7: questioning or hearing with an interpreter under Art. 2. -/
  | interpretedHearing
  /-- Art. 7: oral translation or summary given before an authority under Art. 3(7). -/
  | oralTranslationBeforeAuthority
  /-- Art. 7: waiver of translation under Art. 3(8). -/
  | waiver
  /-- Any other event (not covered by Art. 7). -/
  | other
  deriving DecidableEq, Repr

/-- Art. 7: events that must be noted. -/
def mustRecord (e : Event) : Bool := e != .other

/-- Art. 7: every event that must be noted is in the record. -/
def recordComplete (events recorded : List Event) : Bool :=
  events.all (fun e => !mustRecord e || recorded.contains e)

/-! ## Art. 8: non-regression -/

/-- Art. 8: the applicable level of protection is the higher of the Directive's and that of the
    more protective source (ECHR, Charter, international law, national law). -/
def protectionLevel (directive otherSource : Nat) : Nat := max directive otherSource

/-! ## Arts. 9 to 12: dates and addressees -/

/-- Art. 11: publication in the Official Journal, OJ L 280, 26 October 2010. -/
def publication : Date := ⟨2010, 10, 26⟩

/-- Art. 11: entry into force on the 20th day following publication. -/
def entryIntoForce : Date := publication.addDays 20

/-- Art. 9(1): transposition deadline, 27 October 2013. -/
def transpositionDeadline : Date := ⟨2013, 10, 27⟩

/-- Art. 10: Commission report, 27 October 2014. -/
def reportDeadline : Date := ⟨2014, 10, 27⟩

/-- Art. 9(1): national measures are on time if in force by 27 October 2013 (included). -/
def transposedInTime (d : Date) : Bool := decide (d ≤ transpositionDeadline)

/-- Art. 12 and recitals 35 and 36: the Directive binds every Member State except Denmark
    (Protocol No 22); Ireland opted in under Protocol No 21. -/
def boundBy (s : PresumptionOfInnocence.State) : Bool := s != .denmark

/-! ## Theorems -/

/-- Art. 4: costs of interpretation and translation are never charged to the person, whatever
    the outcome and whatever the national rule on other costs. -/
theorem costs_never_charged (rec : Outcome → Bool) (o : Outcome) :
    ∀ items : List CostItem, (∀ i ∈ items, i.source ≠ .national) →
      personCharge rec o items = 0
  | [], _ => rfl
  | i :: is, h => by
    have hi : i.source ≠ .national := h i (by simp)
    have ht := costs_never_charged rec o is (fun j hj => h j (by simp [hj]))
    simp [personCharge, hi, ht]

/-- Art. 4: for Art. 2 and 3 costs the outcome is irrelevant (acquittal and conviction give the
    same charge). -/
theorem costs_outcome_irrelevant (rec : Outcome → Bool) (o o' : Outcome) (items : List CostItem)
    (h : ∀ i ∈ items, i.source ≠ .national) :
    personCharge rec o items = personCharge rec o' items := by
  rw [costs_never_charged rec o items h, costs_never_charged rec o' items h]

/-- Art. 3(2): the three categories are essential whatever the authority decides under
    Art. 3(3). -/
theorem art32_always_essential (decided : Document → Bool) (d : Document)
    (h : d ∈ art32Documents) : isEssential decided d = true := by
  simp [art32Documents] at h
  rcases h with rfl | rfl | rfl <;> rfl

/-- Arts. 3(1) and 3(2): Art. 3 requires, for a person who does not understand the language, a
    translation of the three categories in criminal proceedings, whatever the Art. 3(3)
    decision (subject to the scope of Art. 1, see `art32_translation_due`). -/
theorem art32_always_translated (p : Person) (decided : Document → Bool) (d : Document)
    (hp : p.understands = false) (h : d ∈ art32Documents) :
    translationRequired .criminal p decided d = true := by
  simp [translationRequired, needsTranslation, hp, art32_always_essential decided d h]

/-- Arts. 1(2), 3(1) and 3(2): in ordinary proceedings between awareness and conclusion, the
    three categories are always due in translation for a person who does not understand. -/
theorem art32_translation_due (p : Person) (decided : Document → Bool) (d : Document)
    (hp : p.understands = false) (h : d ∈ art32Documents) :
    translationDue .criminal .ongoing .ordinary p decided d = true := by
  simp [translationDue, inScope, RightToInformation.applies,
    art32_always_translated p decided d hp h]

/-- Art. 1(3): no translation is due for the sanction of a non-criminal authority. -/
theorem authority_sanction_no_translation (ph : Phase) (p : Person) (decided : Document → Bool)
    (d : Document) : translationDue .criminal ph .authoritySanction p decided d = false := by
  simp [translationDue, inScope, RightToInformation.applies]

/-- Art. 3(8): a valid waiver requires prior legal advice or otherwise full knowledge of the
    consequences, and must be unequivocal and voluntary. -/
theorem waiver_requirements (w : Waiver) (h : w.valid = true) :
    (w.priorLegalAdvice = true ∨ w.fullKnowledgeOtherwise = true) ∧ w.unequivocal = true ∧
      w.voluntary = true := by
  simp only [Waiver.valid, Bool.and_eq_true, Bool.or_eq_true] at h
  exact ⟨h.1.1, h.1.2, h.2⟩

/-- Art. 3(8): a waiver without either legal advice or full knowledge is invalid. -/
theorem waiver_uninformed_invalid (w : Waiver) (h1 : w.priorLegalAdvice = false)
    (h2 : w.fullKnowledgeOtherwise = false) : w.valid = false := by
  simp [Waiver.valid, h1, h2]

/-- Art. 3(8), counterexample: legal advice is not strictly necessary, since full knowledge
    obtained otherwise suffices. -/
theorem waiver_without_advice :
    ∃ w : Waiver, w.valid = true ∧ w.priorLegalAdvice = false :=
  ⟨⟨false, true, true, true⟩, rfl, rfl⟩

/-- Arts. 2(1), 2(3) and 3(1), counterexample: interpretation does not imply translation. A
    person who understands the language but cannot speak it needs an interpreter, not a
    translation of documents. -/
theorem interpretation_without_translation :
    ∃ p : Person, needsInterpretation p = true ∧ needsTranslation p = false :=
  ⟨{ speaks := false, understands := true }, rfl, rfl⟩

/-- Arts. 2(1) and 3(1): whoever needs translation also needs interpretation. -/
theorem translation_implies_interpretation (p : Person) (h : needsTranslation p = true) :
    needsInterpretation p = true := by
  simp only [needsTranslation, needsInterpretation] at *
  cases p.speaks <;> cases p.impediment <;> simp_all

/-- Art. 2(2): interpretation with counsel is never required beyond the Art. 2(1) need. -/
theorem counsel_le_authority (p : Person) (c : CounselContext)
    (h : interpretationRequired p .counselCommunication c = true) :
    interpretationRequired p .policeQuestioning c = true := by
  simp only [interpretationRequired, Bool.and_eq_true] at *
  exact h.1.1

/-- Art. 1(3): the sanction by a non-criminal authority is outside the Directive, so no
    interpretation is due there. -/
theorem authority_sanction_outside (ph : Phase) (p : Person) (o : Occasion) (c : CounselContext) :
    interpretationDue .criminal ph .authoritySanction p o c = false := by
  simp [interpretationDue, inScope, RightToInformation.applies]

/-- Art. 3(7): a written translation is always an acceptable form. -/
theorem written_always_acceptable (pf : Bool) : formAcceptable .written pf = true := by
  simp [formAcceptable]

/-- Art. 3(7): an oral form that prejudices fairness is never acceptable. -/
theorem oral_prejudicial_rejected (f : Form) (hf : f ≠ .written) :
    formAcceptable f true = false := by
  simp [formAcceptable, hf]

/-- Art. 5(2): the absence of a register does not by itself breach the Directive. -/
theorem register_not_required (m : Measures) :
    measuresCompliant { m with register := false } = measuresCompliant m := rfl

/-- Art. 8: the applicable level never falls below either source. -/
theorem non_regression (a b : Nat) : a ≤ protectionLevel a b ∧ b ≤ protectionLevel a b :=
  ⟨Nat.le_max_left a b, Nat.le_max_right a b⟩

/-- Art. 11: entry into force on 15 November 2010. -/
theorem entryIntoForce_eq : entryIntoForce = ⟨2010, 11, 15⟩ := by decide

/-- Arts. 9 to 11: entry into force precedes the transposition deadline, which precedes the
    report. -/
theorem dates_in_order : entryIntoForce < transpositionDeadline ∧
    transpositionDeadline < reportDeadline := by decide

/-- Art. 12 and recital 36: Denmark is not bound, Ireland is. -/
theorem denmark_out_ireland_in : boundBy .denmark = false ∧ boundBy .ireland = true := by decide

/-- Non-vacuity witness for Arts. 2 and 3: a person in scope who is owed interpretation and a
    translation of the judgment, and a compliant provision of both. -/
def witnessPerson : Person := { speaks := false, understands := false }

/-- Non-vacuity witness, Arts. 2(8) and 3(9): sufficient quality. -/
def witnessQuality : Quality := ⟨true, true⟩

/-- Non-vacuity witness, Arts. 3(1) and 3(9): a written translation in time, of sufficient
    quality. -/
def witnessTranslation : TranslationGiven :=
  { provided := true, reasonableTime := true, quality := witnessQuality }

/-- Non-vacuity witness for Arts. 2 and 3: due, provided and compliant. -/
theorem witness_compliant :
    interpretationDue .criminal .ongoing .ordinary witnessPerson .courtHearing {} = true ∧
    interpretationCompliant true ⟨true, true, witnessQuality⟩ = true ∧
    translationRequired .criminal witnessPerson (fun _ => false) .judgment = true ∧
    translationCompliant true witnessTranslation = true := by decide

/-! ## Transposition completed (Art. 9(2), (3)) and the register once established (Art. 5(2)) -/

/-- Art. 9(2), (3): the text of the measures is transmitted to the Commission and the measures
    refer to the Directive. With Art. 9(1), transposition is in order when all three hold. -/
def transpositionComplete (inForceBy : Date) (transmitted referenceMade : Bool) : Bool :=
  decide (inForceBy ≤ ⟨2013, 10, 27⟩) && transmitted && referenceMade

theorem untransmitted_incomplete (d : Date) (r : Bool) :
    transpositionComplete d false r = false := by simp [transpositionComplete]

/-- Art. 5(2), second sentence: once a register is established, it is made available, where
    appropriate, to legal counsel and relevant authorities. -/
def registerAvailable (established appropriate madeAvailable : Bool) : Bool :=
  !established || !appropriate || madeAvailable

end EuLaw.CriminalProcedure.Interpretation
