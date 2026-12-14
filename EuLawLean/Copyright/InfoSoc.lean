import EuLawLean.Time.Calendar

/-!
# InfoSoc Directive 2001/29/EC and Satellite and Cable Directive 93/83/EEC

## Sources and status (checked 10 December 2026)

* Directive 2001/29/EC of the European Parliament and of the Council of 22 May 2001 on the
  harmonisation of certain aspects of copyright and related rights in the information society
  (OJ L 167, 22.6.2001, p. 10; corrigendum OJ L 6, 10.1.2002, p. 70). CELLAR: in force
  (`resource_legal_in-force` 1, end of validity 9999-12-31). Latest consolidated version
  02001L0029-20190606, text retrieved from
  <http://publications.europa.eu/resource/celex/02001L0029-20190606>. Amended by Directive
  (EU) 2017/1564 (Marrakesh, new Art. 5(3)(b)) and Directive (EU) 2019/790 (DSM, Art. 24: new
  Art. 5(2)(c), 5(3)(a) and Art. 12(4)(e) to (g)). Art. 11 (technical amendments of Directives
  92/100/EEC and 93/98/EEC) is spent: CELLAR records that the codifications 2006/115/EC and
  2006/116/EC "implicitly repeal" those amendments. The only proposal linked in CELLAR
  (COM(2016) 596) became Directive 2019/790. No amending act or pending proposal as of
  10 December 2026.
* Council Directive 93/83/EEC of 27 September 1993 on the coordination of certain rules
  concerning copyright and rights related to copyright applicable to satellite broadcasting
  and cable retransmission (OJ L 248, 6.10.1993, p. 15). CELLAR: in force (end of validity
  9999-12-31). Latest consolidated version 01993L0083-20190606, retrieved from
  <http://publications.europa.eu/resource/celex/01993L0083-20190606>. Amended only by
  Directive (EU) 2019/789 (Art. 1(3), cable retransmission definition made neutral as to how
  the operator obtains the signals).

Directive (EU) 2019/789 (country of origin for ancillary online services of broadcasters, Art. 3;
mandatory collective management extended to retransmission other than by cable, Arts. 4 and 5;
direct injection, Art. 8) is modelled in `EuLaw.Copyright.OnlineBroadcasting`. Context, not
modelled here: Directive (EU) 2019/790 (Art.
17: an online content-sharing service provider performs an act of communication to the public;
DSM exceptions Arts. 3 to 6 and 8, to which Art. 6(4) of 2001/29 applies by Art. 7(2) of
2019/790). Pending before the CJEU: Like Company v Google (C-250/25), the first reference on
generative AI and Arts. 2, 3 and 5(3)(k).

## Case law shaping the model

* Communication to the public (Art. 3): SGAE (C-306/05), ITV v TVCatchup (C-607/11), Svensson
  (C-466/12), Reha Training (C-117/15), GS Media (C-160/15), Filmspeler (C-527/15), Ziggo
  (C-610/15), Renckhoff (C-161/17), Stim and SAMI (C-753/18), VG Bild-Kunst (C-392/19),
  YouTube and Cyando (C-682/18 and C-683/18), Tom Kabinet (C-263/18), Del Corso (C-135/10).
* Distribution and exhaustion (Art. 4): Peek and Cloppenburg (C-456/06), Laserdisken
  (C-479/04), Donner (C-5/11), Art and Allposters (C-419/13), Dimensione Direct (C-516/13),
  Tom Kabinet.
* Exceptions (Art. 5): Infopaq (C-5/08), Premier League (C-403/08 and C-429/08), PRCA
  (C-360/13), Padawan (C-467/08), ACI Adam (C-435/12), Copydan (C-463/12), Reprobel (C-572/13),
  VCAST (C-265/16), Painer (C-145/10), Deckmyn (C-201/13), Ulmer (C-117/13), Pelham (C-476/17),
  Funke Medien (C-469/17), Spiegel Online (C-516/17), Pelham II (C-590/23, Grand Chamber,
  14 April 2026: pastiche is not a catch-all; it evokes an existing work while being noticeably
  different, recognisable to a person familiar with the source; concealed imitation and
  plagiarism are excluded).
* Technological measures (Art. 6): Nintendo (C-355/12).
* Satellite and cable: Lagardere (C-192/04), Airfield (C-431/09 and C-432/09), SBS Belgium
  (C-325/14).

## Assumptions

