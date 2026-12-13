import EuLawLean.Social.OldApplicableLegislation

/-!
# Tests: applicable legislation under Regulation (EEC) No 1408/71 (Title II, Arts. 13 to 17a)

Concrete cases checked at build time. Shares of working time and remuneration are in percent,
periods in months, incomes are illustrative amounts in euros. Whether a national scheme offers a
pension scheme, admits overlapping or exempts working pensioners stands for national law and is
not taken from any legislation.
-/

namespace EuLaw.Social.OldApplicableLegislationTests

open EuLaw.Time EuLaw.Social.SocialSecurity EuLaw.Social.OldApplicableLegislation

/-! ## Postings (Arts. 14(1) and 14a(1)) -/

/-- An employee of a French undertaking posted to Germany for an anticipated 10 months. -/
def tenMonths : OldPosting := { sending := .FR, host := .DE, anticipatedMonths := 10 }

-- In the fifth month he stays under French legislation.
#guard keepsSending { tenMonths with elapsedMonths := 5 }
-- The work lasts longer and no extension was requested: from the thirteenth month (12 months
-- completed), German legislation (Art. 13(2)(a)).
#guard !keepsSending { tenMonths with elapsedMonths := 12 }

/-- The same posting, extended by Germany for 8 months on a request made in the eleventh month
    (month 10 counted from 0), the work having been delayed by unforeseeable circumstances. -/
def extended : OldPosting :=
  { tenMonths with extension := some { requestedInMonth := 10, consentMonths := 8 } }

#guard extensionMonths extended == 8
#guard keepsSending { extended with elapsedMonths := 19 }
#guard !keepsSending { extended with elapsedMonths := 20 }
-- A request made in the thirteenth month comes too late: no extension.
#guard extensionMonths
  { extended with extension := some { requestedInMonth := 12, consentMonths := 8 } } == 0
/-- A consent for 18 months, requested in the fourth month: it has effect for 12 months only, so
    French legislation ends after 24 months. -/
def longConsent : OldPosting :=
  { tenMonths with extension := some { requestedInMonth := 3, consentMonths := 18 } }

#guard keepsSending { longConsent with elapsedMonths := 23 }
#guard !keepsSending { longConsent with elapsedMonths := 24 }

-- An anticipated 18 months: German legislation from the start under 1408/71, French under
-- Art. 12(1) of 883/2004 (version applicable until 1 November 2028).
#guard !keepsSending { tenMonths with anticipatedMonths := 18 }
#guard postingQualifiesCurrent (toPosting883 { tenMonths with anticipatedMonths := 18 })
-- Sent to replace a colleague who has completed his term: German legislation.
#guard !keepsSending { tenMonths with replacing := true }
-- Case C-202/97 FTS: a temporary-employment agency without significant activities in France.
#guard !keepsSending { tenMonths with normallyActive := false }

/-- Case C-178/97 Banks ("work" covers any work): a person normally self-employed in Ireland
    who goes to Belgium for 4 months to do work of a different kind from his usual activity.
    Art. 12(2) of 883/2004 requires a similar activity (judged on the actual nature of the work,
    Art. 14(4) of 987/2009). -/
def banks : OldPosting :=
  { sending := .IE, host := .BE, selfEmployed := true, similarActivity := false,
    anticipatedMonths := 4 }

#guard keepsSending banks
#guard !postingQualifiesCurrent (toPosting883 banks)

/-! ## The E 101 certificate -/

/-- An E 101 certificate issued by Ireland in June 2000 for the year 2000. -/
def e101 : Certificate := { state := .IE, validFrom := ⟨2000, 1, 1⟩, validUntil := ⟨2000, 12, 31⟩ }

