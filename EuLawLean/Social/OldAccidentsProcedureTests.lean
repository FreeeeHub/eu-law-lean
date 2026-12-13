import EuLawLean.Social.OldAccidentsProcedure

/-!
# Tests: accidents at work, occupational diseases and death grants under Regulation (EEC) No 574/72

Concrete cases checked at build time (Arts. 60 to 79). Amounts are illustrative amounts in euros,
not actual national rates; public holidays are illustrative lists. "The Regulation" is Regulation
(EEC) No 1408/71.
-/

namespace EuLaw.Social.OldAccidentsProcedureTests

open EuLaw.Time EuLaw.Social EuLaw.Social.SocialSecurity EuLaw.Social.OldAccidentsProcedure

/-! ## Certified statements and documents (Arts. 60, 62, 63, 70 and 79) -/

-- A frontier worker insured in Luxembourg against accidents at work, living in Belgium
-- (Art. 60(1)): the statement goes to the Belgian institution, is issued by the Luxembourg
-- institution, and the Belgian institution obtains it itself if the worker does not bring it.
#guard holder .art60 == .institution .placeOfResidence
#guard issuer .art60 == .competent
#guard fallback .art60 == .receiverObtains
-- If Luxembourg law requires it, he also brings the receipt of the notification of the accident.
#guard documents60 true == [.statement, .notificationReceipt]
-- Until the documents arrive he gets the Belgian sickness benefits in kind, if he is entitled to
-- them; otherwise nothing yet (Art. 60(1), last sentence).
#guard interim60 false true == some .sickness
#guard interim60 false false == none
#guard interim60 true false == some .accident
-- Injured on holiday in Spain in 2008 (Art. 62(1)): the document goes to the doctor; without it
-- the worker contacts the Spanish institution, which asks the competent institution.
#guard holderOn ⟨2008, 7, 1⟩ .art62 == .careProvider
#guard fallbackOn ⟨2008, 7, 1⟩ .art62 == .stayInstitutionRequests
-- The same holiday in 2005 (old Art. 62(6)): the statement went to the Spanish institution, which
-- obtained it itself; for sickness the card already went to the doctor (Art. 21 since 2004).
#guard holderOn ⟨2005, 7, 1⟩ .art62 == .institution .placeOfStay
#guard fallbackOn ⟨2005, 7, 1⟩ .art62 == .receiverObtains
#guard OldSicknessProcedure.holderOn ⟨2005, 7, 1⟩ .art21 == .careProvider
-- Art. 63(1): going home to Portugal during the treatment needs the statement of the competent
-- institution, which may be issued after departure for force majeure.
#guard holder .art63 == .institution .placeOfResidence
#guard lateIssueAllowed .art63 true
#guard !lateIssueAllowed .art60 true
-- Art. 79: the statement of periods for a death grant comes from the last insurer; the competent
-- institution obtains it if the claimant does not.
#guard issuer .art79 == .lastLegislation
#guard fallback .art79 == .receiverObtains

/-! ## Validity (Art. 60(2) and (3)) -/

-- A statement issued by an Italian institution on 1 February 2007: for sickness (Art. 17(2)) it
-- lapses after one year, for accidents at work (Art. 60(2)) it stays valid until cancelled.
def italianStatement : OldSicknessProcedure.Statement := { issuer := .IT, issued := ⟨2007, 2, 1⟩ }
#guard !OldSicknessProcedure.statementValid italianStatement ⟨2008, 3, 1⟩
#guard statementValid60 italianStatement ⟨2008, 3, 1⟩
-- A French statement lapses after a year under both Articles, not under Art. 24(2) of 987/2009.
def frenchStatement : OldSicknessProcedure.Statement := { issuer := .FR, issued := ⟨2007, 2, 1⟩ }
#guard statementValid60 frenchStatement ⟨2008, 2, 1⟩
#guard !statementValid60 frenchStatement ⟨2008, 2, 2⟩
#guard SicknessProcedure.documentValid frenchStatement.to987 ⟨2008, 2, 2⟩
-- A seasonal worker in Austrian tourism from December 2007 to April 2008 (Art. 60(3)).
def seasonal : OldSicknessProcedure.Statement :=
  { issuer := .AT, issued := ⟨2007, 12, 1⟩, seasonEnd := some ⟨2008, 4, 15⟩ }
