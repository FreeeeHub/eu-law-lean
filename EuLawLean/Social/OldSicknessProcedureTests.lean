import EuLawLean.Social.OldSicknessProcedure

/-!
# Tests: sickness and maternity procedure of Regulation (EEC) No 574/72 (Arts. 16 to 34)

Concrete cases checked at build time. Amounts are illustrative amounts in euros, not actual
national rates; public holidays are illustrative lists. "The Regulation" is Regulation (EEC)
No 1408/71.
-/

namespace EuLaw.Social.OldSicknessProcedureTests

open EuLaw.Time EuLaw.Social EuLaw.Social.SocialSecurity EuLaw.Social.OldSicknessProcedure

/-! ## Certified statements: holder, issuer, fallback -/

-- A worker insured in Luxembourg registers his family in Belgium (Art. 17): the statement goes
-- to the Belgian institution, is issued by the Luxembourg institution, and the Belgian
-- institution obtains it itself if the worker does not bring it.
#guard holder .art17 == .institution .placeOfResidence
#guard issuer .art17 == .competent
#guard requester .art17 == some .placeOfResidence
-- On holiday in Italy (Art. 21) the document goes to the doctor; without it the Italian
-- institution asks the competent institution.
#guard holder .art21 == .careProvider
#guard requester .art21 == some .placeOfStay
-- A pensioner staying abroad (Art. 31): the document comes from the institution of residence.
#guard issuer .art31 == .residence
-- The same holiday in 2003: the statement (form E 111) went to the institution of the place of
-- stay, which obtained it itself when missing; from 1 June 2004 the card goes to the doctor.
#guard holderOn ⟨2003, 8, 1⟩ .art21 == .institution .placeOfStay
#guard fallbackOn ⟨2003, 8, 1⟩ .art21 == .receiverObtains
#guard holderOn ⟨2005, 8, 1⟩ .art21 == .careProvider
-- Registration in the State of residence did not change.
#guard holderOn ⟨2003, 8, 1⟩ .art17 == .institution .placeOfResidence
-- Art. 16: the statement of periods comes from the State of the last legislation; the competent
-- institution obtains it if the person does not.
#guard issuer .art16 == .lastLegislation
#guard requester .art16 == some .competent
-- A pension claimant without the statement of Art. 28: the text is silent, whereas
-- Art. 24(1) and (3) of Regulation 987/2009 lets the institution of residence request it.
#guard requester .art28 == none
#guard claimantRequester987 == some .placeOfResidence
-- Art. 22(1): a statement for a return home may be issued after departure for force majeure.
#guard lateIssueAllowed .art22 true
#guard !lateIssueAllowed .art21 true

-- Art. 23, second paragraph: a German worker's wife and child live in Austria, he lives in
-- Germany; for their trip to Italy the Austrian institution issues the document, and the
-- benefits are provided on its behalf.
def separateFamily : OldSicknessBenefits.Case :=
  { role := .familyMember, competent := .DE, residence := .AT, insuredResidence := .DE,
    place := .IT }
#guard familyIssuer separateFamily == .AT
#guard (OldSicknessBenefits.art22 separateFamily).map (·.onBehalf) == some .AT
-- The worker himself: the German institution.
#guard familyIssuer { separateFamily with role := .insured, residence := .DE } == .DE

/-! ## Validity (Arts. 17(2) and (3), 25(2), 30(1)) -/

-- A statement issued by a French institution on 10 January 2008 for a frontier worker's family
-- in Belgium is valid for one year: still on 10 January 2009, no longer on 11 January 2009 unless
-- renewed. Under Art. 24(2) of Regulation 987/2009 the same document stays valid.
def frenchStatement : Statement := { issuer := .FR, issued := ⟨2008, 1, 10⟩ }
#guard statementValid frenchStatement ⟨2009, 1, 10⟩
#guard !statementValid frenchStatement ⟨2009, 1, 11⟩
#guard SicknessProcedure.documentValid frenchStatement.to987 ⟨2009, 1, 11⟩
-- A Belgian statement has no expiry: valid years later, until its cancellation is notified.
def belgianStatement : Statement :=
  { issuer := .BE, issued := ⟨2005, 3, 1⟩, cancellationNotified := some ⟨2009, 6, 1⟩ }