-- Banks: it binds Belgium even for March 2000, before it was issued, and even if the rules
-- designated Belgium; once withdrawn, the rules apply again.
#guard certified (some e101) ⟨2000, 3, 1⟩ (.single .BE) == .single .IE
#guard certified (some { e101 with withdrawn := true }) ⟨2000, 3, 1⟩ (.single .BE) == .single .BE
#guard certified (some e101) ⟨2001, 3, 1⟩ (.single .BE) == .single .BE

/-! ## Several employments (Art. 14(2) and (3)) -/

-- A lorry driver of a Dutch transport undertaking: Dutch legislation; employed by its German
-- branch, German legislation; employed principally in Belgium where he resides, Belgian.
#guard art14_2a .BE { seat := .NL } == .NL
#guard art14_2a .BE { seat := .NL, branch := some .DE } == .DE
#guard art14_2a .BE { seat := .NL, branch := some .DE, principallyInResidence := true } == .BE

/-- Resident in Belgium, 10 % of the work in Belgium and 90 % in the Netherlands, for a Dutch
    employer. -/
def beNl : List Employment := [⟨.BE, .NL, 10, 10, false⟩, ⟨.NL, .NL, 90, 90, false⟩]

-- Art. 14(2)(b)(i): Belgium, since part of the activity is there; Art. 13(1)(b)(i) of 883/2004:
-- the Netherlands, since 10 % is not a substantial part.
#guard art14_2b .BE beNl == .BE
#guard art13_1 .BE beNl == .NL

/-- Resident in Belgium, working in Luxembourg for a Luxembourg employer and in France for a
    Belgian employer, nothing in Belgium. -/
def twoSeats : List Employment := [⟨.LU, .LU, 60, 60, false⟩, ⟨.FR, .BE, 40, 40, false⟩]

-- Art. 14(2)(b)(i): employers in different Member States, so Belgium; Art. 13(1)(b)(iii) of
-- 883/2004: the State of the registered office other than that of residence, Luxembourg.
#guard art14_2b .BE twoSeats == .BE
#guard art13_1 .BE twoSeats == .LU

-- Art. 14(2)(b)(ii): resident in Germany, working in France and Luxembourg for a Luxembourg
-- employer, nothing in Germany: Luxembourg under both Regulations.
#guard art14_2b .DE [⟨.FR, .LU, 50, 50, false⟩, ⟨.LU, .LU, 50, 50, false⟩] == .LU
#guard art13_1 .DE [⟨.FR, .LU, 50, 50, false⟩, ⟨.LU, .LU, 50, 50, false⟩] == .LU

-- Case C-115/11 Format: a Polish worker whose contract names Poland, Germany and France but who
-- works in France only during the current contract is employed in France alone.
#guard determine
  { date := ⟨2008, 6, 1⟩, residence := .PL,
    employments := [⟨.FR, .PL, 100, 100, false⟩] } == .single .FR

-- Art. 14(3): employed in Germany by an undertaking straddling the Dutch-German frontier with
-- its registered office in the Netherlands.
#guard determine
  { date := ⟨2008, 6, 1⟩, residence := .DE,
    employments := [⟨.DE, .NL, 100, 100, false⟩], straddlingEmployer := some .NL } == .single .NL

/-! ## Self-employed persons (Art. 14a(2) to (4)) -/

-- Resident in France, 10 % of the activity in France and 90 % in Germany: France under
-- Art. 14a(2), Germany under Art. 13(2)(b) of 883/2004 (centre of interest in Germany).
#guard art14a_2 .FR none [⟨.FR, 10⟩, ⟨.DE, 90⟩] == .FR
#guard art13_2 .FR (some .DE) [⟨.FR, 10⟩, ⟨.DE, 90⟩] == .DE
-- Resident in Austria, active in Germany and Italy, main activity in Italy.
#guard art14a_2 .AT (some .IT) [⟨.DE, 30⟩, ⟨.IT, 70⟩] == .IT
-- Art. 14a(4): if the legislation designated offers no pension scheme, the other State; with two
-- other States and no agreement yet, the agreement is pending.
#guard art14a_4 .IT [.IT] [.DE, .IT] none == .single .DE
#guard art14a_4 .IT [.IT] [.DE, .FR, .IT] none == .byAgreement [.DE, .FR]
#guard art14a_4 .IT [.IT] [.DE, .FR, .IT] (some .FR) == .single .FR

