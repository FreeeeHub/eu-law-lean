import EuLawLean.Citizenship.DisabilityCards

/-! # Visiting with a European Disability Card or a European Parking Card -/

namespace EuLaw.Citizenship.DisabilityCards.Tests

open EuLaw.Time

private def marie : Resident := {
  residence := .france, unionCitizen := true, disabilityOrServiceEntitlement := true }
private def visitor : Visit := {
  host := .ireland, arrival := ⟨2028, 7, 1⟩, assessment := ⟨2028, 10, 1⟩, lawfulVisit := true }
private def museum (r : Resident) (v : Visit) (who : Recipient := .holder) : Bool :=
  equalAccess r v .disability true .otherActivityOrFacility who true

-- A privately offered museum discount on the three-month anniversary, 92 elapsed days.
#guard museum marie visitor
#guard visitor.assessment.toDays - visitor.arrival.toDays == 92
#guard !museum marie { visitor with assessment := ⟨2028, 10, 2⟩ }
#guard museum marie { visitor with assessment := ⟨2028, 10, 2⟩, inProgrammeNow := true }
#guard museum marie { visitor with assessment := ⟨2028, 10, 2⟩, hostExtendsStay := true }
#guard !museum marie { visitor with host := .france }
#guard !museum marie { visitor with assessment := ⟨2028, 6, 30⟩ }
#guard !museum marie { visitor with assessment := ⟨2028, 9, 31⟩, hostExtendsStay := true }

-- The pilot period creates no EU-wide obligation on 4 June 2028.
#guard !museum marie { visitor with arrival := ⟨2028, 6, 1⟩, assessment := ⟨2028, 6, 4⟩ }
#guard museum marie { visitor with arrival := ⟨2028, 6, 1⟩, assessment := appliesFrom }

-- A third-country spouse and a qualifying durable partner of a mobile Union citizen qualify
-- under the main Directive in Ireland and Denmark. A legally resident non-family member
-- benefits from the extension in Spain, including during an actual lawful programme visit.
private def residentTCN : Resident := { marie with unionCitizen := false }
private def spouse : Resident := { residentTCN with mobileCitizenFamily := .core }
private def partner : Resident := { residentTCN with mobileCitizenFamily := .facilitated }
#guard museum spouse visitor
#guard museum partner { visitor with host := .denmark }
#guard !museum residentTCN visitor
#guard !museum residentTCN { visitor with host := .denmark }
#guard museum residentTCN { visitor with host := .spain }
#guard !museum { residentTCN with legallyResident := false } { visitor with host := .spain }
#guard !museum residentTCN { visitor with host := .spain, lawfulVisit := false, inProgrammeNow := true }
#guard withinReport spouse
#guard withinReport residentTCN
#guard !withinReport { residentTCN with residence := .denmark }
#guard languageFacilitationUnderExtension residentTCN .spain true
#guard !languageFacilitationUnderExtension residentTCN .spain false

-- The host decides whether there is a companion/assistance-animal concession; no A is needed.
#guard museum marie visitor .assistanceAnimal
#guard museum marie visitor .accompanyingOrAssistingPerson
#guard !equalAccess marie visitor .disability true .otherActivityOrFacility .assistanceAnimal false
#guard mayMarkA false true
#guard !mayMarkA false false
#guard !equalAccess marie visitor .disability true .reservedParking .holder true
#guard !equalAccess marie visitor .disability true .socialAssistanceArt24 .holder true
#guard !equalAccess marie visitor .disability true .individuallyAssessedAdditionalCriteria .holder true
#guard !equalAccess marie visitor .disability false .passengerTransport .holder true
#guard !europeanCardMayBeRequiredForOtherRight true false
#guard europeanCardMayBeRequiredForOtherRight true true

private def driver : Resident := { residentTCN with parkingEntitlement := true }
#guard !issueOrRenew marie appliesFrom .parking .byBeneficiary false
#guard issueOrRenew driver appliesFrom .parking .byAuthorisedPerson false
#guard !issueOrRenew driver appliesFrom .parking .direct true
#guard !issueOrRenew driver appliesFrom .parking .byUnauthorisedPerson false
#guard issueOrRenew marie appliesFrom .disability .direct true
#guard !issueOrRenew { driver with residence := .ireland } appliesFrom .parking .byBeneficiary false
#guard issueOrRenew { spouse with residence := .ireland } appliesFrom .disability .byBeneficiary false
#guard mustInformAboutApplication false
#guard !disabilityValidityComplies (.untilDate ⟨2030, 6, 5⟩) .indefinite
#guard disabilityValidityComplies .indefinite .indefinite