#guard statementValid belgianStatement ⟨2009, 5, 31⟩
#guard !statementValid belgianStatement ⟨2009, 6, 1⟩
-- A seasonal worker in German agriculture from 1 April to 31 October 2008, family in Poland:
-- the statement lapses at the end of the expected season (Art. 17(3)); not so under 987/2009.
def seasonal : Statement :=
  { issuer := .DE, issued := ⟨2008, 4, 1⟩, seasonEnd := some ⟨2008, 10, 31⟩ }
#guard statementValid seasonal ⟨2008, 10, 31⟩
#guard !statementValid seasonal ⟨2008, 11, 1⟩
#guard SicknessProcedure.documentValid seasonal.to987 ⟨2008, 11, 1⟩

-- Art. 25(2): the statement on the family, issued on 15 February 2008, covers 12 months; renewed
-- on 2 February 2009, it is valid again from that date.
#guard familyStatementValid [⟨2008, 2, 15⟩] ⟨2009, 2, 15⟩
#guard !familyStatementValid [⟨2008, 2, 15⟩] ⟨2009, 2, 16⟩
#guard familyStatementValid [⟨2009, 2, 2⟩, ⟨2008, 2, 15⟩] ⟨2009, 2, 16⟩

-- Art. 27: the statement of an unemployed person's family is valid for the period of Art. 69(1)
-- (here three months, to 30 June 2008).
#guard unemployedStatementValid ⟨2008, 4, 1⟩ ⟨2008, 6, 30⟩ true ⟨2008, 6, 30⟩
#guard !unemployedStatementValid ⟨2008, 4, 1⟩ ⟨2008, 6, 30⟩ true ⟨2008, 7, 1⟩

-- Art. 29(2): a pensioner registered provisionally binds the institution responsible only once
-- it has issued the statement.
#guard !bindsPayer (.provisional false)
#guard bindsPayer (.provisional true)

-- Art. 25 with Art. 23(3) of the Regulation: a worker insured in Germany with a spouse in Germany
-- and two children in Italy; with the statement all three count, without it only the spouse.
#guard countedMembers .DE [.DE, .IT, .IT] true == 3
#guard countedMembers .DE [.DE, .IT, .IT] false == 1

/-! ## Cash benefits: three-day time limits (Arts. 18, 24, 26) -/

-- An incapacity for work starting on Monday 2 March 2009: the person must apply to the
-- institution of residence by Thursday 5 March.
#guard threeDayLimit [] ⟨2009, 3, 2⟩ == (⟨2009, 3, 5⟩ : Date).toDays
-- Starting on Thursday 5 March 2009, the third day is a Sunday: the limit runs to Monday 9 March
-- (Art. 3(4) of Regulation 1182/71).
#guard threeDayLimit [] ⟨2009, 3, 5⟩ == (⟨2009, 3, 9⟩ : Date).toDays
-- Starting on Tuesday 7 April 2009, with Good Friday (10 April) and Easter Monday (13 April) as
-- public holidays where the person applies: the limit runs to Tuesday 14 April.
#guard threeDayLimit [⟨2009, 4, 10⟩, ⟨2009, 4, 13⟩] ⟨2009, 4, 7⟩ == (⟨2009, 4, 14⟩ : Date).toDays

-- A worker insured in the Netherlands, living in Belgium, falls ill on Monday 2 March 2009 and
-- applies on Friday 6 March: late under Art. 18(1). Under Art. 27(2) of Regulation 987/2009 the
-- time limit is that of the competent State: with a national limit of 9 March (illustrative)
-- the same certificate is on time.
#guard !inThreeDays [] ⟨2009, 3, 2⟩ ⟨2009, 3, 6⟩
#guard SicknessProcedure.certificateInTime ⟨2009, 3, 6⟩ ⟨2009, 3, 9⟩
-- Where Belgian doctors issue no certificates (Art. 18(2)), the Belgian time limit applies.
#guard applicationDeadline [] ⟨2009, 3, 2⟩ false ⟨2009, 3, 10⟩ == (⟨2009, 3, 10⟩ : Date).toDays

