import EuLawLean.Health.MedicinePricingProcedure

/-!
# Tests: Transparency Directive 89/105/EEC, scope, profit controls, lists, committee

Illustrative cases; products, figures and dates are invented, not taken from a national system.
-/

namespace EuLaw.Health.MedicinePricingProcedure.Tests

open EuLaw.Time EuLaw.Health.MedicinePricing EuLaw.Health.MedicinePricingProcedure
open EuLaw.Institutions (MemberState allStates)

-- Art. 1(2): a tablet presented for treating hypertension in humans (first limb)
def tablet : Product := ⟨true, false, true⟩
-- a diagnostic agent administered to humans, not presented as a treatment (second limb)
def diagnostic : Product := ⟨false, true, true⟩
-- a wormer for dogs only
def wormer : Product := ⟨true, true, false⟩
-- a food supplement that meets neither limb
def supplement : Product := ⟨false, false, true⟩
#guard forHumanUse tablet && forHumanUse diagnostic
#guard !forHumanUse wormer && !forHumanUse supplement

-- Art. 1(1): a ministerial price order on the tablet is governed, whatever its form
#guard governed ⟨.administrativeAction, tablet, true, false⟩
#guard governed ⟨.law, diagnostic, false, true⟩
-- the same order on the dog wormer or on the supplement is not
#guard !governed ⟨.administrativeAction, wormer, true, false⟩
#guard !governed ⟨.regulation, supplement, true, true⟩

-- C-424/99: a register whose listed products are reimbursed automatically, unlisted ones only with
-- the authorisation of a supervising doctor, is a positive list
def register : ReimbursementList := ⟨true, true, false⟩
#guard isPositiveList register
-- C-229/00: a list of categories qualifying for a higher rate of cover is one too
#guard isPositiveList ⟨false, false, true⟩
-- a purely informative list with no effect on cover is not
#guard !isPositiveList ⟨false, true, false⟩
#guard governed (listMeasure .regulation tablet register)

-- C-424/99: a refusal to include, with an appeal to an expert board only, fails Art. 6(2)
#guard !remediesSatisfied .nonInclusion true [.expertBody]
-- with an action before an administrative court as well, it complies
#guard remediesSatisfied .nonInclusion true [.expertBody, .judicial]
-- not informing the applicant of the court action fails as well
#guard !remediesSatisfied .nonInclusion false [.judicial]
-- Art. 6(6): a category exclusion carries no remedies duty
#guard remediesSatisfied .categoryExclusion false []

-- Art. 5: return on capital, target range 17 % to 21 %, up to 40 % retained above target,
-- published on 1 March 2026 and communicated to the Commission
def pub2026 : ProfitPublication :=
  ⟨⟨2026, 3, 1⟩, some .returnOnCapital, some (1700, 2100), true, some 4000, true⟩
#guard pub2026.complete
-- a range written the wrong way round, or a publication not communicated, is not complete
#guard !({ pub2026 with targetRange := some (2100, 1700) }).complete
#guard !({ pub2026 with communicated := false }).complete
-- up to date on 1 March 2027, not on 2 March 2027
#guard art5UpToDate [pub2026] [] ⟨2027, 3, 1⟩
#guard !art5UpToDate [pub2026] [] ⟨2027, 3, 2⟩
-- the target range is changed on 1 September 2026: out of date until a new publication
#guard !art5UpToDate [pub2026] [⟨2026, 9, 1⟩] ⟨2026, 9, 15⟩
#guard art5UpToDate [pub2026, { pub2026 with published := ⟨2026, 9, 1⟩ }] [⟨2026, 9, 1⟩]
  ⟨2026, 9, 15⟩
-- a change announced for 1 October 2026 does not yet matter on 15 September
#guard art5UpToDate [pub2026] [⟨2026, 10, 1⟩] ⟨2026, 9, 15⟩
-- no profit control: no duty
#guard art5Satisfied false [] [] ⟨2027, 1, 1⟩
#guard !art5Satisfied true [] [] ⟨2027, 1, 1⟩

-- Art. 5, last paragraph: price application received Monday 4 January 2027, no decision
def app : File := { received := ⟨2027, 1, 4⟩ }
-- a separate price control of an excluded product: tacit marketing on 6 April 2027 (Art. 2(1))
#guard tacitPrice true .separatePriceControl [] app none ⟨2027, 4, 6⟩ = .marketAtProposedPrice
-- a price fixed by the profit scheme: no tacit entitlement
#guard tacitPrice true .fixedByProfitScheme [] app none ⟨2027, 4, 6⟩ = .noTacitEffect
-- without profit control, Art. 2 applies in full
#guard tacitPrice false .fixedByProfitScheme [] app none ⟨2027, 4, 6⟩ = .marketAtProposedPrice

