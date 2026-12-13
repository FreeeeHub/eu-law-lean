import EuLawLean.Social.CoordinationCooperation

/-!
# Tests: miscellaneous provisions of Regulation (EC) No 883/2004 (Arts. 76 to 85)

Concrete cases checked at build time. Amounts are illustrative, in euros, and are not taken from
any national legislation or decision of the Administrative Commission; the time limits stand for
national time limits.
-/

namespace EuLaw.Social.CoordinationCooperationTests

open EuLaw.Time EuLaw.Social.SocialSecurity EuLaw.Social.CoordinationCooperation

/-! ## Art. 76(2): administrative assistance -/

-- An expense of 800 of a nature classed as reimbursable, with a limit of 500: reimbursed in
-- full under the default reading, 300 under the "excess only" reading.
def bigExpense : AssistanceExpense := { amount := 800, reimbursableNature := true, limit := 500 }
#guard assistanceRefund bigExpense == 800
#guard assistanceRefund bigExpense .excess == 300
-- The same expense of 400: under the limit, free of charge.
#guard assistanceRefund { bigExpense with amount := 400 } == 0
-- An expense of 5000 of a nature not classed as reimbursable: free of charge.
#guard assistanceRefund { bigExpense with amount := 5000, reimbursableNature := false } == 0

-- Art. 87(6) of Regulation 987/2009: a medical examination costing 250 carried out in Belgium
-- for a French institution. Before 1 November 2026 the cost is always refunded; from that date
-- not if the Belgian institution also uses the findings for its own benefits.
#guard checkRefund ⟨2026, 10, 15⟩ 250 true == 250
#guard checkRefund ⟨2026, 11, 1⟩ 250 true == 0
#guard checkRefund ⟨2026, 12, 12⟩ 250 false == 250

/-! ## Art. 76(4) and (5): failure to report a change of situation -/

-- A pensioner did not report a move; the national penalty is 200, the penalty for a similar
-- domestic situation 300: allowed.
def penalty : InformationMeasure :=
  { failedToInform := true, proportionate := true, severity := 200, domesticSeverity := 300,
    excessivelyDifficult := false }
#guard measureAllowed penalty
-- A penalty of 400, harsher than the domestic one: not allowed.
#guard !measureAllowed { penalty with severity := 400 }
-- The suspension of all benefits until the person proves a negative fact may make the exercise
-- of the rights excessively difficult: not allowed.
#guard !measureAllowed { penalty with excessivelyDifficult := true }

/-! ## Art. 76(6): a difficulty about the applicable legislation -/

-- A person resides in Belgium; the competent State is Luxembourg; the Belgian institution
-- contacted the Luxembourg institution; no solution within a reasonable period.
def dispute : Difficulty :=
  { jeopardisesRights := true, competent := .LU, residence := .BE, contactedBy := some .BE,
    solved := false, reasonablePeriodElapsed := true }
#guard mayCallOnCommission .authority dispute
-- The institutions and the person concerned cannot call on the Commission under Art. 76(6).
#guard !mayCallOnCommission .institution dispute
#guard !mayCallOnCommission .person dispute
-- Too early, or already solved.
#guard !mayCallOnCommission .authority { dispute with reasonablePeriodElapsed := false }
#guard !mayCallOnCommission .authority { dispute with solved := true }
-- Contact only by the institution of a third State (Germany): not the contact Art. 76(6) needs.
#guard !mayCallOnCommission .authority { dispute with contactedBy := some .DE }

/-! ## Art. 76(7): languages -/

-- An appeal written in Portuguese and lodged with a German tribunal: Portuguese is an official
-- language of another Member State and of the Union institutions.
#guard !mayRejectForLanguage { officialInAnotherState := true, officialOfUnion := true }
-- A regional language official in part of a Member State but not a language of the Union
-- institutions: Art. 76(7) does not protect it.
#guard mayRejectForLanguage { officialInAnotherState := true, officialOfUnion := false }

/-! ## Art. 77: data sent by Italy to Austria -/

#guard dataLaw .IT .AT .transmission == .IT
#guard dataLaw .IT .AT .storage == .AT
#guard dataLaw .IT .AT .onwardCommunication == .AT
#guard dataLaw .IT .AT .destruction == .AT

/-! ## Art. 78: an electronic document -/

def eDoc : ElectronicDocument :=
  { inConformity := true, receiverDeclared := true, safeguards := true, reproducible := true }
#guard !eDoc.mayRejectAsElectronic
#guard eDoc.valid
-- The receiving institution has not declared it can receive electronic documents.
#guard ({ eDoc with receiverDeclared := false } : ElectronicDocument).mayRejectAsElectronic
-- No safeguard against alteration: not valid.
#guard !({ eDoc with safeguards := false } : ElectronicDocument).valid

/-! ## Art. 79: funding of 60 % of a project costing 1 000 000 -/

#guard funding 1000000 6000 == 600000
#guard funding 1000000 10000 == 1000000
-- A share above 100 % is capped at the cost.
#guard funding 1000000 12000 == 1000000

/-! ## Art. 80: certificate fees -/

-- A Member State charges 30 for a certificate, reduced to 0 when required by its own social
-- security legislation: the same certificate required by another Member State or by the
-- Regulation is also free.
#guard certificateFee .ownLegislation 30 0 == 0
#guard certificateFee .otherState 30 0 == 0
#guard certificateFee .regulation 30 0 == 0
#guard !consularAuthenticationRequired .regulation

/-! ## Art. 81: an appeal lodged in another Member State -/

