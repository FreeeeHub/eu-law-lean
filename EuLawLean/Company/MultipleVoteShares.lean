import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Time.Reg1182_71

/-!
# Multiple-vote share structures: Directive (EU) 2024/2810

Source: Directive (EU) 2024/2810 of the European Parliament and of the Council of 23 October 2024
on multiple-vote share structures in companies that seek admission to trading of their shares
on a multilateral trading facility, OJ L, 2024/2810, 14.11.2024, ELI
<http://data.europa.eu/eli/dir/2024/2810/oj>, original text 32024L2810 (never consolidated),
retrieved from CELLAR.

The Directive requires Member States to let a company that is not yet listed adopt a
multiple-vote share (MVS) structure before admission to a multilateral trading facility (MTF),
including SME growth markets, with safeguards for the holders of shares with fewer votes and
with transparency about the structure. It is the counterpart, for MTFs, of the listing
principles on dual-class shares.

Checked figures and rules:
* Art. 1(1): scope, a company seeking admission on an MTF with no shares already admitted on an
  MTF or a regulated market; Art. 1(2): Art. 5(4) also applies to an MVS company already on an
  MTF.
* Art. 2(2) and (3): an MVS is a share of a distinct class with more votes per share than
  another class with voting rights; an MVS structure has at least one class of MVS.
* Art. 3(1): right to adopt an MVS structure, decided by the general meeting by at least a
  qualified majority of national law, with a separate vote in each affected class, and never
  conditional on enhanced economic rights for shares without enhanced voting rights.
  Art. 3(3): a Member State may make the enhanced voting rights conditional on admission.
  Art. 3(4): an MTF operator may not refuse admission because of a lawful MVS structure.
  Art. 3(5): modification of an existing structure follows the same rules.
* Art. 4(1)(a): modification affecting voting rights needs the general meeting, a qualified
  majority and a separate vote in each affected class. Art. 4(1)(b): at least one of a maximum
  votes ratio, an enhanced majority (with capital or shares represented), or a separate class
  vote. Art. 4(2): optional transfer-based, time-based or event-based sunset clauses.
* Art. 5(3)(d): identity of MVS holders with more than 5 % of the voting rights, in basis
  points. Art. 5(1): on an SME growth market, the information goes in the prospectus or
  admission document and in the annual report on change. Art. 5(2): on another MTF, in a
  published prospectus and in the annual report if not previously published or changed.
  Art. 5(4) and (5): identification by MTF operators, ESMA draft technical standards by
  5 December 2025.
* Art. 6: Member States inform the Commission by 5 December 2027, with the split at
  4 December 2026; the Commission reports by 5 December 2028.
* Art. 7(1): transposition by 5 December 2026. Art. 8: entry into force on the twentieth day
  after publication, 4 December 2024 (Art. 297(1) TFEU, Official Journal module).

Assumptions:
* The classes of shares are input lists of votes per share; the Annex II company forms of
  Directive 2017/1132 and the market definitions of Directive 2014/65 are inputs.
* Qualified majorities are Boolean facts, as their thresholds are set by national law.
-/

namespace EuLaw.Company.MultipleVoteShares

open EuLaw.Time

/-! ## Scope and MVS structure (Arts. 1 and 2) -/

/-- Art. 1(1): a company seeking admission on an MTF, with no shares already admitted on an MTF
    or a regulated market. -/
def inScope (seeksMTF alreadyMTF alreadyRegulatedMarket : Bool) : Bool :=
  seeksMTF && !alreadyMTF && !alreadyRegulatedMarket

/-- Art. 1(1): a company already admitted is outside the scope of the right of Art. 3. -/
theorem not_in_scope_if_listed (a b : Bool) : inScope false a b = false := rfl

/-- Art. 1(2): Art. 5(4) also applies to a company with an MVS structure already admitted on an
    MTF. -/
def identificationDutyApplies (hasMVS alreadyAdmittedMTF : Bool) : Bool :=
  hasMVS && alreadyAdmittedMTF

/-- Art. 2(2): a class is an MVS class when another class with voting rights has fewer votes per
    share. `votes` lists the votes per share of the classes with voting rights. -/
def mvsClass (votes : List Nat) (v : Nat) : Bool :=
  votes.any (fun w => w < v)

/-- Art. 2(3): a company has an MVS structure when at least one of its classes is an MVS
    class. -/
def mvsStructure (votes : List Nat) : Bool :=
  votes.any (mvsClass votes)

/-- Art. 2(2): one class alone is never an MVS. -/
theorem mvsStructure_single (n : Nat) : mvsStructure [n] = false := by
  simp [mvsStructure, mvsClass]

/-- Art. 2(2): two equal classes are not an MVS structure. -/
theorem mvsStructure_equal (n : Nat) : mvsStructure [n, n] = false := by
  simp [mvsStructure, mvsClass]