/-! ## Mariners (Art. 13(2)(c) and Art. 14b) -/

-- On board a Greek vessel, paid by a Cypriot undertaking: Cyprus if he resides there (Art. 14b(4)),
-- Greece otherwise (Art. 13(2)(c)); a dock worker in Rotterdam on that vessel: the Netherlands.
#guard vesselRule .CY { flag := .EL, payerSeat := some .CY } == .CY
#guard vesselRule .EL { flag := .EL, payerSeat := some .CY } == .EL
#guard vesselRule .BE { flag := .EL, portWork := some .NL } == .NL

/-! ## Employed and self-employed (Art. 14c and Annex VII) -/

-- Self-employed in Italy and employed in Germany: both legislations (Annex VII, point 11);
-- under Art. 13(3) of 883/2004, German legislation alone.
#guard determine (mixed ⟨2008, 6, 1⟩ .DE .DE .DE .IT false) == .double .DE .IT .all
#guard applicableLegislation (mixed883 ⟨2010, 6, 1⟩ .DE .DE .DE .IT) == .DE
-- Self-employed in the Netherlands and employed in Belgium: Belgium only (Art. 14c(a)).
#guard determine (mixed ⟨2008, 6, 1⟩ .BE .BE .BE .NL false) == .single .BE
-- Self-employed in Denmark and employed in Sweden: both only if resident in Denmark (point 4).
#guard determine (mixed ⟨2008, 6, 1⟩ .DK .SE .SE .DK false) == .double .SE .DK .all
#guard determine (mixed ⟨2008, 6, 1⟩ .SE .SE .SE .DK false) == .single .SE
-- A German farmer employed in Austria: German legislation only for the farmers' schemes
-- (point 5); not a farmer, Austria only.
#guard determine (mixed ⟨2008, 6, 1⟩ .DE .AT .AT .DE true) == .double .AT .DE .farmersSchemes
#guard determine (mixed ⟨2008, 6, 1⟩ .DE .AT .AT .DE false) == .single .AT
-- Self-employed in Belgium and employed in Norway: the EEA adaptation is not encoded.
#guard determine (mixed ⟨2008, 6, 1⟩ .NO .NO .NO .BE false) == .single .NO

/-! ## Civil servants (Arts. 13(2)(d), 14e and 14f) -/

-- A French civil servant in a special scheme, self-employed in Belgium: France (Art. 14e), as
-- under Art. 13(4) of 883/2004.
#guard determine
  { date := ⟨2008, 6, 1⟩, residence := .BE, civilService := [⟨.FR, true⟩],
    selfEmployments := [⟨.BE, 100⟩] } == .single .FR
#guard applicableLegislation
  { date := ⟨2010, 6, 1⟩, residence := .BE, civilServant := some .FR,
    selfEmployments := [⟨.BE, 100⟩] } == .FR
-- A civil servant in France (special scheme) and in Belgium: each legislation (Art. 14f).
#guard determine
  { date := ⟨2008, 6, 1⟩, residence := .BE,
    civilService := [⟨.FR, true⟩, ⟨.BE, false⟩] } == .each [.FR, .BE]

/-! ## Armed forces and the residual rule (Art. 13(2)(e) and (f)) -/

-- Called up in Austria while employed in Germany: Austria.
#guard determine
  { date := ⟨2005, 6, 1⟩, residence := .AT, militaryService := some .AT,
    employments := [⟨.DE, .DE, 100, 100, false⟩] } == .single .AT