-- The Belgian institution examines on Wednesday 11 March and reports on Friday 13 March. The
-- three days from Friday 6 March contain only one working day (Monday 9 March) and run to
-- Tuesday 10 March (Art. 3(5) of Regulation 1182/71): the examination is late.
#guard threeDayLimit [] ⟨2009, 3, 6⟩ == (⟨2009, 3, 10⟩ : Date).toDays
def lateCase : Incapacity :=
  { commenced := ⟨2009, 3, 2⟩, applied := ⟨2009, 3, 6⟩, examined := some ⟨2009, 3, 11⟩,
    reportSent := some ⟨2009, 3, 13⟩,
    residenceFinding := some { first := ⟨2009, 3, 2⟩, last := ⟨2009, 3, 27⟩ } }
#guard !institutionInTime [] lateCase
-- Rindone, point 2: the Dutch institution is still bound by the Belgian findings.
#guard bindingFinding lateCase == some { first := ⟨2009, 3, 2⟩, last := ⟨2009, 3, 27⟩ }
-- Rindone, point 1, and Art. 18(5): unless it has its own doctor examine the person.
def dutchDoctor : Finding := { first := ⟨2009, 3, 2⟩, last := ⟨2009, 3, 13⟩ }
#guard bindingFinding { lateCase with ownDoctorFinding := some dutchDoctor } == some dutchDoctor
-- An examination on time (Tuesday 10 March) changes nothing to the binding effect.
#guard institutionInTime [] { lateCase with examined := some ⟨2009, 3, 10⟩ }
-- The same result under Art. 27(6) and (8) of Regulation 987/2009.
#guard bindingFinding987 lateCase.residenceFinding none == bindingFinding lateCase

-- Art. 26(4) and (5): an unemployed person from Belgium seeking work in France falls ill on
-- Wednesday 1 October 2008 and sends the certificate to the French sickness institution by
-- Monday 6 October (the third day is a Saturday); it receives it on Friday 3 October and must
-- notify the Belgian institutions by Tuesday 7 October (two working days, Art. 3(5) of
-- Regulation 1182/71).
def jobSeeker : Events :=
  { commenced := ⟨2008, 10, 1⟩, applied := ⟨2008, 10, 1⟩, examined := ⟨2008, 10, 1⟩,
    certificateReceived := ⟨2008, 10, 3⟩, conditionsCeased := ⟨2008, 10, 1⟩,
    aware := ⟨2008, 10, 1⟩ }
#guard deadline [] jobSeeker .unemployedCertificate == (⟨2008, 10, 6⟩ : Date).toDays
#guard deadline [] jobSeeker .unemployedNotice == (⟨2008, 10, 7⟩ : Date).toDays

-- Art. 24: a tourist falling ill in Spain submits only the certificate where the competent law
-- requires one, and no notification of having ceased work; a worker posted there who must
-- notify the cessation does.
#guard documentsRequired true false true == [.incapacityCertificate]
#guard documentsRequired true false false == []
#guard documentsRequired true true false == [.ceasedWork]
#guard documentsRequired false false false == [.ceasedWork]

-- Art. 18(4): the Belgian notice of fitness stands as a Dutch decision unless the Dutch
-- institution decided itself (para. 6).
#guard fitnessNoticeIsDecision false
#guard !fitnessNoticeIsDecision true
-- Art. 26(6) and (7).
#guard extensionDecidedBy == .competent
#guard !art18ParasForUnemployed.contains 1

/-! ## Frontier workers (Art. 19) -/

