import EuLawLean.Social.OldUnemploymentFamilyProcedure

/-!
# Tests: unemployment and family benefits procedure of Regulation (EEC) No 574/72 (Arts. 80 to 92)

Concrete cases checked at build time. Amounts are illustrative monthly amounts in euros, not
actual national figures; periods are in months. "The Regulation" is Regulation (EEC) No 1408/71.
-/

namespace EuLaw.Social.OldUnemploymentFamilyProcedureTests

open EuLaw.Time EuLaw.Social EuLaw.Social.SocialSecurity
open EuLaw.Social.OldUnemploymentFamilyProcedure

/-! ## Certified statements: receiver, issuer, fallback -/

-- Art. 80: the statement of periods goes to the competent institution, comes from the State of
-- the last legislation, and the competent institution obtains it if the person does not bring it.
#guard receiver .art80 == .competent
#guard issuer .art80 == .lastLegislation
#guard fallback .art80 == .receiverObtains
-- Art. 83: the statement for a job search abroad is issued by the competent institution and goes
-- to the institution of the place gone to, which obtains it itself if it is missing.
#guard issuer .art83 == .competent
#guard receiver .art83 == .placeGoneTo
#guard fallback .art83 == .receiverObtains
-- Arts. 82 and 86(2): the statements on the family come from the State where the family lives;
-- the text says nothing of a missing statement.
#guard issuer .art82 == .familyResidence && issuer .art86 == .familyResidence
#guard fallback .art82 == .silent && fallback .art86 == .silent
-- Art. 84(2): the statement of no entitlement under Art. 69 goes to the institution of residence.
#guard receiver .art84 == .residence && fallback .art84 == .silent
-- Art. 85(2): the sickness institution can forward a copy of the statement of Art. 16(1); then
-- the competent institution need not ask the family benefits institution.
#guard source85 true == .sicknessCopy
#guard source85 false == .issuer

/-! ## Statement of periods (Art. 80 with Art. 84(1)) -/

-- A frontier worker living in Belgium and working in France becomes wholly unemployed
-- (Art. 71(1)(a)(ii)): the Belgian institution receives the statement of periods (Art. 84(1)).
def frontier : OldUnemploymentBenefits.Unemployed71 :=
  { residence := .BE, competent := .FR, kind := .wholly, frontierWorker := true }
#guard receiver80 frontier == .BE
-- Partially unemployed, the same worker stays with the French institution (Art. 71(1)(a)(i)).
#guard receiver80 { frontier with kind := .partially } == .FR
-- An Italian living in Italy, posted for years in Germany (not a frontier worker), wholly
-- unemployed: available in Italy (Art. 71(1)(b)(ii)) the Italian institution receives the
-- statement; available in Germany (Art. 71(1)(b)(i)) the German one.
def worker : OldUnemploymentBenefits.Unemployed71 :=
  { residence := .IT, competent := .DE, kind := .wholly, frontierWorker := false }
#guard receiver80 worker == .IT
#guard receiver80 { worker with availableIn := .competentState } == .DE

-- A claim in France, qualifying period 12 months; career, most recent first: 4 months in France,
-- 6 in Germany, 10 in Poland, 8 in Spain, all as an employed person.
def period (s : MemberState) (m : Nat) : OldUnemploymentBenefits.Period67 :=
  { spell := { state := s, kind := .insurance, months := m } }
def claimFR : OldUnemploymentBenefits.Claim67 :=
  { claimedIn := .FR, career := [period .FR 4, period .DE 6, period .PL 10, period .ES 8],
    required := .insurance, qualifyingMonths := 12 }
-- Art. 80(1) and (3): 8 months are missing; the German statement (6 months) and the Polish one
-- are needed, not the Spanish one.
#guard needed80 claimFR false == [.DE, .PL]
-- Art. 54(1) of 987/2009 with Art. 12(1): the French institution contacts all three.
#guard UnemploymentFamilyProcedure.institutionsToContact .FR [.FR, .DE, .PL, .ES] ==
  [.DE, .PL, .ES]
-- Art. 67(4): where the duration of benefits depends on the periods, every statement helps.
#guard needed80 claimFR true == [.DE, .PL, .ES]
-- With a qualifying period of 4 months the French periods suffice: no statement.
#guard needed80 { claimFR with qualifyingMonths := 4 } false == []

/-! ## Statement on the last employment (Art. 81) -/