-- Fees in cents: even a one-cent charge is unlawful for an ordinary disability-card renewal.
#guard feePermitted .disability .renew 1 800 false == some false
#guard feePermitted .disability .issue 0 800 false == some true
#guard feePermitted .disability .replaceLostOrDamaged 800 800 false == some true
#guard feePermitted .disability .replaceLostOrDamaged 801 800 false == some false
#guard feePermitted .parking .issue 500 800 true == some false
#guard feePermitted .parking .renew 500 800 false == some true
#guard feePermitted .parking .replaceLostOrDamaged 500 800 false == none

-- June 6 to Monday September 4 is 90 days. An ongoing required assessment qualifies the
-- maximum, never reasonableness. If the last day is a public holiday, the next day is counted.
private def filed : Date := ⟨2028, 6, 6⟩
#guard parkingTimely filed ⟨2028, 9, 4⟩ true false
#guard !parkingTimely filed ⟨2028, 9, 5⟩ true false
#guard parkingTimely filed ⟨2028, 9, 5⟩ true true
#guard !parkingTimely filed ⟨2028, 9, 5⟩ false true
#guard parkingTimely filed ⟨2028, 9, 5⟩ true false [⟨2028, 9, 4⟩]
#guard !parkingTimely filed ⟨2028, 6, 5⟩ true true
#guard disabilityTimely ⟨2028, 10, 1⟩ ⟨2028, 10, 1⟩
#guard !disabilityTimely ⟨2028, 10, 2⟩ ⟨2028, 10, 1⟩

private def ready : DigitalRollout := ⟨true, true, false⟩
#guard mayRequestFormat .disability ready .digital
#guard !mayRequestFormat .disability ⟨false, false, false⟩ .digital
#guard !mayRequestFormat .parking ready .both
#guard mayRequestFormat .parking { ready with available := true } .both
#guard !mayRequestFormat .parking { ready with available := true } .digital
#guard mayRequestFormat .parking ready .physical

private def oldParkingVisit : Visit := { visitor with host := .spain }
#guard equalAccessWithLegacyParking driver oldParkingVisit ⟨2028, 6, 4⟩ true true .holder true
#guard !equalAccessWithLegacyParking driver oldParkingVisit appliesFrom true true .holder true
#guard !equalAccessWithLegacyParking driver oldParkingVisit ⟨2028, 6, 4⟩ true false .holder true
#guard !equalAccessWithLegacyParking driver oldParkingVisit ⟨2028, 6, 4⟩ true true .assistanceAnimal true
#guard legacyEquivalence ⟨2028, 6, 4⟩ replacementDeadline true true
#guard !legacyEquivalence ⟨2028, 6, 4⟩ ⟨2029, 12, 6⟩ true true
#guard mustReplaceLegacy appliesFrom true true
#guard !mustReplaceLegacy ⟨2029, 12, 4⟩ true false
#guard mustReplaceLegacy replacementDeadline true false

#guard notifyIssuer .spain .france false true
#guard !notifyIssuer .spain .spain true true
#guard designationsComply 1 1 ⟨2025, 6, 5⟩
#guard !designationsComply 1 0 ⟨2025, 6, 5⟩
#guard !proceduresInformationComplies true true true true true true true false
#guard !organisationsInvolved true true false
#guard digitalImplementingOutcome true false true [] == none
-- The Commission notified both institutions on 4 December 2028. The ordinary two-month
-- anniversary is a Sunday (4 February); an objection can still be made on Monday the 5th.
#guard !scrutinyCleared ⟨2028, 12, 4⟩ ⟨2029, 2, 5⟩ false false false false false false
#guard scrutinyCleared ⟨2028, 12, 4⟩ ⟨2029, 2, 6⟩ false false false false false false
#guard !scrutinyCleared ⟨2028, 12, 4⟩ ⟨2029, 2, 6⟩ false true false false false false
#guard scrutinyCleared ⟨2028, 12, 4⟩ ⟨2028, 12, 5⟩ false false false false true true
#guard !scrutinyCleared ⟨2028, 12, 4⟩ ⟨2028, 12, 5⟩ false false false false true false
#guard mayAppealCardDecision .designatedRepresentative true true
#guard !mayAppealCardDecision .designatedRepresentative true false
#guard !mayEnforceNoncompliance .privateBody true true true false
#guard mayEnforceNoncompliance .publicBody true true true false
#guard !measuresComply true true true true true false
#guard disclosureDuties false true == ⟨false, true, true⟩
#guard unionWebpageComplies unionWebpageDeadline true true true true true true .b1
#guard !unionWebpageComplies unionWebpageDeadline true true true true true true .b2
#guard reportDeadline 1 == ⟨2035, 6, 5⟩
#guard transpositionComplies ⟨2027, 5, 27⟩ transpositionDeadline true false true
#guard !transpositionComplies transpositionDeadline ⟨2027, 6, 6⟩ true false true

end EuLaw.Citizenship.DisabilityCards.Tests
