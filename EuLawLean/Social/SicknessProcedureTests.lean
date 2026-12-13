import EuLawLean.Social.SicknessProcedure

/-!
# Tests: sickness and long-term care benefits of Regulation (EC) No 987/2009 (Arts. 22 to 32)

Concrete cases checked at build time. Amounts are illustrative amounts in euros, not actual
national rates or tariffs. "Basic Regulation" means Regulation (EC) No 883/2004.
-/

namespace EuLaw.Social.SicknessProcedureTests

open EuLaw.Time EuLaw.Social.SocialSecurity EuLaw.Social.SicknessProcedure

/-! ## Art. 22(1): information on benefits in kind abroad -/

-- A person insured in Germany who receives care in Spain is entitled to the information; care in
-- Germany itself is outside Art. 22(1).
#guard art22_1InformationDue .ES .DE
#guard !art22_1InformationDue .DE .DE

/-! ## Art. 22(2): pension claimants -/

-- A claimant who applied for a pension in Belgium only: Belgium may bear the cost, a Member State
-- where no pension was claimed or is received may not.
#guard mayBearClaimantCost true false
#guard !mayBearClaimantCost false false

/-! ## Art. 23: several schemes in the State of residence -/

-- A frontier worker's family lives in a State with separate schemes for employed and
-- self-employed persons: benefits in kind on residence (Art. 17) follow the general scheme for
-- employed persons, cash benefits (Art. 21) are not covered by Art. 23.
#guard generalSchemeApplies true .art17
#guard generalSchemeApplies true .art20
#guard !generalSchemeApplies true .art21
-- With a single scheme there is nothing to choose.
#guard !generalSchemeApplies false .art17

/-! ## Art. 24: registration and its document -/

-- A worker insured in Luxembourg registers in France on 15 January 2026; Luxembourg cancels the
-- document and informs the French institution on 1 September 2026.
def frontierDoc : ResidenceDocument :=
  { issued := ⟨2026, 1, 15⟩, cancellationNotified := some ⟨2026, 9, 1⟩ }
#guard documentValid frontierDoc ⟨2026, 8, 31⟩
#guard !documentValid frontierDoc ⟨2026, 9, 1⟩
-- Without a cancellation the document is still valid years later.
#guard documentValid { frontierDoc with cancellationNotified := none } ⟨2030, 6, 1⟩
-- Pensioners under Art. 24 of the basic Regulation register as well (Art. 24(3)).
#guard registrationProvisions.contains .art24

/-! ## Art. 25(1) and (3): document and benefits covered during a stay -/

-- On 12 December 2026 the current text applies to every benefit, whatever the date of the
-- application: the document goes to health care providers, and a stay-related need for long-term
-- care is not covered by Art. 25(3).
#guard versionOn ⟨2026, 12, 12⟩ == .current
#guard presentsDocumentTo (versionOn ⟨2026, 12, 12⟩) .healthCare
#guard !presentsDocumentTo (versionOn ⟨2026, 12, 12⟩) .longTermCare
#guard coveredDuringStay (versionOn ⟨2026, 12, 12⟩) .medical true
#guard !coveredDuringStay (versionOn ⟨2026, 12, 12⟩) .longTermCare true
-- From 2 November 2028 (Art. 97, second paragraph, point (2)(g)) long-term care is covered, for
-- long-term care benefits applied for from that date (Art. 87b(5) of the basic Regulation).
#guard !coveredDuringStay
  (SicknessBenefits.chapterVersion .longTermCare ⟨2028, 11, 1⟩ ⟨2028, 11, 1⟩) .longTermCare true
#guard coveredDuringStay
  (SicknessBenefits.chapterVersion .longTermCare ⟨2028, 11, 2⟩ ⟨2028, 11, 2⟩) .longTermCare true
#guard presentsDocumentTo
  (SicknessBenefits.chapterVersion .longTermCare ⟨2028, 11, 2⟩ ⟨2028, 11, 2⟩) .longTermCare