-- A national condition of 24 months before entry into service, met with 10 months in Austria and
-- 15 in Germany.
#guard militaryConditionMet 24 10 15
-- A former worker of a Dutch undertaking, no longer active, living in Germany: before
-- 29 July 1991 (Ten Holder) Dutch legislation; from that date German (Art. 13(2)(f)).
#guard determine { date := ⟨1986, 6, 12⟩, residence := .DE, lastSubject := some .NL } == .single .NL
#guard determine { date := ⟨1992, 1, 1⟩, residence := .DE, lastSubject := some .NL } == .single .DE
-- From 1991, if Dutch law says that its legislation ceases to apply only on 1 March 1992 (an
-- illustrative date, Art. 10b of Regulation 574/72), Dutch legislation until then.
#guard determine
  { date := ⟨1992, 1, 1⟩, residence := .DE, lastSubject := some .NL,
    lastSubjectCeasedOn := some ⟨1992, 3, 1⟩ } == .single .NL

/-! ## Diplomatic missions and auxiliary staff (Art. 16) -/

/-- A Spanish national employed by the Spanish embassy in Vienna who opts for Spanish
    legislation on 1 March 2008. -/
def embassy : MissionEmployment :=
  { employedIn := .AT, sendingState := .ES, nationalOfSending := true,
    optionOn := some ⟨2008, 3, 1⟩ }

#guard missionRule embassy ⟨2008, 2, 1⟩ == .AT
#guard missionRule embassy ⟨2008, 6, 1⟩ == .ES
-- Not renewed for 2009: Austrian legislation again; renewed through 2009: Spanish.
#guard missionRule embassy ⟨2009, 6, 1⟩ == .AT
#guard missionRule { embassy with renewedThroughYear := 2009 } ⟨2009, 6, 1⟩ == .ES
-- An Austrian national employed by the same embassy has no option.
#guard missionRule { embassy with nationalOfSending := false } ⟨2008, 6, 1⟩ == .AT

/-- An auxiliary agent employed in Luxembourg, of Italian nationality, last subject to Belgian
    legislation, who chooses Italy, then Germany. -/
def agent : CoordinationDefinitions.ContractStaff :=
  { employmentState := .LU, lastSubject := some .BE, nationalities := [.IT],
    entry := ⟨2005, 9, 1⟩, choices := [⟨.IT, true⟩, ⟨.DE, true⟩] }

-- Once only: Italy; a choice of Germany, which is none of the three States, does not count.
#guard auxiliaryOption agent == some .IT
#guard auxiliaryOption { agent with choices := [⟨.DE, true⟩, ⟨.BE, true⟩] } == some .BE

/-! ## Art. 14d -/

-- Art. 14d(1): resident in Belgium, employed in Belgium and the Netherlands, so subject to
-- Belgian legislation, which takes his Dutch income too.
#guard assessedIn (.single .BE) .BE [(.BE, 1000), (.NL, 3000)] == 4000
#guard assessedIn (.single .BE) .NL [(.BE, 1000), (.NL, 3000)] == 0
-- Under a double affiliation each State takes the activity in its territory (assumption).
#guard assessedIn (.double .DE .IT .all) .IT [(.DE, 2000), (.IT, 500)] == 500
-- Art. 14d(3): a pensioner paid by France, working in a State that exempts working pensioners.
#guard pensionerExempt { pensionStates := [.FR], nationalExemption := true }
#guard !pensionerExempt { pensionStates := [.FR], nationalExemption := true, requested := true }

/-! ## Voluntary insurance (Art. 15) -/

-- Compulsorily insured in France, he may join the Belgian voluntary pension scheme if Belgium
-- admits the overlapping, even without having worked in Belgium (Art. 15(3)).
#guard art15Permits
  { scheme := .BE, pensionBranch := true, designated := .single .FR,
    compulsoryState := some .FR, overlapAdmitted := true }
-- Not for sickness (Art. 15(2), first indent).
#guard !art15Permits
  { scheme := .BE, pensionBranch := false, designated := .single .FR,
    compulsoryState := some .FR, overlapAdmitted := true }
