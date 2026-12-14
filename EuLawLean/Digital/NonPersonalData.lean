import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.InternalMarket.TechnicalRegulations
import EuLawLean.GDPR.LawfulBasis

/-!
# Regulation (EU) 2018/1807 on a framework for the free flow of non-personal data in the EU

Source: Regulation (EU) 2018/1807 of the European Parliament and of the Council of
14 November 2018, OJ L 303, 28.11.2018, p. 59, ELI <http://data.europa.eu/eli/reg/2018/1807/oj>,
<https://eur-lex.europa.eu/legal-content/EN/TXT/HTML/?uri=CELEX:32018R1807>, text retrieved from
CELLAR on 11 December 2026.

## Version used and amendments checked

Version used: the original text `32018R1807`. CELLAR records no amending act and no corrigendum,
so Arts. 1 to 9 are all in force as adopted. In particular, the Data Act (Regulation (EU)
2023/2854, `EuLaw.Digital.DataAct`) is not recorded by CELLAR as amending this Regulation: its
binding switching rules (Chapter VI) sit beside the voluntary codes of conduct of Art. 6, which
they do not replace or amend. CELLAR links no judgment of the Court of Justice to the Regulation;
none is cited. Pending proposals were not checked against their text; none is modelled. The
Commission guidance of Art. 8(3) and the evaluation report of Art. 8(1) were not read.

## Relation to other modules

* `EuLaw.Institutions.OfficialJournal.entryIntoForce` gives entry into force (Art. 9, twentieth
  day after publication).
* `EuLaw.Time.Reg1182_71.periodEnd` computes the six-month examination period of Art. 4(3) and
  the 180-day period of Art. 5(4).
* `EuLaw.InternalMarket.TechnicalRegulations` (Directive 2015/1535): Art. 4(2) requires draft
  acts on data localisation to be communicated under its Arts. 5, 6 and 7; its standstill is
  reused for such drafts (see Assumptions).
* `EuLaw.GDPR.LawfulBasis.MemberState` lists the Member States designating single points of
  contact (Art. 7(1)).

## Corrections to the brief

* Art. 7(4) sets no number of days for the reply to a request for assistance: the requested
  authority answers "without undue delay and within a timeframe proportionate to the urgency of
  the request" (`assistanceReplyDays = none`).
* Art. 6(3) has two dates: codes of conduct to be developed by 29 November 2019 and effectively
  implemented by 29 May 2020; both are addressed to the Commission ("shall encourage").
* Art. 2(2) does not say in terms that the GDPR applies to the whole mixed data set; it says
  that this Regulation applies to the non-personal part and, where the two parts are
  inextricably linked, "shall not prejudice the application" of the GDPR (see Assumptions).
* Art. 8(3) adds a date: Commission guidance on the interaction with the GDPR by 29 May 2019.

## Checked figures and rules

* Art. 1: subject matter (localisation requirements, availability to competent authorities,
  porting for professional users).
* Art. 2(1): electronic data other than personal data processed in the Union, (a) provided as a
  service to users residing or established in the Union, wherever the provider is established,
  or (b) carried out by a person residing or established in the Union for its own needs.
* Art. 2(2): mixed data sets; Art. 2(3): activities outside the scope of Union law, and the
  internal organisation of Member States (allocation among public authorities and bodies
  governed by public law of processing without contractual remuneration of private parties).
* Art. 3(1), (3), (5), (6), (8): data, draft act, data localisation requirement (laws,
  regulations, administrative provisions or general and consistent administrative practices,
  including public procurement, which impose processing in a specific Member State or hinder
  processing in another), competent authority, professional user.
* Art. 4(1): localisation requirements prohibited unless justified on grounds of public
  security in compliance with proportionality; without prejudice to Art. 4(3) and to
  requirements laid down on the basis of existing Union law.
* Art. 4(2): drafts introducing or changing a localisation requirement are communicated
  immediately under Arts. 5 to 7 of Directive 2015/1535.
* Art. 4(3): existing requirements in acts of a general nature not complying with Art. 4(1)
  repealed by 30 May 2021; those maintained communicated by the same date with a justification;
  the Commission examines them within six months of receipt.
* Art. 4(4), (5): publication via a national single information point or a central information
  point under another Union act.
* Art. 5(1): access may not be refused because the data are processed in another Member State.
  Art. 5(2): assistance may be requested where access was not obtained and no specific
  cooperation mechanism exists. Art. 5(4): interim measures in case of abuse of rights;
  re-localisation lasting more than 180 days is communicated to the Commission within the
  180-day period.
* Art. 6(1)(a) to (d): four aspects of the codes of conduct; Art. 6(1)(b): processes, technical
  requirements, timeframes and charges. Art. 6(3): 29 November 2019 and 29 May 2020.
