import EuLawLean.Social.OldFinalProvisions

/-!
# Tests: Titles IV to VII of Regulation (EEC) No 1408/71 (Arts. 80 to 98)

Concrete cases checked at build time. Amounts are illustrative monthly amounts in euros, not
national figures; periods are in months. Dates of application in a Member State that applied the
Regulation later than the date of an article, and in the territories that became part of Germany
on 3 October 1990, are illustrative inputs, not dates read from an act. Public holidays are
passed only where a test says so.
-/

namespace EuLaw.Social.OldFinalProvisionsTests

open EuLaw.Time EuLaw.Social.SocialSecurity EuLaw.Social.OldFinalProvisions

/-! ## Arts. 80 to 83 -/

-- Art. 80(1): the government representative of Germany votes, an expert adviser does not.
#guard votes80 (.government .germany)
#guard !votes80 (.expertAdviser .germany)
-- Art. 80(3): one member against blocks a decision on interpretation, not a decision under
-- Art. 71(2) of 883/2004; the rules need every member in favour.
#guard !adopted80 .noneAgainst .interpretation Institutions.population2026
  (Institutions.againstOnly [.luxembourg])
#guard adopted80 .noneAgainst .interpretation Institutions.population2026
  (Institutions.againstOnly [])
#guard !adopted80 .noneAgainst .rules Institutions.population2026
  AdministrativeCommission.maltaAbstains
#guard publicityRequired .interpretation && !publicityRequired .rules
#guard tasks81.length == 7

-- Art. 82(1): 162 members for 27 Member States, 81 alternates.
#guard (advisoryMembers82 27).length == 162
#guard advisoryAlternates82 27 == 81
-- Art. 82(1)(a): neither government representative sits on the Administrative Commission.
#guard !governmentRepresentativesValid false false && governmentRepresentativesValid false true
-- Art. 82(5): one third of 162 members is 54; 53 applicants are not enough.
#guard mustConvene 54 162 true
#guard !mustConvene 53 162 true
#guard !mustConvene 60 162 false
-- Art. 82(7): 50 for, 50 against: no absolute majority of the votes cast.
#guard !opinionDelivered 50 50
#guard rulesDrawnUp 82 162 && !rulesDrawnUp 81 162
-- Art. 82(3): appointed on 1 March 2006, not yet replaced on 1 June 2008 (term ended on
-- 1 March 2008): still in office; replaced on 1 May 2008: no longer.
#guard termEnd ⟨2006, 3, 1⟩ == ⟨2008, 3, 1⟩
#guard inOffice ⟨2006, 3, 1⟩ none ⟨2008, 6, 1⟩
#guard !inOffice ⟨2006, 3, 1⟩ (some ⟨2008, 5, 1⟩) ⟨2008, 6, 1⟩
-- Art. 83: the Administrative Commission may seize the Advisory Committee.
#guard advisoryMayAct83 .administrativeCommission

/-! ## Arts. 84 to 86 -/

-- Art. 84(1): a legislative change that does not affect the Regulation need not be communicated.
#guard mustCommunicate .implementingMeasure && !mustCommunicate (.legislativeChange false)
-- Art. 84(2): a translation costing 300 is reimbursed only under an agreement.
#guard refund84 true 300 == 300 && refund84 false 300 == 0
-- Art. 84(4): a claim in an official language of another Member State that is not a Union
-- language (for example a regional language official in its State) is accepted under 1408/71.
#guard !mayRejectForLanguage84 ⟨true, false⟩
#guard mayRejectForLanguage84 ⟨false, false⟩
-- Art. 84(5): data sent by Belgium to France: Belgian law for the transmission, French law for
-- the storage.
#guard dataLaw84 .BE .FR .transmission == .BE && dataLaw84 .BE .FR .storage == .FR
#guard !otherUseAllowed false false false && otherUseAllowed false true false

