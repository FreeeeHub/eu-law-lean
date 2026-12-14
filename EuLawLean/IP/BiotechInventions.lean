import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71
import EuLawLean.IP.PlantVariety

/-!
# Biotechnological inventions: Directive 98/44/EC

Directive 98/44/EC of the European Parliament and of the Council of 6 July 1998 on the legal
protection of biotechnological inventions (OJ L 213, 30.7.1998, p. 13, CELEX 31998L0044),
ELI <http://data.europa.eu/eli/dir/1998/44/oj>.

Version used: the original text `31998L0044`, retrieved from CELLAR on 11 December 2026. CELLAR
records no amending act and no corrigendum, and no consolidated version: the Directive has never
been amended. Pending proposals were not checked against their text; none is modelled.

## Checked figures and rules

* Art. 2(1)(a): biological material is material containing genetic information and capable of
  reproducing itself or being reproduced in a biological system; Art. 2(2): a process for the
  production of plants or animals is essentially biological if it consists entirely of natural
  phenomena such as crossing or selection; Art. 2(3): plant variety as in Art. 5 of Regulation
  (EC) No 2100/94.
* Art. 3: new, inventive, industrially applicable inventions are patentable even if they concern
  biological material; isolated or technically produced material may be the subject of an
  invention even if it previously occurred in nature.
* Art. 4: plant and animal varieties and essentially biological processes are not patentable;
  inventions concerning plants or animals are patentable if their technical feasibility is not
  confined to a particular variety; microbiological and other technical processes and their
  products remain patentable (Art. 4(3)).
* Art. 5: the human body at the various stages of its formation and development, and the simple
  discovery of one of its elements (gene sequences included), are not patentable; an isolated or
  technically produced element may be, even if its structure is identical to the natural one;
  the industrial application of a gene sequence must be disclosed in the application.
* Art. 6(1): no patent where commercial exploitation is contrary to ordre public or morality, not
  merely because it is prohibited by law; Art. 6(2): the four listed exclusions (cloning human
  beings; modifying the human germ line; uses of human embryos for industrial or commercial
  purposes; modifying animals likely to cause suffering without substantial medical benefit to
  man or animal, and the resulting animals).
* Arts. 8 and 9: protection extends to material derived by propagation or multiplication with the
  same characteristics, to material directly obtained by a patented process, and to material in
  which patented genetic information is contained and performs its function (save the human
  body, Art. 5(1)).
* Art. 10: no protection for material obtained from the propagation of material marketed in a
  Member State by the holder or with his consent, where the propagation necessarily results from
  the application for which it was marketed and the material is not used for other propagation.
* Art. 11: the farmer's privilege for plant propagating material (extent and conditions of
  Art. 14 of Regulation 2100/94, reused from `EuLaw.IP.PlantVariety`) and for livestock (not for
  sale for commercial reproduction; extent and conditions set by national law, Art. 11(3)).
* Art. 12: compulsory non-exclusive licences between breeders and patent holders against an
  appropriate royalty, with a cross-licence for the other holder; the two conditions of
  Art. 12(3); the granting authority (Art. 12(4)).
* Art. 13: deposit no later than the filing date with a recognised depositary institution,
  information on the characteristics, name of the institution and accession number; access to
  samples by stage (Art. 13(2)), undertakings (Art. 13(3)), expert-only access for 20 years from
  filing after refusal or withdrawal (Art. 13(4)), time limit for the applicant's requests
  (Art. 13(5)). Art. 14: re-deposit.
* Art. 15(1): transposition by 30 July 2000. Art. 16: reports. Art. 17: entry into force on the
  day of publication, 30 July 1998.

## Case law (operative parts read on CELLAR in this run)

* C-377/98 Netherlands v Parliament and Council, 9 October 2001: the action for annulment of the
  Directive is dismissed (the Directive stands); para. 72 to 74 on Art. 5.
* C-456/03 Commission v Italy, 16 June 2005: failure to transpose Arts. 3(1), 5(2), 6(2) and 8 to
  12 by the Art. 15 deadline.
* C-428/08 Monsanto Technology, 6 July 2010: Art. 9 confers no protection where the patented
  genetic information does not perform its function in the material (soy meal), even if it did
  previously or could again; Art. 9 is an exhaustive harmonisation.
* C-34/10 Brüstle, 18 October 2011: what is a human embryo (fertilised ovum, ovum with a
  transplanted nucleus, parthenote; stem cells from a blastocyst left to the national court);
  scientific research is an industrial or commercial purpose, only use for therapeutic or
  diagnostic purposes applied to the embryo and useful to it is patentable; the exclusion
  applies where the teaching requires the prior destruction of embryos or their use as base
  material, whatever the stage, even if the description does not mention it.
* C-364/13 International Stem Cell, 18 December 2014: a parthenote is not a human embryo if, in
  the light of current science, it does not in itself have the inherent capacity of developing
  into a human being (for the national court).

## Assumptions

* Art. 2(2): a process is "essentially biological" only if every step is a natural phenomenon;
  one microbiological or other technical step takes it out of Art. 4(1)(b). An empty list of
  steps is not essentially biological. The readings of the European Patent Organisation bodies
  under the EPC are not modelled.
* Art. 3(2) a contrario: non-human biological material simply discovered in its natural state,
  neither isolated nor technically produced, is not an invention (as Art. 5(1) says for human
  elements).
* Art. 5(3) is applied to sequences of human genes, the subject of Art. 5.
* Art. 6(1): the ordre public or morality assessment is an input, made on grounds other than the
  mere legal prohibition of the exploitation; Art. 6(2) is non-exhaustive (recital 38).
* Art. 6(2)(c): the embryo finding for parthenotes (C-364/13) and blastocyst stem cells
  (C-34/10, point 1) is an input for the national court; other cells are not embryos.
* Art. 8(2): material directly obtained through the patented process is protected without a
  further condition; derived material must keep the same characteristics.
* Art. 11(1): the species, own-holding, hybrid and remuneration conditions of Art. 14 of
  Regulation 2100/94 apply as modelled in `EuLaw.IP.PlantVariety`.