-- A frontier worker living in France, insured in Germany, with a German prescription for
-- spectacles: not filled in France, unless German law or an agreement is more favourable.
#guard frontierMayObtain .DE .DE false
#guard !frontierMayObtain .DE .FR false
#guard frontierMayObtain .DE .FR true

/-! ## Prior notice, until 31 May 2004 (Art. 17(6) and (7)) -/

-- On Monday 1 March 2004 the Belgian institution of residence of a worker insured in France
-- intends to grant a benefit costing 5000, above an Administrative Commission lump sum of 1000:
-- it notifies the French institution, which has until Tuesday 16 March 2004 to object.
def costly : CostlyBenefit := { cost := 5000, threshold := 1000, noticeSent := ⟨2004, 3, 1⟩ }
#guard priorNotice [] ⟨2004, 3, 1⟩ costly == .grantAfter (⟨2004, 3, 16⟩ : Date).toDays
-- A reasoned objection on 10 March stops the grant; one on 20 March comes too late.
#guard priorNotice [] ⟨2004, 3, 1⟩ { costly with objection := some ⟨2004, 3, 10⟩ } == .objected
#guard priorNotice [] ⟨2004, 3, 1⟩ { costly with objection := some ⟨2004, 3, 20⟩ } ==
  .grantAfter (⟨2004, 3, 16⟩ : Date).toDays
-- Extreme urgency: granted at once, the French institution informed forthwith.
#guard priorNotice [] ⟨2004, 3, 1⟩ { costly with extremeUrgency := true } == .grantAndInform
-- Lump-sum refund between the two institutions: no objection to wait for.
#guard priorNotice [] ⟨2004, 3, 1⟩ { costly with lumpSumRefund := true } == .grantWithoutObjection
-- A cheap benefit needs no notice.
#guard priorNotice [] ⟨2004, 3, 1⟩ { costly with cost := 800 } == .noNotice
-- The same decision on 1 July 2004: Art. 17(7) is deleted, as under Regulation 987/2009.
#guard priorNotice [] ⟨2004, 7, 1⟩ costly == .noNotice
-- Art. 17(6): a hospitalisation the Belgian institution learns of on Monday 1 March 2004 is
-- notified by Thursday 4 March; not after 31 May 2004, nor with lump-sum refunds.
#guard hospitalisationNoticeBy [] ⟨2004, 3, 1⟩ ⟨2004, 3, 1⟩ false ==
  some (⟨2004, 3, 4⟩ : Date).toDays
#guard hospitalisationNoticeBy [] ⟨2004, 7, 1⟩ ⟨2004, 7, 1⟩ false == none
#guard hospitalisationNoticeBy [] ⟨2004, 3, 1⟩ ⟨2004, 3, 1⟩ true == none
-- Art. 31(2) in its version before 1 June 2004: the pensioner's institution of residence
-- received the notice.
#guard noticeRecipient ⟨2004, 3, 1⟩ .art31 == some .residence
#guard noticeRecipient ⟨2004, 7, 1⟩ .art31 == none

/-! ## Miners (Art. 32) and the maximum period (Art. 33) -/

-- A miner where the miners' scheme is more advantageous may choose; the nearest steel workers'
-- institution must point him to the miners' scheme.
#guard minersOptions true == [.minersScheme, .nearest]
#guard mustPointToMiners true .nearest
#guard !mustPointToMiners false .nearest
-- Art. 33: a maximum of 52 weeks, 10 already paid here and 20 reported by the other State's
-- institution: 22 weeks remain; without a reply, 42.
#guard remainingAfterInquiry 52 10 (some 20) == 22
#guard remainingAfterInquiry 52 10 none == 42

/-! ## Refund of expenses during a stay (Art. 34) -/

-- The version applicable to a refund decision.
#guard version34 ⟨1992, 5, 31⟩ == .original
#guard version34 ⟨1999, 7, 1⟩ == .v1992
#guard version34 ⟨2001, 9, 1⟩ == .v2001