#guard statementValid60 seasonal ⟨2008, 4, 15⟩
#guard !statementValid60 seasonal ⟨2008, 4, 16⟩
-- A cancellation notified on 1 June 2008 ends a Belgian statement.
#guard !statementValid60 { issuer := .BE, issued := ⟨2005, 1, 3⟩,
                           cancellationNotified := some ⟨2008, 6, 1⟩ } ⟨2008, 6, 1⟩
-- Which Regulation governs: the French statement on 2 February 2008 between two Member States
-- falls under 574/72, on the same terms in 2011 under 987/2009.
#guard statementValidOn .union ⟨2008, 2, 2⟩ frenchStatement == some false
#guard statementValidOn .union ⟨2011, 2, 2⟩ { frenchStatement with issued := ⟨2010, 2, 1⟩ } ==
  some true

/-! ## Notices until 27 April 2006 (Art. 60(5) and (6)) -/

-- A hospitalisation known to the institution of residence on Monday 7 March 2005: the notice is
-- due by Thursday 10 March; after 28 April 2006 no notice is due.
#guard hospitalisationNoticeBy60 [] ⟨2005, 3, 7⟩ ⟨2005, 3, 7⟩ == some (⟨2005, 3, 10⟩ : Date).toDays
#guard hospitalisationNoticeBy60 [] ⟨2006, 5, 2⟩ ⟨2006, 5, 2⟩ == none
-- A prosthesis of 4000 above a lump sum of 1000 (illustrative), notice sent Monday 7 March 2005:
-- the competent institution has until Tuesday 22 March to object.
def prosthesis : OldSicknessProcedure.CostlyBenefit :=
  { cost := 4000, threshold := 1000, noticeSent := ⟨2005, 3, 7⟩ }
#guard priorNotice60 [] ⟨2005, 3, 7⟩ prosthesis ==
  .grantAfter (⟨2005, 3, 22⟩ : Date).toDays
#guard priorNotice60 [] ⟨2005, 3, 7⟩ { prosthesis with objection := some ⟨2005, 3, 21⟩ } ==
  .objected
#guard priorNotice60 [] ⟨2005, 3, 7⟩ { prosthesis with objection := some ⟨2005, 3, 23⟩ } ==
  .grantAfter (⟨2005, 3, 22⟩ : Date).toDays
-- The same benefit for sickness in 2005: no notice since 1 June 2004.
#guard OldSicknessProcedure.priorNotice [] ⟨2005, 3, 7⟩ prosthesis == .noNotice
-- In 2003, with costs repaid by lump sums: no objection to wait for under Art. 17(7), but
-- Art. 60(6) has no such exception.
def lumpSum2003 : OldSicknessProcedure.CostlyBenefit :=
  { prosthesis with noticeSent := ⟨2003, 3, 3⟩, lumpSumRefund := true }
#guard OldSicknessProcedure.priorNotice [] ⟨2003, 3, 3⟩ lumpSum2003 == .grantWithoutObjection
#guard priorNotice60 [] ⟨2003, 3, 3⟩ lumpSum2003 == .grantAfter (⟨2003, 3, 18⟩ : Date).toDays
-- Old Arts. 62(7) and 63(2) applied the notices to stays and returns; not to Art. 70.
#guard noticeApplies ⟨2005, 3, 7⟩ .art62
#guard !noticeApplies ⟨2005, 3, 7⟩ .art70
#guard !noticeApplies ⟨2007, 3, 7⟩ .art62

/-! ## The old Art. 62 (workers in international transport) -/