* Art. 12(1): the "inasmuch as necessary" limit is an input of the breeder's application only.
* Art. 13(3): the applicant's or proprietor's waiver may concern either undertaking.
* Art. 13(4): the 20 years end on the same date in the twentieth year after filing (as
  Art. 3(2)(c) of Regulation 1182/71); outside that window, and after refusal without a request,
  access follows Art. 13(2)(a) or (b) by the stage reached; access after grant stays open to
  anyone even after revocation (Art. 13(2)(c)).
* Art. 14: the "same terms as those laid down in the Budapest Treaty" are an input.

Not modelled: Art. 1 (obligation to protect under national patent law), Art. 7 (European Group
on Ethics), Art. 18 (addressees), the substantive tests of novelty, inventive step and industrial
application (inputs).
-/

namespace EuLaw.IP.BiotechInventions

open EuLaw.Time
open EuLaw.Time.Reg1182_71 (Period)

/-! ## Dates (Arts. 15 to 17) -/

/-- Art. 17: published in OJ L 213 of 30 July 1998; the Directive entered into force that day. -/
def entryIntoForce : Date := ⟨1998, 7, 30⟩

/-- Art. 15(1): Member States had to transpose by 30 July 2000 (C-456/03: Italy failed for
    Arts. 3(1), 5(2), 6(2) and 8 to 12). -/
def transpositionDeadline : Date := ⟨2000, 7, 30⟩

/-- Art. 16(b): report on basic genetic engineering research within two years of entry into
    force. -/
def researchReportDue : Date := entryIntoForce.addMonths 24

/-- Art. 16(a): the `n`-th human rights report, every five years as from the Art. 15(1) date
    (`n ≥ 1`). -/
def humanRightsReportDue (n : Nat) : Date := transpositionDeadline.addMonths (60 * n)

/-- Art. 16(c): the `n`-th annual report on patent law in biotechnology, as from the Art. 15(1)
    date (`n ≥ 1`). -/
def annualReportDue (n : Nat) : Date := transpositionDeadline.addMonths (12 * n)

/-- Arts. 15(1), 16(b): the research report was due on the transposition date. -/
theorem researchReport_on_transposition : researchReportDue = transpositionDeadline := by decide

/-- Art. 15(1), Art. 17: two years between entry into force and transposition. -/
theorem entryIntoForce_before_transposition : entryIntoForce < transpositionDeadline := by decide

/-- Art. 16(a), (c): every report falls on or after the Art. 15(1) date. -/
theorem reports_after_transposition (n : Nat) :
    transpositionDeadline ≤ humanRightsReportDue n ∧ transpositionDeadline ≤ annualReportDue n :=
  ⟨Date.toDays_le_addMonths (by decide) _, Date.toDays_le_addMonths (by decide) _⟩

/-! ## Definitions (Art. 2) -/

/-- Art. 2(1)(a): a material described by the two elements of the definition. -/
structure Material where
  /-- Contains genetic information. -/
  containsGeneticInformation : Bool
  /-- Capable of reproducing itself or being reproduced in a biological system. -/
  reproducible : Bool
  deriving DecidableEq, Repr

/-- Art. 2(1)(a): biological material. -/
def Material.isBiological (m : Material) : Bool := m.containsGeneticInformation && m.reproducible

/-- Art. 2(2), Art. 4(3): a step of a process for the production of plants or animals. -/
inductive Step where
  /-- Crossing (natural phenomenon, Art. 2(2)). -/
  | crossing
  /-- Selection (natural phenomenon, Art. 2(2)). -/
  | selection
  /-- Another natural phenomenon (Art. 2(2) "such as"). -/
  | otherNatural
  /-- A microbiological step (Art. 2(1)(b), Art. 4(3)). -/
  | microbiological
  /-- Another technical step, e.g. inserting a gene (Art. 4(3)). -/
  | otherTechnical
  deriving DecidableEq, Repr

/-- Art. 2(2): the step is a natural phenomenon. -/
def Step.natural : Step → Bool
  | .crossing | .selection | .otherNatural => true
  | .microbiological | .otherTechnical => false

/-- Art. 2(2): a process is essentially biological if it consists entirely of natural
    phenomena. -/
def essentiallyBiological (steps : List Step) : Bool := !steps.isEmpty && steps.all Step.natural

/-- Art. 2(2), Art. 4(3): one technical step is enough to leave Art. 4(1)(b). -/
theorem technical_step_not_essentially_biological (steps : List Step) (s : Step)
    (hs : s ∈ steps) (h : s.natural = false) : essentiallyBiological steps = false := by
  have hall : steps.all Step.natural = false := List.all_eq_false.mpr ⟨s, hs, by simp [h]⟩
  simp [essentiallyBiological, hall]

/-! ## Patentability (Arts. 3 to 6) -/

/-- Arts. 3(2), 5(1), 5(2): how the claimed material was obtained. -/
inductive Origin where
  /-- Simply discovered in its natural state (Art. 5(1); Art. 3(2) a contrario). -/
  | discoveredInNature
  /-- Isolated from its natural environment or from the human body (Arts. 3(2), 5(2)). -/
  | isolated
  /-- Produced by means of a technical process (Arts. 3(2), 5(2)). -/
  | technicallyProduced
  deriving DecidableEq, Repr

/-- Art. 6(2)(c) as read in C-34/10 Brüstle (point 1) and C-364/13: the human cell at issue. -/
inductive Organism where
  /-- Any human ovum after fertilisation (C-34/10, point 1). -/
  | fertilisedOvum
  /-- A non-fertilised ovum with a transplanted nucleus from a mature cell (C-34/10, point 1). -/
  | nuclearTransferOvum
  /-- A non-fertilised ovum stimulated by parthenogenesis (C-34/10, C-364/13). -/
  | parthenote
  /-- A stem cell obtained from a human embryo at the blastocyst stage (C-34/10, point 1). -/
  | blastocystStemCell
  /-- Any other human cell. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 6(2)(c): human embryo. `finding` is the national court's finding: for a parthenote,
    that it has in itself the inherent capacity of developing into a human being (C-364/13); for
    a blastocyst stem cell, that it is an embryo (C-34/10, point 1). -/