-- Art. 84a(2): a penalty of 200 where the domestic penalty is 100 is not allowed.
#guard !measureAllowed84a ⟨true, true, 200, 100, false⟩
#guard measureAllowed84a ⟨true, true, 100, 100, false⟩

-- Art. 85(1): a fee of 40, waived at home (0), is waived for a document required abroad.
#guard fee85 .otherState 40 0 == 0
#guard !authentication85 .regulation

-- Art. 86(1): an appeal against a German decision lodged with a French tribunal on the last day
-- of the German period is admissible, even if forwarded later.
#guard admissible86 ⟨.DE, ⟨2008, 3, 31⟩, .FR, true, ⟨2008, 3, 31⟩, ⟨2008, 4, 15⟩⟩

-- Art. 86(2): family benefits first claimed in Germany on 10 January 2005, rejection notified on
-- 1 March 2005. A new claim in France on 1 March 2006 (the last day of the year, a Wednesday)
-- keeps 10 January 2005; one on 2 March 2006 keeps only its own date.
#guard secondDeadline [] ⟨⟨2005, 1, 10⟩, ⟨2005, 3, 1⟩, none, true⟩ == ⟨2006, 3, 1⟩
#guard claimDate86 [] ⟨⟨2005, 1, 10⟩, ⟨2005, 3, 1⟩, some ⟨2006, 3, 1⟩, true⟩ ==
  some ⟨2005, 1, 10⟩
#guard claimDate86 [] ⟨⟨2005, 1, 10⟩, ⟨2005, 3, 1⟩, some ⟨2006, 3, 2⟩, true⟩ ==
  some ⟨2006, 3, 2⟩
-- A new claim by a person not entitled under French legislation does not keep the first date.
#guard claimDate86 [] ⟨⟨2005, 1, 10⟩, ⟨2005, 3, 1⟩, some ⟨2005, 6, 1⟩, false⟩ ==
  some ⟨2005, 6, 1⟩

/-! ## Arts. 87 to 93 -/

#guard examinationDeemedIn .IT .FR == .IT
#guard transferBasis true == .agreement && transferBasis false == .mutualAgreement

-- Art. 89: Luxembourg and Croatia.
#guard annexVIHeading .LU && !annexVIHeading .HR && !annexVIHeading .CH
-- Annex VI, Luxembourg, point 1: the cut-off is 1 January 1946, or the earliest earlier date of
-- the conventions that apply (a later date is not "earlier").
#guard luxembourgCutoff [] == ⟨1946, 1, 1⟩
#guard luxembourgCutoff [⟨1950, 1, 1⟩, ⟨1944, 1, 1⟩, ⟨1945, 6, 1⟩] == ⟨1944, 1, 1⟩
-- Five years of insurance from 1940 and four months from 1946: with four months of insurance
-- after the cut-off only the four count; with six months after it, all count.
#guard luxembourgMonths ⟨1946, 1, 1⟩ [⟨.LU, ⟨1940, 1, 1⟩, 60⟩, ⟨.LU, ⟨1946, 1, 1⟩, 4⟩] 4 == 4
#guard luxembourgMonths ⟨1946, 1, 1⟩ [⟨.LU, ⟨1940, 1, 1⟩, 60⟩, ⟨.LU, ⟨1946, 1, 1⟩, 6⟩] 6 == 66
-- A German period of 1940 is not touched by the Luxembourg rule.
#guard luxembourgMonths ⟨1946, 1, 1⟩ [⟨.DE, ⟨1940, 1, 1⟩, 24⟩, ⟨.LU, ⟨1946, 1, 1⟩, 4⟩] 4 == 28

-- Art. 91: the national rule would charge an employer established in Belgium 25 % (in basis
-- points) where a domestic employer pays 20 %.
#guard contribution91 2000 2500 == 2000