-- Art. 87b(5) of the basic Regulation, applied by Art. 93: a long-term care benefit applied for
-- on 1 June 2028 keeps the earlier text during a stay in 2029; one applied for on 1 December 2028
-- follows the new text.
#guard !coveredDuringStay
  (SicknessBenefits.chapterVersion .longTermCare ⟨2029, 3, 1⟩ ⟨2028, 6, 1⟩) .longTermCare true
#guard coveredDuringStay
  (SicknessBenefits.chapterVersion .longTermCare ⟨2029, 3, 1⟩ ⟨2028, 12, 1⟩) .longTermCare true
-- Care that could wait until the planned return is not covered in either version.
#guard !coveredDuringStay .reformed .medical false

/-! ## Art. 25(4) to (8): reimbursement of costs paid during a stay -/

-- A tourist insured in Germany pays a private doctor in Spain 200; the Spanish rates would
-- reimburse 120, the German rates 160. Spain does not reimburse insured persons directly.
def spainVisit : StayCosts :=
  { incurred := 200, atStayRates := some 120, atCompetentRates := 160,
    stayReimbursesPersons := false }
-- Para. 4 is closed, para. 5 is open: the German institution pays at the Spanish rates.
#guard !lawfulRoute spainVisit false .stayInstitution
#guard lawfulRoute spainVisit false .competentAtStayRates
#guard stayReimbursement spainVisit .competentAtStayRates == 120
-- Para. 6: with the person's agreement the German institution may apply its own rates.
#guard !lawfulRoute spainVisit false .competentAgreed
#guard lawfulRoute spainVisit true .competentAgreed
#guard stayReimbursement spainVisit .competentAgreed == 160
-- Para. 7 is not open while Spain has rates for the case.
#guard !lawfulRoute spainVisit true .competentNoStayRates

-- A State of stay that provides no reimbursement for this care: the competent institution may
-- apply its own rates without agreement (para. 7).
def noStayRates : StayCosts := { spainVisit with atStayRates := none }
#guard lawfulRoute noStayRates false .competentNoStayRates
#guard stayReimbursement noStayRates .competentNoStayRates == 160

-- Para. 8: a bill of 90 is reimbursed 90 even though the competent rates would give 160.
#guard stayReimbursement { spainVisit with incurred := 90 } .competentAgreed == 90

-- Para. 4: a State of stay that reimburses insured persons, applied to directly; the amount is
-- the same as under para. 5, only the paying institution differs.
#guard lawfulRoute { spainVisit with stayReimbursesPersons := true } false .stayInstitution
#guard stayReimbursement spainVisit .stayInstitution == 120
#guard payer .stayInstitution == .placeOfStay
#guard payer .competentAtStayRates == .competent

-- Para. 9: an advance only for substantial expenditure and once the application is submitted.
#guard advanceMayBePaid true true
#guard !advanceMayBePaid true false

/-! ## Art. 26(1) to (4): authorisation of scheduled treatment -/

-- A family member residing in Ireland, which opted for fixed amounts, of a person insured in
-- Germany (Art. 20(4) of the basic Regulation): the Irish institution is competent for Art. 26.
#guard competentFor26 .DE .IE true == .IE
#guard competentFor26 .DE .IE false == .DE
-- A person residing in Belgium and insured in the Netherlands applies through the Belgian
-- institution.
#guard requestAddressedTo false == .placeOfResidence

-- The Belgian institution certifies that the treatment is among Belgian benefits and cannot be
-- given there in time; it cannot be given in time in the Netherlands either: no refusal ground.
def hipSurgery : AuthorisationRequest :=
  { conditionsMetInResidence := true, timelyInCompetentState := false, urgentVital := false }