def isHumanEmbryo (o : Organism) (finding : Bool) : Bool :=
  match o with
  | .fertilisedOvum | .nuclearTransferOvum => true
  | .parthenote | .blastocystStemCell => finding
  | .other => false

/-- Art. 6(2)(c), recital 42 and C-34/10 (point 2): the purpose of the use of embryos. -/
inductive EmbryoPurpose where
  /-- Industrial or commercial purposes. -/
  | industrialOrCommercial
  /-- Scientific research, also covered (C-34/10, point 2). -/
  | scientificResearch
  /-- Therapeutic or diagnostic purposes applied to the embryo and useful to it. -/
  | therapeuticOrDiagnosticForEmbryo
  deriving DecidableEq, Repr

/-- Art. 6(2)(c), C-34/10 point 2: only use for the embryo's own benefit escapes. -/
def EmbryoPurpose.excluded : EmbryoPurpose → Bool
  | .therapeuticOrDiagnosticForEmbryo => false
  | .industrialOrCommercial | .scientificResearch => true

/-- Art. 6(2)(c): an invention involving human cells. -/
structure EmbryoUse where
  /-- The cells used or destroyed. -/
  organism : Organism
  /-- The national court's finding (see `isHumanEmbryo`). -/
  embryoFinding : Bool := false
  /-- The technical teaching requires the use of the cells, their prior destruction or their use
      as base material, at whatever stage (C-34/10, point 3). -/
  requiresUse : Bool := true
  /-- The purpose of the use. -/
  purpose : EmbryoPurpose := .industrialOrCommercial
  /-- The description refers to the use of human embryos (irrelevant, C-34/10, point 3). -/
  mentionedInDescription : Bool := true
  deriving DecidableEq, Repr

/-- Art. 6(2)(c): the invention is a use of human embryos for industrial or commercial
    purposes. -/
def EmbryoUse.excluded (u : EmbryoUse) : Bool :=
  u.requiresUse && isHumanEmbryo u.organism u.embryoFinding && u.purpose.excluded

/-- Art. 6(2)(d): a process modifying the genetic identity of animals. -/
structure AnimalModification where
  /-- Likely to cause the animals suffering. -/
  likelySuffering : Bool
  /-- Substantial medical benefit to man or animal. -/
  substantialMedicalBenefit : Bool
  deriving DecidableEq, Repr

/-- Art. 6(2)(d): suffering without any substantial medical benefit. -/
def AnimalModification.excluded (a : AnimalModification) : Bool :=
  a.likelySuffering && !a.substantialMedicalBenefit

/-- Arts. 3 to 6: the subject matter of a claim. -/
inductive Subject where
  /-- A plant variety (Art. 4(1)(a), Art. 2(3)). -/
  | plantVariety
  /-- An animal variety (Art. 4(1)(a)). -/
  | animalVariety
  /-- An invention concerning plants or animals (Art. 4(2)). -/
  | plantOrAnimal (confinedToVariety : Bool)
  /-- A process for the production of plants or animals (Art. 4(1)(b), (3)). -/
  | productionProcess (steps : List Step)
  /-- A microbiological or other technical process, or its product (Art. 4(3)). -/
  | technicalProcessOrProduct
  /-- Biological material other than human (Art. 3). -/
  | biologicalMaterial (origin : Origin)
  /-- The human body at a stage of its formation and development (Art. 5(1)). -/
  | humanBody
  /-- An element of the human body, possibly a gene sequence (Art. 5). -/
  | humanElement (origin : Origin) (geneSequence : Bool)
  /-- A process for cloning human beings (Art. 6(2)(a), recital 41). -/
  | humanCloning
  /-- A process for modifying the germ line genetic identity of human beings (Art. 6(2)(b)). -/
  | germLineModification
  /-- An invention using human cells (Art. 6(2)(c)). -/
  | embryoUse (u : EmbryoUse)
  /-- A process for modifying the genetic identity of animals (Art. 6(2)(d)). -/
  | animalModification (a : AnimalModification)
  /-- An animal resulting from such a process (Art. 6(2)(d), Art. 4(2)). -/
  | animalFromModification (a : AnimalModification) (confinedToVariety : Bool)
  /-- Any other invention (Art. 3(1)). -/
  | other
  deriving DecidableEq, Repr

/-- Art. 6(2): the four listed exclusions. -/
inductive Art6Category where
  /-- Art. 6(2)(a). -/
  | cloning
  /-- Art. 6(2)(b). -/
  | germLine
  /-- Art. 6(2)(c). -/
  | embryos
  /-- Art. 6(2)(d). -/
  | animalSuffering
  deriving DecidableEq, Repr

/-- Art. 6(2): the listed exclusion into which the subject falls, if any. -/
def Subject.art6_2 : Subject → Option Art6Category
  | .humanCloning => some .cloning
  | .germLineModification => some .germLine
  | .embryoUse u => if u.excluded then some .embryos else none
  | .animalModification a => if a.excluded then some .animalSuffering else none
  | .animalFromModification a _ => if a.excluded then some .animalSuffering else none
  | _ => none

/-- Art. 4(1), (2): excluded as a variety or an essentially biological process. -/
def Subject.excludedArt4 : Subject → Bool
  | .plantVariety | .animalVariety => true
  | .plantOrAnimal c => c
  | .animalFromModification _ c => c
  | .productionProcess steps => essentiallyBiological steps
  | _ => false

/-- Art. 5(1) and Art. 3(2) a contrario: a discovery, not an invention. -/
def Subject.notAnInvention : Subject → Bool
  | .humanBody => true
  | .humanElement .discoveredInNature _ => true
  | .biologicalMaterial .discoveredInNature => true
  | _ => false

/-- Art. 5(3): the industrial application of a gene sequence must be disclosed. -/
def Subject.needsDisclosure : Subject → Bool
  | .humanElement _ g => g
  | _ => false