-- The Italian worker of Art. 71(1)(b)(ii) never worked in Italy: the Italian institution
-- calculates on the normal wage of an equivalent employment and needs the statement on the
-- nature and branch of his employment in Germany.
#guard needed81 worker 0
#guard OldUnemploymentBenefits.basis71 worker 6 [] 0 2100 == .normalWage 2100
-- Case 67/79 Fellinger: the Belgian institution calculates the benefits of the frontier worker on
-- his French wage; no normal wage, no statement.
#guard !needed81 frontier 0
-- Available in Germany after ten weeks of work there: the German wage, no statement.
#guard !needed81 { worker with availableIn := .competentState } 10

/-! ## Members of the family (Art. 82) -/

-- A worker insured in France; spouse in France, two children in Poland, for whom nobody else in
-- Poland receives unemployment benefits. Statement of the Polish institution issued on 1 March
-- 2008.
def family : List OldUnemploymentBenefits.Relative :=
  [{ residence := .FR }, { residence := .PL }, { residence := .PL }]
def polish : Statement82 := { dates := [⟨2008, 3, 1⟩], certifiesNotCounted := true }
#guard proved82 (some polish) ⟨2009, 3, 1⟩
-- Para. 2: valid for 12 months; lapsed on 2 March 2009 unless renewed.
#guard !proved82 (some polish) ⟨2009, 3, 2⟩
#guard proved82 (some { polish with dates := [⟨2009, 2, 20⟩, ⟨2008, 3, 1⟩] }) ⟨2009, 3, 2⟩
-- Para. 3: the Polish institution cannot certify; the worker adds a declaration.
#guard proved82 (some { polish with certifiesNotCounted := false, declaration := true })
  ⟨2008, 6, 1⟩
#guard !proved82 (some { polish with certifiesNotCounted := false }) ⟨2008, 6, 1⟩
-- While proved, three members count; once the statement lapses, only the spouse (assumption).
-- Art. 54(3) of 987/2009 has no statement: three members.
#guard counted82 .FR family (proved82 (some polish) ⟨2008, 6, 1⟩) == 3
#guard counted82 .FR family (proved82 (some polish) ⟨2009, 6, 1⟩) == 1
#guard UnemploymentFamilyProcedure.familyMembersCounted .FR [.FR, .PL, .PL] (fun _ => false) == 3
-- Para. 2: a third child born on 10 May 2008, notified on 1 July: counted from 10 May.
#guard countOn82 3 4 ⟨2008, 5, 10⟩ ⟨2008, 7, 1⟩ ⟨2008, 5, 20⟩ == 4
#guard countOn82 3 4 ⟨2008, 5, 10⟩ ⟨2008, 7, 1⟩ ⟨2008, 5, 9⟩ == 3

/-! ## Job search in another Member State (Art. 83) -/

-- The statement of Art. 83 has six items, the successor document five: the amount is extra.
#guard contents83.length == 6
#guard (UnemploymentFamilyProcedure.documentContents .current).length == 5

-- Case C-215/00 Rydergård: registered unemployed in Sweden from 25 September 1998, available two
-- weeks, then five days of parents' benefit, then two more weeks: four weeks in total. She
-- leaves for France on 27 October 1998 and registers there on 2 November.
def search : OldUnemploymentBenefits.JobSearch69 :=
  { search := { claimDate := ⟨1998, 9, 25⟩, weeksAvailable := 4, ceased := ⟨1998, 10, 27⟩,
                registered := ⟨1998, 11, 2⟩, remainingMonths := 10 } }
#guard certifies83 search
-- Registered within seven days: paid by the French institution from 27 October, whether or not
-- she applied for the statement before leaving.
#guard coveredFrom83 search false == some ⟨1998, 10, 27⟩
-- The successor module reads Art. 55(1) of 987/2009 as a condition: not covered without the
-- prior information.
#guard UnemploymentFamilyProcedure.coveredFrom (toDeparture search false) == none
#guard UnemploymentFamilyProcedure.coveredFrom (toDeparture search true) == some ⟨1998, 10, 27⟩
-- Three weeks only, without authorisation: no statement.
#guard !certifies83 { search with search := { search.search with weeksAvailable := 3 } }
-- Art. 69(3): a second departure before new employment: no statement.
#guard !certifies83 { search with alreadyInvoked := true }

-- Art. 83(3): 900 certified. A suspension: payment stops until the Swedish institution replies.
#guard paid83 900 .none none == 900
#guard paid83 900 .suspendOrWithdraw none == 0
#guard paid83 900 .suspendOrWithdraw (some 0) == 0
-- A reduction: 600 paid pending the reply, then the 650 the competent institution indicates.
#guard paid83 900 (.reduce 600) none == 600
#guard paid83 900 (.reduce 600) (some 650) == 650
-- The French institution pays; Sweden bears the cost (Art. 70 of the Regulation).
def stay : OldUnemploymentBenefits.Stay70 := { competent := .SE, goneTo := .FR }
#guard payer83 stay == .FR && OldUnemploymentBenefits.bearer70 stay == .SE

