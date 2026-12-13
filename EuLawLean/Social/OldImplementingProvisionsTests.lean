import EuLawLean.Social.OldImplementingProvisions

/-!
# Tests: general provisions and applicable legislation under Regulation (EEC) No 574/72

Concrete cases checked at build time. Amounts are illustrative monthly amounts in euros, not
actual national figures; dates and periods stand for facts of the case and are not taken from
any legislation. The Annex 8 pairs are those of the consolidated text `01972R0574-20090302`.
-/

namespace EuLaw.Social.OldImplementingProvisionsTests

open EuLaw.Time EuLaw.Social.SocialSecurity EuLaw.Social.OldImplementingProvisions

/-! ## When Regulation 574/72 applies -/

-- It applies where 1408/71 does: between Member States until 30 April 2010, with Switzerland
-- until 31 March 2012 (`OldPensionCoordination.governing`).
#guard OldPensionCoordination.governing .union ⟨2010, 4, 30⟩ == .reg1408
#guard OldPensionCoordination.governing .union ⟨2010, 5, 1⟩ == .reg883
#guard OldPensionCoordination.governing .swiss ⟨2012, 3, 31⟩ == .reg1408

/-! ## Title I (Arts. 2 and 3) -/

-- Art. 2(1): a French institution may send a form to an Italian one on paper, but by telematic
-- services only if the two competent authorities have agreed to it.
#guard channelAllowed .paperOrOther false
#guard !channelAllowed .telematic false
#guard channelAllowed .telematic true
-- Art. 2(3): the guides need the prior consultation of the Advisory Committee.
#guard !guidesMayBeDrawnUp false
-- Art. 3(2): a person living in Spain may write to a Belgian institution directly, or through
-- liaison bodies only where they have been designated.
#guard routeAllowed .direct false
#guard !routeAllowed .liaisonBodies false
-- Art. 3(3): a Belgian decision for a person living in Spain may go directly by registered letter
-- with acknowledgement of receipt.
#guard directServiceAllowed .ES .BE true
#guard !directServiceAllowed .ES .BE false

/-! ## Conventions and voluntary insurance (Arts. 5 and 6) -/

-- Art. 5: the arrangement implementing a replaced convention is always replaced; that of a kept
-- convention survives if listed in Annex 5, as under Art. 8(1) of 987/2009 with Annex 1.
#guard arrangementReplaced .replaced true
#guard !arrangementReplaced .kept true
#guard ImplementingGeneralProvisions.arrangementContinues true true
-- Art. 6(1): eligible for voluntary insurance in two German pension schemes, never compulsorily
-- insured in either by the last activity: the scheme specified by the legislation (1) prevails
-- over the person's choice (2); under Art. 14(2) of 883/2004, the choice decides.
#guard art6Scheme ⟨[1, 2], none, some 1, some 2⟩ == some 1
#guard art14_2Scheme ⟨[1, 2], none, some 1, some 2⟩ == some 2
-- Without a scheme specified by the legislation, the person's choice decides under both texts.
#guard art6Scheme ⟨[1, 2], none, none, some 2⟩ == some 2
-- Art. 6(1) does not apply to a person compulsorily insured in one of the schemes by the last
-- activity.
#guard art6Scheme ⟨[1, 2], some 1, none, some 2⟩ == none
-- Art. 6(2): without the certified statement, 60 months completed in Italy do not count.
#guard foreignPeriods6 false 60 == 0
#guard foreignPeriods6 true 60 == 60

/-! ## Overlapping (Arts. 7 to 9a) -/