-- Arts. 2 to 8: a State with price approval, a positive list, therapeutic classes and no
-- negative list
def regimeA : Regime := ⟨true, true, false, false, true, false, false, true, false, true⟩
#guard regimeA.communications = [.inclusionCriteria, .therapeuticClassification, .nationalRules]
#guard regimeA.publications = [.pricesFixed, .increasesGranted, .positiveList]
#guard !regimeA.art7Applies
-- a State with a negative list for individual products and for categories, profit control and
-- transfer-price criteria (Art. 8(2))
def regimeB : Regime := ⟨false, false, false, true, false, true, true, false, true, true⟩
#guard regimeB.art7Applies
#guard regimeB.communications = [.exclusionCriteria, .transferPricing, .nationalRules]
#guard regimeB.coverageDecisions = [.negativeCategory, .negativeIndividual]
#guard regimeB.publications = [.negativeList]
-- a State relying on free competition: no periodic publication at all
def regimeFree : Regime := ⟨false, false, false, false, false, false, false, false, false, true⟩
#guard regimeFree.publications = []
#guard regimeFree.communications = [.nationalRules]
-- Arts. 6(3), 8(1) and 11(2): regime A sent everything on 20 December 1989
#guard regimeA.communicationsInTime fun _ => some ⟨1989, 12, 20⟩
-- the classification criteria sent on 31 December 1989 are late (strictly before that date)
#guard !regimeA.communicationsInTime fun c =>
  if c == .therapeuticClassification then some ⟨1989, 12, 31⟩ else some ⟨1989, 12, 20⟩
-- regime A never sent transfer-price criteria and did not have to
#guard regimeA.communicationsInTime fun c =>
  if c == .transferPricing then none else some ⟨1989, 12, 20⟩

-- Arts. 6(4) and 7(4): lists published on 15 December 1990, then every 15 December
def yearly : List Date := [⟨1990, 12, 15⟩, ⟨1991, 12, 15⟩, ⟨1992, 12, 15⟩]
#guard listKept .positiveList yearly ⟨1993, 6, 1⟩
-- yearly is not enough for a negative list (Art. 7(4): every six months)
#guard !listKept .negativeList yearly ⟨1993, 6, 1⟩
def halfYearly : List Date := [⟨1990, 12, 15⟩, ⟨1991, 6, 15⟩, ⟨1991, 12, 15⟩]
#guard listKept .negativeList halfYearly ⟨1992, 6, 15⟩
#guard !listKept .negativeList halfYearly ⟨1992, 6, 16⟩
-- a first list on 2 January 1991 is late (due within one year of 31 December 1989)
#guard !listKept .positiveList [⟨1991, 1, 2⟩] ⟨1991, 6, 1⟩

-- Art. 9: proposal due on 31 December 1991; Council within a year of the submission
#guard proposalDue = ⟨1991, 12, 31⟩
#guard councilDue ⟨1991, 6, 30⟩ = ⟨1992, 6, 30⟩
#guard art9Kept (some ⟨1991, 6, 30⟩) (some ⟨1992, 6, 1⟩)
#guard !art9Kept (some ⟨1991, 6, 30⟩) (some ⟨1992, 7, 1⟩)
#guard !art9Kept (some ⟨1992, 1, 15⟩) (some ⟨1992, 6, 1⟩)

-- Art. 10: a Committee with one representative and one deputy for each of the 27 Member States
def committee : Committee := ⟨true, allStates, allStates, .commission, true⟩
#guard committee.valid allStates
#guard committee.mayParticipate (.deputy .malta)
-- France with two representatives, or a national chair, is not a valid composition
#guard !({ committee with representatives := .france :: allStates }).valid allStates
#guard !({ committee with chair := .representative .germany }).valid allStates
-- rules of procedure imposed from outside
#guard !({ committee with ownRules := false }).valid allStates
-- Art. 10(2): a question raised at the request of Belgium is examined; one from a company is not
#guard examinable (.memberState .belgium) true
#guard examinable .commission true
#guard !examinable .other true
-- a question unrelated to the application of the Directive is not examined
#guard !examinable .commission false

-- Art. 11(1): measures in force on 1 December 1989, Commission informed on 5 December
#guard art11_1Kept ⟨some ⟨1989, 12, 1⟩, some ⟨1989, 12, 5⟩, true, some ⟨1989, 11, 30⟩, true⟩
#guard art11_2Kept ⟨some ⟨1989, 12, 1⟩, some ⟨1989, 12, 5⟩, true, some ⟨1989, 11, 30⟩, true⟩
-- in force on 2 January 1990: late
#guard !art11_1Kept ⟨some ⟨1990, 1, 2⟩, some ⟨1990, 1, 3⟩, true, some ⟨1989, 11, 30⟩, true⟩
-- an amendment communicated only months later breaks Art. 11(2), second sentence
#guard !art11_2Kept ⟨some ⟨1989, 12, 1⟩, some ⟨1989, 12, 5⟩, true, some ⟨1989, 11, 30⟩, false⟩

end EuLaw.Health.MedicinePricingProcedure.Tests
