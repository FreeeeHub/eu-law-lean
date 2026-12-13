import EuLawLean.Social.OldImplementingFinalProvisions

/-!
# Tests: miscellaneous, transitional and final provisions of Regulation (EEC) No 574/72

Concrete cases checked at build time. Amounts are illustrative amounts in euros, not actual
national figures; dates stand for facts of the case and are not taken from any legislation.
-/

namespace EuLaw.Social.OldImplementingFinalProvisionsTests

open EuLaw.Time EuLaw.Social.SocialSecurity EuLaw.Social.OldImplementingFinalProvisions

/-! ## Seasonal workers (Art. 108) -/

-- A Portuguese grape picker residing in Portugal, employed six months in France by a French
-- employer, staying there for the work.
def picker : OldCoordinationPrinciples.SeasonalFacts := ⟨true, .PT, .FR, true, true, 6, true⟩
-- A contract was concluded in France: the contract stamped by the French employment services
-- proves the seasonal work; the institution's certificate is for the case without such contract.
#guard seasonalStatus picker true .stampedContract
#guard !seasonalStatus picker true .certificate
#guard seasonalStatus picker false .certificate
#guard !seasonalStatus picker true .none
-- Nine months of work: not seasonal, whatever the evidence (Art. 1(c) of 1408/71).
#guard !seasonalStatus { picker with months := 9 } true .stampedContract

/-! ## Payment of contributions by the employee (Art. 109) -/

-- Posted from Germany to France by an employer established only in Germany: the arrangement is
-- possible under Art. 109 (no place of business in France), not under Art. 21(2) of 987/2009.
#guard arrangement109 ⟨.FR, .DE, [.DE]⟩
#guard !arrangement987 ⟨.FR, .DE, [.DE]⟩
#guard ApplicableLegislationProcedure.payer ⟨.DE, true⟩ true == .employer
-- An Austrian worker employed in Austria by a Slovak employer with no place of business in
-- Austria: possible under both.
#guard arrangement109 ⟨.AT, .AT, [.SK]⟩ && arrangement987 ⟨.AT, .AT, [.SK]⟩

/-! ## Overpayments (Arts. 110 to 112) -/

-- Art. 110: a Belgian institution acts against a person now residing in Italy: the Italian
-- institution of the place of residence lends its good offices.
#guard goodOffices .BE .IT == some .IT
#guard goodOffices .BE .BE == none
-- Art. 111(1) and (2): an Italian pension overpaid by 1 000; the French institution owes 600 of
-- arrears and may deduct 300 from current payments under French law: 600 from the arrears, then
-- 300 under para. 2 if Italian law allows the request.
def means : RecoveryAndOffsetting.Means := ⟨600, 300⟩
#guard art111Pension true 1000 means == 900
#guard art111Pension false 1000 means == 600
-- Art. 72(2) of 987/2009 for the same overpayment: arrears only, and only if Italy communicates the
-- amount within two months of being informed (here on day 30: in time; on day 70: too late).
def arrearsCase (comm : Date) : RecoveryAndOffsetting.PensionArrearsCase :=
  ⟨1000, 600, ⟨2009, 3, 2⟩, some comm⟩
#guard (arrearsCase ⟨2009, 4, 1⟩).transferred [] == 600
#guard (arrearsCase ⟨2009, 5, 11⟩).transferred [] == 0
-- Art. 111(3): a Dutch assistance body that paid 400 during a period of entitlement to a German
-- benefit, and may reclaim it, gets it deducted from the German payments.
#guard art111_3 true true 400 means == 400
#guard art111_3 false true 400 means == 0
-- Art. 112, Case 199/88 Cabras: no arrears in the other State, but direct recovery from the
-- recipient is possible: the overpayment does not remain with the institution.
#guard !finallyChargeable ⟨false, true, false⟩
-- Neither deduction nor direct recovery possible: finally chargeable, unless there was fraud.
#guard finallyChargeable ⟨false, false, false⟩
#guard !finallyChargeable ⟨false, false, true⟩

/-! ## International transport (Art. 113) -/

-- A lorry driver treated in Spain on the presumption of entitlement, whose right the Belgian
-- competent institution does not recognise: the Belgian institution refunds the Spanish one and
-- debits the driver.
#guard refunder113 .rightNotRecognised == .competentInstitution
#guard refunder113 .certifiedStatement == .shownCompetentOrDesignated
#guard settle113 250 == (250, 250)

/-! ## Provisional benefits (Art. 114) -/

-- France and Luxembourg dispute the legislation of a person residing in France and working only
-- in Luxembourg: French benefits provisionally under 574/72; Luxembourg legislation provisionally
-- under Art. 6(1) of 987/2009.
#guard art114 ⟨.legislation, [.FR, .LU], .FR, .LU, true⟩ == some .FR
#guard ImplementingGeneralProvisions.provisionalLegislation ⟨[.FR, .LU], .FR, [.LU], .LU⟩ == .LU
-- A dispute between Belgium and the Netherlands on the institution, the person residing in
-- Germany and having claimed first in the Netherlands: Dutch benefits, as under Art. 6(2).
#guard art114 ⟨.institution, [.BE, .NL], .DE, .NL, true⟩ == some .NL
#guard ImplementingGeneralProvisions.provisionalBenefits ⟨[.BE, .NL], .DE, .NL, true⟩ == some .NL
-- No entitlement absent the dispute: no provisional benefits.
#guard art114 ⟨.institution, [.BE, .NL], .DE, .NL, false⟩ == none

