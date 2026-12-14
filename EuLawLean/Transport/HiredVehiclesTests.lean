import EuLawLean.Transport.HiredVehicles

/-!
# Checks for Directive 2006/1/EC as amended by Directive (EU) 2022/738

The running example is a French undertaking using a Belgian vehicle. Spain is a host
State. The policies are hypothetical choices under Art. 3(2), independent of national law.
-/

namespace EuLaw.Transport.HiredVehicles.Tests

open EuLaw.Time
open EuLaw.Time.Reg1182_71 (Period)

/-- Art. 1. A fixed-term paid hire of a combination for commercial road haulage. -/
private def hire : Hire :=
  ⟨.france, .combination, true, .hireOrReward, true, true,
    some ⟨⟨2026, 1, 1⟩, ⟨2026, 6, 30⟩⟩⟩

/-- Art. 2(1). The undertaking provides the driver. -/
private def trip : Use where
  hire := hire
  day := ⟨2026, 3, 3⟩
  state := some .belgium
  reg1071 := .met
  reg1072 := .met
  vehicleAloneWithoutDriver := true
  sameSupplierDrivingService := false
  sameSupplierAccompanyingService := false
  exclusiveThroughout := true
  drivenByUserPersonnel := true

-- Art. 1(a) and (b). Check goods purpose, payment, contract, term and actual use.
#guard trip.qualifies
#guard { hire with kind := .trailer }.inScope trip.day
#guard { hire with kind := .semiTrailer }.inScope trip.day
#guard { hire with kind := .motor }.inScope trip.day
#guard !{ hire with kind := .other }.inScope trip.day
#guard !{ hire with goodsOnly := false }.inScope trip.day
#guard !{ hire with carriage := .other }.inScope trip.day
#guard !{ hire with forPayment := false }.inScope trip.day
#guard !{ hire with suppliedUnderContract := false }.inScope trip.day
#guard !{ hire with term := none }.inScope trip.day
#guard !hire.inScope ⟨2026, 2, 29⟩
#guard hire.inScope ⟨2026, 6, 30⟩
#guard !hire.inScope ⟨2026, 7, 1⟩

-- Art. 2(1)(a) to (d). Isolate each reason why a use fails.
#guard !{ trip with state := none }.qualifies
#guard { trip with reg1071 := .inapplicable, reg1072 := .inapplicable }.qualifies
#guard !{ trip with reg1071 := .breached }.qualifies
#guard !{ trip with reg1072 := .breached }.qualifies
#guard !{ trip with vehicleAloneWithoutDriver := false }.qualifies
#guard !{ trip with sameSupplierDrivingService := true }.qualifies
#guard !{ trip with sameSupplierAccompanyingService := true }.qualifies
#guard !{ trip with exclusiveThroughout := false }.qualifies
#guard !{ trip with drivenByUserPersonnel := false }.qualifies

/-- Art. 2(2)(a) and (b). All shared particulars. -/
private def details : Extract := ⟨true, true, true, true⟩

/-- Art. 2(2). A certified digital hire extract and a recent paper pay slip. -/
private def docs : Evidence := ⟨.electronic (.extract details true), false, .paper (.paySlip true)⟩

#guard docs.sufficient
#guard !{ docs with hire := .paper (.extract details false) }.sufficient
#guard !{ docs with hire := .paper (.extract { details with certified := false } true) }.sufficient
#guard { docs with driver := .electronic .employmentContract }.sufficient
#guard { docs with driver := .paper (.extract details) }.sufficient
#guard !{ docs with driver := .paper (.extract { details with durationGiven := false }) }.sufficient
#guard !{ docs with driver := .electronic (.paySlip false) }.sufficient
#guard !{ docs with driver := .missing }.sufficient
#guard (Evidence.mk (.paper .contract) true .missing).sufficient
#guard !(Evidence.mk .missing true .missing).sufficient
#guard { docs with hire := .paper (.substitute ⟨true, true, true⟩) }.sufficient
#guard !{ docs with hire := .paper (.substitute ⟨false, true, true⟩) }.sufficient
#guard !{ docs with driver := .electronic (.substitute ⟨true, true, false⟩) }.sufficient
#guard !{ docs with driver := .paper (.substitute ⟨true, false, true⟩) }.sufficient

-- Art. 3(2)(c). With no domestic vehicles counted, the small-fleet proviso has real effect.
#guard ([1, 2, 3, 4].map (minimumHires 0)) == [0, 1, 1, 0]
#guard ([0, 1, 2, 3, 4, 5, 7, 8, 9, 100, 101].map (minimumHires · 110)) ==
  [0, 1, 1, 1, 1, 2, 2, 2, 3, 25, 26]

/-- Art. 3(2)(c). Four qualifying domestic vehicles at year-end and five at first use.
The Belgian vehicle and an ineligible home vehicle enter only the overall count. -/
private def fleet (d : Date) : List FleetVehicle :=
  [⟨true, some .belgium⟩, ⟨false, some .france⟩] ++
    List.replicate (if d == ⟨2025, 12, 31⟩ then 4 else 5) ⟨true, some .france⟩

