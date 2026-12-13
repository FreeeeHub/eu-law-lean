import EuLawLean.Food.ContactGMP

/-! # Practical cases for Regulation (EC) No 2023/2006 and the revised Annex. -/

namespace EuLaw.Food.ContactGMP.Tests

open EuLaw.Time

/-- Art. 1. The finished packaging is intended for food. -/
private def pack : FoodContactMaterials.Item := { intendedForFood := true }

-- Art. 1, Art. 2 and Art. 8. Production of starting substances is upstream of scope.
#guard entryIntoForce == ⟨2007, 1, 18⟩
#guard revisedAnnex == ⟨2025, 3, 16⟩
#guard !applies ⟨2008, 7, 31⟩ pack (.single .glass) .manufacture
#guard applies ⟨2008, 8, 1⟩ pack (.single .glass) .manufacture
#guard applies revisedAnnex pack (.combination .paperBoard .plastics [.adhesives]) .processing
#guard applies revisedAnnex pack (.recycledFor .plastics) .distribution
#guard !applies revisedAnnex pack (.recycledFor .plastics) .startingSubstanceProduction
#guard !applies revisedAnnex pack .unlisted .manufacture
#guard !applies revisedAnnex {} (.single .ceramics) .manufacture
#guard side true == .foodContact
#guard side false == .nonFoodContact

/-- Art. 5. All findings affirmative, including adapting the system to business size. -/
private def assurance : Assurance := ⟨true, true, true, true, true, true, true, true, true⟩

/-- Art. 6. The example plant found one failure and remedied it without delay. -/
private def control : Control := ⟨true, true, true, true, [⟨true, true, true⟩]⟩

/-- Art. 7. A mixture of permitted formats. There is no outstanding request. -/
private def file : Documentation := ⟨.paper, .electronic, .both, .electronic, false, false⟩

#guard complies assurance control file []
#guard !complies { assurance with inputsSelectedToCompliantSpecifications := false } control file []
#guard !complies { assurance with preEstablishedInstructionsFollowed := false } control file []
#guard !complies { assurance with adaptedToBusinessSize := false } control file []
#guard !complies { assurance with adequatePremisesAndEquipment := false } control file []
#guard !complies { assurance with organisedAndDocumented := false } control file []
#guard complies assurance { control with corrections := [] } file []
#guard !complies assurance { control with effectiveAndMaintained := false, corrections := [] } file []
#guard !complies assurance { control with corrections := [⟨true, false, true⟩] } file []
#guard !complies assurance { control with corrections := [⟨true, true, false⟩] } file []
#guard !complies assurance control { file with controlResults := .missing } []
#guard !complies assurance control { file with operationsPerformed := .missing } []
#guard !complies assurance control { file with requested := true } []
#guard complies assurance control { file with requested := true, suppliedToAuthority := true } []

/-- Art. 4(b), Annex A. A printed reel with satisfactory findings on both pathways. -/
private def reel : Printing := ⟨{}, ⟨{}, {}⟩, ⟨{}, {}⟩, ⟨{}, {}⟩, {}, false⟩

#guard complies assurance control file [.printing reel]
-- The aggregate level in food can be unacceptable despite separate pathway checks.
#guard !Printing.passes { reel with combinedTransfer := { endangersHealth := true } }
#guard !Printing.passes { reel with combinedTransfer := { changesComposition := true } }
#guard !Printing.passes { reel with printedSurfaceDirectlyTouchesFood := true }
#guard !Printing.passes { reel with formulationOrApplication :=
  ⟨{ endangersHealth := true }, {}⟩ }
#guard !Printing.passes { reel with semiFinishedHandlingAndStorage :=
  ⟨{}, { changesComposition := true }⟩ }
#guard !Printing.passes { reel with finishedHandlingAndStorage :=
  ⟨{}, { deterioratesOrganoleptic := true }⟩ }

/-- Art. 4(b), Annex B(1) and (2). The written system includes traceable calibration. -/
private def system : RecyclerSystem := ⟨true, true, true, true, true, true, true, true, true⟩

/-- Art. 4(b), Annex B(3). A batch with two applicable critical limits. -/
private def positive : Assessment := ⟨[.met, .met], .met, true, some .proceed⟩

/-- Art. 4(b), Annex B(3). A completed assessment with an adverse finding. -/
private def diverted : Assessment := ⟨[.failed, .met], .met, true, some .nonFood⟩