/-- Arts. 3 to 6: a patent application on a biotechnological invention. -/
structure Invention where
  /-- The subject matter claimed. -/
  subject : Subject
  /-- New (Art. 3(1)). -/
  novel : Bool := true
  /-- Involves an inventive step (Art. 3(1)). -/
  inventiveStep : Bool := true
  /-- Susceptible of industrial application (Art. 3(1)). -/
  industrialApplication : Bool := true
  /-- The industrial application is disclosed in the application (Art. 5(3)). -/
  industrialApplicationDisclosed : Bool := true
  /-- Commercial exploitation contrary to ordre public or morality, assessed on grounds other
      than its mere prohibition by law (Art. 6(1)). -/
  contraryToOrdrePublic : Bool := false
  /-- Exploitation prohibited by law or regulation (irrelevant by itself, Art. 6(1)). -/
  prohibitedByLaw : Bool := false
  deriving DecidableEq, Repr

/-- Art. 3(1): new, inventive and susceptible of industrial application. -/
def Invention.meetsArt3 (i : Invention) : Bool :=
  i.novel && i.inventiveStep && i.industrialApplication

/-- Art. 6: excluded on grounds of ordre public or morality. -/
def Invention.excludedArt6 (i : Invention) : Bool :=
  i.contraryToOrdrePublic || i.subject.art6_2.isSome

/-- Arts. 3 to 6: the invention is patentable. -/
def Invention.patentable (i : Invention) : Bool :=
  i.meetsArt3 && !i.subject.notAnInvention && !i.subject.excludedArt4 &&
    (!i.subject.needsDisclosure || i.industrialApplicationDisclosed) && !i.excludedArt6

/-- Art. 6(2): every listed category is always excluded, whatever the other findings. -/
theorem art6_2_excluded (i : Invention) (c : Art6Category) (h : i.subject.art6_2 = some c) :
    i.patentable = false := by
  simp [Invention.patentable, Invention.excludedArt6, h]

/-- Art. 6(2)(a): processes for cloning human beings are never patentable. -/
theorem cloning_unpatentable (i : Invention) (h : i.subject = .humanCloning) :
    i.patentable = false :=
  art6_2_excluded i .cloning (by rw [h]; rfl)

/-- Art. 6(2)(b): processes modifying the human germ line are never patentable. -/
theorem germLine_unpatentable (i : Invention) (h : i.subject = .germLineModification) :
    i.patentable = false :=
  art6_2_excluded i .germLine (by rw [h]; rfl)

/-- Art. 6(2)(c): uses of human embryos for industrial or commercial purposes (scientific
    research included, C-34/10) are never patentable. -/
theorem embryoUse_unpatentable (i : Invention) (u : EmbryoUse) (h : i.subject = .embryoUse u)
    (hu : u.excluded = true) : i.patentable = false :=
  art6_2_excluded i .embryos (by rw [h]; simp [Subject.art6_2, hu])

/-- Art. 6(2)(d): animal modification causing suffering without substantial medical benefit is
    never patentable. -/
theorem animalModification_unpatentable (i : Invention) (a : AnimalModification)
    (h : i.subject = .animalModification a) (hs : a.likelySuffering = true)
    (hb : a.substantialMedicalBenefit = false) : i.patentable = false :=
  art6_2_excluded i .animalSuffering
    (by rw [h]; simp [Subject.art6_2, AnimalModification.excluded, hs, hb])

/-- Art. 6(2)(d): nor are the animals resulting from such a process, even if not confined to a
    variety. -/
theorem resultingAnimal_unpatentable (i : Invention) (a : AnimalModification) (c : Bool)
    (h : i.subject = .animalFromModification a c) (hs : a.likelySuffering = true)
    (hb : a.substantialMedicalBenefit = false) : i.patentable = false :=
  art6_2_excluded i .animalSuffering
    (by rw [h]; simp [Subject.art6_2, AnimalModification.excluded, hs, hb])

/-- Art. 6(2): each category has an instance (non-vacuity). -/
theorem art6_2_inhabited (c : Art6Category) : ∃ s : Subject, s.art6_2 = some c := by
  cases c
  · exact ⟨.humanCloning, rfl⟩
  · exact ⟨.germLineModification, rfl⟩
  · exact ⟨.embryoUse { organism := .fertilisedOvum }, by decide⟩
  · exact ⟨.animalModification ⟨true, false⟩, by decide⟩

/-- Art. 6(1): the mere prohibition of exploitation by law does not affect patentability. -/
theorem prohibition_irrelevant (i : Invention) (b : Bool) :
    ({ i with prohibitedByLaw := b }).patentable = i.patentable := rfl

/-- Art. 6(1): exploitation contrary to ordre public or morality excludes patentability. -/
theorem ordrePublic_excludes (i : Invention) (h : i.contraryToOrdrePublic = true) :
    i.patentable = false := by
  simp [Invention.patentable, Invention.excludedArt6, h]

/-- Art. 3(1): a patentable invention is new, inventive and industrially applicable. -/
theorem patentable_imp_art3 (i : Invention) (h : i.patentable = true) : i.meetsArt3 = true := by
  cases hm : i.meetsArt3
  · simp [Invention.patentable, hm] at h
  · rfl

/-- Art. 4(1)(a): plant and animal varieties are never patentable. -/
theorem variety_unpatentable (i : Invention)
    (h : i.subject = .plantVariety ∨ i.subject = .animalVariety) : i.patentable = false := by
  rcases h with h | h <;> simp [Invention.patentable, Subject.excludedArt4, h]

/-- Art. 4(2): an invention concerning plants or animals, not confined to a variety, is
    patentable exactly when it meets Art. 3(1) and Art. 6(1). -/
theorem plantOrAnimal_patentable (i : Invention) (h : i.subject = .plantOrAnimal false) :
    i.patentable = (i.meetsArt3 && !i.contraryToOrdrePublic) := by
  simp [Invention.patentable, Invention.excludedArt6, h, Subject.notAnInvention,
    Subject.excludedArt4, Subject.needsDisclosure, Subject.art6_2]

