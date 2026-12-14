import EuLawLean.Time.Calendar

/-!
# Directive 2012/13/EU: the right to information in criminal proceedings

Source: Directive 2012/13/EU of the European Parliament and of the Council of 22 May 2012 on
the right to information in criminal proceedings, OJ L 142, 1.6.2012, p. 1
(<https://eur-lex.europa.eu/eli/dir/2012/13/oj>), retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/32012L0013>). Version used: the original text
(CELLAR has no consolidated version: the Directive has not been amended).

## Provisions modelled

* Art. 2: scope. From the moment the person is made aware by the authorities of being suspected
  or accused until final determination (including sentencing and appeal); for minor offences
  sanctioned by a non-criminal authority, only the proceedings before the criminal court on
  appeal.
* Art. 3: the five minimum procedural rights, given promptly, orally or in writing, in simple
  and accessible language.
* Art. 4: the Letter of Rights on arrest: contents (Art. 3 rights, Art. 4(2) items, Art. 4(3)
  information where national law offers the possibility), promptness, reading and keeping it,
  language (Art. 4(5)); Annex I headings as data.
* Art. 5 and Annex II: the Letter of Rights for persons arrested under a European Arrest Warrant.
* Art. 6: information about the accusation: promptly, reasons of arrest, detailed information
  at the latest on submission of the merits to a court, changes.
* Art. 7: access to the materials of the case: documents essential to challenge the arrest or
  detention, material evidence, due time, refusal grounds of Art. 7(4), free of charge.
* Art. 8: recording of the information and the right to challenge failures.
* Arts. 11 to 13: transposition by 2 June 2014, Commission report by 2 June 2015, entry into
  force on the twentieth day after publication (1 June 2012).

Not modelled: Art. 1 (subject matter), Art. 9 (training), Art. 10 (non-regression) and Art. 14
(addressees) as rules with no computable content, and the national implementing laws.

## Assumptions

* A proceeding before a non-criminal authority is outside the Directive (Art. 2(2)): the text
  gives the court-on-appeal rule only, so the authority stage itself is treated as not covered.
* "Promptly", "simple and accessible language" and "due time" are open concepts: they are inputs
  (Booleans) assessed by the national authority or court. Time points are abstract naturals,
  later means larger.
* Art. 4(3) information is required only where national law provides the possibility (the
  text says "any possibility, under national law").
* Art. 7(4) applies to the materials of Art. 7(2) and (3) only ("by way of derogation from
  paragraphs 2 and 3"), so documents essential under Art. 7(1) can never be withheld.
-/

namespace EuLaw.CriminalProcedure.RightToInformation

open EuLaw.Time

/-! ## Art. 2: scope -/

/-- Phase of the proceedings, Art. 2(1): before the person is made aware, between awareness and
    the final determination, or after the final determination (sentencing and appeal
    included). -/
inductive Phase where
  /-- Art. 2(1): the competent authorities have not yet made the person aware. -/
  | beforeAwareness
  /-- Art. 2(1): between awareness and the conclusion of the proceedings. -/
  | ongoing
  /-- Art. 2(1): the proceedings are concluded. -/
  | concluded
  deriving DecidableEq, Repr

/-- Step of the proceedings, Art. 2(2). -/
inductive Step where
  /-- Art. 2(1): ordinary criminal proceedings. -/
  | ordinary
  /-- Art. 2(2): a minor offence sanctioned by an authority other than a criminal court. -/
  | authoritySanction
  /-- Art. 2(2): the criminal court hearing the appeal against such a sanction. -/
  | courtOnAppeal
  deriving DecidableEq, Repr

/-- Art. 2(1) and (2): the Directive applies in the ongoing phase, in ordinary proceedings and
    before the court on appeal, not to the authority's own sanction. -/
def applies (p : Phase) (s : Step) : Bool :=
  p == .ongoing && s != .authoritySanction

/-! ## Art. 3: information about rights -/

/-- The procedural rights listed in Art. 3(1)(a) to (e). -/
inductive ProceduralRight where
  /-- Art. 3(1)(a): access to a lawyer. -/
  | lawyer
  /-- Art. 3(1)(b): entitlement to free legal advice and its conditions. -/
  | freeLegalAdvice
  /-- Art. 3(1)(c): to be informed of the accusation. -/
  | accusation
  /-- Art. 3(1)(d): interpretation and translation. -/
  | interpretationTranslation
  /-- Art. 3(1)(e): to remain silent. -/
  | silence
  deriving DecidableEq, Repr

/-- Art. 3(1)(a) to (e): the minimum content of the information about rights. -/
def art3Rights : List ProceduralRight :=
  [.lawyer, .freeLegalAdvice, .accusation, .interpretationTranslation, .silence]

/-- Art. 3(1) and (2): information about rights is compliant if it covers at least the five
    rights, is given promptly, orally or in writing, in simple and accessible language
    (`simple`). -/
def art3Compliant (supplied : List ProceduralRight) (prompt simple : Bool) : Bool :=
  art3Rights.all (fun r => supplied.contains r) && prompt && simple

/-! ## Art. 4: the Letter of Rights on arrest -/

/-- Items of a Letter of Rights: the Art. 3 rights, the Art. 4(2)(a) to (d) items and the
    Art. 4(3) information. -/
inductive Item where
  /-- Art. 4(1): one of the Art. 3(1) rights. -/
  | right (r : ProceduralRight)
  /-- Art. 4(2)(a): access to the materials of the case. -/
  | materials
  /-- Art. 4(2)(b): consular authorities and one person informed. -/
  | consularAndPerson
  /-- Art. 4(2)(c): urgent medical assistance. -/
  | urgentMedical
  /-- Art. 4(2)(d): maximum hours or days of deprivation of liberty before a judicial
      authority. -/
  | maxDeprivation
  /-- Art. 4(3): possibility of challenging the lawfulness of the arrest. -/
  | challengeArrest
  /-- Art. 4(3): possibility of a review of the detention. -/
  | reviewDetention
  /-- Art. 4(3): possibility of a request for provisional release. -/
  | provisionalRelease
  deriving DecidableEq, Repr

/-- Art. 4(2)(a) to (d): the additional items. -/
def art42Items : List Item :=
  [.materials, .consularAndPerson, .urgentMedical, .maxDeprivation]

/-- Art. 3(1): the Art. 3 rights as Letter items. -/
def art3Items : List Item := art3Rights.map Item.right

/-- Art. 4(3): the possibilities under national law about which basic information must be
    given (the list passed is the set of possibilities national law provides). -/
def art43Items (national : List Item) : List Item :=
  national.filter (fun i =>
    i == .challengeArrest || i == .reviewDetention || i == .provisionalRelease)

/-- Art. 3, Art. 4(2) and Art. 4(3): the required content of the Letter of Rights, given the
    arrest-related possibilities `national` that national law offers. -/
def requiredItems (national : List Item) : List Item :=
  art3Items ++ art42Items ++ art43Items national

/-- Annex I, headings A to H of the indicative model Letter of Rights (A lawyer and legal aid,
    B accusation, C interpretation and translation, D silence, E documents, F informing someone
    and the consulate, G urgent medical assistance, H period of deprivation of liberty). -/
def annexIHeadings : List String :=
  ["A. Assistance of a lawyer / entitlement to legal aid", "B. Information about the accusation",
   "C. Interpretation and translation", "D. Right to remain silent", "E. Access to documents",
   "F. Informing someone else / consulate or embassy", "G. Urgent medical assistance",
   "H. Period of deprivation of liberty"]

/-- Delivery of a Letter of Rights to an arrested or detained person, Art. 4(1) and (5). -/
structure LetterDelivery where
  /-- Content of the letter handed over. -/
  items : List Item
  /-- Art. 4(1): given promptly. -/
  prompt : Bool
  /-- Art. 4(1): an opportunity to read it. -/
  mayRead : Bool
  /-- Art. 4(1): kept in possession throughout the deprivation of liberty. -/
  keptThroughout : Bool
  /-- Art. 4(4): drafted in simple and accessible language. -/
  simple : Bool
  /-- Art. 4(5): the letter handed over is in a language the person understands. -/
  inUnderstoodLanguage : Bool
  /-- Art. 4(5): otherwise, informed orally in a language the person understands. -/
  orallyInformed : Bool
  /-- Art. 4(5): a letter in an understood language then given without undue delay. -/
  understoodLetterGivenLater : Bool
  deriving Repr

/-- Art. 4(5): language requirement, either the letter is in an understood language, or the
    person is told orally and then receives such a letter without undue delay. -/
def languageOk (d : LetterDelivery) : Bool :=
  d.inUnderstoodLanguage || (d.orallyInformed && d.understoodLetterGivenLater)

/-- Art. 4(1) to (5): the delivery is compliant, given the arrest-related possibilities
    `national` that national law offers. -/
def art4Compliant (national : List Item) (d : LetterDelivery) : Bool :=
  (requiredItems national).all (fun i => d.items.contains i) &&
    d.prompt && d.mayRead && d.keptThroughout && d.simple && languageOk d

/-! ## Art. 5 and Annex II: Letter of Rights in European Arrest Warrant proceedings -/

/-- Rights of a person arrested under a European Arrest Warrant, Annex II headings A to E. -/
inductive EAWRight where
  /-- Annex II A: information about the content of the warrant. -/
  | warrantContent
  /-- Annex II B: assistance of a lawyer. -/
  | lawyer
  /-- Annex II C: interpretation and translation of the warrant. -/
  | interpretation
  /-- Annex II D: possibility to consent to surrender. -/
  | consent
  /-- Annex II E: hearing by a judicial authority if no consent. -/
  | hearing
  deriving DecidableEq, Repr

/-- Annex II: the five headings of the indicative model. -/
def annexIIRights : List EAWRight :=
  [.warrantContent, .lawyer, .interpretation, .consent, .hearing]

/-- Art. 5(1) and (2): the Letter must be given promptly, in simple and accessible language, and
    contain the rights given by the law of the executing Member State implementing Framework
    Decision 2002/584/JHA (`executingStateRights`). -/
def art5Compliant (executingStateRights supplied : List EAWRight) (prompt simple : Bool) : Bool :=
  executingStateRights.all (fun r => supplied.contains r) && prompt && simple

/-! ## Art. 6: information about the accusation -/

/-- Art. 6: state of the information about the accusation. Time points are abstract: later is larger. -/
structure AccusationInfo where
  /-- Art. 6(1): information on the criminal act given promptly and in the necessary detail. -/
  promptAndSufficient : Bool
  /-- Art. 6(2): whether the person is arrested or detained. -/
  arrested : Bool
  /-- Art. 6(2): reasons for arrest, including the criminal act, were given. -/
  reasonsGiven : Bool
  /-- Art. 6(3): time when detailed information was given (nature and legal classification of
      the offence and nature of participation), if at all. -/
  detailedAt : Option Nat
  /-- Art. 6(3): time of submission of the merits of the accusation to a court. -/
  meritsAt : Nat
  /-- Art. 6(4): a change necessary for fairness occurred. -/
  changeNecessary : Bool
  /-- Art. 6(4): the person was informed promptly of the change. -/
  changeInformed : Bool
  deriving Repr

/-- Art. 6(3): detailed information is given at the latest on submission of the merits. -/
def detailedInTime (a : AccusationInfo) : Bool :=
  match a.detailedAt with
  | some t => decide (t ≤ a.meritsAt)
  | none => false

/-- Art. 6(1) to (4): all four paragraphs are satisfied. -/
def art6Compliant (a : AccusationInfo) : Bool :=
  a.promptAndSufficient && (!a.arrested || a.reasonsGiven) && detailedInTime a &&
    (!a.changeNecessary || a.changeInformed)

/-! ## Art. 7: access to the materials of the case -/

/-- Art. 7(1) and (2): kind of document held by the authorities. -/
inductive MaterialKind where
  /-- Art. 7(1): documents essential to challenge the lawfulness of arrest or detention. -/
  | essentialForDetention
  /-- Art. 7(2): material evidence, for or against the person. -/
  | materialEvidence
  /-- Other documents, outside Art. 7. -/
  | other
  deriving DecidableEq, Repr

/-- Grounds and procedure of a refusal, Art. 7(4). -/
structure Refusal where
  /-- Art. 7(4): access may lead to a serious threat to the life or fundamental rights of
      another person. -/
  seriousThreat : Bool
  /-- Art. 7(4): refusal strictly necessary to safeguard an important public interest. -/
  publicInterest : Bool
  /-- Art. 7(4): the refusal would prejudice the right to a fair trial. -/
  prejudicesFairTrial : Bool
  /-- Art. 7(4): the decision is taken by a judicial authority. -/
  decidedByJudge : Bool
  /-- Art. 7(4): the decision is at least subject to judicial review. -/
  judicialReview : Bool
  deriving Repr

/-- Art. 7(1) and (4): whether access to material of the given kind may be refused on these
    grounds. Documents essential to challenge arrest or detention (Art. 7(1)) never; material
    evidence (Art. 7(2)) only on the Art. 7(4) grounds without prejudice to a fair trial;
    other documents are outside Art. 7. -/
def groundsPermit (k : MaterialKind) (r : Refusal) : Bool :=
  match k with
  | .essentialForDetention => false
  | .materialEvidence => (r.seriousThreat || r.publicInterest) && !r.prejudicesFairTrial
  | .other => true

/-- Art. 7(4), second sentence: the refusal is lawful only if the grounds permit it and the
    decision is taken by, or subject to review by, a judicial authority. -/
def refusalLawful (k : MaterialKind) (r : Refusal) : Bool :=
  groundsPermit k r && (r.decidedByJudge || r.judicialReview)

/-- Art. 7(1) to (3) and (5): access granted to the person or their lawyer. -/
structure Access where
  /-- Time of access. -/
  grantedAt : Nat
  /-- Art. 7(3): time of submission of the merits to a court. -/
  meritsAt : Nat
  /-- Art. 7(5): fee charged, in cents. -/
  feeCents : Nat
  deriving Repr

/-- Art. 7(3): access to material evidence at the latest upon submission of the merits. -/
def accessInTime (a : Access) : Bool := decide (a.grantedAt ≤ a.meritsAt)

/-- Art. 7(5): access is free of charge. -/
def accessFree (a : Access) : Bool := a.feeCents == 0

/-- Art. 7(2), (3) and (5): access to material evidence is on time and free. -/
def art7Compliant (a : Access) : Bool := accessInTime a && accessFree a

/-! ## Art. 8: verification and remedies -/

/-- Information event under Arts. 3 to 6, with whether it was noted using the national recording
    procedure (Art. 8(1)). -/
structure InfoEvent where
  /-- Article of the Directive under which the information was provided. -/
  article : Nat
  /-- Art. 8(1): noted using the recording procedure of the Member State. -/
  recorded : Bool
  deriving Repr

/-- Art. 8(1): information under Arts. 3 to 6 must be recorded. -/
def recordingOk (e : InfoEvent) : Bool :=
  !(decide (3 ≤ e.article) && decide (e.article ≤ 6)) || e.recorded

/-! ## Arts. 11 to 13: dates -/

/-- Art. 11(1): transposition deadline, 2 June 2014. -/
def transpositionDeadline : Date := ⟨2014, 6, 2⟩

/-- Art. 12: date of the Commission report, 2 June 2015. -/
def reportDeadline : Date := ⟨2015, 6, 2⟩

/-- Art. 13: publication in the Official Journal, 1 June 2012. -/
def publication : Date := ⟨2012, 6, 1⟩

/-- Art. 13: entry into force on the twentieth day following publication. -/
def entryIntoForce : Date := publication.addDays 20

/-- Art. 11(1): measures are on time if in force by 2 June 2014 (the deadline included). -/
def transposedInTime (d : Date) : Bool := decide (d ≤ transpositionDeadline)

/-! ## Theorems -/

/-- Art. 7(1) and (4): documents essential to challenge the arrest or detention can never be
    refused, whatever the grounds. -/
theorem essential_never_refusable (r : Refusal) :
    groundsPermit .essentialForDetention r = false := rfl

/-- Art. 7(1) and (4): hence no refusal of such documents is lawful. -/
theorem essential_refusal_never_lawful (r : Refusal) :
    refusalLawful .essentialForDetention r = false := by
  simp [refusalLawful, groundsPermit]

/-- Art. 7(4): a lawful refusal of material evidence needs a serious threat or a public
    interest. -/
theorem refusal_needs_ground (r : Refusal) (h : refusalLawful .materialEvidence r = true) :
    r.seriousThreat = true ∨ r.publicInterest = true := by
  revert h
  cases r with
  | mk a b c d e => cases a <;> cases b <;> simp [refusalLawful, groundsPermit]

/-- Art. 7(4): a lawful refusal of material evidence never prejudices a fair trial and is
    taken by, or subject to review by, a judicial authority. -/
theorem refusal_judicial (r : Refusal) (h : refusalLawful .materialEvidence r = true) :
    r.prejudicesFairTrial = false ∧ (r.decidedByJudge = true ∨ r.judicialReview = true) := by
  revert h
  cases r with
  | mk a b c d e => cases c <;> cases d <;> cases e <;> simp [refusalLawful, groundsPermit]

/-- Art. 4(2) and (3): every Art. 3 right is among the required items of the Letter. -/
theorem art3_in_required (national : List Item) (r : ProceduralRight) :
    Item.right r ∈ requiredItems national := by
  cases r <;> simp [requiredItems, art3Items, art3Rights]

/-- Art. 4(2)(a) to (d): the four additional items are always required. -/
theorem art42_in_required (national : List Item) (i : Item) (h : i ∈ art42Items) :
    i ∈ requiredItems national := by
  simp [requiredItems, h]

/-- Art. 4: a compliant Letter of Rights always contains the Art. 3 rights and the Art. 4(2)
    items. -/
theorem compliant_letter_contains (national : List Item) (d : LetterDelivery)
    (h : art4Compliant national d = true) :
    (∀ r, Item.right r ∈ d.items) ∧ (∀ i, i ∈ art42Items → i ∈ d.items) := by
  have hall : ∀ i, i ∈ requiredItems national → i ∈ d.items := by
    unfold art4Compliant at h
    intro i hi
    have h1 : ((requiredItems national).all (fun i => d.items.contains i)) = true := by
      revert h
      cases (requiredItems national).all (fun i => d.items.contains i) <;> simp
    have := List.all_eq_true.mp h1 i hi
    simpa using this
  exact ⟨fun r => hall _ (art3_in_required national r), fun i hi => hall _ (art42_in_required national i hi)⟩

/-- Art. 4(1), (4), (5): a compliant delivery is prompt, simple, readable, kept and in a
    language the person understands or followed by an oral explanation and a translated
    letter. -/
theorem compliant_letter_delivery (national : List Item) (d : LetterDelivery)
    (h : art4Compliant national d = true) :
    d.prompt = true ∧ d.mayRead = true ∧ d.keptThroughout = true ∧ d.simple = true ∧
    languageOk d = true := by
  unfold art4Compliant at h
  cases d with
  | mk items p r k s u o l =>
    cases p <;> cases r <;> cases k <;> cases s <;> simp_all [languageOk]

/-- Art. 6(3): detailed information on the accusation must be given at the latest on
    submission of the merits to a court. -/
theorem detailed_before_merits (a : AccusationInfo) (h : art6Compliant a = true) :
    ∃ t, a.detailedAt = some t ∧ t ≤ a.meritsAt := by
  have hd : detailedInTime a = true := by
    unfold art6Compliant at h
    revert h
    cases detailedInTime a <;> simp
  unfold detailedInTime at hd
  revert hd
  cases hm : a.detailedAt with
  | none => simp
  | some t => intro hd; exact ⟨t, rfl, by simpa using hd⟩

/-- Art. 6(3), counterexample: detailed information given after the merits were submitted
    makes the accusation information non-compliant, even if everything else is in order. -/
theorem late_detail_not_compliant :
    art6Compliant { promptAndSufficient := true, arrested := true, reasonsGiven := true,
                    detailedAt := some 10, meritsAt := 9, changeNecessary := false,
                    changeInformed := false } = false := by decide

/-- Art. 7(5): a compliant access never carries a fee. -/
theorem compliant_access_free (a : Access) (h : art7Compliant a = true) : a.feeCents = 0 := by
  unfold art7Compliant accessFree at h
  revert h
  cases accessInTime a <;> simp

/-- Art. 2(2): the authority's own sanction of a minor offence is outside the Directive, the
    court on appeal inside it. -/
theorem scope_minor_offence :
    applies .ongoing .authoritySanction = false ∧ applies .ongoing .courtOnAppeal = true :=
  ⟨rfl, rfl⟩

/-- Art. 2(1): outside the ongoing phase the Directive never applies. -/
theorem scope_phase (s : Step) (p : Phase) (h : p ≠ .ongoing) : applies p s = false := by
  cases p <;> simp [applies] at *

/-- Non-vacuity witness: a delivery that is compliant under Art. 4, so `art4Compliant` is not
    always false (Art. 4(1) to (5)). -/
def witnessDelivery : LetterDelivery :=
  { items := requiredItems [.challengeArrest], prompt := true, mayRead := true,
    keptThroughout := true, simple := true, inUnderstoodLanguage := true,
    orallyInformed := false, understoodLetterGivenLater := false }

/-- Art. 4: the witness is compliant. -/
theorem witness_compliant : art4Compliant [.challengeArrest] witnessDelivery = true := by
  decide

/-- Art. 4, counterexample: omitting the Art. 4(2)(d) maximum period makes the letter
    non-compliant. -/
theorem missing_max_period_not_compliant :
    art4Compliant [.challengeArrest]
      { witnessDelivery with
        items := (requiredItems [.challengeArrest]).filter (· != Item.maxDeprivation) } =
      false := by
  decide

/-- Art. 14 of 32012L0013: the act is addressed to the Member States, which are bound by it;
    individuals are reached through the national measures. -/
def art14Addressees : List String := ["Member States"]

/-! ## Arts. 1, 8(2), 9 and 10 -/

/-- Art. 1: the two groups of persons whose right to information the Directive governs. -/
inductive Beneficiary where
  /-- Suspects or accused persons: their rights and the accusation. -/
  | suspectOrAccused
  /-- Persons subject to a European Arrest Warrant: their rights. -/
  | eawPerson
  deriving DecidableEq, Repr

/-- Art. 1: the subjects of information for each group (the accusation only for suspects and
    accused persons). -/
def informedAboutAccusation : Beneficiary → Bool
  | .suspectOrAccused => true
  | .eawPerson => false

/-- Art. 8(2): who may challenge a failure or refusal to provide information. -/
inductive Challenger where
  | suspectOrAccused | lawyer | thirdParty
  deriving DecidableEq, Repr

/-- Art. 8(2): the suspect or accused person, or the lawyer, may challenge a failure or refusal
    of the competent authorities to provide information under the Directive. -/
def mayChallenge (who : Challenger) (failureOrRefusal : Bool) : Bool :=
  failureOrRefusal && (who == .suspectOrAccused || who == .lawyer)

/-- Art. 9: the Member State requests training from those responsible for training judges,
    prosecutors, police and judicial staff, without prejudice to judicial independence. -/
inductive Trainee where
  | judges | prosecutors | police | judicialStaff
  deriving DecidableEq, Repr

def trainingRequestedFor : List Trainee := [.judges, .prosecutors, .police, .judicialStaff]

/-- Art. 10: non-regression: the protection applied is never below the Charter, the ECHR,
    international law or a more protective national law (levels compared as numbers). -/
def protectionLevel (directive higherStandard : Nat) : Nat := max directive higherStandard

theorem non_regression (d h : Nat) : h ≤ protectionLevel d h := Nat.le_max_right d h

end EuLaw.CriminalProcedure.RightToInformation