* Evaluative findings (deliberate intervention, fair practice, "fairly large number of
  persons", effectiveness of a measure, three-step test limbs) are Boolean inputs.
* Member States are ISO 3166-1 alpha-2 codes (Greece `GR`); EEA extension not modelled.
* National transposition of the optional exceptions is a parameter (`NationalLaw`).
* Art. 11(3) of 93/83: the three months run from service of the proposal and are counted with
  `Date.addMonths`; an opposition served on the last day is in time. Service rules are national.
* Art. 12(3) of 93/83: "eight years from" 1 January 1995 is read as ending before
  1 January 2003.
-/

namespace EuLaw.Copyright.InfoSoc

open EuLaw.Time

/-! ## Member States and dates -/

/-- A country, as an ISO 3166-1 alpha-2 code. -/
abbrev Country := String

/-- The 27 Member States. -/
def memberStates : List Country :=
  ["AT", "BE", "BG", "HR", "CY", "CZ", "DK", "EE", "FI", "FR", "DE", "GR", "HU", "IE", "IT",
   "LV", "LT", "LU", "MT", "NL", "PL", "PT", "RO", "SK", "SI", "ES", "SE"]

/-- Membership of the Union. -/
def isMemberState (c : Country) : Bool := memberStates.contains c

/-- 2001/29 Arts. 10 and 13(1): transposition deadline and reference date, 22 December 2002. -/
def infoSocReferenceDate : Date := ⟨2002, 12, 22⟩

/-- 2001/29 Art. 12(1): the `n`-th report on the application (n = 0 for the first), due
    22 December 2004 and every three years thereafter. -/
def infoSocReportDue (n : Nat) : Date := ⟨2004 + 3 * n, 12, 22⟩

/-! # Part I. Directive 2001/29/EC -/

/-! ## Rightholders and exclusive rights (Arts. 2 to 4) -/

/-- The rightholders of Art. 2 (a) to (e). -/
inductive Rightholder where
  | author
  | performer
  | phonogramProducer
  /-- Producer of the first fixation of a film. -/
  | filmProducer
  | broadcaster
  deriving DecidableEq, Repr

/-- The exclusive rights harmonised by the Directive. -/
inductive Right where
  /-- Art. 2. -/
  | reproduction
  /-- Art. 3(1): communication to the public, including making available (authors only). -/
  | communication
  /-- Art. 3(2): making available on demand (related rightholders). -/
  | makingAvailable
  /-- Art. 4: distribution of the original or copies. -/
  | distribution
  deriving DecidableEq, Repr

/-- Arts. 2, 3 and 4: which rightholder holds which right under this Directive. Authors hold
    all four (the making available right is included in Art. 3(1)); related rightholders hold
    reproduction and making available only. Their distribution right and the broadcasting and
    communication rights of Art. 8 of Directive 2006/115/EC are outside this Directive. -/
def hasRight : Rightholder → Right → Bool
  | .author, _ => true
  | _, .reproduction => true
  | _, .makingAvailable => true
  | _, _ => false

/-- Only authors have the general right of communication to the public under Art. 3(1). -/
theorem communication_only_author (r : Rightholder) :
    hasRight r .communication = true ↔ r = .author := by
  cases r <;> simp [hasRight]

/-- Every rightholder has the reproduction and the making available rights. -/
theorem all_reproduce_and_make_available (r : Rightholder) :
    hasRight r .reproduction = true ∧ hasRight r .makingAvailable = true := by
  cases r <;> simp [hasRight]

/-- Art. 4 grants the distribution right to authors only. -/
theorem distribution_only_author (r : Rightholder) :
    hasRight r .distribution = true ↔ r = .author := by
  cases r <;> simp [hasRight]

/-! ## Communication to the public (Art. 3) -/

/-- An act possibly amounting to a communication to the public, with the CJEU criteria
    (SGAE, TVCatchup, Svensson, Reha Training, Ziggo). -/
structure Communication where
  /-- An act of communication: a deliberate intervention, in full knowledge of the
      consequences, to give access to the work (Ziggo, YouTube; Stim: merely supplying a
      radio in a rental car is not). -/
  deliberateIntervention : Bool
  /-- An indeterminate number of potential recipients, persons in general, not a private
      group (Del Corso: a dentist's patients are not). -/
  indeterminate : Bool
  /-- A fairly large number of persons, counted cumulatively and successively (Reha
      Training; de minimis excluded). -/
  fairlyLargeNumber : Bool
  /-- The act uses a specific technical means different from the initial communication
      (TVCatchup: internet retransmission of a terrestrial broadcast). -/
  differentTechnicalMeans : Bool
  /-- The initial communication was authorised by the rightholder. -/
  initialAuthorised : Bool := true
  /-- The public reached was taken into account by the rightholder when authorising the
      initial communication (otherwise it is a "new public", SGAE, Svensson). -/
  publicTakenIntoAccount : Bool
  deriving DecidableEq, Repr

/-- The public criterion. -/
def Communication.isPublic (c : Communication) : Bool :=
  c.indeterminate && c.fairlyLargeNumber

/-- New public or different technical means: needed when the work has already been
    communicated with authorisation. With no authorised initial communication any public
    is a new public. -/
def Communication.newPublicOrMeans (c : Communication) : Bool :=
  c.differentTechnicalMeans || !c.initialAuthorised || !c.publicTakenIntoAccount

/-- Art. 3(1): the act is a communication to the public, the cumulative CJEU test. -/
def Communication.isCommunicationToPublic (c : Communication) : Bool :=
  c.deliberateIntervention && c.isPublic && c.newPublicOrMeans

/-- No act of communication, no infringement (Stim and SAMI). -/
theorem no_intervention_no_communication (c : Communication)
    (h : c.deliberateIntervention = false) : c.isCommunicationToPublic = false := by
  simp [Communication.isCommunicationToPublic, h]

/-- A different technical means suffices without any new public (TVCatchup). -/
theorem different_means_suffices (c : Communication) (h1 : c.deliberateIntervention = true)
    (h2 : c.isPublic = true) (h3 : c.differentTechnicalMeans = true) :
    c.isCommunicationToPublic = true := by
  simp [Communication.isCommunicationToPublic, Communication.newPublicOrMeans, h1, h2, h3]

/-- Same means, authorised initial communication, public already taken into account: no
    communication to the public (Svensson). -/
theorem no_new_public_same_means (c : Communication) (h1 : c.differentTechnicalMeans = false)
    (h2 : c.initialAuthorised = true) (h3 : c.publicTakenIntoAccount = true) :
    c.isCommunicationToPublic = false := by
  simp [Communication.isCommunicationToPublic, Communication.newPublicOrMeans, h1, h2, h3]

/-- Art. 3(3): the communication and making available rights are never exhausted: each new
    act needs its own authorisation, so a list of prior authorised acts plays no role. -/
def communicationExhausted (_priorAuthorisedActs : Nat) : Bool := false

/-- Art. 3(3): no exhaustion, however many acts were authorised before. -/
theorem communication_never_exhausted (n : Nat) : communicationExhausted n = false := rfl

/-! ### Hyperlinks -/

/-- A hyperlink or framing to a work on another site. -/
structure Link where
  /-- The target is published with the rightholder's consent. -/
  targetAuthorised : Bool
  /-- The target is freely accessible to all internet users. -/
  targetFreelyAccessible : Bool
  /-- The link circumvents a restriction or a technological measure adopted or imposed by the
      rightholder against framing or access (Svensson para. 31, VG Bild-Kunst). -/
  circumventsRestriction : Bool := false
  /-- The linker knew or ought to have known that the target was unlawful (GS Media). -/
  knewUnlawful : Bool := false
  /-- The link is posted for profit (GS Media para. 51). -/
  forProfit : Bool := false
  /-- For profit: the linker has rebutted the presumption of knowledge (GS Media para. 51). -/
  rebutsPresumption : Bool := false
  deriving DecidableEq, Repr

/-- GS Media: knowledge of unlawfulness, presumed for links posted for profit. -/
def Link.knowledge (l : Link) : Bool :=
  l.knewUnlawful || (l.forProfit && !l.rebutsPresumption)

/-- Art. 3(1) applied to links (Svensson, GS Media, VG Bild-Kunst): a link to a freely
    accessible work posted with consent is no communication to the public (no new public),
    unless it circumvents a restriction; a link to unlawfully posted content is one when the
    linker knew or is presumed to know it. Copying and reposting is not a link (Renckhoff). -/
def Link.isCommunicationToPublic (l : Link) : Bool :=
  if l.targetAuthorised then l.circumventsRestriction || !l.targetFreelyAccessible
  else l.knowledge

/-- Svensson: a plain link to a freely accessible authorised work is lawful. -/
theorem svensson (l : Link) (h1 : l.targetAuthorised = true) (h2 : l.targetFreelyAccessible = true)
    (h3 : l.circumventsRestriction = false) : l.isCommunicationToPublic = false := by
  simp [Link.isCommunicationToPublic, h1, h2, h3]

/-- GS Media: a for-profit link to unlawful content is a communication unless the
    presumption of knowledge is rebutted. -/
theorem gs_media_profit (l : Link) (h1 : l.targetAuthorised = false) (h2 : l.forProfit = true)
    (h3 : l.rebutsPresumption = false) : l.isCommunicationToPublic = true := by
  simp [Link.isCommunicationToPublic, Link.knowledge, h1, h2, h3]

/-- GS Media: a non-profit link posted without knowledge of unlawfulness is not. -/
theorem gs_media_no_knowledge (l : Link) (h1 : l.targetAuthorised = false)
    (h2 : l.forProfit = false) (h3 : l.knewUnlawful = false) :
    l.isCommunicationToPublic = false := by
  simp [Link.isCommunicationToPublic, Link.knowledge, h1, h2, h3]

/-- VG Bild-Kunst: framing that circumvents protective measures is always a communication to
    the public. -/
theorem framing_circumvention (l : Link) (h : l.circumventsRestriction = true) :
    l.isCommunicationToPublic = true ∨ l.targetAuthorised = false := by
  cases ht : l.targetAuthorised <;> simp [Link.isCommunicationToPublic, ht, h]

/-! ## Distribution and exhaustion (Art. 4) -/

/-- A dealing with an original or a copy. -/
structure Dealing where
  /-- The object is a tangible copy (Tom Kabinet: an e-book download is a making available
      under Art. 3, not a distribution; recital 28). -/
  tangible : Bool
  /-- A transfer of ownership, by sale or otherwise (Peek and Cloppenburg: making available
      for use without ownership transfer is not distribution). -/
  transferOfOwnership : Bool
  /-- An offer for sale or targeted advertising to the public in a Member State, even
      without transfer (Dimensione Direct). -/
  offerOrAdvertising : Bool := false
  /-- The transfer takes place in the Union (EEA not modelled). -/
  inUnion : Bool
  /-- Made by the rightholder or with his consent. -/
  byOrWithConsent : Bool
  deriving DecidableEq, Repr

/-- Art. 4(1): the dealing is an act of distribution to the public. -/
def Dealing.isDistribution (d : Dealing) : Bool :=
  d.tangible && (d.transferOfOwnership || d.offerOrAdvertising)

/-- Art. 4(2): the dealing exhausts the distribution right in the object concerned: first
    sale or other transfer of ownership in the Union by or with consent of the rightholder.
    Laserdisken: no international exhaustion. -/
def Dealing.exhausts (d : Dealing) : Bool :=
  d.tangible && d.transferOfOwnership && d.inUnion && d.byOrWithConsent

/-- The distribution right in a copy is exhausted if some earlier dealing with that same
    object exhausted it. Art and Allposters: transferring the image to a new medium creates a
    new object, so its history starts empty. -/
def exhaustedBy (history : List Dealing) : Bool := history.any Dealing.exhausts

/-- Laserdisken: a sale outside the Union, even with consent, never exhausts. -/
theorem no_international_exhaustion (d : Dealing) (h : d.inUnion = false) :
    d.exhausts = false := by
  simp [Dealing.exhausts, h]

/-- Tom Kabinet: there is no exhaustion for intangible copies. -/
theorem no_digital_exhaustion (d : Dealing) (h : d.tangible = false) : d.exhausts = false := by
  simp [Dealing.exhausts, h]

/-- An exhausting dealing is itself a distribution. -/
theorem exhausts_isDistribution (d : Dealing) (h : d.exhausts = true) :
    d.isDistribution = true := by
  simp [Dealing.exhausts, Dealing.isDistribution] at *
  simp [h.1.1.1, h.1.1.2]

/-- Exhaustion is monotone: once exhausted, later dealings do not revive the right. -/
theorem exhausted_mono (h₁ h₂ : List Dealing) (h : exhaustedBy h₁ = true) :
    exhaustedBy (h₁ ++ h₂) = true := by
  simp [exhaustedBy, List.any_append] at *
  exact Or.inl h

/-! ## Exceptions and limitations (Art. 5) -/

/-- The optional exceptions of Art. 5(2) and (3): an exhaustive list (Funke Medien, Spiegel
    Online: no exception outside the list, not even for freedom of expression). -/
inductive Exception where
  /-- 5(2)(a) reprography (not sheet music), fair compensation. -/
  | reprography
  /-- 5(2)(b) private copying by natural persons, fair compensation. -/
  | privateCopying
  /-- 5(2)(c) specific acts of reproduction by libraries, educational establishments,
      museums, archives (as amended by 2019/790). -/
  | institutionReproduction
  /-- 5(2)(d) ephemeral recordings by broadcasters. -/
  | ephemeralRecording
  /-- 5(2)(e) broadcasts reproduced by non-commercial social institutions, fair compensation. -/
  | socialInstitutions
  /-- 5(3)(a) illustration for teaching or scientific research (as amended by 2019/790). -/
  | teachingResearch
  /-- 5(3)(b) people with a disability (as amended by 2017/1564). -/
  | disability
  /-- 5(3)(c) press reviews and reporting of current events. -/
  | pressCurrentEvents
  /-- 5(3)(d) quotation. -/
  | quotation
  /-- 5(3)(e) public security, administrative, parliamentary or judicial proceedings. -/
  | publicSecurity
  /-- 5(3)(f) political speeches and public lectures. -/
  | politicalSpeeches
  /-- 5(3)(g) religious or official celebrations. -/
  | celebrations
  /-- 5(3)(h) works located permanently in public places (freedom of panorama). -/
  | panorama
  /-- 5(3)(i) incidental inclusion. -/
  | incidentalInclusion
  /-- 5(3)(j) advertising the exhibition or sale of artistic works. -/
  | artExhibitionAdvertising
  /-- 5(3)(k) caricature, parody or pastiche. -/
  | parodyPastiche
  /-- 5(3)(l) demonstration or repair of equipment. -/
  | equipmentRepair
  /-- 5(3)(m) reconstruction of a building. -/
  | buildingReconstruction
  /-- 5(3)(n) dedicated terminals in institutions. -/
  | dedicatedTerminals
  /-- 5(3)(o) analogue uses of minor importance (grandfathered). -/
  | minorAnalogue
  deriving DecidableEq, Repr

/-- All optional exceptions. -/
def Exception.all : List Exception :=
  [.reprography, .privateCopying, .institutionReproduction, .ephemeralRecording,
   .socialInstitutions, .teachingResearch, .disability, .pressCurrentEvents, .quotation,
   .publicSecurity, .politicalSpeeches, .celebrations, .panorama, .incidentalInclusion,
   .artExhibitionAdvertising, .parodyPastiche, .equipmentRepair, .buildingReconstruction,
   .dedicatedTerminals, .minorAnalogue]

/-- The list is complete. -/
theorem Exception.mem_all (e : Exception) : e ∈ Exception.all := by
  cases e <;> simp [Exception.all]

/-- Five exceptions in Art. 5(2) and fifteen in Art. 5(3). -/
theorem Exception.all_length : Exception.all.length = 20 := rfl

/-- Art. 5(2) exceptions (reproduction only). -/
def Exception.inParagraph2 : Exception → Bool
  | .reprography | .privateCopying | .institutionReproduction | .ephemeralRecording
  | .socialInstitutions => true
  | _ => false

/-- Arts. 5(2), 5(3) and 5(4): the rights an exception may cover. Paragraph 2 covers
    reproduction; paragraph 3 reproduction and communication or making available; paragraph 4
    extends both to distribution, to the extent justified by the purpose. -/
def Exception.covers (e : Exception) : Right → Bool
  | .reproduction => true
  | .communication | .makingAvailable => !e.inParagraph2
  | .distribution => true

/-- Art. 5(2): a private copying law never authorises making available (VCAST: a cloud
    service retransmitting broadcasts to users is a communication outside 5(2)(b)). -/
theorem privateCopying_no_making_available :
    Exception.privateCopying.covers .makingAvailable = false := rfl

/-- Fair compensation is a condition of 5(2)(a), (b) and (e). -/
def Exception.requiresFairCompensation : Exception → Bool
  | .reprography | .privateCopying | .socialInstitutions => true
  | _ => false

/-- The source, including the author's name, must be indicated unless impossible:
    5(3)(a), (c), (d), (f). -/
def Exception.requiresSource : Exception → Bool
  | .teachingResearch | .pressCurrentEvents | .quotation | .politicalSpeeches => true
  | _ => false

/-- The use must be non-commercial: 5(2)(b), (c), (e), 5(3)(a), (b). -/
def Exception.requiresNonCommercial : Exception → Bool
  | .privateCopying | .institutionReproduction | .socialInstitutions | .teachingResearch
  | .disability => true
  | _ => false

/-- Art. 6(4) first subparagraph: exceptions whose beneficiaries Member States must enable
    against technological measures. -/
def Exception.tpmMandatory : Exception → Bool
  | .reprography | .institutionReproduction | .ephemeralRecording | .socialInstitutions
  | .teachingResearch | .disability | .publicSecurity => true
  | _ => false

/-- Art. 6(4) second subparagraph: private copying may (optionally) be enabled. -/
def Exception.tpmOptional : Exception → Bool
  | .privateCopying => true
  | _ => false

/-- Quotation and parody are not enforceable against technological measures. -/
theorem quotation_parody_not_privileged :
    Exception.quotation.tpmMandatory = false ∧ Exception.parodyPastiche.tpmMandatory = false ∧
      Exception.quotation.tpmOptional = false :=
  ⟨rfl, rfl, rfl⟩

/-- Seven exceptions are privileged under Art. 6(4) first subparagraph. -/
theorem tpmMandatory_count : (Exception.all.filter Exception.tpmMandatory).length = 7 := rfl

/-- Art. 5(5) three-step test: certain special cases, no conflict with a normal exploitation,
    no unreasonable prejudice to the legitimate interests of the rightholder. -/
structure ThreeStep where
  specialCase : Bool
  noConflictNormalExploitation : Bool
  noUnreasonablePrejudice : Bool
  deriving DecidableEq, Repr

/-- Art. 5(5): the three steps are cumulative. -/
def ThreeStep.passes (t : ThreeStep) : Bool :=
  t.specialCase && t.noConflictNormalExploitation && t.noUnreasonablePrejudice

/-- National law: the optional exceptions a Member State has transposed. -/
structure NationalLaw where
  exceptions : List Exception
  /-- Art. 6(4) second subparagraph exercised for private copying. -/
  tpmPrivateCopying : Bool := false
  deriving DecidableEq, Repr

/-- A use claimed under an exception. -/
structure Use where
  exception : Exception
  right : Right
  /-- The conditions specific to the exception are met (see the specific predicates). -/
  specificConditions : Bool
  nonCommercial : Bool := true
  sourceIndicatedOrImpossible : Bool := true
  /-- Fair compensation is provided for by national law. -/
  fairCompensationProvided : Bool := true
  threeStep : ThreeStep
  deriving DecidableEq, Repr

/-- Art. 5(2) to (5): a use is permitted under national law. The exception must be
    transposed, cover the right, meet its conditions and pass the three-step test. -/
def Use.permitted (law : NationalLaw) (u : Use) : Bool :=
  law.exceptions.contains u.exception && u.exception.covers u.right && u.specificConditions &&
    (!u.exception.requiresNonCommercial || u.nonCommercial) &&
    (!u.exception.requiresSource || u.sourceIndicatedOrImpossible) &&
    (!u.exception.requiresFairCompensation || u.fairCompensationProvided) &&
    u.threeStep.passes

/-- An exception not transposed by the Member State does not apply (they are optional). -/
theorem not_transposed (law : NationalLaw) (u : Use)
    (h : law.exceptions.contains u.exception = false) : u.permitted law = false := by
  simp only [Use.permitted, h, Bool.false_and]

/-- Art. 5(5): failing any step of the three-step test defeats every exception. -/
theorem threeStep_necessary (law : NationalLaw) (u : Use) (h : u.threeStep.passes = false) :
    u.permitted law = false := by
  simp [Use.permitted, h]

/-- Adding exceptions to national law never makes a permitted use unlawful. -/
theorem permitted_mono (l₁ l₂ : NationalLaw) (u : Use)
    (hsub : ∀ e, l₁.exceptions.contains e = true → l₂.exceptions.contains e = true)
    (h : u.permitted l₁ = true) : u.permitted l₂ = true := by
  unfold Use.permitted at *
  simp only [Bool.and_eq_true] at *
  obtain ⟨⟨⟨⟨⟨⟨h1, h2⟩, h3⟩, h4⟩, h5⟩, h6⟩, h7⟩ := h
  exact ⟨⟨⟨⟨⟨⟨hsub _ h1, h2⟩, h3⟩, h4⟩, h5⟩, h6⟩, h7⟩

/-! ### Art. 5(1): temporary acts of reproduction (mandatory) -/

/-- The five cumulative conditions of Art. 5(1) (Infopaq para. 54). -/
structure TemporaryCopy where
  temporary : Bool
  transientOrIncidental : Bool
  integralEssentialPartOfProcess : Bool
  /-- Sole purpose: transmission between third parties by an intermediary. -/
  forIntermediaryTransmission : Bool
  /-- Sole purpose: a lawful use, authorised or not restricted by law (Premier League);
      streaming from a manifestly unlawful source is not (Filmspeler). -/
  forLawfulUse : Bool
  noIndependentEconomicSignificance : Bool
  /-- Art. 5(5) applies to 5(1) too (PRCA: on-screen and cache copies pass). -/
  threeStep : ThreeStep
  deriving DecidableEq, Repr

/-- Art. 5(1): the copy is exempted from the reproduction right. Mandatory: no national
    choice is involved. -/
def TemporaryCopy.exempt (t : TemporaryCopy) : Bool :=
  t.temporary && t.transientOrIncidental && t.integralEssentialPartOfProcess &&
    (t.forIntermediaryTransmission || t.forLawfulUse) && t.noIndependentEconomicSignificance &&
    t.threeStep.passes

/-- Filmspeler: an end user streaming from an unlawful source, not as intermediary, is not
    exempted. -/
theorem filmspeler (t : TemporaryCopy) (h1 : t.forIntermediaryTransmission = false)
    (h2 : t.forLawfulUse = false) : t.exempt = false := by
  simp [TemporaryCopy.exempt, h1, h2]

/-! ### Art. 5(2)(b): private copying -/

/-- A copy claimed as a private copy. -/
structure PrivateCopy where
  byNaturalPerson : Bool
  forPrivateUse : Bool
  /-- Ends neither directly nor indirectly commercial. -/
  nonCommercialEnds : Bool
  /-- The source is lawful (ACI Adam: copies from unlawful sources are excluded). -/
  lawfulSource : Bool
  /-- The copy is made by the natural person himself or a third party acting for him,
      without communication to the public (VCAST, Austro-Mechana C-433/20: cloud storage is a
      medium). -/
  noCommunicationInvolved : Bool := true
  deriving DecidableEq, Repr

/-- Art. 5(2)(b) specific conditions. -/
def PrivateCopy.conditions (p : PrivateCopy) : Bool :=
  p.byNaturalPerson && p.forPrivateUse && p.nonCommercialEnds && p.lawfulSource &&
    p.noCommunicationInvolved

/-- ACI Adam: a copy from an unlawful source is never a private copy. -/
theorem aci_adam (p : PrivateCopy) (h : p.lawfulSource = false) : p.conditions = false := by
  simp [PrivateCopy.conditions, h]

/-- A private copying levy scheme on equipment. -/
structure Levy where
  /-- Applied to equipment supplied to natural persons for private use. -/
  chargedOnPrivateEquipment : Bool
  /-- Also applied indiscriminately to equipment acquired by businesses for clearly
      non-private purposes. -/
  indiscriminateBusinessUse : Bool
  /-- Exemption or reimbursement exists for such professional users (Copydan, Microsoft
      Mobile Sales C-110/15). -/
  professionalReimbursement : Bool
  deriving DecidableEq, Repr

/-- Padawan: the levy is compatible with "fair compensation" only if it is not applied
    indiscriminately to professional equipment, unless a reimbursement scheme exists. -/
def Levy.compatible (l : Levy) : Bool :=
  l.chargedOnPrivateEquipment && (!l.indiscriminateBusinessUse || l.professionalReimbursement)

/-! ### Art. 5(3)(d) quotation and 5(3)(k) parody and pastiche -/

/-- A quotation (Painer, Pelham, Spiegel Online, Funke Medien). -/
structure Quotation where
  /-- The quoted work has already been lawfully made available to the public. -/
  lawfullyMadeAvailable : Bool
  /-- Source and author indicated, unless impossible. -/
  sourceIndicatedOrImpossible : Bool
  /-- Fair practice. -/
  fairPractice : Bool
  /-- Extent required by the specific purpose. -/
  withinPurposeExtent : Bool
  /-- Purpose such as criticism or review: entering into dialogue with the quoted work
      (Pelham para. 71; the quotation must be identifiable). -/
  dialogue : Bool
  deriving DecidableEq, Repr

/-- Art. 5(3)(d) conditions. -/
def Quotation.conditions (q : Quotation) : Bool :=
  q.lawfullyMadeAvailable && q.sourceIndicatedOrImpossible && q.fairPractice &&
    q.withinPurposeExtent && q.dialogue

/-- A parody, caricature or pastiche (Deckmyn; Pelham II). -/
structure Parody where
  /-- Evokes one or more existing works. -/
  evokesExistingWork : Bool
  /-- Is noticeably different from them. -/
  noticeablyDifferent : Bool
  /-- Parody and caricature: an expression of humour or mockery (Deckmyn). -/
  humourOrMockery : Bool
  /-- Pastiche: the pastiche character is recognisable to a person familiar with the source
      (Pelham II). -/
  recognisableAsPastiche : Bool
  /-- A concealed imitation or plagiarism (excluded from pastiche, Pelham II). -/
  concealedImitation : Bool := false
  /-- Fair balance with the rights of the author (Deckmyn: e.g. no discriminatory
      message). -/
  fairBalance : Bool
  deriving DecidableEq, Repr

/-- Art. 5(3)(k) conditions: parody or caricature, or pastiche. -/
def Parody.conditions (p : Parody) : Bool :=
  p.evokesExistingWork && p.noticeablyDifferent && p.fairBalance &&
    (p.humourOrMockery || (p.recognisableAsPastiche && !p.concealedImitation))

/-- Pelham II: pastiche is not a catch-all; a concealed imitation without humour is never
    covered. -/
theorem pastiche_not_catch_all (p : Parody) (h1 : p.humourOrMockery = false)
    (h2 : p.concealedImitation = true) : p.conditions = false := by
  simp [Parody.conditions, h1, h2]

/-! ## Technological measures and rights-management information (Arts. 6 and 7) -/

/-- A technological measure (Art. 6(3)). -/
structure Measure where
  /-- Designed to prevent or restrict acts not authorised by the rightholder. -/
  restrictsUnauthorisedActs : Bool
  /-- Controlled through an access control or protection process that achieves the
      protection objective ("effective"). -/
  achievesObjective : Bool
  /-- Nintendo: protection is limited to measures preventing acts requiring authorisation,
      and must be proportionate (alternatives with less interference with lawful uses). -/
  proportionate : Bool := true
  deriving DecidableEq, Repr

/-- Art. 6(3): an effective technological measure enjoying protection. -/
def Measure.protected (m : Measure) : Bool :=
  m.restrictsUnauthorisedActs && m.achievesObjective && m.proportionate

/-- Art. 6(1): circumvention liability: a protected measure, circumvented in the knowledge, or
    with reasonable grounds to know, of pursuing that objective. -/
def circumventionLiable (m : Measure) (knowledge : Bool) : Bool := m.protected && knowledge

/-- A device, product, component or service (Art. 6(2)). -/
structure Device where
  promotedForCircumvention : Bool
  onlyLimitedOtherPurpose : Bool
  primarilyDesignedForCircumvention : Bool
  /-- One of the commercial acts: manufacture, import, distribution, sale, rental,
      advertisement, possession for commercial purposes, provision of services. -/
  commercialDealing : Bool
  deriving DecidableEq, Repr

/-- Art. 6(2): the dealing is prohibited if any of (a), (b), (c) holds for a protected measure.
    Nintendo: the purpose of the device and its other commercially significant uses are
    assessed. -/
def Device.prohibited (d : Device) (m : Measure) : Bool :=
  m.protected && d.commercialDealing &&
    (d.promotedForCircumvention || d.onlyLimitedOtherPurpose ||
      d.primarilyDesignedForCircumvention)

/-- Art. 6(4): a beneficiary's claim to the means of benefiting from an exception. -/
structure BeneficiaryClaim where
  exception : Exception
  /-- Legal access to the work. -/
  legalAccess : Bool
  /-- Voluntary measures already taken by rightholders (agreements). -/
  voluntaryMeasures : Bool
  /-- Work made available on demand on agreed contractual terms (fourth subparagraph). -/
  onDemandContractual : Bool
  /-- For private copying: rightholders already made private copies possible. -/
  privateCopyAlreadyPossible : Bool := false
  deriving DecidableEq, Repr

/-- Art. 6(4): the Member State must (or, for private copying, may) intervene. -/
def BeneficiaryClaim.stateMustEnsure (law : NationalLaw) (c : BeneficiaryClaim) : Bool :=
  law.exceptions.contains c.exception && c.legalAccess && !c.voluntaryMeasures &&
    !c.onDemandContractual &&
    (c.exception.tpmMandatory ||
      (c.exception.tpmOptional && law.tpmPrivateCopying && !c.privateCopyAlreadyPossible))

/-- Art. 6(4) fourth subparagraph: on-demand services on contractual terms are immune. -/
theorem on_demand_immune (law : NationalLaw) (c : BeneficiaryClaim)
    (h : c.onDemandContractual = true) : c.stateMustEnsure law = false := by
  simp [BeneficiaryClaim.stateMustEnsure, h]

/-- Art. 7: a rights-management information act. -/
structure RMIAct where
  /-- Removal or alteration of electronic RMI, or dealing in works from which it was removed
      (Art. 7(1)(a) or (b)). -/
  removalOrDealing : Bool
  knowingly : Bool
  withoutAuthority : Bool
  /-- Knows or has reasonable grounds to know that this induces, enables, facilitates or
      conceals an infringement. -/
  knowsInfringementLink : Bool
  deriving DecidableEq, Repr

/-- Art. 7(1): protection against the act. -/
def RMIAct.prohibited (a : RMIAct) : Bool :=
  a.removalOrDealing && a.knowingly && a.withoutAuthority && a.knowsInfringementLink

/-! ## Sanctions and application in time (Arts. 8 and 10) -/

/-- Art. 8(3): an injunction against an intermediary whose services are used by a third party
    to infringe; no liability of the intermediary is required (UPC Telekabel C-314/12). -/
def injunctionAvailable (servicesUsedByThirdPartyToInfringe : Bool) : Bool :=
  servicesUsedByThirdPartyToInfringe

/-- Art. 10(1): the Directive applies to works protected on 22 December 2002 or meeting the
    protection criteria. Art. 10(2): acts concluded and rights acquired before that date are
    unaffected. -/
def appliesToWork (protectedOnReferenceDate meetsCriteria : Bool) : Bool :=
  protectedOnReferenceDate || meetsCriteria

/-- Art. 10(2): an act concluded before 22 December 2002 is not affected. -/
def actAffected (concludedOn : Date) : Bool := decide (infoSocReferenceDate ≤ concludedOn)

/-- Art. 12(1): the reports fall every three years, on 22 December. -/
theorem infoSocReport_interval (n : Nat) :
    (infoSocReportDue (n + 1)).year = (infoSocReportDue n).year + 3 := by
  simp [infoSocReportDue]; omega

/-! # Part II. Directive 93/83/EEC (satellite and cable) -/

/-- 93/83 Art. 14(1): transposition date, 1 January 1995. -/
def satCabDate : Date := ⟨1995, 1, 1⟩

/-- Art. 7(2): date from which pre-existing agreements are subject to Arts. 1(2), 2, 3. -/
def agreementsDate : Date := ⟨2000, 1, 1⟩

/-- Art. 8(2): statutory licences in operation on 31 July 1991 could be kept until
    31 December 1997. -/
def statutoryLicenceRefDate : Date := ⟨1991, 7, 31⟩
def statutoryLicenceEnd : Date := ⟨1997, 12, 31⟩

/-- Art. 12(3): national bodies on unreasonable refusal could be kept for eight years from
    1 January 1995, that is before 1 January 2003. -/
def bodyRetentionEnd : Date := ⟨2003, 1, 1⟩

/-! ## Satellite: country of origin (Art. 1(2)) -/

/-- A transmission by satellite. -/
structure SatelliteTransmission where
  /-- Art. 1(1): the satellite operates on broadcast bands, or on point-to-point bands with
      comparable individual reception. -/
  qualifyingSatellite : Bool := true
  /-- Signals intended for reception by the public. -/
  forPublic : Bool := true
  /-- The State where the broadcasting organisation introduces the signals into the
      uninterrupted chain (uplink chain) under its control and responsibility. -/
  introductionState : Country
  /-- That non-Union State provides the level of protection of Chapter II. -/
  thirdStateAdequate : Bool := false
  /-- Member State of an uplink station used, if any. -/
  uplinkState : Option Country := none
  /-- Principal establishment in the Union of a broadcasting organisation that commissioned
      the act, if any. -/
  commissioningBroadcasterSeat : Option Country := none
  encrypted : Bool := false
  /-- Decryption means provided to the public by or with the consent of the broadcaster. -/
  decryptionProvided : Bool := false
  deriving DecidableEq, Repr

/-- Art. 1(2)(a) and (c): there is a communication to the public by satellite. -/
def SatelliteTransmission.isCommunication (s : SatelliteTransmission) : Bool :=
  s.qualifyingSatellite && s.forPublic && (!s.encrypted || s.decryptionProvided)

/-- Who the Chapter II rights are exercisable against. -/
inductive LiablePerson where
  | broadcaster
  | uplinkOperator
  deriving DecidableEq, Repr

/-- Art. 1(2)(b) and (d): the single Member State where the act occurs, and against whom the
    rights are exercisable. `none`: no Union law act (outside the Union, or no communication).
    The places of reception are irrelevant. -/
def SatelliteTransmission.origin (s : SatelliteTransmission) :
    Option (Country × LiablePerson) :=
  if !s.isCommunication then none
  else if isMemberState s.introductionState then some (s.introductionState, .broadcaster)
  else if s.thirdStateAdequate then none
  else match s.uplinkState with
    | some u => if isMemberState u then some (u, .uplinkOperator) else
        match s.commissioningBroadcasterSeat with
        | some b => if isMemberState b then some (b, .broadcaster) else none
        | none => none
    | none =>
        match s.commissioningBroadcasterSeat with
        | some b => if isMemberState b then some (b, .broadcaster) else none
        | none => none

/-- Art. 1(2)(b): when the signals are introduced in a Member State, the act occurs there and
    only there. -/
theorem origin_introduction (s : SatelliteTransmission) (h1 : s.isCommunication = true)
    (h2 : isMemberState s.introductionState = true) :
    s.origin = some (s.introductionState, .broadcaster) := by
  simp [SatelliteTransmission.origin, h1, h2]

/-- The place of origin, when any, is a Member State. -/
theorem origin_memberState (s : SatelliteTransmission) (c : Country) (p : LiablePerson)
    (h : s.origin = some (c, p)) : isMemberState c = true := by
  unfold SatelliteTransmission.origin at h
  split at h
  · simp at h
  · split at h
    · simp at h; rw [← h.1]; assumption
    · split at h
      · simp at h
      · split at h
        · split at h
          · simp at h; rw [← h.1]; assumption
          · split at h
            · split at h
              · simp at h; rw [← h.1]; assumption
              · simp at h
            · simp at h
        · split at h
          · split at h
            · simp at h; rw [← h.1]; assumption
            · simp at h
          · simp at h

/-- Art. 1(2)(c): encrypted signals without decryption means offered with consent are not a
    communication to the public by satellite. -/
theorem encrypted_no_origin (s : SatelliteTransmission) (h1 : s.encrypted = true)
    (h2 : s.decryptionProvided = false) : s.origin = none := by
  simp [SatelliteTransmission.origin, SatelliteTransmission.isCommunication, h1, h2]

/-! ## Acquisition of satellite rights (Arts. 1(5), 3, 7) -/

/-- Art. 1(5): the principal director of a cinematographic or audiovisual work is its author
    or one of its authors; other co-authors are a Member State option. -/
def isAuthorOfFilm (isPrincipalDirector nationalCoAuthor : Bool) : Bool :=
  isPrincipalDirector || nationalCoAuthor

/-- Art. 3(2): extension of a collective agreement to unrepresented rightholders. -/
structure Extension where
  memberStateProvides : Bool
  /-- The satellite communication simulcasts a terrestrial broadcast by the same
      broadcaster. -/
  simulcastSameBroadcaster : Bool
  /-- The unrepresented rightholder may opt out at any time. -/
  optOutAvailable : Bool
  /-- Art. 3(3): cinematographic works (and analogous works) are excluded. -/
  cinematographic : Bool
  deriving DecidableEq, Repr

/-- Arts. 3(1) to (3): satellite rights are acquired only by agreement; the extended collective
    licence is the sole exception. -/
def Extension.valid (e : Extension) : Bool :=
  e.memberStateProvides && e.simulcastSameBroadcaster && e.optOutAvailable && !e.cinematographic

/-- Art. 3(3): no extended licence for films. -/
theorem no_extension_films (e : Extension) (h : e.cinematographic = true) :
    e.valid = false := by
  simp [Extension.valid, h]

/-- Art. 7(2): an agreement in force on 1 January 1995 is subject to Arts. 1(2), 2 and 3 on
    a given date if it expires after 1 January 2000 and that date is on or after it.
    Agreements concluded on or after 1 January 1995 are subject at once. -/
def agreementSubject (concluded expiry onDate : Date) : Bool :=
  if satCabDate ≤ concluded then true
  else decide (agreementsDate < expiry) && decide (agreementsDate ≤ onDate)

/-- Art. 7(3): an old co-production agreement dividing rights by territory without a satellite
    clause: the satellite authorisation needs the prior consent of the holder of the
    exclusivity that would be prejudiced. -/
def coproductionConsentNeeded (concludedBefore1995 geographicalDivision noSatelliteDistinction
    prejudicesExclusivity : Bool) : Bool :=
  concludedBefore1995 && geographicalDivision && noSatelliteDistinction && prejudicesExclusivity

/-! ## Cable retransmission (Arts. 1(3), 8 to 12) -/

/-- A retransmission (Art. 1(3) as amended by 2019/789). -/
structure Retransmission where
  simultaneous : Bool
  unalteredUnabridged : Bool
  /-- By a cable or microwave system (other technologies: Art. 4 of 2019/789). -/
  byCableOrMicrowave : Bool
  forPublic : Bool
  /-- The initial transmission, by wire or over the air including satellite, of TV or radio
      programmes intended for the public, comes from another Member State. -/
  initialFromOtherMemberState : Bool
  deriving DecidableEq, Repr

/-- Art. 1(3): a cable retransmission. Since 2019/789 it does not matter how the operator
    obtains the signals. -/
def Retransmission.isCableRetransmission (r : Retransmission) : Bool :=
  r.simultaneous && r.unalteredUnabridged && r.byCableOrMicrowave && r.forPublic &&
    r.initialFromOtherMemberState

/-- A rightholder in a cable retransmission. -/
structure CableRightholder where
  /-- A broadcasting organisation exercising rights in its own transmission (Art. 10). -/
  broadcasterOwnTransmission : Bool
  /-- Collecting society to which he transferred management, if any. -/
  memberOf : Option String
  /-- His choice among several societies managing the category (Art. 9(2)). -/
  choice : Option String := none
  deriving DecidableEq, Repr

/-- Arts. 9(1) and 10: the right may be exercised individually only by a broadcaster for its
    own transmission; otherwise only through a collecting society. -/
def mayExerciseIndividually (h : CableRightholder) : Bool := h.broadcasterOwnTransmission

/-- Art. 9(2): the collecting society that exercises the rightholder's cable retransmission
    right. `managing` lists the societies managing rights of that category. -/
def mandatedSociety (h : CableRightholder) (managing : List String) : Option String :=
  if h.broadcasterOwnTransmission then none
  else match h.memberOf with
    | some s => some s
    | none =>
      match managing with
      | [s] => some s
      | [] => none
      | s :: _ =>
        match h.choice with
        | some c => if managing.contains c then some c else some s
        | none => none

/-- Art. 9(2): with a single society managing the category, an outsider is represented by it. -/
theorem deemed_mandate (h : CableRightholder) (s : String) (h1 : h.broadcasterOwnTransmission = false)
    (h2 : h.memberOf = none) : mandatedSociety h [s] = some s := by
  simp [mandatedSociety, h1, h2]

/-- Art. 10: broadcasters' own transmissions are outside mandatory collective management. -/
theorem broadcaster_exempt (h : CableRightholder) (hb : h.broadcasterOwnTransmission = true)
    (managing : List String) : mandatedSociety h managing = none ∧ mayExerciseIndividually h :=
  by simp [mandatedSociety, mayExerciseIndividually, hb]

/-- Art. 9(2): the national claim period for outsiders must be at least three years from the
    retransmission (given in months). -/
def claimPeriodValid (months : Nat) : Bool := months ≥ 36

/-- Art. 9(2): last day on which an outsider can claim, given the national period in months. -/
def claimDeadline (retransmission : Date) (months : Nat) : Date :=
  retransmission.addMonths months

/-- Art. 8(2): a national statutory licence for cable retransmission is lawful on a date only
    if it was in operation on 31 July 1991 and the date is not after 31 December 1997. -/
def statutoryLicenceLawful (inOperation1991 : Bool) (onDate : Date) : Bool :=
  inOperation1991 && decide (onDate ≤ statutoryLicenceEnd)

/-- After 1997 no statutory licence for cable retransmission is lawful. -/
theorem no_statutory_licence_after_1997 (b : Bool) (d : Date) (h : statutoryLicenceEnd < d) :
    statutoryLicenceLawful b d = false := by
  unfold statutoryLicenceLawful
  have : ¬ (d ≤ statutoryLicenceEnd) := by
    intro h'; exact absurd (Nat.lt_of_lt_of_le h h') (Nat.lt_irrefl _)
  simp [this]

/-- Art. 11(3): a mediator's proposal is deemed accepted if no party opposed it within three
    months of its service. Returns whether it is accepted, given the service date and the
    dates of any oppositions, assessed on `today`. -/
def proposalAccepted (served : Date) (oppositions : List Date) (today : Date) : Bool :=
  let deadline := served.addMonths 3
  decide (deadline < today) && !(oppositions.any (fun o => decide (o ≤ deadline)))

/-- Art. 11(3): a timely opposition prevents acceptance. -/
theorem opposition_blocks (served today o : Date) (os : List Date)
    (h : o ≤ served.addMonths 3) : proposalAccepted served (o :: os) today = false := by
  simp [proposalAccepted, h]

/-- Art. 12(2) and (3): a national body on unreasonable refusal could be kept only if it
    existed on 1 January 1995 and before 1 January 2003. -/
def bodyRetained (existedIn1995 : Bool) (onDate : Date) : Bool :=
  existedIn1995 && decide (onDate < bodyRetentionEnd)

/-- Art. 15 of 31993L0083: the act is addressed to the Member States, which are bound by it;
    individuals are reached through the national measures. -/
def art15Addressees : List String := ["Member States"]

/-! ### Art. 14 of 32001L0029: entry into force -/

/-- Art. 14 of 32001L0029: publication in the Official Journal on 22 June 2001. -/
def art14Publication : EuLaw.Time.Date := ⟨2001, 6, 22⟩

/-- Art. 14 of 32001L0029: entry into force on the day of its publication, that is 22 June 2001. -/
def art14EntryIntoForce : EuLaw.Time.Date := ⟨2001, 6, 22⟩

end EuLaw.Copyright.InfoSoc