* Art. 7(1) to (5): single points of contact; a duly justified request with written reasons and
  legal bases; two possible replies; use only for the matter requested.
* Art. 8(1): evaluation report by 29 November 2022; Art. 8(3): guidance by 29 May 2019.
* Art. 9: entry into force on the twentieth day after publication (18 December 2018);
  application six months after publication (28 May 2019).

## Assumptions

* Classification findings (personal or not, public security, proportionality, abuse of rights,
  urgency) are Boolean inputs; the model checks how the Regulation combines them.
* Recital 9: anonymised data that technological developments make it possible to turn into
  personal data are treated as personal data (`Record.personal`).
* Art. 2(2): where personal and non-personal data are inextricably linked, the GDPR is read as
  governing the whole data set, this Regulation applying only so far as it does not prejudice
  the GDPR (`DataSet.gdprPrevails`).
* Art. 4(1), second subparagraph, "without prejudice to paragraph 3": an existing requirement
  laid down in an act of a general nature (in force when the Regulation applied, 28 May 2019)
  is not caught by the prohibition up to and including 30 May 2021; requirements resulting from
  administrative practice or other provisions get no such period.
* Art. 2(3), second subparagraph: national rules allocating processing among public authorities
  and bodies governed by public law without contractual remuneration of private parties are not
  affected by the prohibition (`internalAllocation`).
* Art. 4(2): the draft is treated, for the standstill of Directive 2015/1535, as a rule on
  Information Society services (data processing services provided at a distance); three months,
  four on a detailed opinion.
* Art. 4(3): the Commission's six-month period and the 180-day period of Art. 5(4) are counted
  under Regulation 1182/71 (Art. 3(4) extension to the next working day included).
* Art. 7(4): "does not consider that the conditions ... have been met" is read objectively:
  the data are communicated exactly when the conditions of Arts. 5(2) and 7(2) are met.

Art. 5(3), the optional penalties and the Commission's examination of Art. 5(4), Art. 6(2),
Art. 7(3) and (6) and Art. 8(2) are modelled as simple checks at the end of the file.
-/

namespace EuLaw.Digital.NonPersonalData

open EuLaw.Time EuLaw.Time.Reg1182_71
open EuLaw.GDPR.LawfulBasis (MemberState)

/-! ## Timeline (Arts. 4(3), 6(3), 8, 9) -/

/-- Art. 9: publication in the Official Journal, OJ L 303, 28.11.2018. -/
def publication : Date := ⟨2018, 11, 28⟩

/-- Art. 9, first paragraph: entry into force on the twentieth day following publication. -/
def entryIntoForce : Date := EuLaw.Institutions.OfficialJournal.entryIntoForce publication none

/-- Art. 9, second paragraph: the Regulation applies six months after its publication. -/
def applicationDate : Date := publication.addMonths 6

/-- Art. 9: the Regulation applies on `d`. -/
def applies (d : Date) : Bool := decide (applicationDate ≤ d)

/-- Art. 8(3): Commission guidance on the interaction with Regulation (EU) 2016/679. -/
def guidanceDue : Date := ⟨2019, 5, 29⟩

/-- Art. 6(3): codes of conduct to be developed by this date. -/
def codesDevelopedBy : Date := ⟨2019, 11, 29⟩

/-- Art. 6(3): codes of conduct to be effectively implemented by this date. -/
def codesImplementedBy : Date := ⟨2020, 5, 29⟩

/-- Art. 4(3): deadline for repealing, or communicating, existing localisation requirements. -/
def repealDeadline : Date := ⟨2021, 5, 30⟩

/-- Art. 8(1): deadline for the Commission's evaluation report. -/
def evaluationDue : Date := ⟨2022, 11, 29⟩

/-- Art. 9: entry into force on 18 December 2018. -/
theorem entryIntoForce_eq : entryIntoForce = ⟨2018, 12, 18⟩ := by decide

/-- Art. 9: application from 28 May 2019. -/
theorem applicationDate_eq : applicationDate = ⟨2019, 5, 28⟩ := by decide

/-- Arts. 4(3), 6(3), 8 and 9: the dates are in chronological order. -/
theorem timeline_ordered :
    publication < entryIntoForce ∧ entryIntoForce < applicationDate ∧
    applicationDate < guidanceDue ∧ guidanceDue < codesDevelopedBy ∧
    codesDevelopedBy < codesImplementedBy ∧ codesImplementedBy < repealDeadline ∧
    repealDeadline < evaluationDue := by decide

/-! ## Scope (Arts. 2 and 3(1)) -/

