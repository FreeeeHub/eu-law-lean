import EuLawLean.Social.ItalianReimbursements

/-!
# Tests: Regulation (EEC) No 620/82, special settlement of the claims by and on the INAM

Concrete cases checked at build time. The dates and the Annex I figures are those of the
Regulation. Claims, evidence, projections and lump sums in the worked examples are illustrative.
The exchange rates are illustrative too: they are inferred from Annex I (Belgian francs
31.2257 Lit, French francs 210.193 Lit) and are not printed in the Regulation.
-/

namespace EuLaw.Social.ItalianReimbursementsTests

open EuLaw.Time EuLaw.Social.ItalianReimbursements

/-! ## Art. 8 and the dates -/

-- In force on publication, 19 March 1982; applies from 1 March 1982.
#guard entryIntoForce == ⟨1982, 3, 19⟩
#guard decide (application < entryIntoForce)

-- Art. 6(2): a request posted on 30 April 1982 is admissible, one of 3 May 1982 is not (the
-- fixed date is not extended, although 1 and 2 May 1982 fell on a Saturday and a Sunday).
#guard requestAdmissible ⟨1982, 4, 30⟩
#guard !requestAdmissible ⟨1982, 5, 3⟩
#guard (⟨1982, 5, 1⟩ : Date).weekday == .saturday

/-! ## Art. 1: scope -/

def frenchClaim : Claim :=
  { partner := .FR, provider := .partnerInstitution, sicknessMaternityInKind := true,
    providedOn := ⟨1980, 11, 15⟩, reimbursed := false, bolzano := false }

-- Hospital care provided in France in November 1980 on behalf of the INAM, never reimbursed.
#guard inScope frenchClaim
-- The same care provided in January 1981 falls under the ordinary rules.
#guard !inScope { frenchClaim with providedOn := ⟨1981, 1, 5⟩ }
-- A cash benefit is outside the Regulation.
#guard !inScope { frenchClaim with sicknessMaternityInKind := false }
-- The Bolzano fund: excluded in relations with Germany, not with France.
#guard !inScope { frenchClaim with partner := .DE, provider := .inam, bolzano := true }
#guard inScope { frenchClaim with provider := .inam, bolzano := true }

/-! ## Art. 2: actual expenditure -/

-- A Member State claimed 1 000 000 on 30 September 1981, 40 000 rejects accepted, and an
-- estimate of 200 000 for 1980. Evidence: 150 000 posted on 28 April 1982 and 80 000 posted on
-- 4 May 1982, too late.
def claims : ClaimsOnInam :=
  { claimed := 1000000, acceptedRejects := 40000, estimate := 200000,
    evidence := [⟨⟨1982, 4, 28⟩, 150000⟩, ⟨⟨1982, 5, 4⟩, 80000⟩] }

#guard evidenceInTime claims.evidence == 150000
#guard owedByItaly claims == 960000 + 150000
-- Had both been in time, the 230 000 would be capped at the estimate of 200 000.
#guard owedByItaly { claims with evidence := [⟨⟨1982, 4, 28⟩, 150000⟩, ⟨⟨1982, 4, 30⟩, 80000⟩] }
  == 960000 + 200000

-- INAM claims on Germany: 500 000 up to 1976 with 20 000 rejects, a flat projection of 100 000
-- a year, but 130 000 documented for 1977; for France the projection applies to every year.
def inam : InamClaims :=
  { submitted := 500000, acceptedRejects := 20000, projected := fun _ => 100000,
    documented1977 := 130000 }

#guard owedToItaly .DE inam == 480000 + 130000 + 3 * 100000
#guard owedToItaly .FR inam == 480000 + 4 * 100000

/-! ## Art. 3: lump sums -/

-- Lump sums up to 1979 of 300 000 with 10 000 rejects; for 1980, 120 families at 900 and 40
-- pensioners at 1 500.
#guard lumpSumsOwed
  { determined := 300000, acceptedRejects := 10000, families1980 := 120, pensioners1980 := 40,
    perFamily := 900, perPensioner := 1500 } == 290000 + 108000 + 60000

-- Annex II, point 1: the German-Italian methods.
#guard germanMethod .art94 true 1980 == some .titleVAndAgreement1968
#guard germanMethod .art95 true 1979 == some .titleV
#guard germanMethod .art95 true 1980 == some .projection
#guard germanMethod .art95 false 1980 == some .titleV
#guard germanMethod .art95 false 1981 == none

/-! ## Arts. 4 and 5: offsetting and payment -/

-- Belgium in Annex I: claims of 1 063 509 577 Bfrs against 15 516 675 010 Lit. At the
-- illustrative rate of 31.2257 Lit per franc the claims are 33 208 830 998 Lit (Annex I prints
-- 33 208 831 000), and Italy owes 17 692 155 988 Lit, that is 566 589 571 Bfrs (Annex I prints
-- 566 589 570).
def bfr : Rate := ⟨312257, 10000⟩
def belgianAccount : Account := { partnerClaims := 1063509577, italianClaims := 15516675010 }

#guard toLire bfr 1063509577 == 33208830998
#guard balance bfr belgianAccount == .italyOwes 17692155988
#guard payment .BE bfr belgianAccount == .byItaly 566589571

-- France, with the earlier offsetting of 808 895 630 Lit.
def ff : Rate := ⟨210193, 1000⟩
def frenchAccount : Account :=
  { partnerClaims := 654929060, italianClaims := 19042120160, earlierOffset := 808895630 }
#guard balance ff frenchAccount == .italyOwes 119428279378

-- Luxembourg: Italy is the creditor, paid in lire.
#guard payment .LU bfr { partnerClaims := 16765353, italianClaims := 790688435 }
  == .toItaly 267178552

-- Denmark: waiver, nothing paid whatever the figures.
#guard payment .DK bfr belgianAccount == .none

-- Art. 5(2): 1 000 000 Bfrs paid by Italy cost 31 225 700 Lit at 31.2257 and 31 500 000 Lit if
-- the franc stands at 31.5 Lit on the day of payment.
#guard costToDebtor bfr (.byItaly 1000000) == 31225700
#guard costToDebtor ⟨315, 10⟩ (.byItaly 1000000) == 31500000

-- Art. 5(3): 566 589 570 Bfrs due; first instalment of 15 % on 31 March 1982 (84 988 436 Bfrs,
-- rounded up so as to reach 15 %), half of the rest on 30 June, the balance on 31 December.
#guard firstInRange 566589570 84988436
#guard !firstInRange 566589570 84988435
#guard secondInstalment 566589570 84988436 == 240800567
#guard thirdInstalment 566589570 84988436 == 240800567
-- A first instalment of 25 % is not allowed.
#guard !firstInRange 566589570 141647393

/-! ## Annex I -/

#guard belgium.totalsAdd && belgium.balanceMatches
#guard france.offsetMatches && france.balanceMatches
#guard !netherlands.offsetMatches && netherlands.balanceMatches
#guard unitedKingdom.computed == .italyOwed 129754009
#guard !unitedKingdom.balanceMatches

end EuLaw.Social.ItalianReimbursementsTests
