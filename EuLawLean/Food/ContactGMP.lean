import EuLawLean.Food.FoodContactMaterials
import EuLawLean.Institutions.OfficialJournal

/-!
# Good manufacturing practice for food contact materials

Commission Regulation (EC) No 2023/2006, OJ L 384, 29 December 2006, p. 75,
<https://eur-lex.europa.eu/eli/reg/2006/2023/oj/eng>.
English consolidation 02006R2023-20250316,
<https://eur-lex.europa.eu/eli/reg/2006/2023/2025-03-16/eng>, checked on 13 December 2026.
It incorporates Regulation 282/2008 and the Annex changes in Regulation 2025/351,
<https://eur-lex.europa.eu/eli/reg/2025/351/oj/eng>. The latter's Art. 4 concerns
market placement of plastics. It does not generally postpone the new GMP rules.
For Annex C(3) use Regulation 2022/1616, Art. 2(3)(20),
<https://eur-lex.europa.eu/eli/reg/2022/1616/2025-12-03/eng>.

This is a compliance check against the current requirements. The operator supplies a
complete inventory of relevant processes, batches and transfers. Evidence of suitability,
health impacts, adequate assurance, corrective action without delay and technical feasibility
are findings. There is no inferred numerical tolerance, firm-size exemption or presumption
that passing the systems check alone proves a particular article safe.
-/

namespace EuLaw.Food.ContactGMP

open EuLaw.Time
open EuLaw.Food.FoodContactMaterials (Group Item Migration Design)

/-- Art. 8. The twentieth day following publication, independently of applicability. -/
def entryIntoForce : Date :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce ⟨2006, 12, 29⟩ (some .twentiethDay)

/-- Art. 8. Binding directly in each Member State from this application date. -/
def application : Date := ⟨2008, 8, 1⟩

/-- Art. 4(b) and Annex B and C as amended by Regulation 2025/351, Arts. 3 and 5.
The earlier version of the Annex is outside this model. -/
def revisedAnnex : Date :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce ⟨2025, 2, 24⟩ (some .twentiethDay)

/-- Art. 1. The underlying group is from Annex I to Regulation 1935/2004.
A combination includes at least two constituents. Recycled material must be used
in a listed material or article. -/
inductive Material where
  | single (g : Group)
  | combination (first second : Group) (others : List Group)
  | recycledFor (destination : Group)
  | unlisted
  deriving Repr

/-- Art. 2. Production of the starting substance is excluded. Its subsequent
selection for use in manufacture remains subject to Art. 5(2). -/
inductive Stage where
  | startingSubstanceProduction
  | manufacture
  | processing
  | distribution
  deriving DecidableEq, Repr

/-- Art. 1, Art. 2 and Art. 8. Use the finished article to test the intended
food-contact use also when examining an earlier manufacturing stage. -/
def applies (day : Date) (item : Item) (material : Material) (stage : Stage) : Bool :=
  application ≤ day && FoodContactMaterials.inScope item &&
    stage != .startingSubstanceProduction &&
    match material with
    | .unlisted => false
    | _ => true

/-- Art. 2. Even a covered end product cannot bring starting substance production in. -/
theorem starting_substances_excluded (d : Date) (i : Item) (m : Material) :
    applies d i m .startingSubstanceProduction = false := by simp [applies]

/-- Art. 3(d) and (e). Direct contact determines the side. -/
inductive Side where
  | foodContact
  | nonFoodContact
  deriving DecidableEq, Repr

/-- Art. 3(d) and (e). Intended orientation does not alter actual contact. -/
def side (directContact : Bool) : Side :=
  if directContact then .foodContact else .nonFoodContact

/-- Art. 3(a), read with Art. 3(1) of Regulation 1935/2004. Isolate the consequences
of migration. GMP adherence itself is tested separately to avoid circularity. -/
def acceptableTransfer (design : Design) (m : Migration) : Bool :=
  !m.endangersHealth && FoodContactMaterials.changeAcceptable design m

