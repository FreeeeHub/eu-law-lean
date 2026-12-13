import EuLawLean.Social.SelfEmployedExtension

/-!
# Tests: Regulation (EEC) No 1390/81, Regulation 1408/71 extended to self-employed persons

Concrete cases checked at build time. Dates are those of the published texts cited in the
module; persons, insurance situations, applications and agreements are illustrative and are not
taken from any national legislation.
-/

namespace EuLaw.Social.SelfEmployedExtensionTests

open EuLaw.Time EuLaw.Social.SelfEmployedExtension
open EuLaw.Social.CoordinationPrinciples (Person Request)

/-! ## Art. 4: entry into force -/

-- Regulation 3795/81 was published on 31 December 1981; the seventh month following is July
-- 1982, so both extensions entered into force on 1 July 1982.
#guard entryIntoForce == ⟨1982, 7, 1⟩

/-! ## Personal scope of Regulation 1408/71 -/

-- A French national, self-employed craftsman insured only under a scheme for self-employed
-- persons, resident in Belgium and subject to French legislation.
def craftsman : Person := ⟨.national .FR, .memberState .BE, true⟩

-- Not a "worker" under the original Art. 1(a), a self-employed person under the new one.
def selfEmployedOnly : Occupation := ⟨false, true⟩

-- A self-employed person still insured under a scheme for employed persons (on an optional
-- continued basis): a "worker" already under the original definition (recital 6).
def continuedInsurance : Occupation := ⟨true, true⟩

-- On 30 June 1982 the craftsman is outside 1408/71; on 1 July 1982 he is covered, and so are
-- the members of his family.
#guard !coveredInOwnRight .statelessAndRefugees ⟨1982, 6, 30⟩ craftsman selfEmployedOnly
#guard coveredInOwnRight .statelessAndRefugees ⟨1982, 7, 1⟩ craftsman selfEmployedOnly
#guard !coveredAsFamilyMember .statelessAndRefugees ⟨1982, 6, 30⟩ craftsman selfEmployedOnly
#guard coveredAsFamilyMember .statelessAndRefugees ⟨1982, 7, 1⟩ craftsman selfEmployedOnly

-- The self-employed person in continued insurance was covered before 1 July 1982 already, and
-- is not among the persons to whom the scope was extended (Art. 3).
#guard coveredInOwnRight .statelessAndRefugees ⟨1980, 1, 1⟩ craftsman continuedInsurance
#guard !continuedInsurance.newlyCovered && selfEmployedOnly.newlyCovered

-- A third-country national who is self-employed is not covered, before or after.
def thirdCountry : Person := ⟨.thirdCountryNational, .memberState .DE, true⟩
#guard !coveredInOwnRight .statelessAndRefugees ⟨1990, 1, 1⟩ thirdCountry selfEmployedOnly

-- The widow, an Italian national resident in Italy, of a self-employed third-country national
-- who was subject to German legislation: covered under Art. 2(2) of 1408/71 from 1 July 1982.
def widow : Person := ⟨.national .IT, .memberState .IT, false⟩
#guard coveredAsSurvivor .statelessAndRefugees ⟨1982, 7, 1⟩ thirdCountry selfEmployedOnly widow
#guard !coveredAsSurvivor .statelessAndRefugees ⟨1982, 6, 30⟩ thirdCountry selfEmployedOnly widow

/-! ## Residual effect after 1 May 2010 -/

-- On 30 April 2010 the extension governs the coordination in general; from 1 May 2010 only
-- for the purposes kept by Art. 90(1) of Regulation 883/2004, still today.
#guard extensionHasEffect ⟨2010, 4, 30⟩ .general
#guard !extensionHasEffect ⟨2010, 5, 1⟩ .general
#guard extensionHasEffect ⟨2026, 12, 13⟩ .residual
-- The legislation determined under Title II of 1408/71 for an unchanged situation still
-- applied in 2015 (Art. 87(8) of 883/2004), not in 2021.
#guard extensionHasEffect ⟨2015, 6, 1⟩ .titleII
#guard !extensionHasEffect ⟨2021, 1, 1⟩ .titleII
#guard !extensionHasEffect ⟨1982, 6, 30⟩ .residual