-- Art. 7(1): two benefits each subject to a reduction of 300 under strict application of national
-- law are each reduced by 150, as under Art. 10 of 987/2009.
#guard art7Reduction 2 300 == 150
#guard ImplementingGeneralProvisions.art10Reduction 2 300 == 150
-- Art. 8(1): maternity benefits claimable in Belgium and in France; confinement in France: France
-- alone grants them, whatever the legislation last applicable.
#guard maternityState [.BE, .FR] (some .FR) .BE == some .FR
-- Confinement in Italy, not one of the States concerned: the legislation last applicable,
-- Belgium.
#guard maternityState [.BE, .FR] (some .IT) .BE == some .BE
-- A single legislation: Art. 8(1) does not apply.
#guard maternityState [.BE] (some .FR) .BE == none
-- Art. 8(2): sickness benefits claimable in Ireland and the United Kingdom for the same incapacity:
-- the legislation last applicable only.
#guard art8_2 .ireland == .ireland
-- Art. 8(3): an employed person in Germany self-employed in Austria, subject to both legislations
-- (Art. 14c(b)); benefits in kind in Austria under a reimbursement scheme: the Austrian institution
-- bears them; in Italy, a third State: the German institution (State of the paid employment).
#guard art8_3 (.double .DE .AT .all) .AT true == some .AT
#guard art8_3 (.double .DE .AT .all) .IT false == some .DE
-- Benefits in kind in Austria without any reimbursement scheme: Art. 8(3) is silent.
#guard art8_3 (.double .DE .AT .all) .AT false == none
-- Art. 8a: sickness benefits claimable in Greece and Germany, last subject to German legislation.
#guard art8a [.EL, .DE] .DE == some .DE
#guard art8a [.DE, .FR] .DE == none
-- Art. 9(1): death grants acquired in Belgium and France, death in France: the French grant only.
#guard deathGrantsKept [.BE, .FR] (some .FR) .BE false == [.FR]
-- Art. 9(2): death outside the Member States: the legislation last applicable, Belgium.
#guard deathGrantsKept [.BE, .FR] none .BE false == [.BE]
-- Art. 9(3): double affiliation under Art. 14c(b): both grants are kept.
#guard deathGrantsKept [.BE, .FR] (some .FR) .BE true == [.BE, .FR]

/-! ## Family benefits (Art. 10) -/

-- Art. 10(1)(a): a frontier worker employed in Germany, wife and children in Denmark, where the
-- allowance (150) does not depend on insurance and the wife does not work; Germany owes 200 under
-- Art. 73. Denmark's right is suspended up to 200: Germany pays 200, Denmark nothing.
def frontier : Overlap10 := ⟨.DK, 150, false, .DE, .worker, 200, true⟩
#guard art10_1 .upToOverlap frontier == ⟨0, 200⟩
-- With a Danish allowance of 250, Denmark pays the difference of 50: the suspension goes only up
-- to the overlap (Case 104/84 Kromhout, point 2).
#guard art10_1 .upToOverlap { frontier with residenceAmount := 250 } == ⟨50, 200⟩
-- Case C-16/09 Schwemmer: the father could claim Swiss family benefits but never applied for them:
-- the German right of the mother is not suspended at all.
#guard art10_1 .upToOverlap { frontier with residenceAmount := 250, due := false } == ⟨250, 0⟩
-- Art. 10(1)(b)(i), the facts of Case 104/80 Beeck and of Cases C-153/03 Weide and C-543/03 Dodl
-- and Oberhollenzer: the wife works in the State of residence: that State pays its 150 and the
-- State of employment only the excess.
#guard art10_1 .upToOverlap { frontier with activityInResidence := true } == ⟨150, 50⟩
-- The same payments as Art. 76(1) of 1408/71 for a right of the State of residence based on an
-- occupation (`OldFamilyBenefits.art76`).
#guard (OldFamilyBenefits.art76 ⟨.DK, 150, true, true, .DE, 200⟩).map
  (fun p => (p.residencePays, p.competentPays)) == some (150, 50)
-- Art. 10(1)(b)(ii): a pensioner's child in Germany, the other parent working in Germany (250);
-- the Netherlands owes 300 under Art. 77. Read as a suspension up to the German amount, the
-- Netherlands pays 50 more; read in full, nothing, and the family gets 250 < 300.
def pensioner : Overlap10 := ⟨.DE, 250, true, .NL, .pensionerOrOrphan, 300, true⟩
#guard (art10_1 .upToOverlap pensioner).total == 300
#guard (art10_1 .full pensioner).total == 250
-- Art. 68 of 883/2004 (before 2 November 2028): for the frontier worker's family, Germany
-- (activity) has priority and Denmark (residence) pays no supplement; the family receives 200 as
-- under 574/72.
#guard FamilyBenefits.priority (frontier.toOverlap ⟨2009, 6, 1⟩ ⟨2005, 1, 1⟩) == some .DE
#guard FamilyBenefits.received (frontier.toOverlap ⟨2009, 6, 1⟩ ⟨2005, 1, 1⟩) == 200
-- Art. 10(2): Greek family allowances of 80 against 120 due in Germany under Art. 73: suspended.
#guard art10_2 80 120 == 0
-- Art. 10(3): Belgium owes 300 and Luxembourg 250 under Art. 73 for the same child: Belgium pays
-- 300 and Luxembourg reimburses half of it, 150.
#guard art10_3 .BE .LU 300 250 == ⟨.BE, 300, .LU, 150⟩
-- Luxembourg's own amount caps the reimbursement: 100 if its legislation provides 100.
#guard art10_3 .BE .LU 300 100 == ⟨.BE, 300, .LU, 100⟩

