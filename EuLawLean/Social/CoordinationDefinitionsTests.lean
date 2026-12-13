import EuLawLean.Social.CoordinationDefinitions

/-!
# Tests: definitions (Art. 1) and contract staff (Art. 15) of Regulation (EC) No 883/2004

Concrete cases checked at build time. How a national legislation treats an activity, a period,
a member of the family or a benefit is an input; the values below are illustrative and do not
describe any actual national legislation.
-/

namespace EuLaw.Social.CoordinationDefinitionsTests

open EuLaw.Time EuLaw.Social.SocialSecurity EuLaw.Social.SicknessBenefits
  EuLaw.Social.CoordinationDefinitions

/-! ## Art. 1(a) and (b): an activity in Austria -/

-- Austria treats the activity as self-employed, Germany would treat it as employed: it is
-- self-employed, because it exists in Austria.
def consultancy : Activity :=
  { state := .AT, treatedBy := fun m => if m == .AT then .selfEmployed else .employed }
#guard consultancy.kind == .selfEmployed

/-! ## Art. 1(c): insured person -/

-- An employee working only in Poland, resident in Germany: Polish legislation applies (Art.
-- 11(3)(a)). Satisfying only German conditions does not make the person an insured person.
def worker : Situation :=
  { date := ⟨2026, 12, 12⟩, residence := .DE,
    employments := [{ state := .PL, employerSeat := .PL, timeShare := 100, payShare := 100 }] }
#guard insuredPerson worker (· == .PL)
#guard !insuredPerson worker (· == .DE)

/-! ## Art. 1(e) and (f) -/

#guard ({ differentFromGeneral := true, civilServantsDirectlySubject := true } : Scheme)
  |>.specialForCivilServants
#guard !(({ differentFromGeneral := false, civilServantsDirectlySubject := true } : Scheme)
  |>.specialForCivilServants)

-- Works in Luxembourg, lives in France and goes home every evening: frontier worker.
#guard ({ activityState := .LU, residence := .FR, returnsPerWeek := 5 } : CrossBorderWorker)
  |>.frontier
-- Goes home once a week: still a frontier worker.
#guard ({ activityState := .LU, residence := .FR, returnsPerWeek := 1 } : CrossBorderWorker)
  |>.frontier
-- Goes home every second week (returnsPerWeek 0 as a rule): not a frontier worker.
#guard !(({ activityState := .LU, residence := .FR, returnsPerWeek := 0 } : CrossBorderWorker)
  |>.frontier)

/-! ## Art. 1(i): members of the family -/

-- Insured in Germany, the child lives in Poland. For sickness benefits in kind provided in
-- Poland, Polish legislation designates the members of the family, in both wordings; for a
-- German cash benefit, German legislation.
def childInKind : FamilyContext :=
  { providing := .DE, residence := .PL, chapter1InKind := some .sickness }
#guard familyLawState .current childInKind == .PL
#guard familyLawState .reformed childInKind == .PL
#guard familyLawState .current { childInKind with chapter1InKind := some .longTermCare } == .PL
#guard familyLawState .current { childInKind with chapter1InKind := none } == .DE

-- Art. 1(i)(3): a legislation requires the household; a student child living in another
-- Member State but mainly dependent on the insured person is a member of the family.
def student : FamilyCandidate :=
  { relation := .dependentAdultChild, designated := true, householdRequired := true,
    livesInHousehold := false, mainlyDependent := true }
#guard student.member
#guard !({ student with mainlyDependent := false } : FamilyCandidate).member
-- Art. 1(i)(2): a legislation without a distinction: spouse and minor children are members,
-- an independent adult child is not.
#guard ({ relation := .spouse, lawDistinguishes := false } : FamilyCandidate).member
#guard ({ relation := .minorChild, lawDistinguishes := false } : FamilyCandidate).member
#guard !({ relation := .independentAdultChild, lawDistinguishes := false } :
  FamilyCandidate).member

/-! ## Art. 1(l): legislation -/

-- A collective agreement made generally binding by a public decision: legislation only with
-- the declaration.
#guard isLegislation .declarationForBoth true (.contractual false true)
#guard !isLegislation .declarationForBoth false (.contractual false true)
-- A contractual scheme implementing a statutory insurance obligation, without declaration: the
-- two readings differ.
#guard !isLegislation .declarationForBoth false (.contractual true false)
#guard isLegislation .declarationForSecondOnly false (.contractual true false)
-- An occupational scheme set up by contract only: never legislation.
#guard !isLegislation .declarationForBoth true (.contractual false false)
#guard isLegislation .declarationForBoth false .statutory

/-! ## Art. 1(q) to (s): institutions -/

def employer : Institution := ⟨1, .IE⟩
def designatedBody : Institution := ⟨2, .IE⟩
def irishFund : Institution := ⟨3, .IE⟩
-- (iv): the employer is the competent institution; in default, the designated body.
#guard (CompetentBasis.employerScheme (some employer) designatedBody).institution == employer
#guard (CompetentBasis.employerScheme none designatedBody).institution == designatedBody
-- (s): the competent Member State is that of the competent institution.
#guard (CompetentBasis.insuredWith irishFund).competentState == .IE
-- (r): no institution competent in the place: the designated one.
#guard placeInstitution none designatedBody == designatedBody
#guard placeInstitution (some irishFund) designatedBody == irishFund