-- A French decision may be appealed within two months, until 15 March 2027 (an illustrative
-- national time limit). The person lodges the appeal with the corresponding Spanish body on
-- 10 March 2027; it reaches the French body on 2 April 2027.
def appeal : Submission :=
  { competent := .FR, deadline := ⟨2027, 3, 15⟩, receivedIn := .ES, submitted := ⟨2027, 3, 10⟩,
    forwarded := ⟨2027, 4, 2⟩ }
#guard appeal.admissible
#guard appeal.deemedDate == ⟨2027, 3, 10⟩
-- Lodged in Spain on 16 March 2027: late, as in France.
#guard !({ appeal with submitted := ⟨2027, 3, 16⟩ } : Submission).admissible
-- Lodged with a Spanish body that does not correspond to the French one.
#guard !({ appeal with corresponding := false } : Submission).admissible

/-! ## Art. 82: medical examination -/

-- A Dutch institution needs an examination of an invalidity pensioner living in Portugal.
def exam : Examination := { competent := .NL, personIn := .PT, requested := true }
#guard exam.examiningState == .PT
#guard exam.examiningState != .NL
-- Return to the Netherlands only if fit to travel and the costs are paid.
#guard mayRequireReturn true true
#guard !mayRequireReturn true false
#guard !mayRequireReturn false true

/-! ## Art. 83: Annex XI -/

#guard !annexXIAmended ⟨2026, 10, 31⟩
#guard annexXIAmended ⟨2026, 11, 1⟩

/-! ## Art. 84: a Czech institution in Slovak insolvency proceedings -/

-- Slovak law (illustrative) privileges contributions owed to its own institutions, not undue
-- benefits. Assets 900. Claims: a Czech institution's contributions 400, a supplier 1000
-- (ordinary), a Slovak institution's contributions 200.
def skPrivilege : ClaimKind → Bool
  | .contributions => true
  | _ => false
def czClaim : Claim := ⟨.foreignInstitution .CZ, .contributions, 400⟩
def supplier : Claim := ⟨.other false, .charges, 1000⟩
def skClaim : Claim := ⟨.domesticInstitution, .contributions, 200⟩
def proceedings : List Claim := [czClaim, supplier, skClaim]

-- Privileged claims (600) are paid in full; the supplier gets the remaining 300.
#guard privilegedTotal skPrivilege proceedings == 600
#guard payout skPrivilege 900 proceedings czClaim == 400
#guard payout skPrivilege 900 proceedings skClaim == 200
#guard payout skPrivilege 900 proceedings supplier == 300
-- With assets of 300, the two institutions share pro rata: 400 * 300 / 600 = 200 and 100.
#guard payout skPrivilege 300 proceedings czClaim == 200
#guard payout skPrivilege 300 proceedings skClaim == 100
-- Undue benefits are not privileged in Slovakia, for the Czech institution either.
#guard !privileged skPrivilege ⟨.foreignInstitution .CZ, .undueBenefits, 400⟩

-- Art. 84(2): a decision to be declared enforceable first.
#guard !enforceable true false
#guard enforceable true true
#guard enforceable false false

/-! ## Art. 85: a German insured person injured in a road accident in Denmark -/

-- The German institution provided 12 000 of benefits, including hospital and transport costs
-- in Denmark (DAK, para. 20). German law subrogates it up to the benefits; the third party is
-- liable for 10 000 under Danish law.
def accident : Injury :=
  { institutionState := .DE, eventState := .DK, benefits := 12000, right := .subrogation,
    extent := 12000, liability := 10000 }
-- Kordel: capped at what the victim can claim under Danish law.
#guard accident.recovery == some 10000
-- The third party is liable for 20 000: the German subrogation reaches 12 000.
#guard ({ accident with liability := 20000 } : Injury).recovery == some 12000
-- German law limits the subrogation to 5 000 (Kordel, point 3: the court applies that limit).
#guard ({ accident with extent := 5000 } : Injury).recovery == some 5000
-- Without any right under German law, nothing.
#guard ({ accident with right := .none } : Injury).recovery == some 0
-- The accident happened in Germany: Art. 85 does not apply.
#guard ({ accident with eventState := .DE } : Injury).recovery == none

-- Art. 85(2): the injury was caused by a colleague at work, and the legislation of the
-- institution's State excludes the liability of employees: nothing is recovered.
def workAccident : Injury :=
  { accident with thirdParty := .employerOrEmployee, employerLiabilityExcluded := true }
#guard workAccident.recovery == some 0
-- If that legislation does not exclude it, paragraph 1 applies.
#guard ({ workAccident with employerLiabilityExcluded := false } : Injury).recovery == some 10000

-- Art. 85(3): a person insured in Belgium staying in France is injured in France; the two
-- States have waived reimbursement. For the benefits in kind the French institution provided,
-- the French institution acts under French law; for benefits not covered by the waiver (for
-- example Belgian cash benefits), the Belgian institution.
def waiver : WaiverCase :=
  { competent := .BE, residenceOrStay := .FR, injuryState := .FR, waiverOrFixed := true,
    covered := true, accordedByResidence := true }
#guard waiver.rightHolder == .FR
#guard ({ waiver with covered := false } : WaiverCase).rightHolder == .BE
-- Injured in Spain on the way: Art. 85(3)(a) needs the injury in the territory of the State of
-- residence or stay; the model then applies paragraph 1 with the competent (Belgian)
-- institution (assumption stated at `WaiverCase.rightHolder`).
#guard ({ waiver with injuryState := .ES } : WaiverCase).rightHolder == .BE
-- No waiver agreement and reimbursement on actual costs: the Belgian institution.
#guard ({ waiver with waiverOrFixed := false } : WaiverCase).rightHolder == .BE

end EuLaw.Social.CoordinationCooperationTests
