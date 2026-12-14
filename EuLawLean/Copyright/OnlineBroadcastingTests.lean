import EuLawLean.Copyright.OnlineBroadcasting

/-!
# Directive (EU) 2019/789 (online broadcasting and retransmission): tests

Realistic scenarios run through `EuLaw.Copyright.OnlineBroadcasting`: a public broadcaster's
catch-up player received across the Union, an IPTV operator and an open internet streaming app
retransmitting a foreign channel, a film composer who never joined a CMO, a broadcaster
delivering its channel only by direct injection to a cable platform, and licences signed before
the transposition deadline. Names of entities are illustrations; the facts are assumptions of
the tests.
-/

namespace EuLaw.Copyright.OnlineBroadcastingTests

open EuLaw.Time EuLaw.Copyright.OnlineBroadcasting

/-! ## Dates (Arts. 10 to 13) -/

#guard inForce = ⟨2019, 6, 6⟩
#guard EuLaw.Institutions.OfficialJournal.entryIntoForce published none = inForce
#guard reviewInTime ⟨2025, 6, 7⟩
#guard !reviewInTime ⟨2025, 6, 8⟩
#guard art14Addressees = ["Member States"]

/-! ## Ancillary online services and country of origin (Arts. 2(1) and 3) -/

/-- A public broadcaster's player: live stream and 30 days of catch-up, with trailers. -/
def player : OnlineService := ⟨true, true, true⟩
/-- A broadcaster's separate on-demand library of acquired films, not linked to broadcasts. -/
def library : OnlineService := ⟨true, false, true⟩
#guard player.isAncillary
#guard !library.isAncillary

def eveningNews : Programme := { medium := .television, newsOrCurrentAffairs := true }
def inHouseDrama : Programme := { medium := .television, fullyFinancedOwnProduction := true }
def boughtInSeries : Programme := { medium := .television }
def cupFinal : Programme :=
  { medium := .television, fullyFinancedOwnProduction := true, sportsEvent := true }
def radioMatchCommentary : Programme := { medium := .radio, sportsEvent := true }

#guard eveningNews.countryOfOrigin
#guard inHouseDrama.countryOfOrigin
#guard !boughtInSeries.countryOfOrigin
#guard !cupFinal.countryOfOrigin
#guard radioMatchCommentary.countryOfOrigin

-- A Belgian broadcaster's news watched in Germany: the act is deemed to occur in Belgium.
#guard actLocation player eveningNews "BE" "DE" = "BE"
-- The bought-in series watched in Germany: the act occurs in Germany.
#guard actLocation player boughtInSeries "BE" "DE" = "DE"
-- Not an ancillary online service: no country of origin, even for news.
#guard actLocation library eveningNews "BE" "DE" = "DE"
#guard statesToClear player inHouseDrama "BE" ["BE", "NL", "FR", "DE"] = ["BE"]
#guard statesToClear player cupFinal "BE" ["BE", "NL", "FR", "DE"] = ["BE", "NL", "FR", "DE"]

-- Art. 3(2): remuneration set on audience only does not take everything into account.
def audienceOnly : RemunerationBasis :=
  { featuresAndDuration := false, audience := true, languageVersions := false }
def fullBasisWithRevenue : RemunerationBasis :=
  { featuresAndDuration := true, audience := true, languageVersions := true, revenueShare := true }
#guard !audienceOnly.compliant
#guard fullBasisWithRevenue.compliant

-- Art. 3(3): a licence limited to Belgium and Luxembourg.
#guard mayOfferIn (some ["BE", "LU"]) "LU"
#guard !mayOfferIn (some ["BE", "LU"]) "FR"
#guard mayOfferIn none "FR"
#guard !mayOfferIn none "CH"

/-! ## Retransmissions (Arts. 2(2), 2(3), 4 to 7) -/

/-- An IPTV operator in Austria retransmitting a German terrestrial channel in a closed
    network. -/
def iptv : RetransmissionService :=
  { simultaneous := true, unalteredUnabridged := true, forPublic := true,
    initialMeans := .overTheAir, initialFrom := "DE", retransmittedIn := "AT",
    cableRetransmission93 := false, byInitialBroadcaster := false,
    overInternetAccess := false }

/-- The same channel streamed by an app on the open internet to anyone. -/
def openApp : RetransmissionService :=
  { iptv with overInternetAccess := true, environment := ⟨false, false⟩ }

/-- An app with secure streams for subscribers only (a managed environment). -/
def subscriberApp : RetransmissionService :=
  { iptv with overInternetAccess := true, environment := ⟨true, true⟩ }

/-- An Austrian cable network: governed by 93/83. -/
def cable : RetransmissionService := { iptv with cableRetransmission93 := true }

/-- A web-only channel relayed by the operator. -/
def webOnly : RetransmissionService := { iptv with initialMeans := .online }