/-! ## Art. 1(t) to (v): periods -/

-- 24 months of employment in Spain that Spanish legislation recognises as insurance, 12 months
-- of military service that Italian legislation treats as equivalent to insurance, 6 months of
-- study in Finland that Finnish legislation does not count (Germany would): 36 months.
def spain : Period :=
  { state := .ES, months := 24, treatedBy := fun _ => { insurance := true, employment := true } }
def italy : Period :=
  { state := .IT, months := 12, treatedBy := fun _ => { insuranceEquivalent := true } }
def finland : Period :=
  { state := .FI, months := 6,
    treatedBy := fun m => if m == .DE then { insurance := true } else {} }
#guard insuranceMonths [spain, italy, finland] == 36
#guard italy.isInsurance
#guard !italy.isEmployment
#guard !finland.isInsurance
-- A period of residence needs the legislation's own recognition.
def denmark : Period := { state := .DK, months := 60, treatedBy := fun _ => { residence := true } }
#guard denmark.isResidence
#guard !denmark.isInsurance

/-! ## Art. 1(va) and (vb): long-term care -/

-- Home help for a person who, because of an impairment, needs considerable assistance with
-- daily living for an extended period, paid in cash to the family carer.
def homeCare : CareBenefit :=
  { careNeeds := true, extendedPeriod := true, autonomy := true, inKind := false,
    toCarer := true }
#guard homeCare.withinPointVb .reformed
-- The former text has no point (vb); long-term care benefits are then sickness benefits.
#guard !homeCare.withinPointVb .current
-- Care for three weeks after an operation: not long-term care.
#guard !({ homeCare with extendedPeriod := false } : CareBenefit).withinPointVb .reformed

-- Nursing home care in kind: a sickness benefit in kind until 1 November 2028, a long-term care
-- benefit in kind under point (ia) from 2 November 2028.
#guard inKindPoint (versionOn ⟨2028, 11, 1⟩) false .longTermCare true == .sicknessCare
#guard inKindPoint (versionOn ⟨2028, 11, 2⟩) false .longTermCare true == .longTermCare
-- Art. 87b(5): applied for on 1 October 2028 and examined in 2029: the former definitions.
#guard definitionsVersion .longTermCare ⟨2029, 3, 1⟩ ⟨2028, 10, 1⟩ == .current
#guard definitionsVersion .longTermCare ⟨2029, 3, 1⟩ ⟨2028, 12, 1⟩ == .reformed
-- Medical care after an accident at work: point (ii) in both versions.
#guard inKindPoint .current true .medicalCare false == .accidents
#guard inKindPoint .reformed true .medicalCare false == .accidents

/-! ## Art. 1(w), (y) and (z) -/

-- A refund of contributions on leaving a scheme is a pension; a funeral grant is a death grant.
#guard Payment.contributionRefund.pension
#guard Payment.oneOffOnDeath.deathGrant true
#guard !Payment.oneOffOnDeath.pension
-- An allowance meeting family expenses is a family benefit, unless listed in Annex I (for
-- example an advance of maintenance payments).
#guard ({ meetsFamilyExpenses := true } : FamilyBenefitCandidate).familyBenefit
#guard !({ meetsFamilyExpenses := true, annexI := true } : FamilyBenefitCandidate).familyBenefit

/-! ## Art. 15: a contract agent of a Union institution in Brussels -/

-- A French national, last insured in Germany, employed in Belgium from 1 March 2027, opts for
-- French legislation when the contract is concluded.
def agent : ContractStaff :=
  { employmentState := .BE, lastSubject := some .DE, nationalities := [.FR],
    entry := ⟨2027, 3, 1⟩, choices := [{ state := .FR }] }
#guard agent.option == some .FR
#guard agent.optionEffect == some ⟨2027, 3, 1⟩
-- A later choice of German legislation does not count: the right is exercised once only.
#guard ({ agent with choices := [{ state := .FR }, { state := .DE }] } : ContractStaff).option ==
  some .FR
-- Italy is none of the three States: no option.
#guard ({ agent with choices := [{ state := .IT }] } : ContractStaff).option == none
-- A choice made after the contract was concluded (Art. 17 of Regulation 987/2009): no option.
#guard ({ agent with choices := [{ state := .FR, atConclusion := false }] } :
  ContractStaff).option == none

-- With the option, French legislation for sickness, invalidity or old age; never for family
-- allowances, which stay with the staff scheme. Without an option, Art. 15 decides nothing.
#guard staffCover agent false == .opted .FR
#guard staffCover agent true == .staffScheme
#guard staffCover { agent with choices := [] } false == .notByArt15

end EuLaw.Social.CoordinationDefinitionsTests