/-- Art. 3(2). Local use and circulation begin a month after the hire starts. -/
private def history : History :=
  ⟨⟨2026, 2, 1⟩, ⟨2026, 2, 1⟩, ⟨2026, 2, 1⟩, 1, fleet⟩

/-- Art. 3(2)(c). A proposed national ceiling for the sample undertaking. -/
private def quota (census : Census) (n : Nat) : Policy :=
  { fleetLimit := some ⟨census, n⟩ }

#guard Census.priorYearEnd.date history.firstUse == ⟨2025, 12, 31⟩
#guard Census.firstUse.date history.firstUse == ⟨2026, 2, 1⟩
#guard domesticCount .france (fleet history.firstUse) == 5
#guard (quota .priorYearEnd 1).respectsMinima .france history
#guard !(quota .firstUse 1).respectsMinima .france history
#guard (quota .firstUse 2).respectsMinima .france history
#guard assess .france trip docs (quota .firstUse 1) history == .invalidPolicy
#guard assess .france trip docs (quota .priorYearEnd 1) history == .likeOwned
#guard assess .france trip docs (quota .firstUse 2) { history with foreignHires := 2 } == .likeOwned
#guard assess .france trip docs (quota .firstUse 2) { history with foreignHires := 3 } == .limited
#guard assess .france trip docs (quota .firstUse 2) { history with foreignHires := 0 } ==
  .invalidHistory
#guard assess .france trip docs (quota .firstUse 2) { history with firstUse := ⟨2026, 4, 1⟩ } ==
  .invalidHistory

/-- Art. 3(2)(c). Both vehicles of a small undertaking are registered abroad. -/
private def small : History :=
  { history with fleet := fun _ => [⟨true, some .belgium⟩, ⟨true, some .spain⟩] }

#guard assess .france trip docs (quota .firstUse 0) small == .invalidPolicy
#guard assess .france trip docs (quota .firstUse 1) small == .likeOwned

/-- Art. 3(2)(a). A period of consecutive months with a separate contract option. -/
private def months (n : Nat) (cap : Bool) : Policy :=
  { useMonths := some ⟨n, cap⟩ }

/-- Art. 3(2)(b). A period of circulation before domestic registration. -/
private def days (n : Nat) (cap : Bool) : Policy :=
  { registrationDays := some ⟨n, cap⟩ }

-- Art. 3(2)(a). 1 February to 1 April 2026 is 59 elapsed days. A 60-day rule would
-- incorrectly protect 2 April. The long contract matters only if separately limited.
#guard assess .france trip docs (months 1 false) history == .invalidPolicy
#guard assess .france trip docs (months 2 false) history == .likeOwned
#guard assess .france trip docs (months 2 true) history == .limited
#guard assess .france { trip with day := ⟨2026, 4, 1⟩ } docs (months 2 false) history == .likeOwned
#guard assess .france { trip with day := ⟨2026, 4, 2⟩ } docs (months 2 false) history == .limited
#guard assess .france { trip with day := ⟨2026, 4, 2⟩ } docs (months 3 false) history == .likeOwned
#guard assess .france trip docs (months 2 false)
  { history with annualStart := ⟨2025, 12, 31⟩ } == .invalidHistory

-- Art. 3(2)(b). On 3 March the vehicle has circulated for exactly 30 days.
#guard assess .france trip docs (days 29 false) history == .invalidPolicy
#guard assess .france trip docs (days 30 false) history == .likeOwned
#guard assess .france trip docs (days 30 true) history == .limited
#guard assess .france { trip with day := ⟨2026, 3, 4⟩ } docs (days 30 false) history == .limited
#guard assess .france { trip with day := ⟨2026, 3, 4⟩ } docs (days 31 false) history == .likeOwned

/-- Art. 3(2)(a) and (b). Vary the term independently of circulation. -/
private def withTerm (start last : Date) : Use :=
  { trip with hire := { hire with term := some ⟨start, last⟩ } }

-- Art. 3(2)(a) and (b). Both national options may apply. Each contract test has its own unit.
#guard assess .france (withTerm ⟨2026, 2, 1⟩ ⟨2026, 4, 1⟩) docs (months 2 true) history == .likeOwned
#guard assess .france (withTerm ⟨2026, 2, 1⟩ ⟨2026, 4, 2⟩) docs (months 2 true) history == .limited
#guard assess .france (withTerm ⟨2026, 2, 1⟩ ⟨2026, 3, 3⟩) docs (days 30 true) history == .likeOwned
#guard assess .france (withTerm ⟨2026, 2, 1⟩ ⟨2026, 3, 4⟩) docs (days 30 true) history == .limited
#guard assess .france (withTerm ⟨2026, 2, 1⟩ ⟨2026, 4, 1⟩) docs
  { months 2 true with registrationDays := some ⟨30, true⟩ } history == .limited