/-- The Austrian operator relays an Austrian channel. -/
def domestic : RetransmissionService := { iptv with initialFrom := "AT" }

/-- A satellite channel from Switzerland, not a Member State. -/
def swiss : RetransmissionService := { iptv with initialMeans := .satellite, initialFrom := "CH" }

#guard iptv.isRetransmission
#guard !openApp.isRetransmission
#guard subscriberApp.isRetransmission
#guard !cable.isRetransmission
#guard !webOnly.isRetransmission
#guard !domestic.isRetransmission
#guard !swiss.isRetransmission
#guard !arts4to6Apply domestic false
#guard arts4to6Apply domestic true
#guard arts4to6Apply iptv false

/-- A film composer who never joined a CMO. -/
def composer : Rightholder := ⟨false, none⟩
/-- A screenwriter who is a member of a CMO. -/
def writer : Rightholder := ⟨false, some "WritersCMO"⟩
/-- The German broadcaster for its own channel. -/
def broadcaster : Rightholder := ⟨true, none⟩

#guard !mayExerciseIndividually composer
#guard mayExerciseIndividually broadcaster
#guard mandatedCMO composer ["MusicCMO"] none = some "MusicCMO"
#guard mandatedCMO writer ["MusicCMO"] none = some "WritersCMO"
#guard mandatedCMO composer ["MusicCMO", "SecondCMO"] (some "SecondCMO") = some "SecondCMO"
#guard mandatedCMO composer ["MusicCMO", "SecondCMO"] none = none
#guard mandatedCMO broadcaster ["MusicCMO"] (some "MusicCMO") = none

-- Art. 4(3): a three-year period from a retransmission on 1 March 2026.
#guard claimPeriodValid 36
#guard !claimPeriodValid 24
#guard claimDeadline ⟨2026, 3, 1⟩ 36 = ⟨2029, 3, 1⟩

#guard negotiationLawful true
#guard !negotiationLawful false

/-! ## Mediation (Art. 6) -/

#guard mediationAvailable .cmoAndOperator false
#guard !mediationAvailable .operatorAndBroadcaster true
-- Proposal served 15 January 2026; nobody opposes; deemed accepted after 15 April 2026.
#guard !proposalAccepted ⟨2026, 1, 15⟩ [] ⟨2026, 4, 15⟩
#guard proposalAccepted ⟨2026, 1, 15⟩ [] ⟨2026, 4, 16⟩
#guard !proposalAccepted ⟨2026, 1, 15⟩ [⟨2026, 4, 15⟩] ⟨2026, 5, 1⟩

/-! ## Direct injection (Arts. 2(4) and 8) -/

/-- A channel delivered only by a closed fibre link to a cable platform, which offers it to its
    subscribers. -/
def onlyInjected : Injection :=
  { toNonBroadcaster := true, notAccessibleToPublic := true,
    broadcasterAlsoTransmitsDirectly := false, distributorTransmitsToPublic := true,
    retransmissionMeans := true }

/-- The same channel, also broadcast terrestrially by the broadcaster at the same time. -/
def alsoTerrestrial : Injection := { onlyInjected with broadcasterAlsoTransmitsDirectly := true }

#guard onlyInjected.isDirectInjection
#guard onlyInjected.singleAct
#guard !alsoTerrestrial.singleAct
#guard needsAuthorisation onlyInjected .signalDistributor = some true
#guard needsAuthorisation alsoTerrestrial .signalDistributor = none
#guard collectiveManagementForDistributor onlyInjected true
#guard !collectiveManagementForDistributor onlyInjected false

/-! ## Transitional provisions (Art. 11) -/

-- A catch-up licence signed 1 January 2020, expiring 31 December 2024.
#guard !art3Applies ⟨2020, 1, 1⟩ ⟨2024, 12, 31⟩ ⟨2023, 6, 6⟩
#guard art3Applies ⟨2020, 1, 1⟩ ⟨2024, 12, 31⟩ ⟨2023, 6, 7⟩
-- A licence expiring on 7 June 2023 itself is never caught.
#guard !art3Applies ⟨2020, 1, 1⟩ ⟨2023, 6, 7⟩ ⟨2023, 6, 7⟩
-- A licence signed after the transposition deadline is caught from signature.
#guard art3Applies ⟨2022, 2, 1⟩ ⟨2027, 1, 31⟩ ⟨2022, 2, 1⟩
-- A direct injection authorisation signed in 2018, expiring in 2028: Art. 8 from 7 June 2025.
#guard !art8Applies ⟨2018, 7, 1⟩ ⟨2028, 6, 30⟩ ⟨2025, 6, 6⟩
#guard art8Applies ⟨2018, 7, 1⟩ ⟨2028, 6, 30⟩ ⟨2025, 6, 7⟩

end EuLaw.Copyright.OnlineBroadcastingTests