#guard !mayRefuse hipSurgery
-- If the Netherlands can operate in time, it may refuse.
#guard mayRefuse { hipSurgery with timelyInCompetentState := true }
-- If the Belgian statement is negative, it may refuse.
#guard mayRefuse { hipSurgery with conditionsMetInResidence := false }
-- The same case built from the Art. 20(2) assessment: Belgian waiting time 90 days against a
-- medically justifiable 30; a Dutch hospital can operate in 45 days (no refusal ground) or in
-- 20 days (refusal ground).
def belgianAssessment : SicknessBenefits.Request :=
  { inBasket := true, limitDays := 30, establishments := [some 90] }
#guard !mayRefuse (ofArt20Request belgianAssessment [some 45] false)
#guard mayRefuse (ofArt20Request belgianAssessment [some 20] false)
-- Urgent vitally necessary treatment: the Belgian institution grants on behalf of the Dutch one.
#guard authorisingInstitution { hipSurgery with urgentVital := true } == .placeOfResidence
#guard authorisingInstitution hipSurgery == .competent

-- Tacit authorisation: request received on 2 March 2026, national deadline of 30 days, so until
-- 1 April 2026.
#guard replyDeadline ⟨2026, 3, 2⟩ 30 == ⟨2026, 4, 1⟩
-- No reply: authorised.
#guard authorised (replyDeadline ⟨2026, 3, 2⟩ 30) none
-- A refusal on 25 March stands; the same refusal on 10 April comes too late.
#guard !authorised (replyDeadline ⟨2026, 3, 2⟩ 30)
  (some { date := ⟨2026, 3, 25⟩, granted := false })
#guard authorised (replyDeadline ⟨2026, 3, 2⟩ 30)
  (some { date := ⟨2026, 4, 10⟩, granted := false })

-- Para. 4: from 1 November 2026 a qualified person may examine the patient where national law
-- allows it; before that only a doctor.
#guard examinerAllowed ⟨2026, 12, 12⟩ true .qualifiedPerson
#guard !examinerAllowed ⟨2026, 10, 31⟩ true .qualifiedPerson
#guard !examinerAllowed ⟨2026, 12, 12⟩ false .qualifiedPerson
#guard examinerAllowed ⟨2026, 10, 31⟩ false .doctor

/-! ## Art. 26(6) and (7): costs of scheduled treatment -/

-- Scheduled treatment uses the rates of the State of stay only.
#guard scheduledRoute .competentAtStayRates
#guard !scheduledRoute .competentAgreed

-- Authorised surgery in France for a person insured in Belgium: the patient pays 1000, France's
-- rates reimburse 600 to the patient (actual cost), Belgium would have assumed 900 at home
-- (notional cost). Additional reimbursement 300.
def surgery : ScheduledCosts :=
  { incurred := 1000, actualCost := 600, reimbursedToPerson := 600, notionalCost := 900,
    homeShareTaken := 0 }
#guard additionalReimbursement surgery == 300
-- If Belgium takes into account a home co-payment of 150, the patient keeps 150 of the bill: the
-- additional amount drops to 250.
#guard additionalReimbursement { surgery with homeShareTaken := 150 } == 250
-- Notional cost of 1500: the excess is 900 but the patient may not get more than the 1000 paid.
#guard additionalReimbursement { surgery with notionalCost := 1500 } == 400
#guard additionalReadingA { surgery with notionalCost := 1500 } == 900
-- Notional cost below the actual cost: nothing more.
#guard additionalReimbursement { surgery with notionalCost := 500 } == 0
-- Care provided in kind, the patient paid only a 50 co-payment in France and the French
-- institution is reimbursed 600: at most 50 can be added.
#guard additionalReimbursement
  { incurred := 50, actualCost := 600, reimbursedToPerson := 0, notionalCost := 900,
    homeShareTaken := 0 } == 50
-- A patient who bore no cost gets no additional reimbursement.
#guard additionalReimbursement { surgery with incurred := 0, reimbursedToPerson := 0 } == 0

/-! ## Art. 26(8): travel and stay costs -/