/-- Art. 3(a), (b) and Art. 5(1) to (3). Qualitative judgements concern the
operator's actual intended use and applicable standards. -/
structure Assurance where
  effectiveSystemEstablished : Bool
  implementedAndFollowed : Bool
  organisedAndDocumented : Bool
  consistentConformityAndQuality : Bool
  sufficientPersonnelKnowledgeAndSkills : Bool
  adequatePremisesAndEquipment : Bool
  adaptedToBusinessSize : Bool
  inputsSelectedToCompliantSpecifications : Bool
  preEstablishedInstructionsFollowed : Bool
  deriving Repr

/-- Art. 5. Size informs the proportionality of the arrangements, not a waiver. -/
def Assurance.passes (a : Assurance) : Bool :=
  a.effectiveSystemEstablished && a.implementedAndFollowed && a.organisedAndDocumented &&
  a.consistentConformityAndQuality && a.sufficientPersonnelKnowledgeAndSkills &&
  a.adequatePremisesAndEquipment && a.adaptedToBusinessSize &&
  a.inputsSelectedToCompliantSpecifications && a.preEstablishedInstructionsFollowed

/-- Art. 6(2). One entry for each failure found. -/
structure Correction where
  identified : Bool
  implementedWithoutDelay : Bool
  availableForInspection : Bool
  deriving Repr

/-- Art. 6(2). Identification alone does not discharge the operator's duty. -/
def Correction.passes (c : Correction) : Bool :=
  c.identified && c.implementedWithoutDelay && c.availableForInspection

/-- Art. 3(c) and Art. 6. The system itself is required even if no failure was found. -/
structure Control where
  effectiveAndMaintained : Bool
  systematicChecksAgainstSpecs : Bool
  coversStartingIntermediateAndFinished : Bool
  monitorsImplementationAndResults : Bool
  corrections : List Correction
  deriving Repr

/-- Art. 6(1) and (2). All identified failures are subject to correction. -/
def Control.passes (c : Control) : Bool :=
  c.effectiveAndMaintained && c.systematicChecksAgainstSpecs &&
    c.coversStartingIntermediateAndFinished && c.monitorsImplementationAndResults &&
    c.corrections.all Correction.passes

/-- Art. 6(2). An unresolved failure defeats an otherwise successful control check. -/
theorem correction_cannot_wait (c : Control) (f : Correction)
    (late : f.implementedWithoutDelay = false) :
    Control.passes { c with corrections := f :: c.corrections } = false := by
  simp [Control.passes, Correction.passes, late]

/-- Art. 7(1) and (2). A maintained record can be on paper, electronic, or both. -/
inductive Record where
  | missing
  | paper
  | electronic
  | both
  deriving DecidableEq, Repr

/-- Art. 7(1) to (3). Each field covers all relevant content in that category.
The third field records production as actually performed, separately from the plan. -/
structure Documentation where
  specifications : Record
  formulaeAndProcessing : Record
  operationsPerformed : Record
  controlResults : Record
  requested : Bool
  suppliedToAuthority : Bool
  deriving Repr

/-- Art. 7. A request triggers disclosure. Maintenance of records is unconditional. -/
def Documentation.passes (d : Documentation) : Bool :=
  d.specifications != .missing && d.formulaeAndProcessing != .missing &&
    d.operationsPerformed != .missing && d.controlResults != .missing &&
    (!d.requested || d.suppliedToAuthority)

/-- Art. 7(3). Withholding requested documentation always fails. -/
theorem request_requires_access (d : Documentation) :
    Documentation.passes { d with requested := true, suppliedToAuthority := false } = false := by
  simp [Documentation.passes]

/-! ## Art. 4(b), Annex A. Non-food-contact printing -/

/-- Art. 4(b), Annex A(1) and (2). For each pathway record the consequences at
food level of substance transfer, including set-off in a stack or reel. -/
structure Pathways where
  throughSubstrate : Migration
  setOff : Migration

/-- Art. 4(b), Annex A(1) and (2). Mere transfer need not be non-compliant.
Use the applicable Art. 3 standard of Regulation 1935/2004 on each pathway. -/
def Pathways.passes (p : Pathways) (design : Design) : Bool :=
  acceptableTransfer design p.throughSubstrate && acceptableTransfer design p.setOff