-- Art. 92: contributions owed to a French institution, collected in Belgium: Belgian privileges;
-- undue benefits: nothing under Art. 92.
#guard privilege92 (fun _ => true) .contributions == some true
#guard privilege92 (fun _ => true) .undueBenefits == none

-- Art. 93(1): a German worker injured in Austria; the German institution paid 10 000 and is
-- subrogated; the Austrian liability is 8 000: it recovers 8 000.
#guard recovery93 ⟨.DE, .AT, 10000, .subrogation, 10000, 8000, .other, false⟩ == some 8000
-- Art. 93(3): a waiver agreement, benefits awarded by the French institution for an injury in
-- France: the French institution acts under both Regulations.
#guard rightHolder93 ⟨.DE, .FR, .FR, true, false, true, true⟩ == .FR
#guard rightHolder85 ⟨.DE, .FR, .FR, true, false, true, true⟩ == .FR
-- Injury in a third Member State: the competent institution.
#guard rightHolder93 ⟨.DE, .FR, .IT, true, false, true, true⟩ == .DE

/-! ## Arts. 94 and 95 -/

-- Art. 94(1) and (3): an invalidity that arose on 1 March 1970 gives rights from 1 October 1972.
#guard rightsFrom .art94 .original ⟨1970, 3, 1⟩ == ⟨1972, 10, 1⟩
#guard rightsFrom .art94 .original ⟨1975, 3, 1⟩ == ⟨1975, 3, 1⟩

-- Art. 94(5) and (6): a pension awarded in 1970, review requested on 1 June 1974: within two
-- years, effect from 1 October 1972 without forfeiture.
#guard effect [] .art94 .original ⟨.pensionAwarded, false, ⟨1974, 6, 1⟩, none⟩ ==
  some ⟨⟨1972, 10, 1⟩, false⟩
-- The two years end on Tuesday 1 October 1974; a request on 2 October 1974 is late (para. 7).
#guard CoordinationPrinciples.requestDeadline [] ⟨1972, 10, 1⟩ == ⟨1974, 10, 1⟩
#guard effect [] .art94 .original ⟨.pensionAwarded, false, ⟨1974, 10, 2⟩, none⟩ ==
  some ⟨⟨1974, 10, 2⟩, true⟩
-- Para. 7: a more favourable national rule giving effect from 1 June 1974.
#guard effect [] .art94 .original
  ⟨.pensionAwarded, false, ⟨1975, 1, 15⟩, some ⟨1974, 6, 1⟩⟩ == some ⟨⟨1974, 6, 1⟩, true⟩
-- Para. 4: a benefit suspended for residence, earlier rights not settled by a lump sum.
#guard effect [] .art94 .original ⟨.suspended .residence, false, ⟨1973, 1, 10⟩, none⟩ ==
  some ⟨⟨1972, 10, 1⟩, false⟩
#guard effect [] .art94 .original ⟨.suspended .residence, true, ⟨1973, 1, 10⟩, none⟩ == none
-- Para. 5: the benefits of Art. 78 are reviewed too.
#guard (effect [] .art94 .original ⟨.art78Benefit, false, ⟨1973, 1, 10⟩, none⟩).isSome
-- A Member State applying the Regulation from an illustrative 1 January 1986.
#guard effect [] .art94 (.later ⟨1986, 1, 1⟩) ⟨.pensionAwarded, false, ⟨1987, 6, 1⟩, none⟩ ==
  some ⟨⟨1986, 1, 1⟩, false⟩

-- Art. 95: self-employed persons, 1 July 1982. The two years end on Sunday 1 July 1984, so the
-- period runs to Monday 2 July 1984 (Art. 3(4) of Regulation 1182/71).
#guard CoordinationPrinciples.requestDeadline [] ⟨1982, 7, 1⟩ == ⟨1984, 7, 2⟩
#guard effect [] .art95 .original ⟨.pensionAwarded, false, ⟨1984, 7, 2⟩, none⟩ ==
  some ⟨⟨1982, 7, 1⟩, false⟩