-- A lorry driver employed in the Netherlands, injured in France, presents on 15 March 2005 a
-- statement of his employer dated January 2005: issued in one of the two preceding months.
#guard transportStatementCurrent ⟨2005, 1, 20⟩ ⟨2005, 3, 15⟩
#guard !transportStatementCurrent ⟨2004, 12, 20⟩ ⟨2005, 3, 15⟩
def driver : TransportStay :=
  { submitted := ⟨2005, 3, 15⟩, inquirySent := ⟨2005, 3, 17⟩, inquiryReceived := ⟨2005, 3, 21⟩,
    reply := none }
-- The French institution inquires within three days; the Dutch reply is due within ten days of
-- receipt, by Thursday 31 March 2005.
#guard inquiryInTime [] driver
#guard replyDeadline [] driver == (⟨2005, 3, 31⟩ : Date).toDays
-- Without a reply the benefits on the presumption stop after 30 days, on 14 April 2005.
#guard presumptionLastDay driver == some (⟨2005, 4, 14⟩ : Date).toDays
-- A negative reply received on 30 March ends them then; an affirmative one lets them continue.
#guard presumptionLastDay { driver with reply := some (⟨2005, 3, 30⟩, false) } ==
  some (⟨2005, 3, 30⟩ : Date).toDays
#guard presumptionLastDay { driver with reply := some (⟨2005, 3, 30⟩, true) } == none

/-! ## Frontier workers (Art. 60(8)) -/

-- A prescription by a German doctor is filled only in Germany; a more favourable German rule
-- would open the Polish pharmacy for sickness (Art. 19), not for an accident at work.
#guard frontierMayObtain60 .DE .DE
#guard !frontierMayObtain60 .DE .PL
#guard OldSicknessProcedure.frontierMayObtain .DE .PL true

/-! ## Cash benefits (Arts. 61 and 64) -/

-- Incapacity from Monday 2 March 2009 for a worker insured in Germany living in Italy: he applies
-- by Thursday 5 March; the Italian institution examines him on 12 March, late, but its findings
-- still bind the German institution unless a doctor of its choice examined him (Rindone).
def lateCase : OldSicknessProcedure.Incapacity :=
  { commenced := ⟨2009, 3, 2⟩, applied := ⟨2009, 3, 4⟩, examined := some ⟨2009, 3, 12⟩,
    reportSent := some ⟨2009, 3, 13⟩,
    residenceFinding := some { first := ⟨2009, 3, 2⟩, last := ⟨2009, 3, 27⟩ } }
#guard applicationDeadline61 [] ⟨2009, 3, 2⟩ true ⟨2009, 3, 2⟩ == (⟨2009, 3, 5⟩ : Date).toDays
#guard !institutionInTime61 [] lateCase
#guard bindingFinding61 lateCase == some { first := ⟨2009, 3, 2⟩, last := ⟨2009, 3, 27⟩ }
#guard bindingFinding61 { lateCase with
    ownDoctorFinding := some { first := ⟨2009, 3, 2⟩, last := ⟨2009, 3, 15⟩ } } ==
  some { first := ⟨2009, 3, 2⟩, last := ⟨2009, 3, 15⟩ }
-- Art. 61(4): the Italian notice of fitness to resume work counts as the German decision unless
-- the German institution decided itself.
#guard fitnessNoticeIsDecision61 false
#guard !fitnessNoticeIsDecision61 true
-- Art. 64: injured while on holiday, not working in the State of stay: no notification of having
-- ceased work, but the certificate where the law requires it.
#guard documentsRequired true false false == []
#guard documentsRequired true false true == [.incapacityCertificate]
#guard documentsRequired false false false == [.ceasedWork]
-- Art. 61(8): paid by the Italian institution on behalf of the German one, under German law.
#guard (cashPayment61 .DE .IT true).payer == .DE
#guard (cashPayment61 .DE .IT true).provider == .IT

/-! ## Declarations and investigations (Art. 65) -/