/-- Art. 4(b), Annex A. Processes printing on the non-food-contact side. -/
structure Printing where
  design : Design
  formulationOrApplication : Pathways
  semiFinishedHandlingAndStorage : Pathways
  finishedHandlingAndStorage : Pathways
  /-- Art. 4(b), Annex A(1) and (2). The resulting level in food from all
      applicable pathways and stages together, for the same substance and use.
      Acceptable findings in isolation cannot establish this finding. -/
  combinedTransfer : Migration
  printedSurfaceDirectlyTouchesFood : Bool

/-- Art. 4(b), Annex A(1) to (3). The direct-contact prohibition is independent
of migration levels. -/
def Printing.passes (p : Printing) : Bool :=
  p.formulationOrApplication.passes p.design &&
    p.semiFinishedHandlingAndStorage.passes p.design &&
    p.finishedHandlingAndStorage.passes p.design &&
    acceptableTransfer p.design p.combinedTransfer &&
    side p.printedSurfaceDirectlyTouchesFood == .nonFoodContact

/-- Art. 4(b), Annex A(1) and (2). Unsafe combined exposure prevents compliance
even if the individual pathway findings are satisfactory. -/
theorem combined_risk_fails (p : Printing) (h : p.combinedTransfer.endangersHealth = true) :
    p.passes = false := by
  simp [Printing.passes, acceptableTransfer, h]

/-- Art. 4(b), Annex A(3). Even satisfactory migration results cannot cure contact. -/
theorem printed_contact_fails (p : Printing) :
    Printing.passes { p with printedSurfaceDirectlyTouchesFood := true } = false := by
  simp [Printing.passes, side]

/-! ## Art. 4(b), Annex B. Recycling facilities under Regulation 2022/1616 -/

/-- Art. 4(b), Annex B(1) and (2)(a) to (f). Each field denotes the complete
corresponding part of the written assurance system for this facility. -/
structure RecyclerSystem where
  adequateConfidenceAllOperations : Bool
  orderlyWrittenProceduresUniformInterpretation : Bool
  manualObjectivesOrganisationAndAuthority : Bool
  controlPlansAllStepsAndCriticalPoints : Bool
  proceduresInspectionAndCriticalLimits : Bool
  monitoringAndNonconformingProducts : Bool
  evidenceBeforeDuringAfterFrequencyAndEquipment : Bool
  calibrationTraceable : Bool
  recordingDocuments : Bool
  deriving Repr

/-- Art. 4(b), Annex B(1) and (2). The written system and adequate confidence
in compliance with Regulation 2022/1616 are cumulative. -/
def RecyclerSystem.passes (s : RecyclerSystem) : Bool :=
  s.adequateConfidenceAllOperations && s.orderlyWrittenProceduresUniformInterpretation &&
  s.manualObjectivesOrganisationAndAuthority && s.controlPlansAllStepsAndCriticalPoints &&
  s.proceduresInspectionAndCriticalLimits && s.monitoringAndNonconformingProducts &&
  s.evidenceBeforeDuringAfterFrequencyAndEquipment && s.calibrationTraceable &&
  s.recordingDocuments

/-- Art. 4(b), Annex B(3). A check actually performed can have a negative result. -/
inductive Finding where
  | unchecked
  | failed
  | met
  deriving DecidableEq, Repr

/-- Art. 4(b), Annex B(3). The last two choices are the two disposal alternatives. -/
inductive Disposition where
  | proceed
  | correctFirst
  | discard
  | nonFood
  deriving DecidableEq, Repr

/-- Art. 4(b), Annex B(3). Each batch directly originating from a manufacturing
stage needs its own assessment. Include every applicable critical limit at every
unit operation, plus the resulting material's criteria under point (2)(e). -/
structure Assessment where
  unitLimits : List Finding
  outputCriteria : Finding
  evidenceForStage : Bool
  decision : Option Disposition
  deriving Repr

/-- Art. 4(b), Annex B(3). A failure can coexist with a completed assessment. -/
def Assessment.complete (a : Assessment) : Bool :=
  a.evidenceForStage && a.unitLimits.all (· != .unchecked) &&
    a.outputCriteria != .unchecked && a.decision.isSome

/-- Art. 4(b), Annex B(3). A decision to proceed on this assessment requires
positive findings on both checks. Whether correction or diversion is appropriate
for a failed batch is left to the recycler. A corrected batch needs reassessment. -/
def Assessment.passes (a : Assessment) : Bool :=
  a.complete && (a.decision != some .proceed ||
    (a.unitLimits.all (· == .met) && a.outputCriteria == .met))

