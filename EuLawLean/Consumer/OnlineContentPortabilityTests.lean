import EuLawLean.Consumer.OnlineContentPortability

namespace EuLaw.Consumer.OnlineContentPortability.Tests

open EuLaw.Time

-- Arts. 1 to 3: a consumer resident in France subscribes to an online film service through
-- an internet bundle and travels to Spain. No minimum or maximum number of travel days is set.
private def films : Subscription := {
  customer := { naturalPerson := true, actsForTrade := false }, contractEntitlesAccessAtHome := true,
  lawfulOnlineServiceWithinArts56And57 := true, portableInHomeState := true,
  contentKind := .audiovisualMedia, payment := .throughBundle }
private def holiday : Location := .temporarilyInAnotherMemberState
private def day : Date := ⟨2026, 8, 15⟩
private def travel (s : Subscription) (e : ResidenceEvidence := .alreadyEstablished)
    (holders : Option (List RightsPermission) := none) := portability s day holiday false holders e

#guard travel films == .mustEnable
#guard travel { films with payment := .direct } == .mustEnable
#guard travel { films with portableInHomeState := false } == .outsideScope
#guard travel { films with contractEntitlesAccessAtHome := false } == .outsideScope
#guard travel { films with customer := { films.customer with actsForTrade := true } } == .outsideScope
#guard travel { films with contentKind := .other } == .outsideScope
#guard travel { films with contentKind := .protectedContentAsMainFeature } == .mustEnable
#guard portability films day .permanentMove false none .alreadyEstablished == .outsideScope
#guard portability films day .atHome false none .alreadyEstablished == .outsideScope
#guard portability films day .outsideCoveredStates false none .alreadyEstablished == .outsideScope
#guard portability films day holiday true none .alreadyEstablished == .outsideScope
#guard deemedLocation (travel films) true "FR" == some "FR"
#guard deemedLocation (travel films) false "FR" == none

-- Art. 3: abroad the consumer keeps the home titles, devices, user slots and downloads.
-- An independent drop in connection quality is allowed unless the parties expressly agreed
-- on home quality. Provider-imposed degradation or a cross-border fee fails in either event.
private def home : Offer := ⟨["Film A", "Film B"], ["TV", "tablet"], 3, 2, ["download", "subtitles"]⟩
private def delivered : Delivery := ⟨home, 0, false, false, false, true, true⟩
private def quality (d : Delivery) := deliveryComplies (travel films) home d
#guard quality delivered == some true
#guard quality { delivered with offer := { home with catalogue := ["Film B", "Film C"] } } == some false
#guard quality { delivered with offer := { home with deviceKinds := ["tablet"] } } == some false
#guard quality { delivered with offer := { home with devices := 2 } } == some false
#guard quality { delivered with offer := { home with users := 1 } } == some false
#guard quality { delivered with offer := { home with functions := ["subtitles"] } } == some false
#guard quality { delivered with extraFee := 1 } == some false
#guard quality { delivered with homeQualityExpresslyAgreed := true } == some false
#guard quality { delivered with homeQualityExpresslyAgreed := true, homeQualityMet := true } == some true
#guard quality { delivered with providerActedToReduceQuality := true } == some false
#guard quality { delivered with priorQualityInformationBasedOnAvailableFacts := false } == some false
#guard quality { delivered with informationByAdequateProportionateMeans := false } == some false

-- Art. 5(1),(2): at conclusion or renewal one primary means can suffice; the second may be
-- supporting evidence. Only a postal address in a public official register gets its exception.
#guard verificationPermitted .conclusion [.utilityBill] true
#guard verificationPermitted .renewal [.paymentDetails, .subscriberDeclaration] true
#guard !verificationPermitted .renewal [.identity, .utilityBill, .paymentDetails] true
#guard !verificationPermitted .renewal [] true
#guard !verificationPermitted .conclusion [.electoralRoll false, .utilityBill] true
#guard verificationPermitted .conclusion [.localTaxes true] true
#guard !verificationPermitted .renewal [.utilityBill] false
#guard !verificationPermitted .conclusion [.billingAddress, .subscriberDeclaration] true
#guard !verificationPermitted .conclusion [.postalAddress false] true
#guard verificationPermitted .conclusion [.postalAddress true] true
#guard !verificationPermitted .conclusion [.ipStateCheck true] true
#guard verificationPermitted .renewal [.ipStateCheck true, .identity] true
#guard verificationPermitted (.duringContract true) [.ipStateCheck true] true
#guard !verificationPermitted (.duringContract false) [.ipStateCheck true] true
#guard !verificationPermitted (.duringContract true) [.ipStateCheck false] true
#guard !verificationPermitted (.duringContract true) [.ipStateCheck true, .billingAddress] true

-- Art. 5(3) to (5): only non-provision that actually prevents a lawful verification bars
-- enabling the service under this Regulation. Two studios license the entire catalogue.
private def noInfo : ResidenceEvidence :=
  .check .renewal [.paymentDetails] true .nonProvisionOfNecessaryInformationPreventedVerification
private def bothStudios : Option (List RightsPermission) := some [⟨true, false⟩, ⟨true, false⟩]
#guard verificationDueAtConclusionOrRenewal films day none
#guard !verificationDueAtConclusionOrRenewal films day bothStudios
#guard travel films noInfo == .mustNotEnableUnderRegulation
#guard travel films (.check .renewal [.paymentDetails] true .inconclusive) == .residenceUnresolved
#guard travel films (.check .renewal [.ipStateCheck true] true .nonProvisionOfNecessaryInformationPreventedVerification) ==
  .residenceUnresolved