/-- Art. 3(1) and recital 9: a record of data. -/
structure Record where
  /-- Art. 4(1) GDPR: the record relates to an identified or identifiable natural person. -/
  relatesToIdentifiablePerson : Bool
  /-- Recital 9: the record has been anonymised. -/
  anonymised : Bool := false
  /-- Recital 9: technological developments make it possible to turn it back into personal
      data. -/
  reidentifiable : Bool := false
  deriving DecidableEq, Repr

/-- Art. 3(1) with recital 9: the record is personal data; anonymised data are personal again
    when they can be re-identified. -/
def Record.personal (r : Record) : Bool :=
  if r.anonymised then r.reidentifiable else r.relatesToIdentifiablePerson

/-- Art. 2(2): the composition of a data set. -/
structure DataSet where
  /-- The data set contains personal data. -/
  personal : Bool
  /-- The data set contains data other than personal data (Art. 3(1)). -/
  nonPersonal : Bool
  /-- Art. 2(2), second sentence: the personal and non-personal data are inextricably
      linked. -/
  inextricablyLinked : Bool := false
  deriving DecidableEq, Repr

/-- Art. 2(1)(a) and (b): the two ways processing comes within the Regulation. -/
inductive Mode where
  /-- Art. 2(1)(a): provided as a service; the flag says whether the users reside or are
      established in the Union (wherever the provider is established). -/
  | asService (usersInUnion : Bool)
  /-- Art. 2(1)(b): carried out for its own needs; the flag says whether the person resides or
      is established in the Union. -/
  | ownNeeds (personInUnion : Bool)
  deriving DecidableEq, Repr

/-- Art. 2(1)(a), (b): the Union connection required for each mode. -/
def Mode.connected : Mode → Bool
  | .asService u => u
  | .ownNeeds p => p

/-- Art. 2: a processing operation. -/
structure Processing where
  /-- Art. 2(2): the data processed. -/
  data : DataSet
  /-- Art. 2(1) and 3(2): the data are electronic. -/
  electronic : Bool := true
  /-- Art. 2(1): the processing takes place in the Union. -/
  inUnion : Bool := true
  /-- Art. 2(1)(a), (b). -/
  mode : Mode
  /-- Art. 2(3), first subparagraph: the activity falls within the scope of Union law. -/
  withinUnionLaw : Bool := true
  deriving DecidableEq, Repr

/-- Art. 2(1) to (3): the Regulation applies (to the non-personal part of the data set). -/
def Processing.inScope (p : Processing) : Bool :=
  p.data.nonPersonal && p.electronic && p.inUnion && p.mode.connected && p.withinUnionLaw

/-- Art. 2(2), second sentence: the GDPR governs the whole data set (see Assumptions). -/
def DataSet.gdprPrevails (d : DataSet) : Bool :=
  d.personal && d.nonPersonal && d.inextricablyLinked

/-- Art. 2(2), first sentence: the Regulation applies to the non-personal part alone, without
    the GDPR prevailing over it. -/
def Processing.nonPersonalPartOnly (p : Processing) : Bool :=
  p.inScope && !p.data.gdprPrevails

/-- Art. 2(1): processing of personal data alone is outside the Regulation. -/
theorem personal_only_out_of_scope (p : Processing) (h : p.data.nonPersonal = false) :
    p.inScope = false := by
  unfold Processing.inScope; rw [h]; rfl

/-- Art. 2(1)(a): a service provider outside the Union is covered when its users are in the
    Union. -/
theorem service_provider_location_irrelevant (d : DataSet) (h : d.nonPersonal = true) :
    ({ data := d, mode := .asService true } : Processing).inScope = true := by
  simp [Processing.inScope, Mode.connected, h]

/-- Art. 2(2): a data set without personal data is never governed by the GDPR. -/
theorem no_personal_no_gdpr (d : DataSet) (h : d.personal = false) : d.gdprPrevails = false := by
  unfold DataSet.gdprPrevails; rw [h]; rfl

/-! ## Data localisation requirements (Arts. 3(5) and 4) -/

/-- Art. 3(5): where a requirement comes from. -/
inductive Source where
  /-- Arts. 3(5), 4(3) and 4(4): a law, regulation or administrative provision of a general
      nature. -/
  | generalAct
  /-- Art. 3(5): another administrative provision. -/
  | otherAdministrativeProvision
  /-- Art. 3(5): a general and consistent administrative practice, including in bodies governed
      by public law and in public procurement. -/
  | administrativePractice
  /-- Art. 3(5) a contrario: an isolated practice, not general and consistent. -/
  | isolatedPractice
  /-- Art. 3(5) a contrario: the choice of a private party (for example in a contract). -/
  | privateChoice
  deriving DecidableEq, Repr

/-- Art. 3(5): the source can found a data localisation requirement. -/
def Source.isStateRequirement : Source → Bool
  | .generalAct | .otherAdministrativeProvision | .administrativePractice => true
  | .isolatedPractice | .privateChoice => false

