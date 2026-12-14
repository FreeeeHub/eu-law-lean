import EuLawLean.Statistics.Education

/-!
# Regulation (EC) No 452/2008 and its implementing measures: tests

Worked cases for `Education.lean`. Weekdays were checked against the calendar module.
-/

namespace EuLaw.Statistics.EducationTests

open EuLaw.Time EuLaw.Statistics.Education EuLaw.Institutions

/-! ## Domains before and after Regulation 2019/1700 -/

-- On 31 December 2020 the AES was still Domain 2; from 1 January 2021 "other statistics" is
-- Domain 2 and the AES is under the IESS framework.
#guard domainsOn ⟨2020, 12, 31⟩ == [.educationSystems, .adultLearning, .other]
#guard domainsOn ⟨2026, 12, 10⟩ == [.educationSystems, .other]
#guard domainNumber ⟨2020, 12, 31⟩ .adultLearning == 2
#guard domainNumber ⟨2026, 12, 10⟩ .adultLearning == 0
#guard domainNumber ⟨2020, 12, 31⟩ .other == 3 && domainNumber ⟨2026, 12, 10⟩ .other == 2
#guard Action.regularDelivery.domain == some .educationSystems
#guard qualityDimensions.length == 6
#guard domain1Subjects.length == 7
#guard !pilotStudyMandatory && !domain2NewSurvey

/-! ## Micro-data (Art. 5) and implementing measures (Art. 6, 7) -/

-- AES-type sample survey micro-data, pseudonymised: transmissible.
#guard MicroData.transmissible ⟨true, true, false⟩
-- Administrative register extracts are outside Art. 5.
#guard !MicroData.transmissible ⟨false, true, false⟩
-- Data with names attached: never.
#guard !MicroData.transmissible ⟨true, true, true⟩

#guard Measure.deadlines.procedure == .regulatoryWithScrutiny
#guard Measure.derogation.procedure == .regulatory
#guard regulatoryCouncilPeriodMonths == 3
-- A new UOE table on class sizes needing a new collection: cost-benefit analysis required.
#guard !Draft.adoptable ⟨.subjects, true, false, false⟩
#guard Draft.adoptable ⟨.subjects, true, true, false⟩
-- A derogation without objective grounds cannot be adopted.
#guard !Draft.adoptable ⟨.derogation, false, false, false⟩
#guard Draft.adoptable ⟨.derogation, false, false, true⟩

/-! ## Regulation 912/2013: the UOE calendar -/

-- School year 2024/2025 (t = 2024): enrolments due Wednesday 30 September 2026, graduates
-- and expenditure (financial year 2024) Monday 30 November 2026, quality report 31 January 2027.
#guard deadline .enrolments 2024 == ⟨2026, 9, 30⟩
#guard deadline .personnel 2024 == ⟨2026, 9, 30⟩
#guard deadline .graduates 2024 == ⟨2026, 11, 30⟩
#guard deadline .expenditure 2024 == ⟨2026, 11, 30⟩
#guard qualityReportDeadline 2024 == ⟨2027, 1, 31⟩
#guard templateDate 2024 == ⟨2026, 10, 31⟩
#guard Date.weekday ⟨2026, 9, 30⟩ == .wednesday
-- Graduates of 2024/2025 may also be reported for calendar year 2025.
#guard refPeriods .graduates 2024 == [.schoolYear 2024, .calendarYear 2025]
#guard refPeriods .expenditure 2024 == [.financialYear 2024]
-- First transmissions: September 2014 for 2012/2013 (Art. 3(1)), November 2014 for graduates
-- and the 2012 financial year (Art. 3(3), (6)), November 2017 for credit mobility (Art. 3(4)).
#guard deadline .enrolments firstIndexGeneral == ⟨2014, 9, 30⟩
#guard deadline .graduates firstIndexGeneral == ⟨2014, 11, 30⟩
#guard deadline .graduates firstIndexCreditMobility == ⟨2017, 11, 30⟩
-- First quality report: 2014 data collection year, due 31 January 2015.
#guard qualityReportDeadline firstIndexGeneral == ⟨2015, 1, 31⟩
-- On 10 December 2026, the data of index 2024 are all due, its quality report is not.
#guard allDataSets.all fun ds => decide (deadline ds 2024 < (⟨2026, 12, 10⟩ : Date))
#guard decide ((⟨2026, 12, 10⟩ : Date) < qualityReportDeadline 2024)
-- Country of origin: national definition in 2015, upper secondary diploma from 2016.
#guard originDefinition 2015 == .national && originDefinition 2016 == .upperSecondaryDiploma

/-! ## Annex I tables -/