/-! ## Unemployed persons who resided in another Member State (Art. 84) -/

-- Art. 84(2): the Italian worker of Art. 71(1)(b)(ii) brings the German statement of no
-- entitlement under Art. 69; the frontier worker does not.
#guard needed84 worker
#guard !needed84 frontier
-- Case C-102/91 Knoch: the worker was entitled to German benefits and could have gone to Italy
-- under Art. 69 for three months. `OldUnemploymentBenefits.suspended71` suspends the Italian
-- benefits for three months; under Knoch, point 6, if he did not actually receive German benefits
-- under Art. 69, nothing is suspended.
def entitledInDE : OldUnemploymentBenefits.Unemployed71 := { worker with paidByCompetent := true }
def toItaly : OldUnemploymentBenefits.JobSearch69 :=
  { search := { claimDate := ⟨2005, 1, 3⟩, weeksAvailable := 5, ceased := ⟨2005, 2, 7⟩,
                registered := ⟨2005, 2, 9⟩, remainingMonths := 12 } }
#guard OldUnemploymentBenefits.suspended71 entitledInDE toItaly == 3
#guard suspended84 entitledInDE 0 == 0
-- He received two months of German benefits in Italy: two months suspended, and (points 4 and 7)
-- deducted from a 12-month Italian entitlement.
#guard suspended84 entitledInDE 2 == 2
#guard residenceMonths84 entitledInDE 12 2 == 10
-- Art. 84(3): a claim in Italy by that worker: the Italian institution asks the German one.
#guard asks84 worker true
-- Who brings the information on Art. 69: the person (574/72), the institutions (earlier
-- Art. 56(3) of 987/2009), nobody (new text).
#guard art69Information none == some .person
#guard art69Information (some .current) == some .institutions
#guard art69Information (some .reformed) == none

/-! ## Family benefits: statement of periods and claims (Arts. 85, 86 and 88) -/

-- Art. 85: 6 months in the competent State, 12 required: the statement of the foreign periods is
-- needed, and 6 months of them count (Art. 72).
#guard needed85 12 { own := 6, foreignWork := 10 }
#guard OldFamilyBenefits.foreignTaken72 12 { own := 6, foreignWork := 10 } == 6
#guard !needed85 12 { own := 12, foreignWork := 10 }
-- Arts. 85 and 76a: a student invokes Art. 85 but has no claim rule in Art. 86.
#guard applies85 .student && claimRule .student == none
-- Arts. 86 and 88: the employed person claims under Art. 86, the unemployed person under Art. 88;
-- the text names no rule for an active self-employed person.
#guard claimRule .employed == some .art86
#guard claimRule .unemployed == some .art88
#guard claimRule .selfEmployed == none

-- Art. 86(2): a worker in Germany, children in Poland; the conditions of German law are met.
def allMet : FamilyBenefits.Conditions := fun _ _ => true
-- Certificate issued on 10 January 2008: paid in June 2008, not in February 2009 without
-- renewal (assumption); Art. 67 of 883/2004 has no certificate.
#guard paid86 allMet (.subjectTo .DE) .PL (valid86 [⟨2008, 1, 10⟩] ⟨2008, 6, 1⟩)
#guard !paid86 allMet (.subjectTo .DE) .PL (valid86 [⟨2008, 1, 10⟩] ⟨2009, 2, 1⟩)
#guard FamilyBenefits.entitledArt67 allMet .DE .PL
-- Children in Germany: no certificate needed.
#guard paid86 allMet (.subjectTo .DE) .DE false
-- Art. 86(5) and Art. 92: a transfer of stay is reported only under Art. 86(5); an activity in
-- another State only under Art. 92.
#guard reportable86 .stay && !reportable92 .stay
#guard !reportable86 .activityElsewhere && reportable92 .activityElsewhere
-- Art. 86(5), fourth indent, with Art. 76: the mother takes up work in France, where the children
-- live and French benefits of 130 are applied for; the German institution then pays only the
-- excess over 130 of its 250.
def overlap : OldFamilyBenefits.Overlap76 :=
  { residence := .FR, residenceAmount := 130, byOccupation := true, appliedThere := true,
    competent := .DE, competentAmount := 250 }