-- A German insured person on holiday in Spain in 2008 whose card the doctor refused pays 150;
-- the Spanish rates give 100, the German rates 120; ceiling 1000 (illustrative: the figure of
-- Decision No 176 of 1999 recited in Bosch, para. 4, not checked for 2008).
def holiday : StayExpenses :=
  { incurred := 150, atStayRates := some 100, atOwnRates := 120, ownRatesAllow := true,
    ceiling := 1000, formalitiesNotCompleted := true }
#guard lawful34 .v2001 holiday false .stayRates
#guard refund34 holiday .stayRates == 100
-- With the person's agreement the German fund may apply its own rates (para. 4): 120.
#guard lawful34 .v2001 holiday true .ownRatesAgreed
#guard !lawful34 .v2001 holiday false .ownRatesAgreed
#guard refund34 holiday .ownRatesAgreed == 120
-- Bosch: a full refund of 150 under national rules gives more than either route.
#guard refund34 holiday .stayRates ≤ holiday.incurred
-- Before 1 June 1992 there was no route at the competent institution's rates.
#guard !lawful34 .original holiday true .ownRatesAgreed
-- The same amounts under Art. 25(5) and (6) of Regulation 987/2009.
#guard SicknessProcedure.stayReimbursement holiday.to987 .competentAtStayRates == 100
#guard SicknessProcedure.stayReimbursement holiday.to987 .competentAgreed == 120

-- A hospital bill of 3000 in a State of stay without rates of reimbursement, ceiling 1000: under
-- the 1992 version of Art. 34(5) the competent institution could not apply its rates above the
-- ceiling; since 1 September 2001, and under Art. 25(7) of Regulation 987/2009, it can.
def noRates : StayExpenses :=
  { incurred := 3000, atStayRates := none, atOwnRates := 2400, ownRatesAllow := true,
    ceiling := 1000, formalitiesNotCompleted := true }
#guard !lawful34 .v1992 noRates false .ownRatesNoStayRates
#guard lawful34 .v2001 noRates false .ownRatesNoStayRates
#guard SicknessProcedure.lawfulRoute noRates.to987 false .competentNoStayRates
#guard refund34 noRates .ownRatesNoStayRates == 2400

-- The same bill above the ceiling, with agreement, in a State that has rates: 987/2009 allows the
-- competent institution's rates (Art. 25(6)), 574/72 does not (Art. 34(4)).
#guard !lawful34 .v2001 { noRates with atStayRates := some 2000 } true .ownRatesAgreed
#guard SicknessProcedure.lawfulRoute { noRates with atStayRates := some 2000 }.to987 true
  .competentAgreed

-- The person could have used the card but paid anyway: Art. 34 opens no route; Art. 25(5) of
-- Regulation 987/2009 only asks that the person bore the costs.
#guard !lawful34 .v2001 { holiday with formalitiesNotCompleted := false } false .stayRates
#guard SicknessProcedure.lawfulRoute { holiday with formalitiesNotCompleted := false }.to987 false
  .competentAtStayRates

-- Art. 34(2): under a waiver agreement the Spanish institution transfers the 100 refunded.
#guard transferFromStay true 100 == 100
#guard transferFromStay false 100 == 0
-- Art. 34(1): the stays covered are those of Arts. 21 and 31; the job-seeker of Art. 26 is not
-- listed.
#guard coveredBy34 .art21 && coveredBy34 .art31
#guard !coveredBy34 .art26_1

-- A pensioner living in Italy without a right there, with a French pension, on holiday in Spain:
-- under 574/72 the Italian institution issues the document and refunds; under 987/2009 the French.
def pensioner : PensionersSickness.Pensioner :=
  { residence := .IT, pensions := [⟨.FR, true, 300, 2010⟩], entitledInResidence := false,
    residenceBasedScheme := false }
#guard pensionerRefunder pensioner .IT .ES true false false == some .IT
#guard pensionerRefunder987 pensioner .IT == some .FR

end EuLaw.Social.OldSicknessProcedureTests