/-! ## Change of legislation during the payment period (Art. 10a and Annex 8) -/

-- Annex 8: Belgium and Germany, monthly; Denmark and Germany, quarterly; Belgium and the
-- Netherlands, quarterly for the self-employed and monthly for the employed; France and Italy,
-- not listed.
#guard annex8 .BE .DE false == some .month
#guard annex8 .DE .BE true == some .month
#guard annex8 .DE .DK false == some .quarter
#guard annex8 .NL .BE true == some .quarter
#guard annex8 .NL .BE false == some .month
#guard annex8 .FR .IT false == none
-- Art. 10a(d): employed in Belgium for 10 days then in Germany for 20 days of a monthly period:
-- the Belgian institution bears the whole month (300), as under Art. 59 of 987/2009.
def beDe : Change10a := ⟨⟨.BE, none, 300, 30⟩, ⟨.DE, none, 250, 30⟩, 10, 20, false⟩
#guard art10a beDe == (300, 0)
#guard art59Month beDe == (300, 0)
-- Art. 10a(a): France then Italy, not in Annex 8: each pays its share (100 and 200).
#guard art10a ⟨⟨.FR, none, 300, 30⟩, ⟨.IT, none, 300, 30⟩, 10, 20, false⟩ == (100, 200)
-- Art. 10a(a) with daily benefits: 10 daily benefits of 9 under the first legislation.
#guard share10a ⟨.FR, some 9, 0, 30⟩ 10 == 90
-- Art. 10a(b): the first institution paid 300 where 100 was due from it: the other owes it 200.
#guard adjustment10a 300 100 == 200

/-! ## Applicable legislation (Arts. 10b to 14) -/

-- Art. 10b: a person who stopped working in Luxembourg and lives in Belgium: the Belgian
-- institution asks the Luxembourg one for the date on which Luxembourg legislation ceases.
#guard dateAskedOf (some .LU) .BE == some .LU
-- Until that date (here 30 June 2000, given by Luxembourg law), Luxembourg legislation applies.
#guard OldApplicableLegislation.residual ⟨2000, 3, 1⟩ .BE (some .LU) (some ⟨2000, 6, 30⟩) == .LU
#guard OldApplicableLegislation.residual ⟨2000, 7, 1⟩ .BE (some .LU) (some ⟨2000, 6, 30⟩) == .BE
-- Art. 11: the E 101 for a posting is requested by the worker or the employer and issued by the
-- State whose legislation remains applicable; the consent to an extension is asked by the
-- employer, or by the self-employed person under Art. 11a(2).
#guard requester .posting == .employedPersonOrEmployer
#guard requester .selfEmployedTemporary == .selfEmployedPerson
#guard issuer .posting .FR == .FR
#guard consentRequester true == .selfEmployedPerson
-- Art. 12a(1): a person residing in France subject to Luxembourg legislation notifies the French
-- institution, which notifies the Luxembourg one.
#guard notified12a .FR .LU == [.FR, .LU]
-- Art. 12a(2): residing in Belgium and working in Belgium and the Netherlands: Belgium issues the
-- certificate and sends a copy to the Netherlands.
#guard copiesTo ⟨.BE, [.BE, .NL], [.NL], .BE⟩ == [.NL]
-- Art. 12a(4): residing in France, working in Belgium and Germany for a Luxembourg employer,
-- subject to Luxembourg legislation (Art. 14(2)(b)(ii)): copies to Belgium, Germany and France.
#guard copiesTo ⟨.FR, [.BE, .DE], [.LU], .LU⟩ == [.BE, .DE, .FR]
-- Arts. 12a(8) and 12b: employed in Germany and self-employed in Austria, subject to both
-- legislations: the German and Austrian institutions inform each other.
#guard (informEachOther (.double .DE .AT .all)).length == 2
#guard informEachOther (.single .DE) == []
-- Art. 12a(5)(b): notified on 15 January 2005, the common agreement is due by 15 July 2005, a
-- Friday (day number of that date); under Art. 16(3) of 987/2009 a provisional determination
-- informed on the same day would become definitive after 15 March 2005.
#guard agreementEnd [] ⟨2005, 1, 15⟩ == (Date.toDays ⟨2005, 7, 15⟩)
#guard ImplementingGeneralProvisions.monthsEnd [] ⟨2005, 1, 15⟩ 2 == (Date.toDays ⟨2005, 3, 15⟩)
-- Art. 12a(5)(d): self-employed in Italy and Austria, living in Germany, fixed premises in Austria:
-- Austria, whatever the turnover elsewhere.
#guard principalActivity [⟨.IT, false⟩, ⟨.AT, true⟩] (some .IT) == some .AT
#guard OldApplicableLegislation.art14a_2 .DE
  (principalActivity [⟨.IT, false⟩, ⟨.AT, true⟩] (some .IT)) [⟨.IT, 70⟩, ⟨.AT, 30⟩] == .AT