/-! ## Medical examinations (Art. 115) -/

-- The Spanish institution examines a recipient of a Swedish pension under its own procedures; if
-- it has none for the case, it asks the Swedish institution.
#guard art115 true == .ownLegislation
#guard art115 false == .askCompetent
#guard ImplementingFinalProvisions.examiningState
  { kind := .medicalExamination, date := ⟨2009, 5, 4⟩, debtorState := .SE, stayState := .ES }
  == some .ES

/-! ## Agreements of Annex 5 (Arts. 116 and 121) -/

-- Art. 121(2): an agreement in force since 1 January 1970 continues if listed in Annex 5; one that
-- entered into force on 1 January 1973 is not an agreement of Art. 121(2).
#guard agreementApplies (.preexisting ⟨1970, 1, 1⟩) true
#guard !agreementApplies (.preexisting ⟨1970, 1, 1⟩) false
#guard !agreementApplies (.preexisting ⟨1973, 1, 1⟩) true
-- Art. 116(1): an agreement waiving recovery of contributions, entered in Annex 5.
#guard agreementApplies .contributions true
-- Art. 9(3) of 987/2009: the 1970 agreement also listed in Annex 1 continues after 1 May 2010.
#guard ImplementingGeneralProvisions.oldAgreementContinues ⟨1970, 1, 1⟩ true true

/-! ## Electronic data processing (Arts. 117 to 117c) -/

-- Art. 117a(2): the architecture rules are adopted by the Administrative Commission after the
-- reasoned opinion of the Technical Commission; each Member State manages its own part
-- (Art. 117b(1)) without such an opinion.
#guard responsible .architectureRules == .administrativeCommission
#guard !decisionProper .architectureRules false
#guard decisionProper .manageOwnPart false
#guard responsible .supportCommonInterest == .europeanCommission

/-! ## Transitional provisions for pensions (Arts. 118 to 119a) -/

-- Art. 118(1): invalidity arising on 1 March 1972, claim not awarded before 1 October 1972: for
-- September 1972 the previous rules (420); for November 1972 the higher of the previous (420) and
-- the new (400) amounts.
#guard transitional employedDate ⟨1972, 3, 1⟩ ⟨1972, 9, 1⟩ false true 420 400 == some 420
#guard transitional employedDate ⟨1972, 3, 1⟩ ⟨1972, 11, 1⟩ false true 420 400 == some 420
#guard transitional employedDate ⟨1972, 3, 1⟩ ⟨1972, 11, 1⟩ false true 380 400 == some 400
-- Already awarded before the date: no double award.
#guard transitional employedDate ⟨1972, 3, 1⟩ ⟨1972, 11, 1⟩ true true 380 400 == none
-- Art. 119(1): a self-employed person's contingency on 1 March 1982, before 1 July 1982.
#guard transitional selfEmployedDate ⟨1982, 3, 1⟩ ⟨1982, 8, 1⟩ false true 300 350 == some 350
-- Arts. 118(2), 119(2) and 119a(2) (with Art. 3 of Regulation 3811/86): a pension of 500 awarded
-- before the date stays at 500 if the reassessment gives 450, and rises to 550 if it gives 550.
#guard reassessed 500 450 == 500
#guard reassessed 500 550 == 550
-- Art. 119a(4): a request lodged on 1 October 1987 for a pension awarded in 1980: rights from
-- 1 January 1987, without forfeiture; a pension whose entitlement starts on 1 March 1987: from that
-- date.
def request87 : OldPensionCoordination.ReviewRequest := ⟨true, ⟨1987, 10, 1⟩, none⟩
#guard revision119a [] request87 ⟨1980, 1, 1⟩ == some ⟨date3811, false⟩
#guard revision119a [] request87 ⟨1987, 3, 1⟩ == some ⟨⟨1987, 3, 1⟩, false⟩
-- Art. 119a(5): lodged on 1 June 1988: from the date of the request, or from an earlier date given
-- by a more favourable national provision.
#guard revision119a [] ⟨true, ⟨1988, 6, 1⟩, none⟩ ⟨1980, 1, 1⟩ == some ⟨⟨1988, 6, 1⟩, true⟩
#guard revision119a [] ⟨true, ⟨1988, 6, 1⟩, some ⟨1988, 1, 1⟩⟩ ⟨1980, 1, 1⟩ ==
  some ⟨⟨1988, 1, 1⟩, true⟩
-- No pension awarded before 1987: Art. 119a(3) does not apply.
#guard revision119a [] ⟨false, ⟨1987, 10, 1⟩, none⟩ ⟨1980, 1, 1⟩ == none

/-! ## Students and Annexes (Arts. 120 and 122) -/

-- Art. 120: a student comes under Art. 6 (voluntary insurance) by analogy, not under Arts. 10 and
-- 10a.
#guard appliesToStudents "6"
#guard !appliesToStudents "10a"
-- Art. 122: an amendment of Annex 5 requested by the two Member States, after the unanimous opinion
-- of the Administrative Commission.
#guard annexAmendmentProper true true
#guard !annexAmendmentProper true false

end EuLaw.Social.OldImplementingFinalProvisionsTests