/-- Art. 4(b), Annex B(3). The batch can pass the system check while being
diverted. Only the affirmative decision releases it for further food processing. -/
def Assessment.released (a : Assessment) : Bool :=
  a.passes && a.decision == some .proceed

/-- Art. 4(b), Annex B(3). A missing or negative output finding prevents release. -/
theorem release_requires_output (a : Assessment) (h : a.released = true) :
    a.outputCriteria = .met := by
  simp [Assessment.released, Assessment.passes] at h
  simp [h.2] at h
  exact h.2.2

/-- Art. 4(b), Annex B(3). Even one failed limit blocks a positive decision. -/
theorem failed_limit_blocks_release (a : Assessment) (h : Finding.failed ∈ a.unitLimits) :
    a.released = false := by
  have hm : a.unitLimits.all (· == Finding.met) = false := by
    by_cases h' : a.unitLimits.all (· == Finding.met) = true
    · have hbad := List.all_eq_true.mp h' .failed h
      contradiction
    · simpa using h'
  by_cases hd : a.decision = some .proceed <;>
    simp [Assessment.released, Assessment.passes, hm, hd]

/-- Art. 4(b), Annex B(3). Enumerate the expected batches at one stage by
production number. Each key must have exactly one assessment at that stage.
Extra records must belong to the same stage and also pass. -/
def stageChecked (expected : List Nat) (records : List (Nat × Assessment)) : Bool :=
  expected.all (fun n => (records.filter (fun r => r.1 == n)).length == 1) &&
    records.all (fun r => expected.contains r.1 && r.2.passes)

/-! ## Art. 4(b), Annex C. Reprocessing under Regulation 10/2011 -/

/-- Art. 4(b), Annex C(2). The dedicated enclosed transport route is distinct
from a bin, bag or other container. -/
inductive Collection where
  | pipeOrBelt (closed dedicated : Bool)
  | container (clean designated recognisable full closedWhenFilled protectedUntilReuse : Bool)
  deriving Repr

/-- Art. 4(b), Annex C(2). The full-container closure duty is conditional.
Contamination prevention by design is required also while filling. -/
def Collection.passes : Collection → Bool
  | .pipeOrBelt closed dedicated => closed && dedicated
  | .container clean designated recognisable full closedWhenFilled protectedUntilReuse =>
    clean && designated && recognisable && (!full || closedWhenFilled) && protectedUntilReuse

/-- Art. 4(b), Annex C(3). For containers the unit is an individual container or a
group in secondary packaging. A production number, quality, operating parameters and
stage are supplied for each constituent. Equal codes express verified equality. -/
structure Constituent where
  productionNumber : Nat
  quality : Nat
  parameters : Nat
  stage : Nat
  deriving DecidableEq, BEq, Repr

/-- Art. 4(b), Annex C(3), referring to Art. 2(3)(20) of Regulation 2022/1616.
One number, uniform quality, parameters and stage. Each nonempty transfer unit
must exclude mixing with other material and contamination. -/
def transferUnit (units : List Constituent) (secondaryPackaging protectedStorage : Bool) :
    Bool :=
  match units with
  | [] => false
  | first :: further => (further.isEmpty || secondaryPackaging) && protectedStorage &&
    further.all (· == first)

/-- Art. 4(b), Annex C(3). Even identical containers cannot form a group without
secondary packaging. -/
theorem grouping_needs_packaging (a b : Constituent) (rest : List Constituent) (p : Bool) :
    transferUnit (a :: b :: rest) false p = false := by simp [transferUnit]

/-- Art. 4(b), Annex C(4). The first two cases both involve a transfer between
operations. The last three are impermissible mixing at any stage. -/
inductive Movement where
  | transfer
  | mixSameComposition
  | mixDifferentComposition
  | mixOtherMaterial
  | mixWaste
  deriving Repr

/-- Art. 4(b), Annex C(4). Recording and traceability remain required even where
mixing is with plastic of the same composition. -/
def Movement.passes (m : Movement) (recorded traceable : Bool) : Bool :=
  match m with
  | .transfer | .mixSameComposition => recorded && traceable
  | .mixDifferentComposition | .mixOtherMaterial | .mixWaste => false