-- Travel 400 and hotel 300 for the patient, 350 for a necessary companion; the competent
-- legislation reimburses up to 500 for the patient and 200 for the companion.
def trip : TravelStay :=
  { patientCosts := 700, patientCovered := 500, companionNecessary := true,
    companionCosts := 350, companionCovered := 200 }
#guard travelAssumed true true trip == 700
-- No companion needed: patient only.
#guard travelAssumed true true { trip with companionNecessary := false } == 500
-- Without authorisation, or without a national rule on such costs, nothing.
#guard travelAssumed false true trip == 0
#guard travelAssumed true false trip == 0

/-! ## Arts. 27 and 28: cash benefits -/

-- The competent legislation requires a certificate; the treating doctor in the State of
-- residence issues it, or the institution of residence where doctors there do not.
#guard certificateIssuer true true == some .treatingDoctor
#guard certificateIssuer true false == some .residenceInstitution
#guard certificateIssuer false true == none
-- Certificate sent on 5 May against a national deadline of 7 May.
#guard certificateInTime ⟨2026, 5, 5⟩ ⟨2026, 5, 7⟩
#guard !certificateInTime ⟨2026, 5, 8⟩ ⟨2026, 5, 7⟩
-- The competent institution pays directly unless it agreed otherwise under Art. 21(1).
#guard cashPayer false true == .competent
#guard cashPayer true true == .placeOfResidence
#guard cashPayer true false == .placeOfStay
-- A refusal goes to the person and to the institution of residence.
#guard refusalNotifiedTo == [.insuredPerson, .residenceInstitution]
#guard ltcClaimAddressedTo == .competent

-- Art. 27(4): a certificate forwarded in time does not dispense the employee from notifying the
-- employer as national law requires; the employer may invite the employee to a return-to-work
-- programme, the institution of residence may not.
#guard !obligationsInOrder true false
#guard mayCallForReturnToWork .employer
#guard !mayCallForReturnToWork .localInstitution
-- Art. 27(5), (6) and (10): an insured person of Belgium on holiday in Italy; the Belgian
-- institution asks the Italian institution of the place of stay for a check and also sends its
-- own doctor.
#guard examinations .incapacity false true (some .doctor) ==
  [.byLocalInstitution .placeOfStay, .byCompetentChoice .doctor]
-- For incapacity for work a nurse chosen by the competent institution is not provided for; for
-- long-term care (Art. 28(3)) any expert may be chosen.
#guard examinations .incapacity true false (some .otherExpert) == []
#guard examinations .longTermCare true true (some .otherExpert) ==
  [.byLocalInstitution .placeOfResidence, .byCompetentChoice .otherExpert]
#guard reportSentTo == .competent

-- Art. 27(8) and Paletta I: an Italian certificate of 21 days of incapacity binds the German
-- employer that pays continued wages, unless it had the worker examined by a doctor of its
-- choice (who found 10 days) or a German court found abuse (Paletta II).
def italianCertificate : IncapacityEvidence := { issuedIn := .IT, certifiedDays := 21 }
#guard recognisedIncapacityDays italianCertificate == 21
#guard recognisedIncapacityDays { italianCertificate with issuedIn := .DE } == 21
#guard recognisedIncapacityDays { italianCertificate with ownExaminationDays := some 10 } == 10
#guard recognisedIncapacityDays { italianCertificate with abuseFound := true } == 0

/-! ## Art. 29: former frontier workers -/

-- A retired frontier worker who worked in Luxembourg and is now covered by France returns to
-- Luxembourg for continued treatment: a French document is needed.
#guard frontierDocumentRequired .LU .FR
#guard !frontierDocumentRequired .LU .LU

/-! ## Art. 30: contributions of pensioners -/

-- Competent State's schedule: 9.1 % of the pension (illustrative). Pensions of 1200 from France
-- and 800 from Germany, from which 109 and 72 (9 %) are withheld for the competent State (Art. 30
-- of the basic Regulation lets only the State bearing the cost deduct): within the ceiling of 182
-- on 2000.
def nineOne : Nat → Nat := proportional 910
def twoPensions : List PensionDeduction :=
  [{ state := .FR, pension := 1200, deducted := 109 },
   { state := .DE, pension := 800, deducted := 72 }]