-- A Belgian worker insured in Belgium injured on the way to a site in the Netherlands, where an
-- inquiry is needed; the decisions are not requested.
def commutingAccident : AccidentsProcedure.Case :=
  { competent := .BE, residenceOrStay := .NL, occurredIn := .NL, declarationExists := true,
    commuting := true, inquiryNecessary := true, inquiryAppointed := true,
    specialBenefitsProvided := false, reportRequested := false, decisionsRequested := false,
    nature := .undisputed }
-- Under 574/72 the Dutch institution gets a copy of the declaration and sends the report at the
-- end of the treatment; under 987/2009 the report comes only on request and there is no copy.
#guard (art65Notices commutingAccident).length == 5
#guard (art65Notices commutingAccident).contains
  ⟨.declarant, .residenceOrStay, .declaration, .competentLegislation⟩
#guard (art65Notices commutingAccident).contains
  ⟨.residenceOrStay, .competent, .detailedReport, .unspecified⟩
#guard (AccidentsProcedure.art34Notices commutingAccident).length == 3
#guard !(AccidentsProcedure.art34Notices commutingAccident).any (·.content == .detailedReport)
-- An accident in the competent State: nothing to exchange.
#guard art65Notices { commutingAccident with occurredIn := .BE } == []

/-! ## Disputes about the occupational nature (Art. 66) -/

-- A disease first diagnosed on 1 March 2008, treated in Spain from 1 February 2008 as sickness:
-- once its occupational nature is established, Art. 66(2) reclassifies the February treatment as
-- well; Art. 35(2) of 987/2009 only from 1 March.
#guard character66 .established ⟨2008, 9, 1⟩ true ⟨2008, 2, 1⟩ == some .accident
#guard AccidentsProcedure.character .established ⟨2008, 3, 1⟩ ⟨2008, 9, 1⟩ true ⟨2008, 2, 1⟩ ==
  some .sickness
#guard character66 .disputed ⟨2008, 9, 1⟩ false ⟨2008, 4, 1⟩ == some .sickness
-- Not established: a person not entitled to sickness benefits gets nothing after the decision.
#guard character66 .notEstablished ⟨2008, 9, 1⟩ false ⟨2008, 10, 1⟩ == none
#guard sicknessStatements66 ⟨2005, 1, 3⟩ == [20, 21]
#guard sicknessStatements66 ⟨2007, 1, 3⟩ == [21]

/-! ## Exposure in several Member States (Arts. 67 and 68) -/

-- A miner exposed to silica in Italy (120 months), then Germany (60), then France (24); the
-- disease is diagnosed in France six months after he stopped work. French law requires 10 years
-- of exposure (illustrative): Art. 57(4) counts the Italian and German periods, 204 months, so
-- France, the last State of exposure, is designated and the chain stops there.
def silicosis : OldAccidentsAtWork.DiseaseClaim :=
  { career := [⟨.IT, 120, 120⟩, ⟨.DE, 60, 180⟩, ⟨.FR, 24, 204⟩], diagnosedIn := .FR,
    diagnosisMonth := 210,
    conditions := fun s => match s with
      | .FR => { minimumExposure := some 120 }
      | .DE => { timeLimit := some 12 }
      | _ => {} }
#guard OldAccidentsAtWork.art57State silicosis == some .FR
-- If another French condition is not met, the file goes from France to Germany, whose condition
-- of diagnosis within 12 months of the last activity is met because Art. 57(3) counts the later
-- French activity; Germany grants.
def silicosis2 : OldAccidentsAtWork.DiseaseClaim :=
  { silicosis with conditions := fun s => match s with
      | .FR => { otherConditions := false }
      | .DE => { timeLimit := some 12 }
      | _ => {} }
