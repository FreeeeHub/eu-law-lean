import EuLawLean.Food.QuickFrozenFood

/-! # Directive 89/108/EEC. Product temperature, reserved names and trade cases. -/

namespace EuLaw.Food.QuickFrozenFood.Tests

open EuLaw.Time

/-- Art. 5. A day after all the time-limited derogations. -/
private def today : Date := ⟨2026, 12, 13⟩

/-- Art. 5. The reported value is the warmest product point in tenths of a degree. -/
private def sample (s : Stage) (t : Int) : Observation :=
  { day := today, stage := s, warmest := t, stableBaseline := true }

/-- Art. 1. A batch of peas sold as quick-frozen. -/
private def peas : Product :=
  ⟨true, false, true, true, true, -180, [sample .storage (-184), sample (.transport true) (-150)]⟩

-- Art. 1 and Art. 2. Qualification is separate from enforcement of the reserved name.
#guard peas.qualifies
#guard !Product.qualifies { peas with warmestUponStabilisation := -179 }
#guard !Product.qualifies { peas with forHumanConsumption := false }
#guard !Product.qualifies { peas with edibleIce := true }
#guard !Product.qualifies { peas with marketedAsQuickFrozen := false }
#guard !Product.qualifies { peas with rapidAsPossibleForProduct := false }
#guard !Product.qualifies { peas with history := peas.history ++ [sample .storage (-179)] }
#guard namesPermitted peas true
#guard !namesPermitted { peas with suitableQuickFreezing := false } true
#guard namesPermitted { peas with suitableQuickFreezing := false } false
#guard manufacturing true true true true true true true
#guard !manufacturing true true true false true true true
#guard !manufacturing true true true true false true true

-- Art. 4. A retained national rule could not extend the end of 1992.
#guard directContactPermitted today false .air
#guard directContactPermitted today false .nitrogen
#guard directContactPermitted today false .carbonDioxide
#guard !directContactPermitted today true .other
#guard directContactPermitted ⟨1992, 12, 31⟩ true .r12
#guard !directContactPermitted ⟨1992, 12, 31⟩ false .r12
#guard !directContactPermitted ⟨1993, 1, 1⟩ true .r12

-- Art. 5(1). Same reading, different supply stages.
#guard (sample .storage (-180)).passes
#guard !(sample .storage (-179)).passes
#guard (sample (.transport true) (-150)).passes
#guard !(sample (.transport true) (-149)).passes
#guard !(sample (.transport false) (-150)).passes
#guard !(Observation.passes { (sample (.transport true) (-150)) with stableBaseline := false })

-- Art. 5(2) and (3). A cabinet allowance cannot be imported into local delivery.
#guard (sample (.localDelivery true none) (-150)).passes
#guard !(sample (.localDelivery true (some 60)) (-149)).passes
#guard !(sample (.localDelivery false none) (-151)).passes
#guard (sample (.cabinet true none) (-150)).passes
#guard !(sample (.cabinet true none) (-149)).passes
#guard (sample (.cabinet true (some 40)) (-140)).passes
#guard !(sample (.cabinet true (some 40)) (-139)).passes
#guard (sample (.cabinet true (some 60)) (-120)).passes
#guard !(sample (.cabinet true (some 60)) (-119)).passes
#guard !(sample (.cabinet true (some 70)) (-119)).passes
#guard !(sample (.cabinet false (some 60)) (-150)).passes
#guard cabinetExtension 60 true true true
#guard !cabinetExtension 61 true true true
#guard !cabinetExtension 60 false true true
#guard !cabinetExtension 60 true true false
#guard reviewDuty true true (some ⟨1992, 12, 31⟩)
#guard !reviewDuty true true (some ⟨1993, 1, 1⟩)
#guard reviewDuty true false none
#guard localExtension ⟨1997, 1, 10⟩ 60
#guard !localExtension ⟨1997, 1, 11⟩ 60
#guard Observation.passes { (sample (.localDelivery true (some 60)) (-120)) with
  day := ⟨1997, 1, 10⟩ }

-- Art. 6 and Art. 7. Random controls do not authorise a compulsory certificate.
#guard stateControls true true true true true true false false
#guard !stateControls true true true true true false false false
#guard !stateControls true true true true true true true false
#guard !stateControls true true true true true true false true
#guard packaging true true true true true true
#guard !packaging true true true true true false
#guard !packaging true false true true true true
#guard packaging false false false false false false