#guard assess .france (withTerm ⟨2026, 2, 1⟩ ⟨2026, 4, 1⟩) docs
  { months 2 true with registrationDays := some ⟨30, false⟩ } history == .likeOwned

-- Art. 3(2)(a). The end of a two-month hire starting on 31 December can fall on leap day.
#guard (Limit.mk 2 true).permits Period.months ⟨2024, 1, 1⟩ ⟨2024, 2, 1⟩
  ⟨⟨2023, 12, 31⟩, ⟨2024, 2, 29⟩⟩
#guard !(Limit.mk 2 true).permits Period.months ⟨2024, 1, 1⟩ ⟨2024, 2, 1⟩
  ⟨⟨2023, 12, 31⟩, ⟨2024, 3, 1⟩⟩

/-- Art. 3(2)(d). An own-account operation affected by a hypothetical national limit. -/
private def own : Use := { trip with hire := { hire with carriage := .ownAccount } }

/-- Art. 3(2)(d). No limits on numbers or time. -/
private def ownLimit : Policy := { ownAccountExcluded := true }

-- Arts. 2, 3 and 4. Vary only the assessing State, vehicle State, purpose or papers.
#guard assess .france own docs {} history == .likeOwned
#guard assess .france own docs ownLimit history == .limited
#guard assess .france trip docs ownLimit history == .likeOwned
#guard assess .spain own docs ownLimit history == .admit
#guard assess .spain own docs (months 1 true) history == .admit
#guard assess .france { own with state := some .france } docs ownLimit history == .likeOwned
#guard assess .france { trip with state := some .france } docs (days 29 true) history == .likeOwned
#guard assess .spain trip { docs with hire := .missing } {} history == .evidenceMissing
#guard assess .spain { trip with sameSupplierDrivingService := true } docs {} history ==
  .outsideConditions
#guard !(Treatment.likeOwned.protectedUse false false)
#guard Treatment.likeOwned.protectedUse true false
#guard Treatment.limited.protectedUse false true
#guard !Treatment.limited.protectedUse true false

/-- Art. 3a(1), (3), (7) and (9). A record exchanged through ERRU. -/
private def record : Register := ⟨true, true, true, true, true⟩

#guard registerRequired trip false
#guard !registerRequired own false
#guard registerRequired own true
#guard record.compliant trip false
#guard !{ record with roadsideAccess := false }.compliant trip false
#guard !{ record with numberEntered := false }.compliant trip false
#guard !{ record with article16Safeguards := false }.compliant trip false
#guard !{ record with throughERRU := false }.compliant trip false
#guard { record with exchanged := false, throughERRU := false }.compliant trip false

/-- Art. 3a(2) and (4) to (6). A free exchange involving personal data. -/
private def help : Assistance := ⟨true, true, 0, true, true, true, true, false⟩

#guard help.compliant
#guard !{ help with chargeInCents := 1 }.compliant
#guard !{ help with requestBlocksLawfulMeasures := true }.compliant
#guard !{ help with gdprCompliant := false }.compliant
#guard { help with processesPersonalData := false, gdprCompliant := false }.compliant
#guard !{ help with processesPersonalData := false, usedOnlyAsRequested := false }.compliant

-- Art. 3a(8) and Art. 5b. The nominal end, 2 July 2023, was a Sunday.
#guard implementationDeadline [] == ⟨2023, 7, 3⟩
#guard implementationDeadline [⟨2023, 7, 3⟩] == ⟨2023, 7, 4⟩
#guard implementingActsCompliant [] ⟨2023, 7, 3⟩ true true true true
#guard !implementingActsCompliant [] ⟨2023, 7, 4⟩ true true true true
#guard !implementingActsCompliant [] ⟨2023, 7, 3⟩ true true true false
#guard committeeResult [(1, .against), (1, .against), (1, .inFavour)] == (.negative, .mayAdopt)

/-- Art. 5a. A report submitted on the fixed date with a subsequent assessment. -/
private def report : Review :=
  ⟨⟨2027, 8, 7⟩, true, true, true, true, true, true, true, true, true⟩

#guard report.compliant
#guard !{ report with submitted := ⟨2027, 8, 8⟩ }.compliant
#guard !{ report with cabotageEnforcement := false }.compliant
#guard !{ report with toCouncil := false }.compliant
#guard !{ report with needForMeasuresAssessed := false }.compliant

-- Art. 7. Original date of effect.
#guard entryIntoForce == ⟨2006, 2, 24⟩

-- Art. 5: a national quota on road capacity is not affected; a ban on hired vehicles that
-- Art. 2 forbids is.
#guard nationalRuleUnaffected .marketOrganisation false
#guard !nationalRuleUnaffected .hirePrices true
#guard reservedSubjects.length == 5
-- Art. 6 and Annex I, Part B: transposing 84/647 on 1 July 1986 was late.
#guard breachedOldDeadline .d84_647 ⟨1986, 7, 1⟩ && !breachedOldDeadline .d90_398 ⟨1990, 12, 31⟩
#guard addressees == ["Member States"]

end EuLaw.Transport.HiredVehicles.Tests