/-- Arts. 3(5), 4(1) and 4(3): a national measure on where data are processed. -/
structure Measure where
  /-- Art. 3(5): its source. -/
  source : Source
  /-- Art. 3(5): it imposes the processing of data in the territory of a specific Member
      State. -/
  imposesLocalProcessing : Bool
  /-- Art. 3(5): it hinders the processing of data in any other Member State. -/
  hindersProcessingElsewhere : Bool := false
  /-- Art. 4(1) and recital 19: justified on grounds of public security (Art. 52 TFEU, a
      genuine and sufficiently serious threat to a fundamental interest of society). -/
  publicSecurity : Bool := false
  /-- Art. 4(1): in compliance with the principle of proportionality. -/
  proportionate : Bool := false
  /-- Art. 4(1), second subparagraph: laid down on the basis of existing Union law. -/
  unionLawBasis : Bool := false
  /-- Art. 4(3): in force when the Regulation started to apply. -/
  existing : Bool := false
  /-- Art. 2(3), second subparagraph: allocation of processing among public authorities and
      bodies governed by public law without contractual remuneration of private parties. -/
  internalAllocation : Bool := false
  deriving DecidableEq, Repr

/-- Art. 3(5): the measure is a data localisation requirement. -/
def Measure.isLocalisationRequirement (m : Measure) : Bool :=
  m.source.isStateRequirement && (m.imposesLocalProcessing || m.hindersProcessingElsewhere)

/-- Art. 4(1): the public security justification, with proportionality. -/
def Measure.justified (m : Measure) : Bool := m.publicSecurity && m.proportionate

/-- Art. 4(1): a localisation requirement covered by none of the exceptions of Arts. 2(3) and
    4(1). -/
def Measure.core (m : Measure) : Bool :=
  m.isLocalisationRequirement && !m.justified && !m.unionLawBasis && !m.internalAllocation

/-- Art. 4(3): an existing requirement in an act of a general nature. -/
def Measure.existingGeneral (m : Measure) : Bool := m.existing && m.source == .generalAct

/-- Art. 4(1), second subparagraph, read with Art. 4(3): such a requirement may remain until
    30 May 2021 (see Assumptions). -/
def Measure.transitional (m : Measure) (d : Date) : Bool :=
  m.existingGeneral && decide (d ≤ repealDeadline)

/-- Art. 4(1): the measure is prohibited on `d`. -/
def prohibited (m : Measure) (d : Date) : Bool :=
  decide (applicationDate ≤ d) && m.core && !m.transitional d

/-- Art. 4(3), first subparagraph: the Member State must repeal the requirement by
    30 May 2021. -/
def mustRepeal (m : Measure) : Bool := m.existingGeneral && m.core

/-- Art. 4(3), first subparagraph: a requirement to be repealed was repealed in time
    (`repealedOn = none`: not repealed). -/
def repealedInTime (m : Measure) (repealedOn : Option Date) : Bool :=
  if mustRepeal m then
    match repealedOn with
    | some r => decide (r ≤ repealDeadline)
    | none => false
  else true

/-- Art. 4(3), second subparagraph: an existing requirement the Member State maintains as
    compliant must be communicated, with a justification, by 30 May 2021. -/
def mustCommunicateMaintained (m : Measure) : Bool :=
  m.existingGeneral && m.isLocalisationRequirement && m.justified

/-- Art. 4(3), second subparagraph: last day (day number) of the Commission's six-month
    examination of a communicated measure, counted from receipt under Reg 1182/71. -/
def examinationEnd (hol : List Date) (receipt : Date) : Nat :=
  periodEnd hol receipt (.months 6)

/-- Art. 4(4): the details of the requirement must be published via a single information
    point. -/
def mustPublish (m : Measure) : Bool :=
  m.isLocalisationRequirement && m.source == .generalAct

/-- Art. 4(4): publication duty met via a national single information point or a central
    information point under another Union act. -/
def publicationCompliant (m : Measure) (nationalPoint centralPoint : Bool) : Bool :=
  !mustPublish m || nationalPoint || centralPoint

/-- Helper for Art. 4(1): the Boolean core of the monotonicity in time of the prohibition. -/
theorem bool_mono_helper (a a' s e b b' : Bool) (h : (a && s && !(e && b)) = true)
    (ha : a = true → a' = true) (hb : b' = true → b = true) :
    (a' && s && !(e && b')) = true := by
  revert h ha hb
  cases a <;> cases a' <;> cases s <;> cases e <;> cases b <;> cases b' <;> decide