-- No fixed premises: the other criteria decide.
#guard principalActivity [⟨.IT, false⟩, ⟨.AT, false⟩] (some .IT) == some .IT
-- Cases C-72/14 X and C-17/19 Bouygues: an unwithdrawn E 101 binds the host State in social
-- security, but not for a Rhine boatman nor in labour law.
def cert : ImplementingGeneralProvisions.Certificate := { doc := { issuer := .PL } }
#guard e101Binds cert true .socialSecurity
#guard !e101Binds cert false .socialSecurity
#guard !e101Binds cert true .other
-- Case C-370/17 Vueling: a court finding of fraud without a prompt request for review to the
-- issuing institution does not lift the binding effect.
#guard e101Binds { cert with fraud := ⟨true, false, true⟩ } true .socialSecurity
#guard !e101Binds { cert with fraud := ⟨true, true, true⟩ } true .socialSecurity
-- Art. 12: a person employed in Germany by a French employer, with no fixed job there, living in
-- Cologne: German legislation applies as at his residence; living in France: as in Bonn.
#guard art12Place true false false true == some .residence
#guard art12Place true false false false == some .bonn
#guard art12Place true true false false == none
-- Art. 13(1): an Italian engaged by the Italian embassy in Brussels on 3 January 2005 who opts for
-- Italian legislation on 1 March 2005: covered from 3 January; an option on 5 April 2005 is late.
def missionM : OldApplicableLegislation.MissionEmployment :=
  ⟨.BE, .IT, true, some ⟨2005, 3, 1⟩, 2005⟩
#guard mission574 ⟨missionM, ⟨2005, 1, 3⟩, []⟩ ⟨2005, 1, 10⟩ == .IT
#guard mission574 ⟨{ missionM with optionOn := some ⟨2005, 4, 5⟩ }, ⟨2005, 1, 3⟩, []⟩
  ⟨2005, 6, 1⟩ == .BE
-- Without a renewal, the option ends with the calendar year; renewed for 2006, it covers 2006 from
-- 1 January.
#guard mission574 ⟨missionM, ⟨2005, 1, 3⟩, []⟩ ⟨2006, 1, 1⟩ == .BE
#guard mission574 ⟨{ missionM with renewedThroughYear := 2006 }, ⟨2005, 1, 3⟩, []⟩
  ⟨2006, 1, 1⟩ == .IT
-- Art. 14(1): a member of the auxiliary staff working in Luxembourg, of Portuguese nationality,
-- opts for Portuguese legislation on the day the contract is concluded: valid, as under Art. 17
-- of 987/2009; a week later: not valid under either.
def staff : ApplicableLegislationProcedure.ContractStaff :=
  ⟨.LU, some .BE, [.PT], ⟨2008, 9, 1⟩, some (.PT, ⟨2008, 9, 1⟩)⟩
#guard art14Valid staff
#guard ApplicableLegislationProcedure.validOption staff
#guard !art14Valid { staff with option := some (.PT, ⟨2008, 9, 8⟩) }
#guard !ApplicableLegislationProcedure.validOption { staff with option := some (.PT, ⟨2008, 9, 8⟩) }

end EuLaw.Social.OldImplementingProvisionsTests