#guard effect [] .art95 .original ⟨.pensionAwarded, false, ⟨1984, 7, 3⟩, none⟩ ==
  some ⟨⟨1984, 7, 3⟩, true⟩

-- Arts. 94(6) and 95(6), second subparagraphs: the territories that became part of Germany,
-- with an illustrative date of application of 1 January 1991. A request on 1 April 1994 (within
-- two years of 1 June 1992) has effect from 1 January 1991.
#guard effect [] .art95 (.newLaender ⟨1991, 1, 1⟩) ⟨.pensionAwarded, false, ⟨1994, 4, 1⟩, none⟩ ==
  some ⟨⟨1991, 1, 1⟩, false⟩
#guard effect [] .art95 (.newLaender ⟨1991, 1, 1⟩) ⟨.pensionAwarded, false, ⟨1994, 6, 3⟩, none⟩ ==
  some ⟨⟨1994, 6, 3⟩, true⟩

-- Art. 94(8): the cost of a pneumoconiosis pension not divided before 1 October 1972, Belgium
-- 120 months and France 60 months of periods: 1 000 divided two thirds and one third.
#guard art94_8Cost false .BE 1000 [⟨.BE, 120⟩, ⟨.FR, 60⟩] == some [(.BE, 666), (.FR, 333)]
#guard art94_8Cost true .BE 1000 [⟨.BE, 120⟩, ⟨.FR, 60⟩] == none

-- Art. 94(9): an interruption of three weeks does not count; of six weeks it does, unless
-- unemployment benefit was drawn.
#guard !interruptionCounts ⟨1991, 3, 1⟩ ⟨1991, 3, 22⟩ false
#guard interruptionCounts ⟨1991, 3, 1⟩ ⟨1991, 4, 12⟩ false
#guard !interruptionCounts ⟨1991, 3, 1⟩ ⟨1991, 4, 12⟩ true
-- Frozen 150, new 120: 150 while subject; after leaving French legislation, 120 even if the
-- person comes back.
#guard frenchPaid .ends true [⟨150, 120, true⟩, ⟨150, 120, false⟩, ⟨150, 120, true⟩] ==
  [150, 120, 120]
#guard frenchPaid .monthly true [⟨150, 120, true⟩, ⟨150, 120, false⟩, ⟨150, 120, true⟩] ==
  [150, 120, 150]

-- Art. 94(10): a pension awarded on 1 March 1990 may be reviewed; one awarded on 1 September
-- 1991 may not.
#guard review94_10 ⟨1990, 3, 1⟩ && !review94_10 ⟨1991, 9, 1⟩

/-! ## Arts. 95a to 95g -/

-- Art. 95a: a review within two years of 1 June 1992 has effect from 1 June 1992; an award of a
-- benefit suspended for nationality opens nothing.
#guard effect [] .art95a .original ⟨.pensionAwarded, false, ⟨1993, 5, 1⟩, none⟩ ==
  some ⟨⟨1992, 6, 1⟩, false⟩
#guard effect [] .art95a .original ⟨.suspended .nationality, false, ⟨1993, 5, 1⟩, none⟩ == none

-- Art. 95b(4): a special non-contributory benefit refused for nationality is awarded from
-- 1 June 1992; for residence, para. 4 gives nothing.
#guard effect [] .art95b .original ⟨.notAwarded .nationality, false, ⟨1993, 5, 1⟩, none⟩ ==
  some ⟨⟨1992, 6, 1⟩, false⟩