/-- Art. 2(2): a class with more votes next to a class with fewer votes is an MVS. -/
theorem mvsStructure_higher (a b : Nat) (h : b < a) : mvsStructure [a, b] = true := by
  simp [mvsStructure, mvsClass, h]

/-! ## Adoption (Art. 3) -/

/-- Art. 3(1): the facts of a decision to adopt an MVS structure. -/
structure Adoption where
  /-- Shares already admitted on a regulated market or an MTF. -/
  alreadyListed : Bool
  /-- The decision is taken by the general meeting. -/
  generalMeeting : Bool
  /-- At least the qualified majority of national law. -/
  qualifiedMajority : Bool
  /-- At least one class of shares is affected by the decision. -/
  affectedClass : Bool
  /-- A separate vote in each affected class. -/
  separateClassVote : Bool
  /-- The Member State requires enhanced economic rights for shares without enhanced votes. -/
  enhancedEconomicRightsRequired : Bool
  deriving DecidableEq, Repr

/-- Art. 3(1): the adoption is lawful when the company is not listed, the general meeting
    decides by qualified majority, affected classes vote separately, and no enhanced economic
    rights are required. -/
def adoptionLawful (a : Adoption) : Bool :=
  !a.alreadyListed && a.generalMeeting && a.qualifiedMajority &&
    (!a.affectedClass || a.separateClassVote) && !a.enhancedEconomicRightsRequired

/-- Art. 3(1): no adoption without a qualified majority. -/
theorem adoption_needs_qualified_majority (a : Adoption) (h : a.qualifiedMajority = false) :
    adoptionLawful a = false := by
  simp [adoptionLawful, h]

/-- Art. 3(1): adoption is never conditional on enhanced economic rights. -/
theorem adoption_no_economic_rights_condition (a : Adoption)
    (h : a.enhancedEconomicRightsRequired = true) : adoptionLawful a = false := by
  simp [adoptionLawful, h]

/-- Art. 3(1): an affected class votes separately. -/
theorem adoption_needs_separate_vote (a : Adoption) (ha : a.affectedClass = true)
    (h : a.separateClassVote = false) : adoptionLawful a = false := by
  simp [adoptionLawful, ha, h]

/-- Art. 3(4): the admission decision of an MTF operator, given its other grounds and whether
    the MVS structure was lawfully adopted. -/
def admissionRefused (otherGround mvsLawful : Bool) : Bool :=
  otherGround && !mvsLawful

/-- Art. 3(4): a lawful MVS structure is never a ground of refusal. -/
theorem no_refusal_for_lawful_mvs (g : Bool) : admissionRefused g true = false := by
  simp [admissionRefused]

/-- Art. 3(3): a Member State may make the enhanced voting rights conditional on admission. -/
def enhancedVotesEffective (admitted : Bool) (conditionOnAdmission : Bool) : Bool :=
  !conditionOnAdmission || admitted

/-- Art. 3(3): without the option, the enhanced voting rights are effective before admission. -/
theorem enhanced_votes_before_admission (a : Bool) : enhancedVotesEffective a false = true := by
  simp [enhancedVotesEffective]

/-! ## Safeguards (Art. 4) -/

/-- Art. 4(1)(b): the ways to limit the impact of MVSs on the general meeting. -/
inductive ImpactLimit where
  /-- (i): a maximum ratio of MVS votes to the votes of the class with the fewest votes. -/
  | maxRatio
  /-- (ii)(1): qualified majority of votes cast and of capital or shares represented. -/
  | enhancedMajority
  /-- (ii)(2): qualified majority of votes cast and a separate vote per affected class. -/
  | separateClassVote
  deriving DecidableEq, Repr

/-- Art. 4(1)(b): at least one impact limitation. -/
def impactLimited (limits : List ImpactLimit) : Bool :=
  !limits.isEmpty

/-- Art. 4(1): the facts of a modification of an MVS structure affecting voting rights. -/
structure SafeguardCase where
  /-- The general meeting decides by a qualified majority of national law. -/
  qualifiedMajority : Bool
  /-- A separate vote in each affected class. -/
  separateClassVote : Bool
  /-- The impact limitations chosen under point (b). -/
  limits : List ImpactLimit
  deriving DecidableEq, Repr

/-- Art. 4(1)(a) and (b): the safeguards for a modification affecting voting rights. -/
def safeguardsAdequate (c : SafeguardCase) : Bool :=
  c.qualifiedMajority && c.separateClassVote && impactLimited c.limits

/-- Art. 4(1)(b): no safeguard without at least one impact limitation. -/
theorem safeguards_need_limit (c : SafeguardCase) (h : c.limits = []) :
    safeguardsAdequate c = false := by
  simp [safeguardsAdequate, impactLimited, h]