/-- Art. 4(1) and (3): once prohibited, a measure stays prohibited. -/
theorem prohibited_mono {m : Measure} {d d' : Date} (h : prohibited m d = true)
    (hd : d ≤ d') : prohibited m d' = true := by
  have hd' : d.toDays ≤ d'.toDays := hd
  unfold prohibited Measure.transitional at *
  refine bool_mono_helper _ _ _ _ _ _ h ?_ ?_
  · intro ha
    have ha' : applicationDate.toDays ≤ d.toDays := of_decide_eq_true ha
    exact decide_eq_true (show applicationDate.toDays ≤ d'.toDays by omega)
  · intro hb
    have hb' : d'.toDays ≤ repealDeadline.toDays := of_decide_eq_true hb
    exact decide_eq_true (show d.toDays ≤ repealDeadline.toDays by omega)

/-- Art. 9: nothing is prohibited before the Regulation applies. -/
theorem not_prohibited_before_application (m : Measure) {d : Date}
    (h : d < applicationDate) : prohibited m d = false := by
  have hn : ¬ (applicationDate ≤ d) := by
    intro h'
    have h1 : applicationDate.toDays ≤ d.toDays := h'
    have h2 : d.toDays < applicationDate.toDays := h
    omega
  unfold prohibited; rw [decide_eq_false hn]; rfl

/-- Art. 3(5): a measure that is not a localisation requirement is never prohibited. -/
theorem not_requirement_not_prohibited (m : Measure) (d : Date)
    (h : m.isLocalisationRequirement = false) : prohibited m d = false := by
  simp [prohibited, Measure.core, h]

/-- Art. 4(1): a requirement justified on public security grounds, proportionately, is never
    prohibited. -/
theorem justified_not_prohibited (m : Measure) (d : Date) (h : m.justified = true) :
    prohibited m d = false := by
  simp [prohibited, Measure.core, h]

/-- Art. 4(1), second subparagraph: requirements based on existing Union law are not
    prohibited. -/
theorem unionLaw_not_prohibited (m : Measure) (d : Date) (h : m.unionLawBasis = true) :
    prohibited m d = false := by
  simp [prohibited, Measure.core, h]

/-- Art. 3(5): the choice of a private party is not a data localisation requirement. -/
theorem privateChoice_not_requirement (m : Measure) (h : m.source = .privateChoice) :
    m.isLocalisationRequirement = false := by
  simp [Measure.isLocalisationRequirement, h, Source.isStateRequirement]

/-- Art. 4(3): a requirement to be repealed is not justified, so it need not be communicated as
    maintained; the two duties are exclusive. -/
theorem repeal_or_communicate_exclusive (m : Measure) :
    !(mustRepeal m && mustCommunicateMaintained m) = true := by
  unfold mustRepeal mustCommunicateMaintained Measure.core
  cases m.existingGeneral <;> cases m.isLocalisationRequirement <;> cases m.justified <;>
    cases m.unionLawBasis <;> cases m.internalAllocation <;> rfl

/-- Art. 4(3): the Commission's examination period never ends before six months from
    receipt. -/
theorem examination_at_least_six_months (hol : List Date) (receipt : Date) :
    (Period.months 6).lastDay receipt ≤ examinationEnd hol receipt :=
  lastDay_le_periodEnd hol receipt (.months 6)

/-- Art. 4(1), counterexample to an immediate prohibition: an existing statutory requirement. -/
def existingStatutoryRequirement : Measure :=
  { source := .generalAct, imposesLocalProcessing := true, existing := true }

/-- Art. 4(3): the existing statutory requirement is tolerated on 30 May 2021 and prohibited
    from 31 May 2021. -/
theorem transitional_boundary :
    prohibited existingStatutoryRequirement ⟨2021, 5, 30⟩ = false ∧
    prohibited existingStatutoryRequirement ⟨2021, 5, 31⟩ = true := by decide

/-- Art. 4(1), non-vacuity witness: a new localisation requirement by administrative practice
    is prohibited from the date of application. -/
theorem practice_prohibited_from_application :
    prohibited { source := .administrativePractice, imposesLocalProcessing := true }
      applicationDate = true := by decide

/-! ## Draft acts (Arts. 3(3) and 4(2)) -/

/-- Art. 3(3): a national text in preparation. -/
structure DraftAct where
  /-- Art. 3(3): intended to be enacted as a law, regulation or administrative provision of a
      general nature. -/
  generalNature : Bool := true
  /-- Art. 3(3): at a stage at which substantive amendments can still be made. -/
  amendable : Bool := true
  /-- Art. 4(2): introduces a new data localisation requirement. -/
  introducesRequirement : Bool := false
  /-- Art. 4(2): changes an existing data localisation requirement. -/
  changesRequirement : Bool := false
  deriving DecidableEq, Repr

/-- Art. 3(3): the text is a draft act. -/
def DraftAct.isDraftAct (a : DraftAct) : Bool := a.generalNature && a.amendable

/-- Art. 4(2): the draft must be communicated immediately to the Commission. -/
def mustCommunicateDraft (a : DraftAct) : Bool :=
  a.isDraftAct && (a.introducesRequirement || a.changesRequirement)

/-- Art. 4(2) with Art. 1(1)(e) of Directive 2015/1535: a localisation requirement treated as a
    rule on Information Society services (see Assumptions). -/
def trisMeasure : EuLaw.InternalMarket.TechnicalRegulations.Measure :=
  { category := .ruleOnServices }

/-- Art. 4(2) with Art. 6 of Directive 2015/1535: last day of the standstill for a communicated
    draft. -/
def draftStandstillLastDay (p : EuLaw.InternalMarket.TechnicalRegulations.Procedure) :
    Option Nat :=
  EuLaw.InternalMarket.TechnicalRegulations.standstillLastDay trisMeasure p

/-- Helper for Art. 4(2): without urgency the standstill of Directive 2015/1535 applies. -/
theorem tris_standstill_applies (p : EuLaw.InternalMarket.TechnicalRegulations.Procedure)
    (hu : p.urgency = none) :
    EuLaw.InternalMarket.TechnicalRegulations.standstillApplies trisMeasure p = true := by
  unfold EuLaw.InternalMarket.TechnicalRegulations.standstillApplies
    EuLaw.InternalMarket.TechnicalRegulations.Procedure.urgent
  rw [hu]; decide

/-- Art. 4(2) with Art. 6(1) of Directive 2015/1535: a communicated draft is frozen for at least
    three months from receipt. -/
theorem draft_standstill_at_least_three_months
    (p : EuLaw.InternalMarket.TechnicalRegulations.Procedure) (hr : p.receipt.Valid)
    (hu : p.urgency = none) :
    ∃ e, draftStandstillLastDay p = some e ∧ (Period.months 3).lastDay p.receipt ≤ e :=
  EuLaw.InternalMarket.TechnicalRegulations.standstill_at_least_three_months trisMeasure p hr
    (tris_standstill_applies p hu)

/-! ## Competent authorities (Art. 5) -/

/-- Art. 5(1): grounds on which access to data could be refused. -/
inductive RefusalGround where
  /-- Art. 5(1), second sentence: the data are processed in another Member State. -/
  | processedInOtherMemberState
  /-- A ground under the applicable Union or national law, which this Regulation leaves
      untouched (Art. 5(1), first sentence). -/
  | otherLawfulGround
  deriving DecidableEq, Repr

/-- Art. 5(1): whether the ground can be relied on against a competent authority. -/
def RefusalGround.admissible : RefusalGround → Bool
  | .processedInOtherMemberState => false
  | .otherLawfulGround => true

/-- Art. 5(2): the attempt of a competent authority to access a user's data. -/
structure AccessAttempt where
  /-- Art. 5(2): access was requested. -/
  requested : Bool := true
  /-- Art. 5(2): access was obtained. -/
  obtained : Bool := false
  /-- Art. 5(2): a specific cooperation mechanism exists under Union law or international
      agreements. -/
  cooperationMechanism : Bool := false
  deriving DecidableEq, Repr

/-- Art. 5(2): the authority may request assistance under Art. 7. -/
def mayRequestAssistance (a : AccessAttempt) : Bool :=
  a.requested && !a.obtained && !a.cooperationMechanism

/-- Art. 5(1): the location of processing in another Member State is never a valid refusal. -/
theorem location_never_admissible :
    RefusalGround.processedInOtherMemberState.admissible = false := rfl

/-- Art. 5(2): assistance presupposes that access was not obtained. -/
theorem assistance_requires_failure (a : AccessAttempt) (h : mayRequestAssistance a = true) :
    a.obtained = false := by
  unfold mayRequestAssistance at h
  cases ho : a.obtained <;> simp_all

/-- Art. 5(2): a specific cooperation mechanism excludes the Art. 7 procedure. -/
theorem mechanism_excludes_assistance (a : AccessAttempt) (h : a.cooperationMechanism = true) :
    mayRequestAssistance a = false := by
  simp [mayRequestAssistance, h]

/-- Art. 5(4), second subparagraph: an interim measure on a user abusing its rights. -/
structure InterimMeasure where
  /-- Abuse of rights by the user. -/
  abuseOfRights : Bool
  /-- Justified by the urgency of accessing the data, the interests of the parties taken into
      account. -/
  urgency : Bool
  /-- Strictly proportionate. -/
  strictlyProportionate : Bool
  /-- The measure imposes re-localisation of data. -/
  relocalisation : Bool := false
  /-- Day of re-localisation. -/
  relocatedOn : Date := ⟨2026, 1, 1⟩
  /-- Duration of the re-localisation in days following re-localisation. -/
  durationDays : Nat := 0
  deriving DecidableEq, Repr

/-- Art. 5(4), second subparagraph: the interim measure may be imposed. -/
def InterimMeasure.permitted (i : InterimMeasure) : Bool :=
  i.abuseOfRights && i.urgency && i.strictlyProportionate

/-- Art. 5(4): the re-localisation period above which the Commission is informed. -/
def relocalisationDays : Nat := 180

/-- Art. 5(4): the measure must be communicated to the Commission. -/
def InterimMeasure.mustCommunicate (i : InterimMeasure) : Bool :=
  i.relocalisation && decide (i.durationDays > relocalisationDays)

/-- Art. 5(4): last day (day number) of the 180-day period within which the measure is
    communicated, under Reg 1182/71. -/
def InterimMeasure.communicationLastDay (hol : List Date) (i : InterimMeasure) : Nat :=
  periodEnd hol i.relocatedOn (.days relocalisationDays)

/-- Art. 5(4): the communication period runs at least 180 days after re-localisation. -/
theorem communication_period_at_least (hol : List Date) (i : InterimMeasure) :
    i.relocatedOn.toDays + 180 ≤ i.communicationLastDay hol :=
  days_le_periodEnd hol i.relocatedOn 180

/-- Art. 5(4): a re-localisation of exactly 180 days need not be communicated ("longer than"). -/
theorem exactly_180_not_communicated (i : InterimMeasure) (h : i.durationDays = 180) :
    i.mustCommunicate = false := by
  simp [InterimMeasure.mustCommunicate, h, relocalisationDays]

/-! ## Porting of data (Art. 6) -/

/-- Art. 6(1)(a) to (d): the aspects the codes of conduct cover, inter alia. -/
inductive CodeAspect where
  /-- Art. 6(1)(a): switching providers and porting data in a structured, commonly used and
      machine-readable format. -/
  | switchingAndPorting
  /-- Art. 6(1)(b): minimum pre-contractual information for professional users. -/
  | preContractInformation
  /-- Art. 6(1)(c): approaches to certification schemes. -/
  | certification
  /-- Art. 6(1)(d): communication roadmaps. -/
  | communicationRoadmaps
  deriving DecidableEq, Repr

/-- Art. 6(1): the four listed aspects. -/
def codeAspects : List CodeAspect :=
  [.switchingAndPorting, .preContractInformation, .certification, .communicationRoadmaps]

/-- Art. 6(1)(b): the information given to a professional user before the contract. -/
structure PreContractInfo where
  /-- The processes applying on switching or porting back. -/
  processes : Bool
  /-- The technical requirements. -/
  technicalRequirements : Bool
  /-- The timeframes. -/
  timeframes : Bool
  /-- The charges. -/
  charges : Bool
  deriving DecidableEq, Repr

/-- Art. 6(1)(b): the information covers all four items. -/
def PreContractInfo.complete (i : PreContractInfo) : Bool :=
  i.processes && i.technicalRequirements && i.timeframes && i.charges

/-- Art. 6(3): stage expected of the codes of conduct on `d` (0 none, 1 developed,
    2 effectively implemented). -/
def codesStageDue (d : Date) : Nat :=
  if codesImplementedBy ≤ d then 2 else if codesDevelopedBy ≤ d then 1 else 0

/-- Art. 6(1): the list has four aspects, with no repetition. -/
theorem codeAspects_four : codeAspects.length = 4 ∧ codeAspects.Nodup := by decide

/-! ## Cooperation between authorities (Art. 7) -/

/-- Art. 7(1): every Member State has designated a single point of contact. -/
def allDesignated (designated : List MemberState) : Bool :=
  MemberState.all.all (fun m => designated.contains m)

/-- Art. 7(2): a request for assistance. -/
structure AssistanceRequest where
  /-- Art. 5(2): the underlying access attempt. -/
  attempt : AccessAttempt
  /-- Art. 7(2): submitted to the designated single point of contact of the requested Member
      State. -/
  toSinglePoint : Bool := true
  /-- Art. 7(2): written explanation of the reasons. -/
  writtenReasons : Bool := true
  /-- Art. 7(2): the legal bases for seeking access. -/
  legalBases : Bool := true
  /-- Art. 7(5): the matter for which the information is requested. -/
  matter : String := ""
  deriving DecidableEq, Repr

/-- Arts. 5(2) and 7(2): the request is duly justified and admissible. -/
def AssistanceRequest.admissible (r : AssistanceRequest) : Bool :=
  mayRequestAssistance r.attempt && r.toSinglePoint && r.writtenReasons && r.legalBases

/-- Art. 7(4): the two possible responses. -/
inductive Response where
  /-- Art. 7(4): communicating the data requested. -/
  | dataCommunicated
  /-- Art. 7(4): the conditions for requesting assistance are not met. -/
  | conditionsNotMet
  deriving DecidableEq, Repr

/-- Art. 7(4), read objectively (see Assumptions): the response fits the request. -/
def responseJustified (r : AssistanceRequest) : Response → Bool
  | .dataCommunicated => r.admissible
  | .conditionsNotMet => !r.admissible

/-- Art. 7(4): no fixed number of days ("without undue delay and within a timeframe
    proportionate to the urgency of the request"). -/
def assistanceReplyDays : Option Nat := none

/-- Art. 7(5): information exchanged may be used only for the matter requested. -/
def useAllowed (r : AssistanceRequest) (matter : String) : Bool := r.matter == matter

/-- Art. 7(4): exactly one of the two responses is justified. -/
theorem response_exclusive (r : AssistanceRequest) :
    responseJustified r .dataCommunicated = !responseJustified r .conditionsNotMet := by
  simp [responseJustified]

/-- Art. 7(2): a request without legal bases is never admissible. -/
theorem no_legal_bases_inadmissible (r : AssistanceRequest) (h : r.legalBases = false) :
    r.admissible = false := by
  simp [AssistanceRequest.admissible, h]

/-- Art. 7(4): the Regulation sets no day count for the reply. -/
theorem no_fixed_reply_period : assistanceReplyDays = none := rfl

/-- Art. 7(1): the 27 Member States designated meet the duty. -/
theorem all_designated_witness : allDesignated MemberState.all = true := by decide

/-! ## Evaluation (Art. 8) -/

/-- Art. 8(1)(a) to (c): what the evaluation covers in particular. -/
inductive EvaluationTopic where
  /-- Art. 8(1)(a): application, especially to mixed data sets and deanonymisation. -/
  | mixedDataSets
  /-- Art. 8(1)(b): implementation of Art. 4(1), in particular the public security
      exception. -/
  | publicSecurityException
  /-- Art. 8(1)(c): codes of conduct and information by service providers. -/
  | codesOfConduct
  deriving DecidableEq, Repr

/-- Art. 8(1): the report is on time when submitted no later than 29 November 2022. -/
def reportOnTime (submitted : Date) : Bool := decide (submitted ≤ evaluationDue)

/-- Art. 8(3) and recital 37: the guidance date falls one day after the date of application,
    although recital 37 asks for it before the Regulation starts to apply. -/
theorem guidance_after_application : applicationDate.addDays 1 = guidanceDue := by decide

/-! ## Remaining duties of Arts. 5 to 8 -/

/-- Art. 5(3): access to premises or equipment by the requested authority follows Union law or
    national procedural law. -/
def premisesAccessLawful (inAccordanceWithLaw : Bool) : Bool := inAccordanceWithLaw

/-- Art. 5(4), first subparagraph: penalties are optional; if imposed, effective, proportionate
    and dissuasive. -/
def penaltiesOk (imposed effective proportionate dissuasive : Bool) : Bool :=
  !imposed || (effective && proportionate && dissuasive)

/-- Art. 5(4), second subparagraph: once a long re-localisation measure is communicated, the
    Commission examines it as soon as possible and may act; it shares experience with the single
    points of contact. -/
inductive CommissionStep where
  | examineCompatibility | takeMeasuresWhereAppropriate | exchangeWithContactPoints
  deriving DecidableEq, Repr

def commissionSteps (i : InterimMeasure) : List CommissionStep :=
  if i.mustCommunicate then [.examineCompatibility, .takeMeasuresWhereAppropriate,
    .exchangeWithContactPoints] else []

/-- Art. 6(2): the stakeholders the Commission must involve in the codes of conduct. -/
inductive Stakeholder where
  | smeAssociations | startUps | users | cloudProviders
  deriving DecidableEq, Repr

def codeStakeholders : List Stakeholder := [.smeAssociations, .startUps, .users, .cloudProviders]

/-- Art. 7(3): the single point of contact forwards the request to the relevant competent
    authority of its State; Art. 7(6): it gives users general information, including on the codes
    of conduct. -/
structure ContactPointConduct where
  forwardsToCompetentAuthority : Bool
  informsUsers : Bool
  deriving DecidableEq, Repr

def ContactPointConduct.ok (c : ContactPointConduct) : Bool :=
  c.forwardsToCompetentAuthority && c.informsUsers

/-- Art. 8(2): Member States provide the information needed for the evaluation report. -/
def art8_2Met (informationProvided : Bool) : Bool := informationProvided

end EuLaw.Digital.NonPersonalData