#guard paidAfterReport86 overlap == some 120
-- A right in France not based on an occupation: Art. 10 of 574/72 governs (not modelled here).
#guard paidAfterReport86 { overlap with byOccupation := false } == none

/-! ## Children of pensioners and orphans (Arts. 90 to 92) -/

-- Art. 90(2): a pensioner living in Spain, competent institution in Germany. The claim lodged in
-- Spain on 3 March 2008 is forwarded to Germany and keeps that date; lodged in Italy, Art. 90
-- does not route it.
def claim90 : Claim90 :=
  { residence := .ES, competent := .DE, submittedTo := .ES, date := ⟨2008, 3, 3⟩ }
#guard examining90 claim90 == some .DE
#guard forwarded90 claim90
#guard claimDate90 claim90 (some ⟨2008, 4, 20⟩) == ⟨2008, 3, 3⟩
#guard examining90 { claim90 with submittedTo := .IT } == none
-- A pensioner living in Germany submits the claim in Germany: no forwarding.
#guard !forwarded90 { claim90 with residence := .DE, submittedTo := .DE }

-- Art. 90(3): the deceased worked 100 months in France, 200 in Germany, 150 in Italy; no right in
-- Germany; the orphan lives in Spain. The claim goes to Germany, then Italy, then France; Italy
-- grants. Art. 61 of 987/2009 gives the same order and the same State.
def careers : List OldFamilyBenefits.PastLegislation :=
  [{ state := .FR, months := 100, rightAcquired := true },
   { state := .DE, months := 200, rightAcquired := false },
   { state := .IT, months := 150, rightAcquired := true }]
#guard forwardingOrder90 careers == [.DE, .IT, .FR]
#guard reached90 .ES careers == some .IT
#guard (UnemploymentFamilyProcedure.forwardingOrder (careers.map toOrphanLegislation)).map
  (·.state) == [.DE, .IT, .FR]
#guard UnemploymentFamilyProcedure.orphanBenefitState .FR false
  (careers.map toOrphanLegislation) == some .IT
-- Equal periods of 120 months in Belgium and the Netherlands, last legislation Dutch, orphan in
-- Luxembourg: Art. 79(2) sends the claim to the Netherlands first, which grants; Art. 61 of
-- 987/2009 keeps the order of the list (Belgium first, which grants).
def tie : List OldFamilyBenefits.PastLegislation :=
  [{ state := .BE, months := 120, rightAcquired := true },
   { state := .NL, months := 120, rightAcquired := true, lastSubject := true }]
#guard forwardingOrder90 tie == [.NL, .BE]
#guard reached90 .LU tie == some .NL
#guard UnemploymentFamilyProcedure.orphanBenefitState .LU false (tie.map toOrphanLegislation) ==
  some .BE
-- Case C-471/99 Martínez Domínguez: a pensioner living in Spain, no longer entitled there; the
-- German right rests on aggregation. The claim reaches Germany, which need not grant; the text
-- alone would have designated Germany.
def spanish : List OldFamilyBenefits.PastLegislation :=
  [{ state := .ES, months := 300, rightAcquired := false },
   { state := .DE, months := 120, rightAcquired := true }]
#guard forwardingOrder90 spanish == [.ES, .DE]
#guard reached90 .ES spanish == none
#guard OldFamilyBenefits.designateText .ES spanish == some .DE
-- With a German right acquired under German legislation alone, Germany grants.
#guard reached90 .ES [{ state := .ES, months := 300, rightAcquired := false },
  { state := .DE, months := 120, rightAcquired := true, solelyNational := true }] == some .DE

-- Art. 91(1) with Art. 53(1): paid directly, the German institution notifies the institution of
-- residence; through a paying body, the schedule reaches it 20 days before the due date.
#guard payment91 .direct
#guard OldPensionProcedure.scheduleInTime54 ⟨2008, 7, 1⟩ ⟨2008, 6, 10⟩
#guard !OldPensionProcedure.scheduleInTime54 ⟨2008, 7, 1⟩ ⟨2008, 6, 15⟩

-- Art. 92 with Art. 79(3): benefits of 200 for a pensioner's child; the mother reports that she
-- works in Belgium. Without an acquired Belgian right (Rossi, point 1), 200 stay due; with a
-- Belgian right of 150, the German institution pays 50; with a Belgian right of 250, nothing.
#guard paidAfterReport92 200 false 150 == 200
#guard paidAfterReport92 200 true 150 == 50
#guard paidAfterReport92 200 true 250 == 0

end EuLaw.Social.OldUnemploymentFamilyProcedureTests