/-- Art. 4(1)(a): no modification without a separate vote in each affected class. -/
theorem safeguards_need_separate_vote (c : SafeguardCase) (h : c.separateClassVote = false) :
    safeguardsAdequate c = false := by
  simp [safeguardsAdequate, h]

/-- Art. 4(2): the optional sunset clauses. -/
inductive Sunset where
  /-- (a): transfer to third parties, death, incapacitation or retirement. -/
  | transferBased
  /-- (b): a designated period of time. -/
  | timeBased
  /-- (c): a specified event. -/
  | eventBased
  deriving DecidableEq, Repr

/-- Art. 4(2): the enhanced voting rights end when the sunset event occurs, if a clause was
    chosen. -/
def enhancedVotesEnd (clause : Option Sunset) (event : Bool) : Bool :=
  clause.isSome && event

/-- Art. 4(2): without a sunset clause, the enhanced votes do not end. -/
theorem no_sunset_no_end (e : Bool) : enhancedVotesEnd none e = false := by
  simp [enhancedVotesEnd]

/-! ## Transparency (Art. 5) -/

/-- Art. 5(3)(d): identity disclosure for MVS holders with more than 5 % of the voting rights,
    given in basis points. -/
def identityRequired (votingRightsBp : Nat) : Bool :=
  decide (500 < votingRightsBp)

/-- Art. 5(3)(d): exactly 5 % is not above the threshold. -/
theorem identity_not_required_at_5 : identityRequired 500 = false := by decide

/-- Art. 5(3)(d): just above 5 % (5.01 %) requires disclosure. -/
theorem identity_required_above_5 : identityRequired 501 = true := by decide

/-- Art. 5(3)(d): the duty is monotone in the voting rights held. -/
theorem identity_mono {a b : Nat} (h : a ≤ b) (ha : identityRequired a = true) :
    identityRequired b = true := by
  unfold identityRequired at *
  have h1 : 500 < a := of_decide_eq_true ha
  have h2 : 500 < b := Nat.lt_of_lt_of_le h1 h
  simp [h2]

/-- Art. 5(1) and (2): the facts relevant to a disclosure by a company with an MVS structure. -/
structure DisclosureCase where
  /-- Shares traded on an SME growth market (paragraph 1) or another MTF (paragraph 2). -/
  smeGrowthMarket : Bool
  /-- A prospectus or admission document is published. -/
  prospectusPublished : Bool
  /-- The information was published before. -/
  previouslyPublished : Bool
  /-- The information changed since the last publication. -/
  changed : Bool
  deriving DecidableEq, Repr

/-- Art. 5(1)(a) and (2)(a): the prospectus or admission document is used when published. -/
def prospectusDisclosure (c : DisclosureCase) : Bool :=
  c.prospectusPublished

/-- Art. 5(1)(b) and (2)(b): the annual report carries the information on an SME growth market
    when it changed, and on another MTF when it was not published before or changed. -/
def annualReportDisclosure (c : DisclosureCase) : Bool :=
  if c.smeGrowthMarket then c.changed else !c.previouslyPublished || c.changed

/-- Art. 5(1)(b) and (2)(b): a change always goes in the annual report. -/
theorem annual_report_if_changed (c : DisclosureCase) (h : c.changed = true) :
    annualReportDisclosure c = true := by
  unfold annualReportDisclosure
  split <;> simp [h]

/-- Art. 5(1)(b): on an SME growth market, an unchanged publication needs no annual report. -/
theorem no_annual_report_if_unchanged_sme (c : DisclosureCase) (h : c.smeGrowthMarket = true)
    (hc : c.changed = false) : annualReportDisclosure c = false := by
  simp [annualReportDisclosure, h, hc]

/-- Art. 5(2)(b): on another MTF, an unchanged first publication still needs the annual report. -/
theorem annual_report_if_first (c : DisclosureCase) (h : c.smeGrowthMarket = false)
    (hp : c.previouslyPublished = false) : annualReportDisclosure c = true := by
  simp [annualReportDisclosure, h, hp]

/-- Art. 5(4): identification of MVS shares requires the MTF operator to comply and the company
    to inform it. -/
def sharesIdentified (operatorComplies companyInforms : Bool) : Bool :=
  operatorComplies && companyInforms

/-- Art. 5(4): no identification without information from the company. -/
theorem identification_needs_company (o : Bool) : sharesIdentified o false = false := by
  simp [sharesIdentified]

/-- Art. 5(5): ESMA submits the draft regulatory technical standards by 5 December 2025. -/
def esmaRtsDate : Date := ⟨2025, 12, 5⟩

/-! ## Review and dates (Arts. 6 to 8) -/

/-- Art. 6(a): the split between companies admitted on or before 4 December 2026 and later. -/
def admissionCutoff : Date := ⟨2026, 12, 4⟩

/-- Art. 7(1): transposition by 5 December 2026. -/
def transpositionDate : Date := ⟨2026, 12, 5⟩

