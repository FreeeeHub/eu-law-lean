import EuLawLean.Statistics.StatisticalUnits

/-!
# Tests: Regulation (EEC) No 696/93 (statistical units of the production system)

Dates of Arts. 3, 4 and 9, the list and synoptic table of the Annex, classification of a
multi-activity enterprise, institutional units, enterprise groups, ancillary activities and
their costs, local units and local KAUs.
-/

namespace EuLaw.Statistics.StatisticalUnits.Tests

open EuLaw.Time EuLaw.Institutions.OfficialJournal EuLaw.Statistics.StatisticalUnits

/-! ## Arts. 3, 4, 5 and 9 -/

-- Art. 9: published 30 March 1993, in force 19 April 1993.
#guard entryIntoForce published none == ⟨1993, 4, 19⟩

-- Arts. 3 and 4(1): statistics on December 1993, mid-1995, mid-1996.
#guard regime ⟨1993, 12, 31⟩ none false == .beforeApplication
#guard regime ⟨1994, 1, 1⟩ none false == .transitional
#guard regime ⟨1995, 12, 31⟩ none false == .transitional
#guard regime ⟨1996, 1, 1⟩ none false == .annexUnits

-- Art. 4(2): a lawful extension to 31 December 1997.
def ext1997 : Extension := ⟨true, true, true, ⟨1997, 12, 31⟩⟩
#guard ext1997.lawful
#guard regime ⟨1997, 6, 30⟩ (some ext1997) false == .transitional
#guard regime ⟨1998, 1, 1⟩ (some ext1997) false == .annexUnits

-- Art. 4(2): an extension beyond 1997, or without substantiated reasons, is ignored.
def ext1998 : Extension := ⟨true, true, true, ⟨1998, 6, 30⟩⟩
def extWeak : Extension := ⟨true, true, false, ⟨1996, 12, 31⟩⟩
#guard !ext1998.lawful
#guard regime ⟨1996, 6, 30⟩ (some ext1998) false == .annexUnits
#guard regime ⟨1996, 6, 30⟩ (some extWeak) false == .annexUnits
#guard transitionEnd (some ext1998) == transitionalEnd

-- Art. 5: authorisation of other units for 2026 data.
#guard regime ⟨2026, 12, 31⟩ none true == .authorisedOther
#guard mayUseOtherUnits ⟨2026, 12, 31⟩ none true
#guard !mayUseOtherUnits ⟨2026, 12, 31⟩ none false

-- Arts. 5 to 7: procedures and period.
#guard art5Procedure == .management
#guard art6Procedure == .regulatoryWithScrutiny
#guard managementPeriodMonths == 3

/-! ## Annex Section I and IV C -/

#guard StatUnit.all.length == 8
#guard StatUnit.kau.letter == 'D'
#guard StatUnit.localUhp.letter == 'H'
#guard StatUnit.enterpriseGroup.activities == none
#guard StatUnit.localUnit.activities == some .oneOrMore
#guard StatUnit.localUnit.locations == some .single
#guard StatUnit.kau.locations == some .oneOrMore
#guard StatUnit.localKau.parents == [.kau, .localUnit]
#guard StatUnit.uhp.analytical
#guard !StatUnit.enterprise.analytical
#guard !Concept.legalUnit.isStatisticalUnit
#guard (Concept.unit .enterprise).isStatisticalUnit

/-! ## Annex Section II B -/

#guard ListedState.DE.localLevel == "Gemeinde"
#guard ListedState.PT.localLevel == "concelho"
#guard ListedState.SE.localLevel == "primärkommun"

/-! ## Annex Section II A and III A: legal units and the enterprise -/

#guard (Person.legalPerson true).isLegalUnit
#guard !(Person.naturalPerson false).isLegalUnit

-- A manufacturing company (1) and a shell company (2) holding its premises for tax reasons.
def opco : LegalUnit := ⟨1, .legalPerson true, true, none, false⟩
def propco : LegalUnit := ⟨2, .legalPerson true, false, some 1, true⟩
-- A service company working only for 1 but with its own economic rationale stays separate.
def servco : LegalUnit := ⟨3, .legalPerson true, true, some 1, false⟩
#guard sameEnterprise opco propco
#guard !sameEnterprise opco servco

/-! ## Annex Section II C: classification -/

-- Two manufacturing classes (25 each), retail (40), and a large ancillary transport unit.
def steel : Activity := ⟨'C', 2410, 25, false⟩
def tubes : Activity := ⟨'C', 2420, 25, false⟩
def retail : Activity := ⟨'G', 4711, 40, false⟩
def transport : Activity := ⟨'H', 4941, 100, true⟩
def mixed : List Activity := [steel, tubes, retail, transport]

-- No activity over 50 %: section C (50) beats G (40), then group 241 on a tie with 242.
#guard majorityOf (ranked mixed) == none
#guard classify mixed == some 2410
-- Counterexample: the largest single activity (retail, 40) is not the class obtained.
#guard classify mixed != some 4711
-- If transport were not ancillary it would exceed 50 % and decide the class.
#guard classify [steel, tubes, retail, { transport with ancillary := false }] == some 4941

-- A bakery with 60 % of value added in bread: the majority decides.
def bread : Activity := ⟨'C', 1071, 60, false⟩
def shop : Activity := ⟨'G', 4724, 40, false⟩
#guard classify [bread, shop] == some 1071
-- Exactly 50 % is not a majority: the staged rule applies (C 50 beats G 50 on a tie: first).
#guard majorityOf [⟨'C', 1071, 50, false⟩, ⟨'G', 4724, 50, false⟩] == none
#guard classify [⟨'G', 4724, 50, false⟩, ⟨'C', 1071, 50, false⟩] == some 4724