-- Not insured anywhere, already in the German voluntary scheme: not the Belgian one as well.
#guard !art15Permits
  { scheme := .BE, pensionBranch := true, designated := .single .FR,
    otherVoluntaryScheme := some .DE }

/-! ## Exceptions and pensioners (Arts. 17 and 17a) -/

-- An Art. 17 agreement keeps a posted worker under French legislation for 5 years.
#guard determine
  { date := ⟨2008, 6, 1⟩, residence := .FR, art17Agreement := some .FR,
    posting := some { tenMonths with anticipatedMonths := 60, elapsedMonths := 30 } } == .single .FR
-- A German pensioner living in Spain may ask to be exempted from Spanish legislation, unless he
-- works there.
#guard exempted17a { residence := .ES, pensionStates := [.DE], requested := true }
#guard !exempted17a
  { residence := .ES, pensionStates := [.DE], requested := true,
    occupationThere := true }

/-! ## Art. 87(8) of Regulation 883/2004 -/

/-- The Belgian resident working 10 % in Belgium for a Dutch employer, under each Regulation. -/
def oldBeNl : OldSituation := { date := ⟨2010, 4, 30⟩, residence := .BE, employments := beNl }
def newBeNl : Situation := { date := ⟨2010, 5, 1⟩, residence := .BE, employments := beNl }

#guard determine oldBeNl == .single .BE
#guard applicableLegislation newBeNl == .NL
-- Belgian legislation before and after 1 May 2010, until 1 May 2020 at the latest.
#guard titleIIUnion .differentDesignation [] oldBeNl newBeNl none none ⟨2010, 4, 30⟩ == [.BE]
#guard titleIIUnion .differentDesignation [] oldBeNl newBeNl none none ⟨2015, 1, 1⟩ == [.BE]
#guard titleIIUnion .differentDesignation [] oldBeNl newBeNl none none ⟨2020, 5, 1⟩ == [.BE]
#guard titleIIUnion .differentDesignation [] oldBeNl newBeNl none none ⟨2020, 5, 2⟩ == [.NL]
-- His situation changed on 1 January 2013: Dutch legislation from then.
#guard titleIIUnion .differentDesignation [] oldBeNl newBeNl (some ⟨2013, 1, 1⟩) none
  ⟨2014, 1, 1⟩ == [.NL]
-- A request lodged on 15 July 2010, within three months: Dutch legislation from 1 May 2010.
#guard titleIIUnion .differentDesignation [] oldBeNl newBeNl none (some ⟨2010, 7, 15⟩)
  ⟨2010, 5, 1⟩ == [.NL]
-- A request lodged on 15 September 2010: from 1 October 2010.
#guard titleIIUnion .differentDesignation [] oldBeNl newBeNl none (some ⟨2010, 9, 15⟩)
  ⟨2010, 9, 30⟩ == [.BE]
#guard titleIIUnion .differentDesignation [] oldBeNl newBeNl none (some ⟨2010, 9, 15⟩)
  ⟨2010, 10, 1⟩ == [.NL]

-- The Italian self-employed person employed in Germany: both legislations in 2015 under the
-- reading adopted, German legislation alone under the other reading.
#guard titleIIUnion .differentDesignation [] (mixed ⟨2010, 4, 30⟩ .DE .DE .DE .IT false)
  (mixed883 ⟨2010, 5, 1⟩ .DE .DE .DE .IT) none none ⟨2015, 1, 1⟩ == [.DE, .IT]
#guard titleIIUnion .outsideDesignation [] (mixed ⟨2010, 4, 30⟩ .DE .DE .DE .IT false)
  (mixed883 ⟨2010, 5, 1⟩ .DE .DE .DE .IT) none none ⟨2015, 1, 1⟩ == [.DE]

end EuLaw.Social.OldApplicableLegislationTests