/-- Art. 4(1)(b): an essentially biological process is never patentable. -/
theorem essentiallyBiological_unpatentable (i : Invention) (steps : List Step)
    (h : i.subject = .productionProcess steps) (he : essentiallyBiological steps = true) :
    i.patentable = false := by
  simp [Invention.patentable, Subject.excludedArt4, h, he]

/-- Art. 5(1): the human body is never patentable. -/
theorem humanBody_unpatentable (i : Invention) (h : i.subject = .humanBody) :
    i.patentable = false := by
  simp [Invention.patentable, Subject.notAnInvention, h]

/-- Art. 5(1): the simple discovery of an element of the human body, a gene sequence included,
    is never patentable. -/
theorem discovery_unpatentable (i : Invention) (g : Bool)
    (h : i.subject = .humanElement .discoveredInNature g) : i.patentable = false := by
  simp [Invention.patentable, Subject.notAnInvention, h]

/-- Art. 5(3): a gene sequence whose industrial application is not disclosed is not
    patentable. -/
theorem gene_without_disclosure (i : Invention) (o : Origin)
    (h : i.subject = .humanElement o true) (hd : i.industrialApplicationDisclosed = false) :
    i.patentable = false := by
  simp [Invention.patentable, Subject.needsDisclosure, h, hd]

/-- Art. 5(2), (3): an isolated gene sequence with its industrial application disclosed is
    patentable when the other conditions are met (non-vacuity). -/
theorem isolated_gene_patentable :
    Invention.patentable { subject := .humanElement .isolated true } = true := by decide

/-- Art. 6(2)(c), recital 42, C-34/10 point 2: a counterexample: a therapeutic use applied to the
    embryo and useful to it is not caught by Art. 6(2)(c). -/
theorem therapeutic_not_art6_2c :
    EmbryoUse.excluded ⟨.fertilisedOvum, false, true, .therapeuticOrDiagnosticForEmbryo, true⟩ =
      false := by decide

/-- Art. 6(2)(c), C-34/10 point 3: whether the description mentions embryos is irrelevant. -/
theorem mention_irrelevant (u : EmbryoUse) (b : Bool) :
    ({ u with mentionedInDescription := b }).excluded = u.excluded := rfl

/-- Art. 6(2)(c), C-364/13: a parthenote without inherent capacity to develop into a human
    being is not an embryo. -/
theorem parthenote_without_capacity (r : Bool) (p : EmbryoPurpose) :
    EmbryoUse.excluded ⟨.parthenote, false, r, p, true⟩ = false := by
  simp [EmbryoUse.excluded, isHumanEmbryo]

/-- Art. 6(2)(d): counterexample: suffering with a substantial medical benefit is not caught by
    Art. 6(2)(d) (Art. 6(1) may still apply). -/
theorem suffering_with_benefit : AnimalModification.excluded ⟨true, true⟩ = false := rfl

/-! ## Scope of protection (Arts. 8 to 11) -/

/-- Arts. 8 and 9: the kind of patent. -/
inductive PatentKind where
  /-- A patent on biological material with specific characteristics (Art. 8(1)). -/
  | biologicalMaterial
  /-- A patent on a process producing such material (Art. 8(2)). -/
  | process
  /-- A patent on a product containing or consisting of genetic information (Art. 9). -/
  | geneticInformation
  deriving DecidableEq, Repr

/-- Art. 8: how the material at issue relates to the patent. -/
inductive Derivation where
  /-- The patented material itself (Art. 8(1)). -/
  | patented
  /-- Directly obtained through the patented process (Art. 8(2)). -/
  | directlyObtained
  /-- Derived by propagation or multiplication, in identical or divergent form, from the
      patented material (Art. 8(1)). -/
  | propagatedFromPatented
  /-- Derived in that way from directly obtained material (Art. 8(2)). -/
  | propagatedFromDirectlyObtained
  /-- No such relation. -/
  | unrelated
  deriving DecidableEq, Repr

/-- Arts. 8 to 10: the material against which protection is invoked. -/
structure Target where
  /-- Relation to the patent (Art. 8). -/
  derivation : Derivation := .unrelated
  /-- Possesses the same characteristics (Art. 8). -/
  sameCharacteristics : Bool := true
  /-- The patented product is incorporated and its genetic information contained (Art. 9). -/
  incorporatesProduct : Bool := false
  /-- The genetic information performs its function in this material now (Art. 9,
      C-428/08 point 1). -/
  performsFunction : Bool := false
  /-- It performed its function before, e.g. in the plant (irrelevant, C-428/08 point 1). -/
  performedPreviously : Bool := false
  /-- It is the human body (Art. 9 "save as provided in Article 5(1)"). -/
  humanBody : Bool := false
  deriving DecidableEq, Repr

/-- Arts. 8 and 9: protection extends to the target material. -/
def extendsTo : PatentKind → Target → Bool
  | .biologicalMaterial, t =>
    match t.derivation with
    | .patented => true
    | .propagatedFromPatented => t.sameCharacteristics
    | _ => false
  | .process, t =>
    match t.derivation with
    | .directlyObtained => true
    | .propagatedFromDirectlyObtained => t.sameCharacteristics
    | _ => false
  | .geneticInformation, t => t.incorporatesProduct && t.performsFunction && !t.humanBody

/-- Art. 8: derived material that lost the characteristics is outside the protection. -/
theorem derived_needs_characteristics (k : PatentKind) (t : Target)
    (hk : k ≠ .geneticInformation) (h : t.sameCharacteristics = false)
    (hd : t.derivation ≠ .patented ∧ t.derivation ≠ .directlyObtained) :
    extendsTo k t = false := by
  cases k <;> simp_all [extendsTo] <;> cases hder : t.derivation <;> simp_all

/-- Art. 9, C-428/08 points 1 and 2: no protection where the genetic information does not
    perform its function, even if it did previously (the soy meal case). -/
theorem art9_needs_function (t : Target) (h : t.performsFunction = false) :
    extendsTo .geneticInformation t = false := by
  simp [extendsTo, h]

/-- Art. 9 read with Art. 5(1): never the human body. -/
theorem art9_not_humanBody (t : Target) (h : t.humanBody = true) :
    extendsTo .geneticInformation t = false := by
  simp [extendsTo, h]