#guard OldAccidentsAtWork.art57State silicosis2 == some .DE
#guard !OldAccidentsAtWork.conditionsMet false silicosis2 .DE
#guard AccidentsProcedure.chain (history silicosis2) (satisfied silicosis2) == [.FR, .DE]
-- Sent through the institution of residence in Belgium (Art. 67(1)), the file passes there first.
#guard routing67 .BE silicosis2 == [.BE, .FR, .DE]
#guard firstRecipients67 .FR .BE == [.FR, .BE]
#guard firstRecipients36 .FR == [.FR]
-- France notifies its refusal to the person (Art. 67(3)(b)); on an appeal it informs Germany.
#guard refusals67 silicosis2 == [.FR]
#guard informed68 silicosis2 .FR == some .DE
-- If no legislation is satisfied, every State refuses, back to Italy (Art. 67(4)).
def silicosis3 : OldAccidentsAtWork.DiseaseClaim :=
  { silicosis with conditions := fun _ => { otherConditions := false } }
#guard refusals67 silicosis3 == [.FR, .DE, .IT]
-- Art. 68(2): Germany advances 450, an amount fixed after consulting France, which said it would
-- probably owe 500; France loses the appeal, owes 2000 in all, reimburses the 450 and deducts them
-- from the 2000.
#guard advanceLawful68 450 500
#guard settle68 450 2000 == { reimbursed := 450, deducted := 450, unrecovered := 0 }
-- An advance of 800 against 500 finally due: Art. 68 is silent on the 300 above the total; under
-- Art. 73 of 987/2009 they are deducted from ongoing payments (where the 500 are arrears).
#guard (settle68 800 500).unrecovered == 300
#guard (AccidentsProcedure.settleUpheld 800 500).fromOngoing == 300

/-! ## Sclerogenic pneumoconiosis (Art. 69) -/

-- Periods of old-age insurance: 20 years in Belgium, 10 in France; France pays 9000 of cash
-- benefits in 2007 and asks Belgium for two thirds, to be refunded within three months of the
-- statement received on Monday 7 January 2008.
#guard dues69 .FR 9000 [⟨.BE, 240⟩, ⟨.FR, 120⟩] == [(.BE, 6000)]
#guard refundDeadline [] ⟨2008, 1, 7⟩ == (⟨2008, 4, 7⟩ : Date).toDays
-- A statement received on Friday 7 December 2007: three months end on Friday 7 March 2008.
#guard refundDeadline [] ⟨2007, 12, 7⟩ == (⟨2008, 3, 7⟩ : Date).toDays
#guard formRecipients69 [.BE, .FR, .BE] == [.FR, .BE]

/-! ## Members of the family (Art. 70) -/

-- A wife in Italy with the certified statement counts; a child without it does not; under a
-- same-roof rule a member living abroad counts if part of the earnings is regularly sent.
#guard counted70 { residesElsewhere := true, evidenced := true }
#guard !counted70 { residesElsewhere := true, evidenced := false }
#guard counted70 { residesElsewhere := true, evidenced := true, sameRoofRequired := true,
                   regularTransmission := true }
#guard !counted70 { residesElsewhere := true, evidenced := true, sameRoofRequired := true }
#guard familyCount70 [{ residesElsewhere := false, evidenced := false },
                      { residesElsewhere := true, evidenced := true },
                      { residesElsewhere := true, evidenced := false }] == 2
#guard familyStatementValid70 [⟨2008, 2, 15⟩] ⟨2009, 2, 15⟩
#guard !familyStatementValid70 [⟨2008, 2, 15⟩] ⟨2009, 2, 16⟩

/-! ## Aggravation (Art. 71) -/

-- Pneumoconiosis compensated in Belgium (400), aggravated after work in Germany, where the worker
-- has no right: Belgium pays 600 and Germany refunds 200 (Art. 71(2) with Art. 60(1)(c)).
def aggravated : OldAccidentsAtWork.OldAggravation :=
  { base := { first := .BE, activityElsewhere := some .DE, firstWithout := 400, firstWith := 600 },
    disease := .sclerogenicPneumoconiosis, secondEntitled := false }