-- A meat processor: section C (75), division 10 (45) over 25 (30), group 101, class 1011.
def meatMix : List Activity :=
  [⟨'C', 1011, 20, false⟩, ⟨'C', 1012, 15, false⟩, ⟨'C', 1013, 10, false⟩,
   ⟨'C', 2511, 30, false⟩, ⟨'G', 4711, 25, false⟩]
#guard classify meatMix == some 1011

-- Annex Section III E: three UHPs for the mixed unit, none for the ancillary transport.
#guard (uhps 7 mixed).length == 3
#guard (uhps 7 mixed).all (fun u => u.institutionalUnit == 7)

/-! ## Annex Section III B: institutional units -/

def household : Entity := ⟨true, false, true, false, false⟩
def branchNoAccounts : Entity := ⟨false, false, false, false, false⟩
def dependentSubsidiary : Entity := ⟨false, true, false, false, false⟩
def groupSubsidiary : Entity := ⟨false, true, false, true, false⟩
def unlistedCompany : Entity := ⟨false, true, true, false, false⟩
#guard treatment household == .institutionalUnit
#guard treatment branchNoAccounts == .combinedWithIntegratingUnit
#guard treatment dependentSubsidiary == .combinedWithController
#guard treatment groupSubsidiary == .institutionalUnit
#guard treatment unlistedCompany == .institutionalUnit
#guard IUCategory.quasiCorporate.point == 'f'
#guard IUCategory.quasiCorporate.autonomyByConvention
#guard !IUCategory.household.completeAccounts

/-! ## Annex Section III C: enterprise groups -/

#guard accountingGroupPresumed 2000 0
#guard accountingGroupPresumed 0 2500
#guard !accountingGroupPresumed 1999 1999
#guard GroupAdjustment.all.length == 4
#guard (ConsolidationStatus.mk false true).inGroup

def d0 : Date := ⟨2026, 1, 15⟩
-- 1 is the group head; 2 is controlled by 1, 3 by 2; 4 by 1 for six months only; 5 is a
-- minority holding of 1.
def links : Nat → Option ControlLink
  | 2 => some ⟨1, true, d0, none⟩
  | 3 => some ⟨2, true, d0, none⟩
  | 4 => some ⟨1, true, d0, some ⟨2026, 7, 15⟩⟩
  | 5 => some ⟨1, false, d0, none⟩
  | _ => none
#guard groupHead (controller links) 5 3 == 1
#guard groupHead (controller links) 5 1 == 1
#guard sameGroup (controller links) 5 2 3
#guard !sameGroup (controller links) 5 1 4
#guard !sameGroup (controller links) 5 1 5
-- A year: a link planned to end on 14 January 2027 is temporary, one ending on 15 January not.
#guard (ControlLink.mk 1 true d0 (some ⟨2027, 1, 14⟩)).temporary
#guard !(ControlLink.mk 1 true d0 (some ⟨2027, 1, 15⟩)).temporary

/-! ## Annex Section III D, F, G: KAU, local units, local KAUs -/

#guard separateKau false KauVariable.all
#guard !separateKau false [.production, .employment]
#guard !separateKau true KauVariable.all

-- Head office with nobody working there, a factory and a warehouse in the same commune.
def office : Site := ⟨1, 10, 75056, 0, true⟩
def factory : Site := ⟨1, 11, 59350, 120, false⟩
def warehouse : Site := ⟨1, 12, 59350, 8, false⟩
def emptyShed : Site := ⟨1, 13, 59350, 0, false⟩
#guard office.isLocalUnit
#guard !emptyShed.isLocalUnit
#guard !factory.sameLocalUnit warehouse
#guard factory.postalArea == warehouse.postalArea

def plant : Layout := ⟨[(11, 2410), (11, 2420), (12, 2420)]⟩
#guard plant.isKau 2420
#guard plant.isLocalKau 12 2420
#guard !plant.isLocalKau 12 2410
#guard !plant.isKau 4711

/-! ## Annex Section IV B: ancillary activities and their costs -/

-- Own-account transport: all four conditions.
def ownTransport : Candidate := ⟨true, true, true, true⟩
-- Own-account construction: gross fixed capital formation.
def ownConstruction : Candidate := ⟨true, true, true, false⟩
#guard isAncillary ownTransport none
#guard !isAncillary ownConstruction none
#guard !isAncillary ownTransport (some .researchAndDevelopment)
#guard Exclusion.fixedCapital.failedCondition == some 'd'
#guard Exclusion.energy.failedCondition == none
#guard excludedIsKau .energy true

#guard allocationKey true true == .knownProportions
#guard allocationKey false true == .netOutput
#guard allocationKey false false == .output

-- EUR 1 000 of head-office costs over two KAUs (amounts in cents).
def kauA : Beneficiary := ⟨0, 600000, 200000⟩
def kauB : Beneficiary := ⟨0, 300000, 250000⟩
#guard allocate .netOutput 100000 [kauA, kauB] == [88888, 11111]
#guard allocate .output 100000 [kauA, kauB] == [66666, 33333]

-- Art. 2: definitions for collecting data on the production system; not for other purposes.
#guard mustUseDefinitions true .publishing && !mustUseDefinitions true .other
#guard User.commission.bound
-- Art. 6: adapting the Annex definitions uses the regulatory procedure with scrutiny.
#guard art6Route .annexDefinitions true == some .regulatoryWithScrutiny
#guard art6Route .units false == none
-- Art. 8: "local unit" in the structural business statistics act keeps this meaning.
#guard interpretInOtherAct true "local unit" == some .localUnit
#guard interpretInOtherAct true "household" == none

end EuLaw.Statistics.StatisticalUnits.Tests