#guard system.passes
#guard !RecyclerSystem.passes { system with calibrationTraceable := false }
#guard !RecyclerSystem.passes { system with controlPlansAllStepsAndCriticalPoints := false }
#guard positive.released
#guard diverted.complete
#guard diverted.passes
#guard !diverted.released
#guard !Assessment.passes { diverted with decision := some .proceed }
#guard Assessment.passes { diverted with decision := some .correctFirst }
#guard !Assessment.released { diverted with decision := some .correctFirst }
#guard Assessment.passes { diverted with decision := some .discard }
#guard !Assessment.passes { positive with decision := none }
#guard !Assessment.passes { positive with unitLimits := [.met, .unchecked] }
#guard !Assessment.passes { positive with outputCriteria := .failed }
#guard !Assessment.passes { positive with evidenceForStage := false }
#guard !Assessment.passes { diverted with outputCriteria := .unchecked }
#guard stageChecked [20, 21] [(20, positive), (21, diverted)]
#guard !stageChecked [20, 21] [(20, positive)]
#guard !stageChecked [20, 21] [(20, positive), (20, positive)]
#guard !stageChecked [20] [(20, positive), (20, diverted)]
#guard !stageChecked [20] [(20, positive), (21, diverted)]
#guard !Process.passes (.recycling system [])
#guard Process.passes (.recycling system [([20, 21], [(20, positive), (21, diverted)])])

/-- Art. 4(b), Annex C(3). Same production number, quality, process and stage. -/
private def lot : Constituent := ⟨137, 2, 77, 3⟩

#guard Collection.passes (.pipeOrBelt true true)
#guard !Collection.passes (.pipeOrBelt false true)
#guard !Collection.passes (.pipeOrBelt true false)
#guard Collection.passes (.container true true true false false true)
#guard !Collection.passes (.container true true true true false true)
#guard !Collection.passes (.container true true true false false false)
#guard !Collection.passes (.container true true false false false true)
#guard !transferUnit [] true true
#guard transferUnit [lot] false true
#guard transferUnit [lot, lot] true true
#guard !transferUnit [lot, lot] false true
#guard !transferUnit [lot, { lot with productionNumber := 138 }] true true
#guard !transferUnit [lot, { lot with quality := 3 }] true true
#guard !transferUnit [lot, { lot with parameters := 76 }] true true
#guard !transferUnit [lot, { lot with stage := 4 }] true true
#guard !transferUnit [lot] false false
#guard Movement.passes .mixSameComposition true true
#guard !Movement.passes .mixSameComposition false true
#guard !Movement.passes .transfer true false
#guard !Movement.passes .mixDifferentComposition true true
#guard !Movement.passes .mixWaste true true
#guard !Movement.passes .mixOtherMaterial true true

/-- Art. 4(b), Annex C. Two containers in secondary packaging, followed by mixing
with plastic of the same composition and a further recorded transfer. -/
private def offcuts : Reprocessing :=
  ⟨true, true, .container true true true true true true, [([lot, lot], true, true)],
   true, [(.mixSameComposition, true, true), (.transfer, true, true)]⟩

#guard complies assurance control file [.printing reel, .reprocessing offcuts]
#guard !complies assurance control file
  [.printing reel, .reprocessing { offcuts with asCloseAsTechnicallyAchievable := false }]
#guard !Reprocessing.passes { offcuts with separateFromWaste := false }
#guard !Reprocessing.passes { offcuts with movements := [(.mixWaste, true, true)] }
#guard !Reprocessing.passes { offcuts with units := [([lot, lot], false, true)] }

-- Art. 4(1) and (2) of Regulation 2025/351. Strict dates in opposite directions.
#guard stockTransition ⟨2026, 9, 15⟩ true true true
#guard !stockTransition ⟨2026, 9, 16⟩ true true true
#guard !stockTransition ⟨2026, 9, 15⟩ true true false
#guard !stockTransition ⟨2026, 9, 15⟩ true false true
#guard !warningsRequired ⟨2025, 12, 16⟩ true false
#guard warningsRequired ⟨2025, 12, 17⟩ true false
#guard !warningsRequired ⟨2025, 12, 17⟩ true true
#guard !warningsSatisfied ⟨2025, 12, 17⟩ true false true false
#guard !warningsSatisfied ⟨2025, 12, 17⟩ true false false true
#guard warningsSatisfied ⟨2025, 12, 17⟩ true false true true

end EuLaw.Food.ContactGMP.Tests