/-- Art. 4(b), Annex C(4). Traceability alone cannot permit mixing different plastics. -/
theorem mixed_composition_fails (r t : Bool) :
    Movement.passes .mixDifferentComposition r t = false := rfl

/-- Art. 4(b), Annex C(1) to (4). Each record concerns offcuts or similar plastic
by-products intended for reprocessing under Art. 10(2) of Regulation 10/2011.
List all container units transferred, if any, and all movements between operations. -/
structure Reprocessing where
  separateFromWaste : Bool
  asCloseAsTechnicallyAchievable : Bool
  collection : Collection
  units : List (List Constituent × Bool × Bool)
  qualitySystemPreventsProhibitedMixing : Bool
  movements : List (Movement × Bool × Bool)
  deriving Repr

/-- Art. 4(b), Annex C(1) to (4). Collection and downstream controls are cumulative. -/
def Reprocessing.passes (r : Reprocessing) : Bool :=
  r.separateFromWaste && r.asCloseAsTechnicallyAchievable && r.collection.passes &&
  r.units.all (fun u => transferUnit u.1 u.2.1 u.2.2) &&
  r.qualitySystemPreventsProhibitedMixing &&
  r.movements.all (fun m => m.1.passes m.2.1 m.2.2)

/-- Art. 2 and Art. 4(b). A process is entered for every applicable activity.
Several Annex sections can apply to the same operator. -/
inductive Process where
  | printing (work : Printing)
  | recycling (system : RecyclerSystem) (stages : List (List Nat × List (Nat × Assessment)))
  | reprocessing (work : Reprocessing)

/-- Art. 4(b). A recycler needs the system and specific assessment stages. -/
def Process.passes : Process → Bool
  | .printing p => p.passes
  | .recycling s stages => s.passes && !stages.isEmpty &&
    stages.all (fun p => stageChecked p.1 p.2)
  | .reprocessing r => r.passes

/-- Art. 4(a) and (b). For an in-scope activity under the current Annex, the
general rules apply even when no specific process is listed in the Annex. -/
def complies (a : Assurance) (c : Control) (d : Documentation) (processes : List Process) :
    Bool :=
  a.passes && c.passes && d.passes && processes.all Process.passes

/-- Art. 4. Adding another applicable process cannot repair existing non-compliance. -/
theorem extra_process_cannot_cure (a : Assurance) (c : Control) (d : Documentation)
    (ps : List Process) (p : Process) (h : complies a c d ps = false) :
    complies a c d (p :: ps) = false := by
  simp only [complies, List.all_cons] at h ⊢
  cases h₁ : (a.passes && c.passes && d.passes) <;> simp [h₁] at h ⊢
  simp [h]

/-! ## Transition for the amending act -/

/-- Art. 4(1) of Regulation 2025/351. Continued marketing of plastic materials
and articles satisfying the earlier Regulation 10/2011 and all other applicable law.
The first placement cutoff is exclusive. No fixed last date for exhaustion of stocks. -/
def stockTransition (firstPlaced : Date) (oldPlasticRules otherApplicableLaw stockLeft : Bool) :
    Bool :=
  oldPlasticRules && otherApplicableLaw && firstPlaced < (⟨2026, 9, 16⟩ : Date) && stockLeft

/-- Art. 4(2) of Regulation 2025/351. For intermediates and substances, determine
whether the accompanying declaration needs both warnings. This creates no right
to first market finished articles after the cutoff. -/
def warningsRequired (firstPlaced : Date) (oldPlasticRules compliesWithAmendment : Bool) :
    Bool :=
  oldPlasticRules && (⟨2025, 12, 16⟩ : Date) < firstPlaced && !compliesWithAmendment

/-- Art. 4(2) of Regulation 2025/351. Affected declarations must specify both
nonconformity and the restriction to products placed before 16 September 2026. -/
def warningsSatisfied (firstPlaced : Date) (oldPlasticRules compliesWithAmendment
    statesNonconformity statesUseCutoff : Bool) : Bool :=
  !warningsRequired firstPlaced oldPlasticRules compliesWithAmendment ||
    (statesNonconformity && statesUseCutoff)

end EuLaw.Food.ContactGMP