/-- Art. 10: circumstances of the marketing of the material propagated. -/
structure Marketing where
  /-- Placed on the market in a Member State by the holder or with his consent. -/
  byHolderOrWithConsent : Bool
  /-- The propagation necessarily results from the application for which it was marketed. -/
  necessaryForApplication : Bool
  /-- The material obtained is later used for other propagation or multiplication. -/
  usedForOtherPropagation : Bool := false
  deriving DecidableEq, Repr

/-- Art. 10: material obtained by propagation from material so marketed. -/
def art10Applies (t : Target) (m : Marketing) : Bool :=
  (t.derivation == .propagatedFromPatented || t.derivation == .propagatedFromDirectlyObtained) &&
    m.byHolderOrWithConsent && m.necessaryForApplication && !m.usedForOtherPropagation

/-- Art. 11(1): sale of plant propagating material to a farmer. -/
structure PlantSale where
  /-- Sold or commercialised to a farmer by the holder or with his consent. -/
  byHolderOrWithConsent : Bool
  /-- For agricultural use. -/
  forAgriculturalUse : Bool
  /-- The farm saving, as under Art. 14 of Regulation 2100/94. -/
  saving : EuLaw.IP.PlantVariety.FarmSaving
  /-- Small farmer under Art. 14(3) of Regulation 2100/94. -/
  smallFarmer : Bool := false
  deriving DecidableEq, Repr

/-- Art. 11(1): the farmer's privilege for plants, with the extent and conditions of Art. 14 of
    Regulation 2100/94. -/
def plantPrivilege (s : PlantSale) : EuLaw.IP.PlantVariety.FarmSavingOutcome :=
  if s.byHolderOrWithConsent && s.forAgriculturalUse then
    EuLaw.IP.PlantVariety.farmSavingOutcome s.saving s.smallFarmer
  else .notAvailable

/-- Art. 11(1) read with Art. 14(1) of Regulation 2100/94: never for hybrid varieties. -/
theorem plantPrivilege_not_hybrid (s : PlantSale) (h : s.saving.hybridOrSynthetic = true) :
    plantPrivilege s = .notAvailable := by
  unfold plantPrivilege
  split
  · exact EuLaw.IP.PlantVariety.farmSaving_not_hybrid _ _ h
  · rfl

/-- Art. 11(2): the farmer's use of protected livestock. -/
inductive LivestockUse where
  /-- Use for an agricultural purpose. -/
  | agricultural
  /-- Making the animal or reproductive material available to pursue his agricultural
      activity. -/
  | madeAvailableForFarming
  /-- Sale within the framework or for the purpose of a commercial reproduction activity. -/
  | saleForCommercialReproduction
  /-- Any other use. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 11(2): sale of breeding stock or animal reproductive material to a farmer. -/
structure LivestockSale where
  /-- Sold or commercialised to a farmer by the holder or with his consent. -/
  byHolderOrWithConsent : Bool
  /-- The farmer's use. -/
  use : LivestockUse
  /-- Within the extent and conditions set by national law (Art. 11(3)). -/
  withinNationalConditions : Bool := true
  deriving DecidableEq, Repr

/-- Art. 11(2), (3): the farmer's privilege for livestock applies. -/
def livestockPrivilege (s : LivestockSale) : Bool :=
  s.byHolderOrWithConsent && s.withinNationalConditions &&
    (s.use == .agricultural || s.use == .madeAvailableForFarming)

/-- Art. 11(2): never for a sale for commercial reproduction. -/
theorem livestock_no_commercial_reproduction (s : LivestockSale)
    (h : s.use = .saleForCommercialReproduction) : livestockPrivilege s = false := by
  simp [livestockPrivilege, h]

/-- Arts. 8 to 11: an act concerning material, with the derogations that may apply. -/
structure ScopeCase where
  /-- Kind of patent. -/
  kind : PatentKind
  /-- The material concerned. -/
  target : Target
  /-- Art. 10: marketing of the source material, if any. -/
  marketing : Option Marketing := none
  /-- Art. 11(1): sale of plant propagating material to the farmer, if any. -/
  plantSale : Option PlantSale := none
  /-- Art. 11(2): sale of livestock to the farmer, if any. -/
  livestockSale : Option LivestockSale := none
  deriving DecidableEq, Repr

/-- Arts. 8 to 11: the material is within the protection of the patent. -/
def withinProtection (c : ScopeCase) : Bool :=
  extendsTo c.kind c.target &&
    !(c.marketing.map (art10Applies c.target) |>.getD false) &&
    !(c.plantSale.map (fun s => plantPrivilege s != .notAvailable) |>.getD false) &&
    !(c.livestockSale.map livestockPrivilege |>.getD false)

/-- Arts. 10 and 11: the derogations only narrow the protection of Arts. 8 and 9. -/
theorem withinProtection_imp_extendsTo (c : ScopeCase) (h : withinProtection c = true) :
    extendsTo c.kind c.target = true := by
  cases he : extendsTo c.kind c.target
  · simp [withinProtection, he] at h
  · rfl

/-! ## Compulsory cross-licences (Art. 12) -/

/-- Art. 12(1), (2): who applies. -/
inductive LicenceCase where
  /-- A breeder who cannot acquire or exploit a plant variety right without infringing a prior
      patent (Art. 12(1)). -/
  | breederNeedsPatent
  /-- A patent holder who cannot exploit the invention without infringing a prior plant variety
      right (Art. 12(2)). -/
  | patenteeNeedsVarietyRight
  deriving DecidableEq, Repr

/-- Art. 12: an application for a compulsory licence. -/
structure LicenceApplication where
  /-- Who applies. -/
  case : LicenceCase
  /-- The applicant cannot acquire or exploit his right without infringing the prior right. -/
  blocked : Bool
  /-- The licence is necessary for the exploitation of the variety (Art. 12(1) "inasmuch"). -/
  necessary : Bool := true
  /-- Applied unsuccessfully for a contractual licence (Art. 12(3)(a)). -/
  contractualLicenceRefused : Bool
  /-- Significant technical progress of considerable economic interest (Art. 12(3)(b)). -/
  significantProgress : Bool
  deriving DecidableEq, Repr