#guard refunds71 aggravated == [(.DE, 200)]
-- Another disease (Art. 60(1)(b)): each institution pays its own share, nothing is refunded.
#guard refunds71 { aggravated with disease := .other } == []
-- Art. 71(1): Belgium may contact the earlier institutions, never itself.
#guard mayContact71 { claimedFrom := .BE, previouslyCompetent := [.DE, .BE, .DE],
                      detailsProvided := true } == [.DE]

/-! ## Earlier or later accidents (Art. 72) -/

-- An earlier accident under another legislation counts where the competent law counts earlier
-- ones; a later one not where compensation is due for it elsewhere (Villano and Barion).
#guard considered72 false true false true
#guard !considered72 true true false true
#guard considered72 true true false false
-- An earlier incapacity in a Member State that makes no distinction of origin, 30 %: reported on
-- request; taken into account in Belgium only if it was an accident at work in Belgian terms.
def dutchIncapacity : AccidentsProcedure.OtherIncapacity :=
  { state := .NL, noDistinction := true, degree := 30, accidentAtWork := none }
#guard info72 dutchIncapacity true == some (30, none)
#guard !takenIntoAccount72 dutchIncapacity
#guard takenIntoAccount72 { dutchIncapacity with accidentAtWork := some true }

/-! ## Workers in mines (Art. 73) and maximum period (Art. 74) -/

#guard minersOptions73 true == [.minersScheme, .nearest]
#guard scheme73 .nearest == .steelManualWorkers
-- 52 weeks maximum, 10 provided here, 20 reported by the other institution.
#guard remaining74 52 10 (some 20) == 22
#guard remaining74 52 10 none == 42

/-! ## Pension claims (Art. 75), checks (Art. 76) and payment (Art. 77) -/

-- A widow in Spain claims a German accident pension through the Spanish institution.
def widowClaim : PensionClaim75 :=
  { claim := { kind := .pension, competent := .DE, residence := .ES, submittedTo := .ES },
    art57Disease := false }
#guard art75Applies widowClaim
#guard received75 widowClaim == some .DE
#guard copyTo75 widowClaim .direct == .ES
-- A pension for silicosis under Art. 57 follows Art. 67, not Art. 75; Art. 40 of 987/2009
-- applies to it.
#guard !art75Applies { widowClaim with art57Disease := true }
#guard AccidentsProcedure.claimArticleApplies widowClaim.claim
#guard accuracyEstablished false true
-- Art. 76: a pensioner of the German institution living in Spain is examined by the Spanish one.
#guard checking76 .DE .ES == some .ES
#guard checking76 .DE .DE == none
-- Art. 77 with Art. 54: a schedule for a pension due on 1 March 2009 received on 6 February.
#guard scheduleInTime77 ⟨2009, 3, 1⟩ ⟨2009, 2, 6⟩
#guard !scheduleInTime77 ⟨2009, 3, 1⟩ ⟨2009, 2, 15⟩

/-! ## Death grants (Arts. 78 and 79) -/

-- The son of a worker insured in France claims the French death grant from Italy, where he lives.
def grantClaim : AccidentsProcedure.BenefitClaim :=
  { kind := .deathGrant, competent := .FR, residence := .IT, submittedTo := .IT }
#guard art78Applies grantClaim
#guard received78 grantClaim == some .FR
-- A claimant living in France is outside Art. 78; Art. 42 of 987/2009 covers him.
#guard !art78Applies { grantClaim with residence := .FR, submittedTo := .FR }
#guard AccidentsProcedure.claimArticleApplies
  { grantClaim with residence := .FR, submittedTo := .FR }
-- A grant conditional on 12 months of insurance: 4 in France and 10 certified for Belgium.
#guard !OldAccidentsAtWork.art64Qualifies 12 [(.FR, 4)]
#guard qualifies79 12 [(.FR, 4)] [(.BE, 10)]

end EuLaw.Social.OldAccidentsProcedureTests