/-- Art. 8. French sales name, temperature but no equipment type. -/
private def retail : Label :=
  { salesName := true, additions := [(.fr, "surgelé")], identifiesBatch := true,
    generalFoodInformation := true, minimumDurability := true, purchaserStoragePeriod := true,
    storageTemperature := true, storageEquipmentType := false, clearNoRefreezingMessage := true,
    netMass := true, operator := .seller true, operatorName := true,
    operatorAddress := true, location := .packaging }

/-- Art. 9. A trade consignment for another manufacturer, with an attached label. -/
private def trade : Label :=
  { retail with
    additions := [(.en, "quick-frozen")], purchaserStoragePeriod := false,
    clearNoRefreezingMessage := false, location := .attachedLabel }

#guard (EuLaw.Institutions.Languages.Lang.all.filter (fun l =>
  !(designations l).isEmpty)).length == 23
#guard !supplemented true [(.ga, "quick-frozen")]
#guard supplemented true [(.de, "Tiefkühlkost")]
#guard supplemented true [(.hr, "brzo smrznuto")]
#guard supplemented true [(.cs, "hluboce zmrazená")]
#guard supplemented true [(.et, "külmutatud")]
#guard supplemented true [(.en, "frozen"), (.es, "congelado rápidamente")]
#guard !supplemented true [(.en, "frozen")]
#guard !supplemented true [(.fr, "congelé")]
#guard !supplemented false [(.en, "quick-frozen")]
#guard labelCheck .ultimateConsumer false retail == some true
#guard labelCheck .massCaterer false retail == some true
#guard labelCheck .massCaterer true retail == none
#guard labelCheck .ultimateConsumer false trade == some false
#guard labelCheck .other true trade == some true
#guard Label.forConsumer { retail with storageTemperature := false, storageEquipmentType := true }
#guard !Label.forConsumer { retail with storageTemperature := false }
#guard !Label.forConsumer { retail with clearNoRefreezingMessage := false }
#guard !Label.forConsumer { retail with minimumDurability := false }
#guard !Label.forConsumer { retail with generalFoodInformation := false }
#guard !Label.forTrade { trade with netMass := false }
#guard !Label.forTrade { trade with operator := .seller false }
#guard Label.forTrade { trade with operator := .packer }
#guard !Label.forTrade { trade with operatorAddress := false }
#guard !Label.forTrade { trade with location := .elsewhere }
#guard !Label.forTrade { trade with identifiesBatch := false }
#guard !Label.forConsumer { retail with identifiesBatch := false }

-- Art. 10 to Art. 12. Compliance with implementing measures matters as well.
#guard restrictionBarred peas true true .labelling
#guard !restrictionBarred peas true false .presentation
#guard !restrictionBarred peas true true .unrelated
#guard !mustDetermine .mediumPurity false
#guard mustDetermine .productTemperature false
#guard mustDetermine .warehouseTemperature false
#guard procedure .mediumPurity == .scrutiny
#guard procedure .transportTemperature == .scrutiny
#guard committeeInText == "Standing Committee on the Food Chain and Animal Health"

-- Art. 13. Notification and publication are a month apart.
#guard allowTradeBy [] == ⟨1990, 7, 10⟩
#guard prohibitTradeBy [] == ⟨1991, 1, 10⟩
#guard transposition [] ⟨1990, 7, 10⟩ ⟨1991, 1, 10⟩ true true
#guard !transposition [] ⟨1990, 7, 11⟩ ⟨1991, 1, 10⟩ true true
#guard !transposition [] ⟨1990, 7, 10⟩ ⟨1991, 1, 11⟩ true true
#guard !transposition [] ⟨1990, 7, 10⟩ ⟨1991, 1, 10⟩ true false
#guard retentionCompliant ⟨1997, 1, 10⟩ true true true
#guard !retentionCompliant ⟨1997, 1, 11⟩ true true true
#guard !retentionCompliant ⟨1997, 1, 10⟩ false true true
#guard !retentionCompliant ⟨1997, 1, 10⟩ true true false
#guard Observation.passes
  ⟨⟨1997, 1, 10⟩, .cabinet true none, -145, true, some true⟩
#guard !Observation.passes
  ⟨⟨1997, 1, 11⟩, .cabinet true none, -145, true, some true⟩
#guard !Observation.passes
  ⟨⟨1997, 1, 10⟩, .storage, -145, true, some true⟩
#guard addressees == "Member States"

end EuLaw.Food.QuickFrozenFood.Tests