/-! ## Art. 2: transitional provisions -/

-- A self-employed person died on 10 March 1980: the survivor's rights run from 1 July 1982,
-- not from the death (Art. 2(1) and (3)).
#guard rightsFrom ⟨1980, 3, 10⟩ == ⟨1982, 7, 1⟩
-- A death on 2 August 1983 keeps its own date.
#guard rightsFrom ⟨1983, 8, 2⟩ == ⟨1983, 8, 2⟩

-- Art. 2(2): ten years of self-employment in Germany from 1975 and two years in Belgium from
-- 1983 count in full (144 months); counting only from 1 July 1982 would give 24 months.
def career : List CoordinationPrinciples.DatedPeriod :=
  [⟨.DE, ⟨1975, 1, 1⟩, 120⟩, ⟨.BE, ⟨1983, 1, 1⟩, 24⟩]
#guard CoordinationPrinciples.countedMonths career == 144
#guard CoordinationPrinciples.monthsFrom entryIntoForce career == 24

-- Art. 2(6): the deadline is Monday 2 July 1984, the last day (Sunday 1 July) moving to the
-- next working day; with 2 July a public holiday, Tuesday 3 July 1984.
#guard applicationDeadline [] == ⟨1984, 7, 2⟩
#guard applicationDeadline [⟨1984, 7, 2⟩] == ⟨1984, 7, 3⟩

-- Art. 2(4), as in C-300/84: an invalidity benefit refused for lack of prior residence,
-- applied for on 2 July 1984, is awarded from 1 July 1982 without forfeiture.
def refused (lodged : Date) : Request := { prior := .notAwarded, lodged := lodged }
#guard effect [] (refused ⟨1984, 7, 2⟩) == some ⟨⟨1982, 7, 1⟩, false⟩
-- One day later the application is late: effect from the date of the application, and
-- national rules on forfeiture and limitation may apply (Art. 2(7)).
#guard effect [] (refused ⟨1984, 7, 3⟩) == some ⟨⟨1984, 7, 3⟩, true⟩

-- Art. 2(4): where the earlier rights gave rise to a lump-sum payment, nothing is resumed.
#guard effect [] { prior := .suspended, lumpSum := true, lodged := ⟨1983, 1, 10⟩ } == none

-- Art. 2(5): a pension awarded in 1979 reviewed on application of 5 May 1983: effect from
-- 1 July 1982. A late review with a more favourable national rule going back to 1 January
-- 1986: effect from that date rather than from the application of 1 June 1987.
#guard effect [] { prior := .pensionProvided, lodged := ⟨1983, 5, 5⟩ } ==
  some ⟨⟨1982, 7, 1⟩, false⟩
def lateReview : Request :=
  { prior := .pensionProvided, lodged := ⟨1987, 6, 1⟩, nationalEarlier := some ⟨1986, 1, 1⟩ }
#guard effect [] lateReview == some ⟨⟨1986, 1, 1⟩, true⟩

/-! ## Art. 3 and Art. 96 of Regulation 1408/71 -/

-- A waiver of reimbursement under Art. 36(3) concluded on 1 March 1975.
def waiver1975 : Agreement := ⟨.art36, ⟨1975, 3, 1⟩⟩
-- One concluded on the day of entry into force is not "prior" to it.
def waiver1982 : Agreement := ⟨.art70, ⟨1982, 7, 1⟩⟩

-- Under Art. 3 the 1975 waiver does not reach the newly covered craftsman unless the Member
-- States decide otherwise; under Art. 96 it does, unless an objection was made in time.
#guard art3Excludes waiver1975 selfEmployedOnly false
#guard !art3Excludes waiver1975 selfEmployedOnly true
#guard !art96Excludes waiver1975 selfEmployedOnly none
#guard art96Excludes waiver1975 selfEmployedOnly (some ⟨1983, 9, 30⟩)
#guard !art96Excludes waiver1975 selfEmployedOnly (some ⟨1983, 10, 1⟩)
-- A person covered before keeps the waiver; the 1982 agreement is never excluded.
#guard !art3Excludes waiver1975 continuedInsurance false
#guard !art3Excludes waiver1982 selfEmployedOnly false

end EuLaw.Social.SelfEmployedExtensionTests