/-- Art. 12(1) to (3): a non-exclusive compulsory licence may be granted against an appropriate
    royalty. -/
def LicenceApplication.grantable (a : LicenceApplication) : Bool :=
  a.blocked && (a.case == .patenteeNeedsVarietyRight || a.necessary) &&
    a.contractualLicenceRefused && a.significantProgress

/-- Art. 12(1), (2) second sentences: the holder of the prior right is entitled to a
    cross-licence on reasonable terms where a licence is granted. -/
def LicenceApplication.crossLicence (a : LicenceApplication) (granted : Bool) : Bool :=
  granted && a.grantable

/-- Art. 12(3): both conditions are necessary. -/
theorem grantable_imp_art12_3 (a : LicenceApplication) (h : a.grantable = true) :
    a.contractualLicenceRefused = true ∧ a.significantProgress = true := by
  simp [LicenceApplication.grantable] at h
  exact ⟨h.1.2, h.2⟩

/-- Art. 12(4): the authority granting the licence. -/
inductive Authority where
  /-- The authority designated by the Member State. -/
  | national
  /-- The Community Plant Variety Office, under Art. 29 of Regulation 2100/94. -/
  | cpvoArt29
  deriving DecidableEq, Repr

/-- Art. 12(4): the CPVO under Art. 29 of Regulation 2100/94 where only it can license the
    variety; otherwise the national authority. -/
def authority (c : LicenceCase) (onlyCpvoCanGrant : Bool) : Authority :=
  match c with
  | .patenteeNeedsVarietyRight => if onlyCpvoCanGrant then .cpvoArt29 else .national
  | .breederNeedsPatent => .national

/-! ## Deposit, access and re-deposit (Arts. 13 and 14) -/

/-- Art. 13(1): the deposit of biological material. -/
structure Deposit where
  /-- Date of deposit. -/
  date : Date
  /-- With a recognised depositary institution (at least the international depositary
      authorities under Art. 7 of the Budapest Treaty). -/
  recognisedInstitution : Bool := true
  /-- The application as filed contains the available relevant information on the
      characteristics (Art. 13(1)(b)). -/
  characteristicsGiven : Bool := true
  /-- The application states the institution and the accession number (Art. 13(1)(c)). -/
  accessionStated : Bool := true
  deriving DecidableEq, Repr

/-- Art. 13(1): the description is adequate. `needed`: the material is not available to the
    public and cannot be described so as to enable a skilled person to reproduce the invention. -/
def descriptionAdequate (needed : Bool) (filing : Date) (d : Option Deposit) : Bool :=
  !needed ||
    match d with
    | some x => decide (x.date ≤ filing) && x.recognisedInstitution && x.characteristicsGiven &&
        x.accessionStated
    | none => false

/-- Art. 13(1)(a): a deposit after the filing date never cures the description. -/
theorem late_deposit (filing : Date) (x : Deposit) (h : filing < x.date) :
    descriptionAdequate true filing (some x) = false := by
  have : ¬ x.date ≤ filing := fun h' => absurd (Nat.lt_of_lt_of_le h h') (Nat.lt_irrefl _)
  simp [descriptionAdequate, this]

/-- Art. 13(2), (4): who may obtain a sample. -/
inductive Access where
  /-- Only persons authorised under national patent law (Art. 13(2)(a)). -/
  | authorisedPersonsOnly
  /-- Only an independent expert (Art. 13(2)(b), Art. 13(4)). -/
  | independentExpertOnly
  /-- Anyone requesting it (Art. 13(2)(b), (c)). -/
  | anyone
  deriving DecidableEq, Repr

/-- Art. 13(2) to (5): the dates of the patent procedure. -/
structure Procedure where
  /-- Filing date. -/
  filing : Date
  /-- Date on which the technical preparations for publication are deemed completed
      (Art. 13(5)). -/
  technicalPreparations : Date
  /-- First publication of the application. -/
  publication : Option Date := none
  /-- Grant of the patent. -/
  grant : Option Date := none
  /-- Revocation or cancellation (irrelevant after grant, Art. 13(2)(c)). -/
  revocation : Option Date := none
  /-- Refusal or withdrawal of the application (Art. 13(4)). -/
  refusedOrWithdrawn : Option Date := none
  /-- Date of the applicant's request for expert-only access before grant (Art. 13(2)(b)). -/
  expertRequest : Option Date := none
  /-- Date of the applicant's request for expert-only access on refusal (Art. 13(4)). -/
  expertRequestOnRefusal : Option Date := none
  deriving DecidableEq, Repr

/-- Helper for Art. 13(2): the event has happened by `asOf`. -/
def reached (o : Option Date) (asOf : Date) : Bool :=
  match o with
  | some d => decide (d ≤ asOf)
  | none => false

/-- Art. 13(5): a request counts only if made by the date of the technical preparations. -/
def Procedure.validRequest (p : Procedure) (r : Option Date) : Bool :=
  reached r p.technicalPreparations

/-- Art. 13(4): last day (day number) of the 20 years from filing (as Art. 3(2)(c) of
    Regulation 1182/71). -/
def expertWindowEnd (filing : Date) : Nat := Period.lastDay filing (.years 20)

/-- Art. 13(2), (4): who may obtain a sample on `asOf`. -/
def Procedure.access (p : Procedure) (asOf : Date) : Access :=
  if reached p.grant asOf then .anyone
  else if reached p.refusedOrWithdrawn asOf && p.validRequest p.expertRequestOnRefusal &&
      decide (asOf.toDays ≤ expertWindowEnd p.filing) then .independentExpertOnly
  else if reached p.publication asOf then
    (if p.validRequest p.expertRequest then .independentExpertOnly else .anyone)
  else .authorisedPersonsOnly

/-- Art. 13(2)(c): after grant anyone may obtain a sample, notwithstanding revocation. -/
theorem access_after_grant (p : Procedure) (asOf : Date) (h : reached p.grant asOf = true) :
    p.access asOf = .anyone := by
  simp [Procedure.access, h]

