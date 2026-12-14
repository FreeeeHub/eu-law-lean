import EuLawLean.CriminalProcedure.RightToInformation

/-!
# Directive 2012/13/EU: tests

Concrete cases for the right to information in criminal proceedings. Time points are hours
since the arrest.
-/

namespace EuLaw.CriminalProcedure.RightToInformationTests

open EuLaw.Time EuLaw.CriminalProcedure.RightToInformation

/-! ## Art. 2: scope -/

#guard applies .ongoing .ordinary
#guard !applies .beforeAwareness .ordinary
#guard !applies .concluded .ordinary
-- Art. 2(2): a fine imposed by a traffic authority is outside, the appeal court inside.
#guard !applies .ongoing .authoritySanction
#guard applies .ongoing .courtOnAppeal

/-! ## Art. 3 -/

#guard art3Compliant art3Rights true true
#guard !art3Compliant [.lawyer, .silence] true true
#guard !art3Compliant art3Rights false true
#guard !art3Compliant art3Rights true false

/-! ## Art. 4: Letter of Rights on arrest -/

#guard (requiredItems []).length == 9
#guard (requiredItems [.challengeArrest, .reviewDetention, .provisionalRelease]).length == 12
#guard annexIHeadings.length == 8

/-- A complete letter in the person's language. -/
def fullLetter : LetterDelivery :=
  { items := requiredItems [.challengeArrest, .reviewDetention, .provisionalRelease],
    prompt := true, mayRead := true, keptThroughout := true, simple := true,
    inUnderstoodLanguage := true, orallyInformed := false, understoodLetterGivenLater := false }

#guard art4Compliant [.challengeArrest, .reviewDetention, .provisionalRelease] fullLetter

-- Letter not available in the language: oral information, then a translated letter.
#guard art4Compliant [.challengeArrest]
  { fullLetter with items := requiredItems [.challengeArrest], inUnderstoodLanguage := false,
                    orallyInformed := true, understoodLetterGivenLater := true }

-- Foreign letter without oral explanation: not compliant (Art. 4(5)).
#guard !art4Compliant [.challengeArrest]
  { fullLetter with items := requiredItems [.challengeArrest], inUnderstoodLanguage := false }

-- Letter taken away during detention (Art. 4(1)).
#guard !art4Compliant [.challengeArrest]
  { fullLetter with items := requiredItems [.challengeArrest], keptThroughout := false }

-- No information about review of detention although national law offers it (Art. 4(3)).
#guard !art4Compliant [.reviewDetention] { fullLetter with items := requiredItems [] }

-- Same letter where national law offers no such possibility: compliant.
#guard art4Compliant [] { fullLetter with items := requiredItems [] }

/-! ## Art. 5 and Annex II -/

#guard art5Compliant annexIIRights annexIIRights true true
#guard !art5Compliant annexIIRights [.warrantContent, .lawyer] true true
#guard art5Compliant [.lawyer, .hearing] [.lawyer, .hearing, .consent] true true
#guard !art5Compliant annexIIRights annexIIRights false true

/-! ## Art. 6: information about the accusation -/

def goodAccusation : AccusationInfo :=
  { promptAndSufficient := true, arrested := true, reasonsGiven := true,
    detailedAt := some 48, meritsAt := 720, changeNecessary := true, changeInformed := true }

#guard art6Compliant goodAccusation
-- Detailed information exactly on submission of the merits is still in time (Art. 6(3)).
#guard art6Compliant { goodAccusation with detailedAt := some 720 }
#guard !art6Compliant { goodAccusation with detailedAt := some 721 }
#guard !art6Compliant { goodAccusation with detailedAt := none }
#guard !art6Compliant { goodAccusation with reasonsGiven := false }
#guard art6Compliant { goodAccusation with arrested := false, reasonsGiven := false }
#guard !art6Compliant { goodAccusation with changeInformed := false }

/-! ## Art. 7: access to the materials -/

def threat : Refusal :=
  { seriousThreat := true, publicInterest := false, prejudicesFairTrial := false,
    decidedByJudge := true, judicialReview := false }

#guard !refusalLawful .essentialForDetention threat
#guard refusalLawful .materialEvidence threat
#guard refusalLawful .materialEvidence
  { threat with seriousThreat := false, publicInterest := true, decidedByJudge := false,
                judicialReview := true }
-- No ground.
#guard !refusalLawful .materialEvidence { threat with seriousThreat := false }
-- Prejudices a fair trial.
#guard !refusalLawful .materialEvidence { threat with prejudicesFairTrial := true }
-- Administrative decision without judicial review.
#guard !refusalLawful .materialEvidence { threat with decidedByJudge := false }

#guard art7Compliant { grantedAt := 100, meritsAt := 720, feeCents := 0 }
#guard art7Compliant { grantedAt := 720, meritsAt := 720, feeCents := 0 }
#guard !art7Compliant { grantedAt := 721, meritsAt := 720, feeCents := 0 }
#guard !art7Compliant { grantedAt := 100, meritsAt := 720, feeCents := 500 }

/-! ## Art. 8 -/

#guard recordingOk { article := 4, recorded := true }
#guard !recordingOk { article := 6, recorded := false }
#guard recordingOk { article := 7, recorded := false }

/-! ## Arts. 11 to 13 -/

#guard entryIntoForce == ⟨2012, 6, 21⟩
#guard transposedInTime ⟨2014, 6, 2⟩
#guard !transposedInTime ⟨2014, 6, 3⟩

-- Arts. 1, 8(2), 9 and 10.
#guard !informedAboutAccusation .eawPerson
#guard mayChallenge .lawyer true && !mayChallenge .thirdParty true && !mayChallenge .lawyer false
#guard trainingRequestedFor.length == 4
#guard protectionLevel 2 5 == 5

end EuLaw.CriminalProcedure.RightToInformationTests