/-- Art. 6: Member States provide information to the Commission by 5 December 2027. -/
def memberStateInfoDate : Date := ⟨2027, 12, 5⟩

/-- Art. 6: the Commission reports by 5 December 2028. -/
def commissionReportDate : Date := ⟨2028, 12, 5⟩

/-- Art. 6: the Commission report comes after the Member State information, itself after the
    admission split. -/
theorem review_dates_ordered :
    admissionCutoff < memberStateInfoDate ∧ memberStateInfoDate < commissionReportDate := by
  decide

/-- Art. 6: the cut-off is the day before transposition. -/
theorem cutoff_before_transposition : admissionCutoff < transpositionDate := by decide

/-- OJ publication on 14 November 2024. -/
def published : Date := ⟨2024, 11, 14⟩

/-- Art. 8: entry into force on the twentieth day following publication. -/
def entryIntoForce : Date := ⟨2024, 12, 4⟩

/-- Art. 8: the Official Journal rule gives 4 December 2024 from the publication date. -/
theorem entryIntoForce_eq :
    EuLaw.Institutions.OfficialJournal.entryIntoForce published none = entryIntoForce := by
  decide

/-- Art. 7 and 8: transposition comes two years after entry into force. -/
theorem transposition_after_entry : entryIntoForce < transpositionDate := by decide

/-- Art. 9: the addressees are the Member States alone. -/
def addressed (target : String) : Bool := target == "Member States"

/-- Art. 9: a Member State is an addressee. -/
theorem addressed_member_state : addressed "Member States" = true := rfl

/-! ## Definitions and the content of the disclosure (Arts. 2 and 5(3)) -/

/-- Art. 2(1): a company is a legal entity of a type listed in Annex II to Directive 2017/1132
    which may under national law issue shares and seek admission of its shares to an MTF. -/
def isCompany (annexIIType mayIssueShares maySeekMTFAdmission : Bool) : Bool :=
  annexIIType && mayIssueShares && maySeekMTFAdmission

/-- Art. 2(4) to (6): the trading venues, defined by Art. 4(1), points (21), (22) and (12), of
    Directive 2014/65/EU. An SME growth market is an MTF registered as such. -/
inductive Venue where
  | regulatedMarket
  | smeGrowthMarket
  | otherMTF
  deriving DecidableEq, Repr

/-- Art. 2(5), (6): an SME growth market is an MTF. -/
def Venue.isMTF : Venue → Bool
  | .regulatedMarket => false
  | _ => true

/-- Art. 5(1) and (2): which paragraph governs the disclosure, by venue; a regulated market is
    outside Art. 5(1) and (2). -/
def Venue.paragraph : Venue → Option Nat
  | .smeGrowthMarket => some 1
  | .otherMTF => some 2
  | .regulatedMarket => none

theorem regulatedMarket_outside_art5 : Venue.regulatedMarket.paragraph = none := rfl

/-- Art. 5(3)(a)(i) to (iii): the facts disclosed for each class, including classes not admitted
    to trading. Shares are counted in units, capital in hundredths of a percent. -/
structure ClassDisclosure where
  admittedToTrading : Bool
  rightsAndObligationsStated : Bool
  shareOfCapitalBp : Nat
  totalVotes : Nat
  deriving DecidableEq, Repr

/-- Art. 5(3): the content of the information, points (a) to (d). -/
structure DisclosureContent where
  /-- Point (a): one entry per class of shares. -/
  classes : List ClassDisclosure
  /-- Point (a): the number of classes in the share structure. -/
  classCount : Nat
  /-- Point (b): restrictions on transfer, including known shareholder agreements. -/
  transferRestrictionsStated : Bool
  /-- Point (c): restrictions on voting rights, including known shareholder agreements. -/
  votingRestrictionsStated : Bool
  /-- Point (d): the identity of holders above 5 % of the voting rights (names only for natural
      persons), and of those voting on their behalf. -/
  aboveThresholdHoldersIdentified : Bool
  deriving DecidableEq, Repr

/-- Art. 5(3): the information is complete when every class, admitted or not, is described with
    its rights, share of capital and votes, and points (b) to (d) are given. -/
def DisclosureContent.complete (d : DisclosureContent) : Bool :=
  d.classes.length == d.classCount && d.classes.all (·.rightsAndObligationsStated) &&
    d.transferRestrictionsStated && d.votingRestrictionsStated &&
    d.aboveThresholdHoldersIdentified

/-- Art. 5(3)(a): leaving out a class that is not admitted to trading makes the disclosure
    incomplete. -/
theorem missing_class_incomplete (b v h : Bool) :
    (DisclosureContent.mk [] 1 b v h).complete = false := by
  simp [DisclosureContent.complete]

end EuLaw.Company.MultipleVoteShares