#guard travel films (.check .renewal [.utilityBill] true .confirmsResidence) == .mustEnable
#guard travel films noInfo bothStudios == .mustEnable
#guard !contractSuffices (some [⟨true, false⟩, ⟨false, false⟩])
#guard !contractSuffices (some [⟨true, false⟩, ⟨true, true⟩])
#guard !contractSuffices (some [])

-- Art. 6: a mandatory broadcasting fee alone is not a paid subscription. A free provider
-- opting in must establish residence and has the same delivery obligations as a paid provider.
private def publicBroadcaster := { films with payment := .mandatoryBroadcastFeeOnly }
private def optedIn := { publicBroadcaster with freeProviderOptedIn := true }
#guard travel publicBroadcaster == .freeServiceNotOptedIn
#guard !verificationDueAtConclusionOrRenewal publicBroadcaster day none
#guard verificationDueAtConclusionOrRenewal optedIn day none
#guard travel optedIn .notYetEstablished == .residenceUnresolved
#guard travel optedIn .notYetEstablished bothStudios == .mustEnable
#guard deliveryComplies (travel optedIn) home { delivered with extraFee := 200 } == some false
#guard freeOptInNoticeOK true true true true true
#guard !freeOptInNoticeOK true true true false true
#guard !freeOptInNoticeOK false true true true true

-- Art. 7: an arbitrary contractual time cap cannot exclude a qualifying temporary stay,
-- including under a non-EU choice of law. Reasonable notice of withdrawal remains available.
#guard unenforceableTerm .fixedTimeCap
#guard unenforceableTerm .restrictsWithdrawal
#guard !unenforceableTerm .compatible

-- Art. 8(2),(3): completing a check ends retention even if the rights holder wants the data.
private def erased : VerificationData := ⟨true, false, false, false, true, true⟩
#guard erased.complies
#guard !({ erased with disclosedToRightsHolderOrThirdParty := true }).complies
#guard !({ erased with destroyedImmediatelyAndIrreversibly := false }).complies
#guard !({ erased with retained := true, stillNecessaryForVerification := true }).complies
#guard !({ erased with verificationComplete := false, retained := true }).complies

-- Arts. 9 and 11: the corrigendum changed both the application date and the paid legacy
-- deadline. The free back catalogue has its own two-month period from first participation.
#guard entryIntoForce == ⟨2017, 7, 20⟩
#guard portability films ⟨2018, 3, 31⟩ holiday false none .alreadyEstablished == .outsideScope
#guard portability films ⟨2018, 4, 1⟩ holiday false none .alreadyEstablished == .mustEnable
#guard existingContractDeadline [] .throughBundle ⟨2017, 12, 1⟩ none == some ⟨2018, 6, 2⟩
-- A new May contract must already be checked at conclusion; the backstop never postpones it.
#guard verificationDueAtConclusionOrRenewal films ⟨2018, 5, 15⟩ none
#guard existingContractDeadline [] .direct ⟨2018, 5, 15⟩ none == some ⟨2018, 6, 2⟩
#guard existingContractDeadline [] .direct ⟨2018, 6, 2⟩ none == none
#guard existingContractDeadline [] .free ⟨2025, 1, 15⟩ (some ⟨2026, 4, 10⟩) == some ⟨2026, 6, 10⟩
#guard existingContractDeadline [] .free ⟨2026, 4, 10⟩ (some ⟨2026, 4, 10⟩) == none
#guard existingContractDeadline [] .free ⟨2025, 1, 15⟩ none == none

/-- Art. 10: a first report reaches Parliament on 1 April and the Council on the
    corrected deadline. A legislative proposal is not considered appropriate here. -/
private def report : ReviewReport :=
  { assessedApplicationInLightOfDevelopments := true, assessedResidenceVerification := true,
    consideredSMEs := true, consideredDataProtection := true, reviewConsiderationNecessary := false,
    consideredNeedForReview := false, proposalAppropriate := false, accompaniedByProposal := false,
    parliament := some ⟨2021, 4, 1⟩, council := some ⟨2021, 4, 2⟩ }

#guard report.firstReviewMet
#guard !({ report with council := some ⟨2021, 4, 3⟩ }).firstReviewMet
#guard !({ report with parliament := none }).firstReviewMet
#guard !({ report with consideredSMEs := false }).firstReviewMet
#guard !({ report with consideredDataProtection := false }).firstReviewMet
#guard !({ report with assessedResidenceVerification := false }).firstReviewMet
#guard !({ report with reviewConsiderationNecessary := true }).firstReviewMet
#guard !({ report with proposalAppropriate := true }).firstReviewMet
#guard ({ report with proposalAppropriate := true, accompaniedByProposal := true }).firstReviewMet

-- Art. 8(1): verification data handled correctly, but processing beyond what is necessary.
#guard !art8Complies true false { onlyUsedToVerifyResidence := true, disclosedToRightsHolderOrThirdParty := false, retained := false, stillNecessaryForVerification := false, verificationComplete := true, destroyedImmediatelyAndIrreversibly := true }
#guard art8Complies true true { onlyUsedToVerifyResidence := true, disclosedToRightsHolderOrThirdParty := false, retained := false, stillNecessaryForVerification := false, verificationComplete := true, destroyedImmediatelyAndIrreversibly := true }

end EuLaw.Consumer.OnlineContentPortability.Tests