#guard effect [] .art95b .original ⟨.notAwarded .residence, false, ⟨1993, 5, 1⟩, none⟩ == none
-- Art. 95b(9): five years from 1 June 1992 end on Sunday 1 June 1997, so on Monday 2 June 1997.
#guard fiveYears95b [] == ⟨1997, 6, 2⟩
-- A supplement to a pension whose conditions were satisfied in March 1992, claimed by a person
-- living in another Member State on 2 June 1997: kept; claimed on 3 June 1997: Art. 10a only.
#guard keptAbroad [] ⟨false, true, ⟨1992, 3, 1⟩, ⟨1997, 6, 2⟩⟩
#guard !keptAbroad [] ⟨false, true, ⟨1992, 3, 1⟩, ⟨1997, 6, 3⟩⟩
-- Partridge: conditions satisfied in 1993: Art. 10a only.
#guard !keptAbroad [] ⟨false, true, ⟨1993, 1, 1⟩, ⟨1993, 2, 1⟩⟩
-- Para. 8: a benefit awarded before 1 June 1992 under Title III is not withdrawn.
#guard keptAbroad [] ⟨true, false, ⟨1990, 1, 1⟩, ⟨1990, 1, 1⟩⟩
-- Art. 95b(11): 300 from the State of residence and 250 from another State, the highest amount
-- claimable being 400: 400 in total.
#guard aggregate95b 300 250 400 == 400
#guard aggregate95b 100 150 400 == 250

-- Art. 95c: civil servants; the two years from 25 October 1998 end on Wednesday 25 October 2000.
#guard effect [] .art95c .original ⟨.art79aBenefit, false, ⟨2000, 10, 25⟩, none⟩ ==
  some ⟨⟨1998, 10, 25⟩, false⟩
#guard effect [] .art94 .original ⟨.art79aBenefit, false, ⟨1973, 1, 10⟩, none⟩ == none

-- Art. 95d: students, 1 May 1999; a benefit suspended for residence, requested on 1 March 2000.
#guard effect [] .art95d .original ⟨.suspended .residence, false, ⟨2000, 3, 1⟩, none⟩ ==
  some ⟨⟨1999, 5, 1⟩, false⟩

-- Art. 95e: orphan of a parent who died on 10 June 1999: review; requested on Monday 3 September
-- 2001, in time because 1 September 2001 is a Saturday.
#guard orphanRule .inclusive ⟨1999, 6, 10⟩ == .reviewOnRequest
#guard effect [] .art95e .original ⟨.orphanParentDiedBefore, false, ⟨2001, 9, 3⟩, none⟩ ==
  some ⟨⟨1999, 9, 1⟩, false⟩
#guard effect [] .art95e .original ⟨.orphanParentDiedBefore, false, ⟨2001, 9, 4⟩, none⟩ ==
  some ⟨⟨2001, 9, 4⟩, true⟩

-- Art. 95f: 1 January 2005. With 1 January 2007 passed as a public holiday, the two years run
-- to Tuesday 2 January 2007.
#guard CoordinationPrinciples.requestDeadline [⟨2007, 1, 1⟩] ⟨2005, 1, 1⟩ == ⟨2007, 1, 2⟩
#guard effect [⟨2007, 1, 1⟩] .art95f .original ⟨.pensionAwarded, false, ⟨2007, 1, 2⟩, none⟩ ==
  some ⟨⟨2005, 1, 1⟩, false⟩

-- Art. 95g: care allowance claimed on 1 February 2001 on the basis of Art. 10a(3), the person
-- still living in Austria: kept.
#guard art10a3Kept ⟨2001, 2, 1⟩ true

/-! ## Arts. 96 to 98 -/

-- Art. 96: an agreement of 1979 without objection extends to self-employed persons; one
-- concluded on 1 July 1982 is not covered.
#guard agreementExtended ⟨1979, 1, 1⟩ none
#guard !agreementExtended ⟨1982, 7, 1⟩ none
-- Art. 97: a declaration under Art. 5 addressed to the President of the Council with its date.
#guard Notification.published ⟨.art5, true, true⟩
#guard !Notification.proper ⟨.art8_2, false, true⟩
#guard implementingRegulation == "31972R0574"

end EuLaw.Social.OldFinalProvisionsTests