#guard (requiredTables 2024).length == 23
#guard (requiredTables 2011).length == 0
#guard ((requiredTables 2024).filter (·.dataSet == .graduates)).length == 5
-- A four-month Erasmus+ stay counts in the mandatory tables; a two-month placement does not.
#guard creditMobilityMandatory 4 && !creditMobilityMandatory 2
-- Every required table of index 2024 is due by 30 November 2026.
#guard (requiredTables 2024).all fun tb => decide (tb.deadline 2024 ≤ (⟨2026, 11, 30⟩ : Date))
#guard nutsLevel .germany == 1 && nutsLevel .france == 2

/-! ## Decision 2013/472/EU -/

-- In mid-2019 Italy still had its two credit mobility derogations; Poland's had ended.
#guard (activeDerogations .italy ⟨2019, 6, 1⟩).length == 2
#guard (activeDerogations .poland ⟨2019, 6, 1⟩).length == 0
#guard (activeDerogations .spain ⟨2016, 12, 31⟩).length == 4
#guard (activeDerogations .spain ⟨2017, 1, 1⟩).length == 0
#guard (activeDerogations .germany ⟨2014, 1, 1⟩).length == 0

/-! ## The 2016 Adult Education Survey (spent) -/

-- Default: collection ends 31 March 2017, six months gives Saturday 30 September 2017, moved to
-- Monday 2 October 2017 (Reg. 1182/71 Art. 3(4)).
#guard aesMicroDataDeadline .germany == ⟨2017, 10, 2⟩
-- Belgium and Malta: nine months gives Sunday 31 December 2017, so the next working day; with
-- 1 January 2018 a public holiday, Tuesday 2 January 2018.
#guard aesMicroDataDeadline .belgium == ⟨2018, 1, 1⟩
#guard Reg1182_71.periodEndDate [⟨2018, 1, 1⟩] ⟨2017, 3, 31⟩ (.months 9) == ⟨2018, 1, 2⟩
-- Ireland collected in calendar 2017: Saturday 30 June 2018 moves to Monday 2 July 2018.
#guard aesMicroDataDeadline .ireland == ⟨2018, 7, 2⟩
-- Micro-data delivered Friday 29 September 2017: quality report by Friday 29 December 2017.
#guard aesQualityReportDeadline ⟨2017, 9, 29⟩ == ⟨2017, 12, 29⟩
-- Ages.
#guard aesAgeMandatory 25 && aesAgeMandatory 64 && !aesAgeMandatory 65
#guard aesAgeOptional 18 && aesAgeOptional 69 && !aesAgeOptional 70
-- Original Annex: effective sample cap 5 000; next waves would have been 2010, 2015, ...
#guard aesSampleAcceptable 5000 && !aesSampleAcceptable 5001
-- Every AES 2016 deadline had passed before 2019/1700 took over: the survey regime is spent.
#guard [Institutions.MemberState.germany, .belgium, .ireland, .france, .finland, .malta].all
  fun ms => decide (aesMicroDataDeadline ms < iessApplication)
-- Art. 23 of 2019/1700: a 2020 reference period keeps its 452/2008 obligations.
#guard obligationContinues ⟨2020, 1, 1⟩ && !obligationContinues ⟨2021, 1, 1⟩


-- Regulation 452/2008, Art. 2(d): a school lesson is education; a museum visit without
-- organised communication designed for learning is not.
#guard ({ organised := true, sustained := true, communication := true, designedToBringAboutLearning := true } : Activity).isEducation
#guard !({ organised := false, sustained := false, communication := true, designedToBringAboutLearning := false } : Activity).isEducation
-- Art. 2(e): an evening language course for employment reasons is lifelong learning.
#guard ({ learning := true, aimsToImproveKnowledgeSkillsCompetences := true, personal := false, civic := false, social := false, employmentRelated := true } : LearningActivity).isLifelongLearning
-- Art. 2(g): pseudonymised records are confidential data; named records are not.
#guard ({ individual := true, directIdentification := false, indirectIdentification := true } : StatRecord).isConfidential
#guard !({ individual := true, directIdentification := true, indirectIdentification := true } : StatRecord).isConfidential
-- Art. 1: only education and lifelong learning are within the framework.
#guard Field.education.inFramework && !Field.other.inFramework
-- Art. 8 of 452/2008 and Art. 6 of 912/2013.
#guard entryIntoForce452 == ⟨2008, 6, 24⟩
#guard entryIntoForce912 == ⟨2013, 10, 14⟩
-- Art. 5 of 912/2013: Regulation 88/2011 applied on 13 October 2013, not on 14 October.
#guard reg88_2011InForce ⟨2013, 10, 13⟩ && !reg88_2011InForce ⟨2013, 10, 14⟩
#guard reg912Domain == .educationSystems

end EuLaw.Statistics.EducationTests