/-- Art. 13(2)(c): revocation does not change access. -/
theorem revocation_irrelevant (p : Procedure) (r : Option Date) (asOf : Date) :
    ({ p with revocation := r }).access asOf = p.access asOf := rfl

/-- Art. 13(5): a request made after the technical preparations has no effect. -/
theorem late_request_invalid (p : Procedure) (d : Date) (h : p.technicalPreparations < d) :
    p.validRequest (some d) = false := by
  have : ¬ d ≤ p.technicalPreparations :=
    fun h' => absurd (Nat.lt_of_lt_of_le h h') (Nat.lt_irrefl _)
  simp [Procedure.validRequest, reached, this]

/-- Art. 13(2)(a): before publication, grant and refusal only authorised persons have access. -/
theorem access_before_publication (p : Procedure) (asOf : Date)
    (hg : reached p.grant asOf = false) (hr : reached p.refusedOrWithdrawn asOf = false)
    (hp : reached p.publication asOf = false) : p.access asOf = .authorisedPersonsOnly := by
  simp [Procedure.access, hg, hr, hp]

/-- Art. 13(3): the requester's undertakings and the holder's waivers. -/
structure SampleRequest where
  /-- Undertakes not to make the sample or derived material available to third parties. -/
  noThirdParties : Bool
  /-- Undertakes to use it only for experimental purposes. -/
  experimentalOnly : Bool
  /-- The applicant or proprietor waives the first undertaking. -/
  waiverThirdParties : Bool := false
  /-- The applicant or proprietor waives the second undertaking. -/
  waiverExperimental : Bool := false
  deriving DecidableEq, Repr

/-- Art. 13(2), (4): the requester's capacity. -/
inductive Requester where
  /-- A person authorised under national patent law. -/
  | authorisedPerson
  /-- An independent expert. -/
  | independentExpert
  /-- Any other person. -/
  | otherPerson
  deriving DecidableEq, Repr

/-- Art. 13(2) to (4): the sample is supplied. -/
def sampleSupplied (a : Access) (who : Requester) (r : SampleRequest) : Bool :=
  let allowed :=
    match a with
    | .anyone => true
    | .independentExpertOnly => who == .independentExpert
    | .authorisedPersonsOnly => who == .authorisedPerson
  allowed && (r.noThirdParties || r.waiverThirdParties) &&
    (r.experimentalOnly || r.waiverExperimental)

/-- Art. 13(3): no sample without the undertakings, unless waived. -/
theorem no_sample_without_undertaking (a : Access) (who : Requester) (r : SampleRequest)
    (h1 : r.experimentalOnly = false) (h2 : r.waiverExperimental = false) :
    sampleSupplied a who r = false := by
  simp [sampleSupplied, h1, h2]

/-- Art. 14: a new deposit. -/
structure Redeposit where
  /-- The material deposited under Art. 13 ceased to be available from the institution. -/
  ceasedAvailable : Bool
  /-- Made on the same terms as those of the Budapest Treaty. -/
  budapestTerms : Bool
  /-- Accompanied by a signed statement that the material is the same (Art. 14(2)). -/
  signedStatement : Bool
  deriving DecidableEq, Repr

/-- Art. 14(1), (2): the new deposit is permitted. -/
def Redeposit.permitted (r : Redeposit) : Bool :=
  r.ceasedAvailable && r.budapestTerms && r.signedStatement

/-- Art. 18 of 31998L0044: the act is addressed to the Member States, which are bound by it;
    individuals are reached through the national measures. -/
def art18Addressees : List String := ["Member States"]

/-! ## Protection under national patent law, ethics group and re-deposit (Arts. 1, 7, 14) -/

/-- Art. 1(1): Member States protect biotechnological inventions under national patent law and
    adjust that law where necessary: `needsAdjustment` is whether national law fell short of the
    Directive, `adjusted` whether it was adapted. -/
def art1Compliant (needsAdjustment adjusted : Bool) : Bool :=
  !needsAdjustment || adjusted

/-- Art. 1(2): international obligations left unaffected, in particular TRIPs and the
    Convention on Biological Diversity. -/
def internationalAgreementsPreserved : List String :=
  ["TRIPs Agreement", "Convention on Biological Diversity"]

/-- Art. 1(2): a national measure required by TRIPs or the CBD is not displaced by the
    Directive. -/
def displacedByDirective (requiredByListedAgreement : Bool) : Bool := !requiredByListedAgreement

/-- Art. 7: the Commission's European Group on Ethics in Science and New Technologies evaluates
    all ethical aspects of biotechnology. The opinion is advisory: it does not decide
    patentability, which follows Art. 6. -/
structure EthicsOpinion where
  byEuropeanGroupOnEthics : Bool
  aspect : String
  deriving DecidableEq, Repr

/-- Art. 7: whether an evaluation is the one the Directive refers to. -/
def EthicsOpinion.isArt7Evaluation (o : EthicsOpinion) : Bool := o.byEuropeanGroupOnEthics

/-- Art. 14(1) read with Art. 4(1)(d) of the Budapest Treaty: the new deposit must be made
    within three months from the date on which the depositor received the notification that the
    material is no longer available. -/
def redepositDeadline (notified : Date) : Date := notified.addMonths 3

/-- Art. 14(1) with Art. 4(1)(c) of the Budapest Treaty: a timely new deposit, accompanied by
    the signed statement of Art. 14(2), is treated as made on the date of the original deposit. -/
def redepositKeepsDate (notified madeOn : Date) (r : Redeposit) : Bool :=
  r.ceasedAvailable && r.signedStatement && decide (madeOn ≤ redepositDeadline notified)

/-- Art. 14: without the signed statement the original date is not kept. -/
theorem redeposit_needs_statement (notified madeOn : Date) (r : Redeposit)
    (h : r.signedStatement = false) : redepositKeepsDate notified madeOn r = false := by
  simp [redepositKeepsDate, h]

end EuLaw.IP.BiotechInventions