#guard contributionCeiling nineOne twoPensions == 182
#guard excessDeduction nineOne twoPensions == 0
#guard allowedDeduction nineOne twoPensions == 181
-- The same pensions with 14 % deducted from the German one: 109 + 112 = 221, 39 too much.
def overDeducted : List PensionDeduction :=
  [{ state := .FR, pension := 1200, deducted := 109 },
   { state := .DE, pension := 800, deducted := 112 }]
#guard excessDeduction nineOne overDeducted == 39
#guard allowedDeduction nineOne overDeducted == 182

/-! ## Art. 31: overlapping long-term care benefits -/

-- Art. 31(1), first sentence: a person receiving a long-term care allowance from Austria is
-- informed of Art. 34 of the basic Regulation by the Austrian (competent) institution.
#guard art34NoticeDue true == some .competent
#guard art34NoticeDue false == none

-- A long-term care cash benefit of 700 from the competent State; benefits in kind worth 250
-- received in the State of residence. Reducing the cash by 250 keeps the total at 700.
#guard guaranteeMet 700 700 250 250
-- Reducing it by 400 (an amount that could have been claimed, not received) falls short.
#guard !guaranteeMet 700 700 400 250
-- Para. 2: the list referred to changes on 2 November 2028 for cash benefits applied for from
-- that date; a benefit applied for on 1 June 2028 keeps the old list in 2029 (Art. 87b(5)).
#guard ltcListReferred (versionOn ⟨2026, 12, 12⟩) == .art34_2
#guard ltcListReferred
  (SicknessBenefits.chapterVersion .longTermCare ⟨2029, 3, 1⟩ ⟨2028, 6, 1⟩) == .art34_2
#guard ltcListReferred
  (SicknessBenefits.chapterVersion .longTermCare ⟨2029, 3, 1⟩ ⟨2028, 12, 1⟩) == .art33a_1
-- A State whose in-kind benefit is in the old list only: informed for the early application, not
-- for the late one.
#guard informsOfCashPayment
  (SicknessBenefits.chapterVersion .longTermCare ⟨2029, 3, 1⟩ ⟨2028, 6, 1⟩) (· == .art34_2)
#guard !informsOfCashPayment
  (SicknessBenefits.chapterVersion .longTermCare ⟨2029, 3, 1⟩ ⟨2028, 12, 1⟩) (· == .art34_2)
#guard residenceReply true [8000] == some [8000]
#guard residenceReply false [8000] == none

/-! ## Art. 32: special implementing measures -/

-- Exemption from compulsory sickness insurance: no cost shift, in both versions; exemption from
-- long-term care insurance only from 2 November 2028.
#guard noCostShiftOnExemption (versionOn ⟨2026, 12, 12⟩) .sickness
#guard !noCostShiftOnExemption (versionOn ⟨2026, 12, 12⟩) .longTermCare
#guard noCostShiftOnExemption (versionOn ⟨2028, 11, 2⟩) .longTermCare
-- Annex 2: a German civil servant covered only by the special sickness scheme has no benefits in
-- kind under Chapter 1; a Spanish one keeps Art. 19 during a stay, not Art. 17 on residence; a
-- French one is not concerned.
#guard !annex2Applies .DE .art19
#guard annex2Applies .ES .art19
#guard annex2Applies .ES .art27_1
#guard !annex2Applies .ES .art17
#guard annex2Applies .FR .art17
-- Annex 2 concerns benefits in kind only: cash benefits (Art. 21) still apply to both.
#guard annex2Applies .DE .art21
#guard annex2Applies .ES .art21
-- Para. 3: such a person residing in a State with residence-based health care pays in full.
#guard liableForFullCosts true true
#guard !liableForFullCosts true false

end EuLaw.Social.SicknessProcedureTests
