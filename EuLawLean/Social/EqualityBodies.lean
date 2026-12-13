import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Social.EqualTreatment
import EuLawLean.Social.GenderEquality
import EuLawLean.Social.SelfEmployedEquality

/-!
# Directive (EU) 2024/1500: standards for equality bodies (equal treatment of women and men)

Source: Directive (EU) 2024/1500 of the European Parliament and of the Council of 14 May 2024 on
standards for equality bodies in the field of equal treatment and equal opportunities between
women and men in matters of employment and occupation, and amending Directives 2006/54/EC and
2010/41/EU, OJ L, 2024/1500, 29.5.2024, ELI <http://data.europa.eu/eli/dir/2024/1500/oj>,
CELEX 32024L1500. Version used: the original text 32024L1500, retrieved from CELLAR on
11 December 2026. CELLAR records no amending act and no corrigendum.

The companion Council Directive (EU) 2024/1499 of 7 May 2024 lays down the same minimum standards
for the matters covered by Directives 79/7/EEC, 2000/43/EC, 2000/78/EC and 2004/113/EC
(recital 38 of Directive 2024/1500). See CouncilEquality for that instrument. The shared
`standardsAct` identifies the instrument governing each underlying Directive.

Pending proposals were not checked against their text; none is modelled.

Checked figures and rules:
* Art. 1(1) and (2): minimum requirements for equality bodies as regards the principle of equal
  treatment derived from Directives 2006/54/EC and 2010/41/EU. Art. 1(3): without prejudice to
  more specific provisions of Directive (EU) 2023/970 (pay transparency).
* Art. 2(1): Member States designate one or more equality bodies. Art. 2(2): without prejudice
  to labour inspectorates, other enforcement bodies and the social partners.
* Art. 3(1): no instructions from government or any public or private entity; own management of
  resources and internal decisions. Art. 3(2): transparent selection, appointment, revocation and
  conflict-of-interest procedures. Art. 3(3): independent internal structure. Art. 3(4):
  multi-mandate bodies guarantee the effective exercise of the equality mandate.
* Art. 4: human, technical and financial resources for each equality body.
* Art. 5: awareness raising, prevention and promotion; Art. 5(2): intersectional discrimination is
  a combination of sex and one or more grounds protected under Directives 79/7/EEC, 2000/43/EC,
  2000/78/EC or 2004/113/EC.
* Art. 6(1): victims are all persons who consider that they have experienced discrimination within
  the meaning of Art. 4 of Directive 2006/54/EC or Art. 4 of Directive 2010/41/EU, irrespective
  of personal characteristics. Art. 6(2): equality bodies receive complaints. Art. 6(3): initial
  information on (a) the legal framework, (b) the services, (c) remedies, (d) confidentiality and
  data protection, (e) psychological or other support. Art. 6(4): the complainant is informed
  within a reasonable time whether the complaint is closed or pursued.
* Art. 7: alternative dispute resolution; its absence of result does not preclude court action;
  a sufficient limitation period, for example by suspension during the process.
* Art. 8(1) and (2): inquiries with effective access to information and documents. Art. 8(3):
  another competent body may hold those powers and then gives the results to the equality body on
  request. Art. 8(4): Member States may bar inquiries (Art. 8(1)) and Art. 9 assessments while
  court proceedings in the same case are pending.
* Art. 9(1): assessment with facts and a reasoned conclusion, as non-binding opinions or binding
  decisions, at the choice of the Member State. Art. 9(2): remedial and preventive measures where
  appropriate; follow-up for opinions, enforcement for decisions. Art. 9(3): publication of at
  least a summary of those of particular relevance.
* Art. 10(1): right to act in civil and administrative court proceedings. Art. 10(2): right to
  submit observations. Art. 10(3): at least one of (a) on behalf of victims, (b) in support of
  victims, (c) in its own name in the public interest. Art. 10(4): party in enforcement or judicial
  review of binding decisions where the body takes them.
* Art. 11: rights of defence; binding decisions subject to judicial review.
* Art. 12: equal access, no barriers to complaints, services at no cost throughout the territory.
* Art. 13: accessibility and reasonable accommodation for persons with disabilities.
* Arts. 14 and 15: cooperation; consultation on legislation and policy, with recommendations,
  their publication and follow-up.
* Art. 16(1): data on activities, disaggregated; personal data anonymised or, where that is not
  possible, pseudonymised. Art. 16(2) to (4): surveys, access to statistics, recommendations.
* Art. 17: (a) work programme, (b) annual activity report, (c) a report on the state of equal
  treatment at least every four years.
* Art. 18(1): Commission implementing act on common indicators by 19 June 2026, examination
  procedure (Art. 22(2)). Art. 18(2): Member States report by 19 June 2031 and every 5 years
  thereafter. Art. 18(3): Commission report.
* Art. 19: dialogue with the European Parliament (annual invitation, resolutions).
* Art. 20: more favourable provisions allowed; no reduction of protection on implementation.
* Art. 21: personal data only where necessary for a task; safeguards for the special categories of
  Art. 9(1) of Regulation (EU) 2016/679.
* Art. 22: committee within the meaning of Regulation (EU) No 182/2011; Art. 5 of that Regulation
  (examination procedure).
* Art. 23: Art. 20 of Directive 2006/54/EC and Art. 11 of Directive 2010/41/EU are deleted;
  references to those bodies are construed as references to the equality bodies of Art. 2(1).
* Art. 24(1): transposition by 19 June 2026.
* Art. 25: entry into force on the twentieth day following publication (29 May 2024), hence
  18 June 2024; Art. 23 applies from 19 June 2026.
* Art. 26: addressed to the Member States.

No judgment of the Court of Justice is relied on.

## Assumptions

* Art. 2(1) with Art. 4: where several bodies are designated, the required competences may be
  divided among them (recital 48), but every designated body must be independent (Art. 3) and
  resourced (Art. 4). The inquiry competence may instead lie with another competent body
  (Art. 8(3)).
* Art. 3 and Art. 4, and most of Arts. 5, 12 to 15, 19 and 21, are qualitative: they are Boolean
  inputs (whether the national measure meets the standard), not computed.
* Art. 5(2): the second ground must be other than sex; nationality is not a ground of the four
  Directives listed (it is excluded by Art. 3(2) of Directives 2000/43/EC and 2000/78/EC).
* Art. 6(1) is read literally: a person is a victim when the discrimination alleged falls within
  Art. 4 of Directive 2006/54/EC (equal pay) or Art. 4 of Directive 2010/41/EU. Art. 6(2) on
  receiving complaints is not so limited.
* Art. 6(4): "reasonable time" has no figure; it is a national parameter in days. Recital 62
  (no information where the complaint was anonymous) is not modelled.
* Art. 7: suspension of the limitation period is only an example; the model computes the end of
  a limitation period of `periodDays` days, extended by the days of ADR when national law
  suspends it.
* Art. 9(1): a Member State may provide for opinions, decisions or both (for example through
  different bodies, recital 48); at least one form is required. Remedial measures (Art. 9(2)) are
  required only where a breach is found and the body considers them appropriate.
* Art. 17(c): no first due date is set; only the interval of at most four years (48 months)
  between consecutive reports is modelled.
* Art. 18(2): 19 June 2031 plus multiples of five years (19 June exists in every year).

## Model
-/

namespace EuLaw.Social.EqualityBodies

open EuLaw.Time

/-! ## Art. 1: scope -/

/-- Art. 1 of this Directive and of Directive 2024/1499: the Directives whose principle of equal
    treatment equality bodies serve. -/
inductive UnderlyingDirective where
  /-- Directive 2006/54/EC, employment and occupation. -/
  | dir2006_54
  /-- Directive 2010/41/EU, self-employed activity. -/
  | dir2010_41
  /-- Directive 79/7/EEC, social security (Directive 2024/1499). -/
  | dir79_7
  /-- Directive 2000/43/EC, racial or ethnic origin (Directive 2024/1499). -/
  | dir2000_43
  /-- Directive 2000/78/EC, other grounds in employment (Directive 2024/1499). -/
  | dir2000_78
  /-- Directive 2004/113/EC, goods and services (Directive 2024/1499). -/
  | dir2004_113
  deriving DecidableEq, Repr

/-- Art. 1 and recital 38: the two standards instruments for equality bodies. -/
inductive StandardsAct where
  /-- This Directive. -/
  | dir2024_1500
  /-- Council Directive (EU) 2024/1499, modelled in CouncilEquality. -/
  | dir2024_1499
  deriving DecidableEq, Repr

/-- Art. 1(1) and (2): this Directive covers Directives 2006/54/EC and 2010/41/EU; recital 38:
    the other four are covered by Directive 2024/1499. -/
def standardsAct : UnderlyingDirective → StandardsAct
  | .dir2006_54 | .dir2010_41 => .dir2024_1500
  | _ => .dir2024_1499

/-- Art. 1: every underlying Directive, for enumeration. -/
def allUnderlying : List UnderlyingDirective :=
  [.dir2006_54, .dir2010_41, .dir79_7, .dir2000_43, .dir2000_78, .dir2004_113]

/-- Art. 1(1): exactly Directives 2006/54/EC and 2010/41/EU are covered by this Directive. -/
theorem covered_exactly :
    allUnderlying.filter (fun d => standardsAct d == .dir2024_1500) =
      [.dir2006_54, .dir2010_41] := by
  decide

/-- Art. 1(3): the rule that governs a matter, where Directive (EU) 2023/970 may contain a more
    specific provision. -/
inductive Source where
  /-- A more specific provision of Directive (EU) 2023/970. -/
  | payTransparency
  /-- This Directive. -/
  | thisDirective
  deriving DecidableEq, Repr

/-- Art. 1(3): this Directive is without prejudice to more specific provisions of Directive
    2023/970. -/
def governingSource (specificPayTransparencyRule : Bool) : Source :=
  if specificPayTransparencyRule then .payTransparency else .thisDirective

/-! ## Arts. 2 to 4: designation, independence, resources -/

/-- Arts. 5 to 10 and 14 to 17: the competences that equality bodies must hold. -/
inductive Competence where
  /-- Art. 5(2): prevention and promotion. -/
  | prevention
  /-- Art. 6: complaints and assistance to victims. -/
  | assistance
  /-- Art. 7: alternative dispute resolution. -/
  | adr
  /-- Art. 8: inquiries. -/
  | inquiry
  /-- Art. 9: opinions or decisions. -/
  | assessment
  /-- Art. 10: litigation. -/
  | litigation
  /-- Art. 14: cooperation. -/
  | cooperation
  /-- Art. 15: consultation and recommendations. -/
  | consultation
  /-- Art. 16: data collection and surveys. -/
  | data
  /-- Art. 17: work programme and reports. -/
  | reporting
  deriving DecidableEq, Repr

/-- Arts. 5 to 17: the full list of required competences. -/
def requiredCompetences : List Competence :=
  [.prevention, .assistance, .adr, .inquiry, .assessment, .litigation, .cooperation,
   .consultation, .data, .reporting]

/-- Art. 3: the independence standards, as Boolean inputs. -/
structure Independence where
  /-- Art. 3(1): no instructions sought or taken from the government or any other entity. -/
  noInstructions : Bool
  /-- Art. 3(1): manages its own financial and other resources. -/
  managesOwnResources : Bool
  /-- Art. 3(1): own decisions on internal structure, accountability, staffing, organisation. -/
  ownOrganisationalDecisions : Bool
  /-- Art. 3(2): transparent selection, appointment, revocation and conflict procedures. -/
  transparentProcedures : Bool
  /-- Art. 3(3): internal structure guaranteeing independent exercise of competences. -/
  independentInternalStructure : Bool
  /-- Art. 3(4): the body is part of a multi-mandate body. -/
  multiMandate : Bool
  /-- Art. 3(4): the internal structure guarantees the effective exercise of the equality
      mandate. -/
  equalityMandateEffective : Bool
  deriving DecidableEq, Repr

/-- Art. 3: all independence standards are met; Art. 3(4) applies only to multi-mandate bodies. -/
def Independence.holds (i : Independence) : Bool :=
  i.noInstructions && i.managesOwnResources && i.ownOrganisationalDecisions &&
    i.transparentProcedures && i.independentInternalStructure &&
    (!i.multiMandate || i.equalityMandateEffective)

/-- Art. 4: the three kinds of resources, each sufficient or not (Boolean inputs). -/
structure Resources where
  /-- Art. 4: human resources. -/
  human : Bool
  /-- Art. 4: technical resources. -/
  technical : Bool
  /-- Art. 4: financial resources. -/
  financial : Bool
  deriving DecidableEq, Repr

/-- Art. 4: each body has all three kinds of resources necessary for all its tasks. -/
def Resources.sufficient (r : Resources) : Bool := r.human && r.technical && r.financial

/-- Art. 2(1): a designated equality body. -/
structure Body where
  /-- Name, for illustration. -/
  name : String
  /-- Competences entrusted to it (recital 48 allows a division between bodies). -/
  competences : List Competence
  /-- Art. 3. -/
  independence : Independence
  /-- Art. 4. -/
  resources : Resources
  deriving Repr

/-- Art. 2(1) and Art. 8(3): the national system of equality bodies. -/
structure System where
  /-- Art. 2(1): the designated bodies. -/
  bodies : List Body
  /-- Art. 8(3): inquiry powers entrusted to another competent body. -/
  inquiryByOtherBody : Bool
  /-- Art. 8(3): that body gives the equality body the results on request. -/
  otherBodyGivesResults : Bool
  deriving Repr

/-- Art. 2(1): at least one body is designated. -/
def System.designated (s : System) : Bool := !s.bodies.isEmpty

/-- Art. 2(1): some designated body holds competence `c`. -/
def System.holds (s : System) (c : Competence) : Bool :=
  s.bodies.any (fun b => b.competences.contains c)

/-- Arts. 5 to 17 and Art. 8(3): competence `c` is provided for, the inquiry competence possibly
    through another competent body that reports its results on request. -/
def System.competenceMet (s : System) (c : Competence) : Bool :=
  s.holds c || (c == .inquiry && s.inquiryByOtherBody && s.otherBodyGivesResults)

/-- Arts. 2 to 4: designation, every competence provided for, and each body independent and
    resourced. -/
def System.structureCompliant (s : System) : Bool :=
  s.designated && requiredCompetences.all s.competenceMet &&
    s.bodies.all (fun b => b.independence.holds && b.resources.sufficient)

/-- Art. 2(1): a compliant structure designates at least one body. -/
theorem structureCompliant_designated (s : System) (h : s.structureCompliant = true) :
    s.designated = true := by
  unfold System.structureCompliant at h
  simp only [Bool.and_eq_true] at h
  exact h.1.1

/-- Art. 2(1): a system without any designated body is never compliant. -/
theorem no_body_not_compliant (b o : Bool) : (System.mk [] b o).structureCompliant = false := by
  rfl

/-! ## Art. 5: intersectional discrimination -/

/-- Art. 5(2): a ground other than sex protected by Directives 2000/43/EC or 2000/78/EC (the
    grounds of Directives 79/7/EEC and 2004/113/EC are sex itself). -/
def otherProtectedGround : EqualTreatment.Ground → Bool
  | .religionOrBelief | .disability | .age | .sexualOrientation | .racialOrEthnicOrigin => true
  | .sex | .nationality => false

/-- Art. 5(2): intersectional discrimination, a combination of sex and one or more other
    protected grounds. -/
def intersectional (gs : List EqualTreatment.Ground) : Bool :=
  gs.contains .sex && gs.any otherProtectedGround

/-- Art. 5(2): intersectional discrimination always involves sex. -/
theorem intersectional_needs_sex (gs : List EqualTreatment.Ground)
    (h : intersectional gs = true) : gs.contains .sex = true := by
  unfold intersectional at h
  simp only [Bool.and_eq_true] at h
  exact h.1

/-- Art. 5(2), counterexample: sex combined with nationality only is not intersectional. -/
theorem sex_nationality_not_intersectional : intersectional [.sex, .nationality] = false := by
  decide

/-! ## Art. 6: assistance to victims -/

/-- Art. 6(1): the provision whose breach the person alleges. -/
inductive Allegation where
  /-- Art. 4 of Directive 2006/54/EC. -/
  | art4Dir2006_54
  /-- Art. 4 of Directive 2010/41/EU. -/
  | art4Dir2010_41
  /-- Any other provision. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 6(1): a person who considers that they have been discriminated against. The personal
    characteristics listed in Art. 6(1) are recorded but play no role. -/
structure Person where
  /-- Art. 6(1): the person considers that they have experienced discrimination. -/
  considersDiscriminated : Bool
  /-- Art. 6(1): the provision concerned. -/
  allegation : Allegation
  /-- Art. 6(1): nationality, irrelevant. -/
  nationality : String
  /-- Art. 6(1): residence status, irrelevant. -/
  lawfulResidence : Bool
  /-- Art. 6(1): age, irrelevant. -/
  age : Nat
  deriving DecidableEq, Repr

/-- Art. 6(1): the definition of victim. -/
def Person.victim (p : Person) : Bool :=
  p.considersDiscriminated && p.allegation != .other

/-- Art. 6(1): victim status does not depend on nationality, residence status or age. -/
theorem victim_irrespective (p : Person) (n : String) (r : Bool) (a : Nat) :
    ({ p with nationality := n, lawfulResidence := r, age := a } : Person).victim = p.victim := by
  rfl

/-- Art. 6(3): the items of initial information. -/
inductive InfoItem where
  /-- Art. 6(3)(a): the legal framework, with targeted advice. -/
  | legalFramework
  /-- Art. 6(3)(b): the services of the body and procedural aspects. -/
  | services
  /-- Art. 6(3)(c): available remedies, including court action. -/
  | remedies
  /-- Art. 6(3)(d): confidentiality and protection of personal data. -/
  | confidentiality
  /-- Art. 6(3)(e): psychological or other support from other bodies. -/
  | otherSupport
  deriving DecidableEq, Repr

/-- Art. 6(3): the five items. -/
def InfoItem.all : List InfoItem :=
  [.legalFramework, .services, .remedies, .confidentiality, .otherSupport]

/-- Art. 6(3): all five items were given. -/
def initialInformationComplete (items : List InfoItem) : Bool :=
  InfoItem.all.all items.contains

/-- Art. 6(4): the complainant was told, within `reasonableDays` (national parameter) of the
    complaint, whether it is closed or pursued. -/
def informedInTime (complaint : Date) (informed : Option Date) (reasonableDays : Nat) : Bool :=
  match informed with
  | none => false
  | some d => decide (d.toDays ≤ complaint.toDays + reasonableDays)

/-- Art. 6(4): a longer reasonable time never turns a timely answer into a late one. -/
theorem informedInTime_mono (c : Date) (i : Option Date) {r₁ r₂ : Nat} (h : r₁ ≤ r₂)
    (hi : informedInTime c i r₁ = true) : informedInTime c i r₂ = true := by
  unfold informedInTime at *
  cases i with
  | none => exact absurd hi (by simp)
  | some d =>
    simp only [decide_eq_true_eq] at *
    omega

/-- Arts. 6(2) to (4): the handling of one complaint. -/
structure ComplaintHandling where
  /-- Art. 6(2): the complaint was received. -/
  received : Bool
  /-- Art. 6(3): the information given. -/
  information : List InfoItem
  /-- Art. 6(4): the complaint date. -/
  complaintDate : Date
  /-- Art. 6(4): when the complainant was told whether the complaint is closed or pursued. -/
  outcomeNotified : Option Date
  deriving Repr

/-- Arts. 6(2) to (4): the complaint was received, fully informed and answered in time. -/
def ComplaintHandling.compliant (h : ComplaintHandling) (reasonableDays : Nat) : Bool :=
  h.received && initialInformationComplete h.information &&
    informedInTime h.complaintDate h.outcomeNotified reasonableDays

/-! ## Art. 7: alternative dispute resolution -/

/-- Art. 7: the outcome of alternative dispute resolution. -/
inductive AdrOutcome where
  /-- No ADR process. -/
  | notAttempted
  /-- A process without resolution. -/
  | noResolution
  /-- The dispute was resolved. -/
  | resolved
  deriving DecidableEq, Repr

/-- Art. 7: the absence of a resolution does not preclude court action (within the limitation
    period). A resolved dispute is left to national law and returns `false`. -/
def courtAccessGuaranteed (o : AdrOutcome) (withinLimitation : Bool) : Bool :=
  o != .resolved && withinLimitation

/-- Art. 7: the end of a limitation period of `periodDays` from `start`, extended by `adrDays`
    when national law suspends it during ADR. -/
def limitationEnd (start : Date) (periodDays adrDays : Nat) (suspended : Bool) : Date :=
  start.addDays (periodDays + if suspended then adrDays else 0)

/-- Art. 7: suspension during ADR never shortens the limitation period. -/
theorem suspension_never_shortens (s : Date) (p a : Nat) :
    limitationEnd s p a false ≤ limitationEnd s p a true := by
  unfold limitationEnd
  exact Date.addDays_mono s (by simp)

/-! ## Arts. 8, 9 and 11: inquiries, opinions and decisions -/

/-- Art. 8(4): an inquiry (Art. 8(1)) or assessment (Art. 9) may go ahead unless court
    proceedings in the same case are pending and the Member State has used the option. -/
def mayProceed (courtPending optionUsed : Bool) : Bool := !(courtPending && optionUsed)

/-- Art. 8(4): without the option, pending court proceedings never block an inquiry. -/
theorem mayProceed_without_option (c : Bool) : mayProceed c false = true := by
  cases c <;> rfl

/-- Art. 8(2): the inquiry framework, as Boolean inputs. -/
structure InquiryFramework where
  /-- Art. 8(2): effective rights of access to the information and documents necessary. -/
  accessToInformation : Bool
  /-- Art. 8(2): mechanisms to cooperate with relevant public bodies. -/
  cooperationMechanisms : Bool
  deriving DecidableEq, Repr

/-- Art. 8(2): both elements of the framework are present. -/
def InquiryFramework.holds (f : InquiryFramework) : Bool :=
  f.accessToInformation && f.cooperationMechanisms

/-- Art. 9(1): the form of the assessment chosen by the Member State. -/
inductive Form where
  /-- Art. 9(1): a non-binding opinion. -/
  | opinion
  /-- Art. 9(1): a binding decision. -/
  | decision
  deriving DecidableEq, Repr

/-- Art. 9(2): the mechanism the Member State must establish for each form. -/
inductive Mechanism where
  /-- Art. 9(2): follow-up, such as feedback obligations. -/
  | followUp
  /-- Art. 9(2): enforcement. -/
  | enforcement
  deriving DecidableEq, Repr

/-- Art. 9(2): follow-up for opinions, enforcement for decisions. -/
def mechanism : Form → Mechanism
  | .opinion => .followUp
  | .decision => .enforcement

/-- Art. 11: binding decisions are subject to judicial review. -/
def judicialReviewRequired : Form → Bool
  | .opinion => false
  | .decision => true

/-- Art. 9: one assessment of a case. -/
structure Assessment where
  /-- Art. 9(1): its form. -/
  form : Form
  /-- Art. 9(1): the facts are established. -/
  factsEstablished : Bool
  /-- Art. 9(1): a reasoned conclusion on the existence of discrimination. -/
  reasonedConclusion : Bool
  /-- Art. 9(2): a breach was found. -/
  breachFound : Bool
  /-- Art. 9(2): remedial measures are appropriate. -/
  measuresAppropriate : Bool
  /-- Art. 9(2): it includes measures to remedy the breach and prevent further occurrences. -/
  includesMeasures : Bool
  /-- Art. 9(3): the body considers it of particular relevance. -/
  particularRelevance : Bool
  /-- Art. 9(3): at least a summary was published. -/
  summaryPublished : Bool
  deriving DecidableEq, Repr

/-- Arts. 9(1) to (3): the content and publication requirements are met. -/
def Assessment.compliant (a : Assessment) : Bool :=
  a.factsEstablished && a.reasonedConclusion &&
    (!(a.breachFound && a.measuresAppropriate) || a.includesMeasures) &&
    (!a.particularRelevance || a.summaryPublished)

/-- Art. 9(3): an assessment the body does not consider of particular relevance need not be
    published. -/
theorem unpublished_ok (a : Assessment) (h1 : a.factsEstablished = true)
    (h2 : a.reasonedConclusion = true) (h3 : a.breachFound = false)
    (h4 : a.particularRelevance = false) : a.compliant = true := by
  simp [Assessment.compliant, h1, h2, h3, h4]

/-! ## Art. 10: litigation -/

/-- Art. 10(1): the kind of court proceedings. -/
inductive Proceedings where
  /-- Civil law matters. -/
  | civil
  /-- Administrative law matters. -/
  | administrative
  /-- Criminal matters, outside Art. 10(1). -/
  | criminal
  deriving DecidableEq, Repr

/-- Art. 10(1): civil and administrative law matters only. -/
def Proceedings.covered : Proceedings → Bool
  | .civil | .administrative => true
  | .criminal => false

/-- Art. 10: the litigation rights conferred by national law. -/
structure Litigation where
  /-- Art. 10(2): submit observations to the court. -/
  observations : Bool
  /-- Art. 10(3)(a): initiate proceedings on behalf of victims. -/
  onBehalf : Bool
  /-- Art. 10(3)(b): participate in support of victims. -/
  inSupport : Bool
  /-- Art. 10(3)(c): initiate proceedings in its own name, in the public interest. -/
  ownName : Bool
  /-- Art. 10(4): party in enforcement or judicial review of binding decisions. -/
  partyOnDecisions : Bool
  deriving DecidableEq, Repr

/-- Art. 10(2) to (4): observations, at least one of the three forms, and, where the body takes
    binding decisions (Art. 9(1)), the right to be a party on them. -/
def Litigation.compliant (l : Litigation) (bindingPowers : Bool) : Bool :=
  l.observations && (l.onBehalf || l.inSupport || l.ownName) &&
    (!bindingPowers || l.partyOnDecisions)

/-- Art. 10(3), counterexample: observations alone are not enough. -/
theorem observations_alone_insufficient (b : Bool) :
    (Litigation.mk true false false false true).compliant b = false := by
  cases b <;> rfl

/-- Art. 10(3): each single form, with observations, suffices when there are no binding powers. -/
theorem each_form_suffices :
    (Litigation.mk true true false false false).compliant false = true ∧
    (Litigation.mk true false true false false).compliant false = true ∧
    (Litigation.mk true false false true false).compliant false = true := by
  decide

/-- Art. 10(4): binding powers only add requirements. -/
theorem binding_stricter (l : Litigation) (h : l.compliant true = true) :
    l.compliant false = true := by
  unfold Litigation.compliant at *
  simp only [Bool.and_eq_true, Bool.or_eq_true, Bool.not_true, Bool.false_or] at h
  simp [h.1.1, h.1.2]

/-- Art. 10: conferring more rights keeps compliance (monotonicity in each right). -/
theorem compliant_mono (l l' : Litigation) (b : Bool)
    (h1 : l.observations = true → l'.observations = true)
    (h2 : l.onBehalf = true → l'.onBehalf = true)
    (h3 : l.inSupport = true → l'.inSupport = true)
    (h4 : l.ownName = true → l'.ownName = true)
    (h5 : l.partyOnDecisions = true → l'.partyOnDecisions = true)
    (h : l.compliant b = true) : l'.compliant b = true := by
  unfold Litigation.compliant at *
  simp only [Bool.and_eq_true, Bool.or_eq_true, Bool.not_eq_true'] at h ⊢
  obtain ⟨⟨ho, hf⟩, hb⟩ := h
  refine ⟨⟨h1 ho, ?_⟩, ?_⟩
  · rcases hf with (ha | hs) | hn
    · exact Or.inl (Or.inl (h2 ha))
    · exact Or.inl (Or.inr (h3 hs))
    · exact Or.inr (h4 hn)
  · rcases hb with hb | hp
    · exact Or.inl hb
    · exact Or.inr (h5 hp)

/-! ## Arts. 12 and 13: access and accessibility -/

/-- Arts. 12 and 13: access to the services. -/
structure Access where
  /-- Art. 12(1): equal access to services and publications. -/
  equalAccess : Bool
  /-- Art. 12(2): no barriers to complaints (for example oral, written and online). -/
  noBarriers : Bool
  /-- Art. 12(3): fee charged to a complainant, in cents. -/
  feeCents : Nat
  /-- Art. 12(3): services throughout the territory, rural and remote areas included. -/
  wholeTerritory : Bool
  /-- Art. 13: accessibility and reasonable accommodation for persons with disabilities. -/
  accessibility : Bool
  deriving DecidableEq, Repr

/-- Arts. 12 and 13: all access standards met, the services being free of charge. -/
def Access.compliant (a : Access) : Bool :=
  a.equalAccess && a.noBarriers && a.feeCents == 0 && a.wholeTerritory && a.accessibility

/-- Art. 12(3): any fee charged to a complainant breaches the Directive. -/
theorem fee_breaches (a : Access) (h : 0 < a.feeCents) : a.compliant = false := by
  unfold Access.compliant
  have : (a.feeCents == 0) = false := by
    cases hc : a.feeCents with
    | zero => omega
    | succ n => rfl
  simp [this]

/-! ## Arts. 16 and 21: data -/

/-- Art. 16(1): the form in which personal data are held. -/
inductive DataForm where
  /-- Anonymised. -/
  | anonymised
  /-- Pseudonymised. -/
  | pseudonymised
  /-- Neither. -/
  | identifiable
  deriving DecidableEq, Repr

/-- Art. 16(1): personal data are anonymised or, where that is not possible, pseudonymised. -/
def dataFormPermitted (f : DataForm) (anonymisationPossible : Bool) : Bool :=
  match f with
  | .anonymised => true
  | .pseudonymised => !anonymisationPossible
  | .identifiable => false

/-- Art. 16(1): pseudonymisation is not enough when anonymisation is possible. -/
theorem pseudonymised_needs_impossibility :
    dataFormPermitted .pseudonymised true = false ∧
      dataFormPermitted .pseudonymised false = true := by
  decide

/-- Art. 21: processing is permitted only where necessary for a task, and special categories of
    Art. 9(1) GDPR only with suitable and specific safeguards. -/
def processingPermitted (necessary specialCategory safeguards : Bool) : Bool :=
  necessary && (!specialCategory || safeguards)

/-- Art. 21(1): unnecessary processing is never permitted. -/
theorem unnecessary_forbidden (s g : Bool) : processingPermitted false s g = false := by
  rfl

/-! ## Art. 17: reports -/

/-- Art. 17(c): the state-of-equality report following one published on `last` is due at the
    latest four years (48 months) later. -/
def nextStateReportDue (last : Date) : Date := last.addMonths 48

/-- Art. 17(c): consecutive state-of-equality reports are at most four years apart. -/
def stateReportsOnTime : List Date → Bool
  | a :: b :: rest => decide (b ≤ nextStateReportDue a) && stateReportsOnTime (b :: rest)
  | _ => true

/-- Art. 17(b): an annual activity report for every year from `first` to `last`. -/
def annualReportsComplete (years : List Nat) (first last : Nat) : Bool :=
  (List.range' first (last + 1 - first)).all years.contains

/-- Art. 17: the reporting duties of one body. -/
structure Reporting where
  /-- Art. 17(a): a work programme is adopted. -/
  workProgramme : Bool
  /-- Art. 17(b): years with a public annual activity report (budget, staff, finance). -/
  annualReports : List Nat
  /-- Art. 17(c): publication dates of the state-of-equality reports. -/
  stateReports : List Date
  deriving Repr

/-- Art. 17: compliance over the years `first` to `last`. -/
def Reporting.compliant (r : Reporting) (first last : Nat) : Bool :=
  r.workProgramme && annualReportsComplete r.annualReports first last &&
    stateReportsOnTime r.stateReports

/-! ## Arts. 18, 22 and 24 to 26: dates -/

/-- Art. 25: publication in the Official Journal. -/
def published : Date := ⟨2024, 5, 29⟩

/-- Art. 25: entry into force, the twentieth day following publication. -/
def inForce : Date := EuLaw.Institutions.OfficialJournal.entryIntoForce published none

/-- Art. 25: entry into force on 18 June 2024. -/
theorem inForce_eq : inForce = ⟨2024, 6, 18⟩ := by decide

/-- Art. 24(1): transposition deadline. -/
def transposition : Date := ⟨2026, 6, 19⟩

/-- Art. 25: Art. 23 applies from 19 June 2026. -/
def art23Applies : Date := ⟨2026, 6, 19⟩

/-- Art. 18(1): the Commission's implementing act on common indicators, by 19 June 2026. -/
def indicatorsDeadline : Date := ⟨2026, 6, 19⟩

/-- Art. 22: comitology procedures of Regulation (EU) No 182/2011. -/
inductive Procedure where
  /-- Art. 4 of Regulation 182/2011. -/
  | advisory
  /-- Art. 5 of Regulation 182/2011. -/
  | examination
  deriving DecidableEq, Repr

/-- Arts. 18(1) and 22(2): the indicators are adopted under the examination procedure. -/
def indicatorsProcedure : Procedure := .examination

/-- Art. 18(2): the `n`-th Member State information to the Commission (n = 0: 19 June 2031, then
    every 5 years). -/
def memberStateInfoDue (n : Nat) : Date := ⟨2031 + 5 * n, 6, 19⟩

/-- Helper for Art. 18(2): every due date is a valid date. -/
theorem memberStateInfoDue_valid (n : Nat) : (memberStateInfoDue n).Valid := by
  refine ⟨by simp only [memberStateInfoDue]; omega, by simp [memberStateInfoDue],
    by simp [memberStateInfoDue], by simp [memberStateInfoDue], ?_⟩
  simp [memberStateInfoDue, daysInMonth]

/-- Art. 18(2): the information dates strictly increase. -/
theorem memberStateInfoDue_lt (n : Nat) : memberStateInfoDue n < memberStateInfoDue (n + 1) := by
  show (memberStateInfoDue n).toDays < (memberStateInfoDue (n + 1)).toDays
  apply Date.toDays_lt_of_key_lt (memberStateInfoDue_valid n) (memberStateInfoDue_valid (n + 1))
  simp only [memberStateInfoDue, Date.key]
  omega

/-- Art. 26: the addressees. -/
inductive Addressee where
  /-- The Member States. -/
  | memberStates
  deriving DecidableEq, Repr

/-- Art. 26: this Directive is addressed to the Member States. -/
def addressees : List Addressee := [.memberStates]

/-- Arts. 18, 24 and 25: entry into force precedes transposition, which coincides with the
    indicators deadline and the application of Art. 23 and precedes the first Member State
    information. -/
theorem dates_in_order :
    inForce < transposition ∧ transposition = indicatorsDeadline ∧
    transposition = art23Applies ∧ transposition < memberStateInfoDue 0 := by
  decide

/-! ## Art. 23: amendments to Directives 2006/54/EC and 2010/41/EU -/

/-- Art. 23: the provisions it deletes. -/
inductive FormerProvision where
  /-- Art. 20 of Directive 2006/54/EC. -/
  | art20Dir2006_54
  /-- Art. 11 of Directive 2010/41/EU. -/
  | art11Dir2010_41
  deriving DecidableEq, Repr

/-- Arts. 23 and 25: the former provision is deleted on `d`. -/
def deleted (_p : FormerProvision) (d : Date) : Bool := decide (art23Applies ≤ d)

/-- Art. 23, second paragraph: what a reference to the former bodies means on `d`. -/
inductive Referent where
  /-- The body under the former provision. -/
  | formerBody (p : FormerProvision)
  /-- The equality bodies of Art. 2(1) of this Directive. -/
  | equalityBodies
  deriving DecidableEq, Repr

/-- Art. 23, second paragraph: references are construed as references to the equality bodies of
    Art. 2(1) once Art. 23 applies. -/
def construe (p : FormerProvision) (d : Date) : Referent :=
  if deleted p d then .equalityBodies else .formerBody p

/-- Art. 25: the date in Directive 2006/54/EC's module is the date Art. 23 applies. -/
theorem switch_matches_2006_54 : GenderEquality.equalityBodiesSwitch = art23Applies := rfl

/-- Art. 25: the date in Directive 2010/41/EU's module is the date Art. 23 applies. -/
theorem switch_matches_2010_41 : SelfEmployedEquality.equalityBodiesSwitch = art23Applies := rfl

/-- Art. 23: the Directive 2006/54/EC module selects this Directive exactly when Art. 20 is
    deleted. -/
theorem regime_2006_54 (d : Date) :
    (GenderEquality.equalityBodyRegime d = .dir2024_1500) ↔
      deleted .art20Dir2006_54 d = true := by
  unfold GenderEquality.equalityBodyRegime deleted
  rw [switch_matches_2006_54]
  by_cases h : art23Applies ≤ d <;> simp [h]

/-- Art. 23: the Directive 2010/41/EU module selects this Directive exactly when Art. 11 is
    deleted. -/
theorem regime_2010_41 (d : Date) :
    (SelfEmployedEquality.equalityBodyRegime d = .dir2024_1500) ↔
      deleted .art11Dir2010_41 d = true := by
  unfold SelfEmployedEquality.equalityBodyRegime deleted
  rw [switch_matches_2010_41]
  by_cases h : art23Applies ≤ d <;> simp [h]

/-! ## Art. 20 and overall compliance -/

/-- Art. 20: national provisions, compared with the Directive's minimum. -/
structure NationalLevel where
  /-- Art. 20(1): the provision is at least as favourable as the minimum requirements. -/
  atLeastMinimum : Bool
  /-- Art. 20(2): protection was reduced, with implementation of this Directive as the ground. -/
  reductionOnImplementation : Bool
  deriving DecidableEq, Repr

/-- Art. 20: more favourable provisions are allowed; implementation is never a ground for
    reducing protection. -/
def NationalLevel.permitted (n : NationalLevel) : Bool :=
  n.atLeastMinimum && !n.reductionOnImplementation

/-- Arts. 2 to 17: a national framework. -/
structure Framework where
  /-- Arts. 2 to 4 and 8(3). -/
  system : System
  /-- Art. 8(2). -/
  inquiry : InquiryFramework
  /-- Art. 9(1): the forms chosen. -/
  forms : List Form
  /-- Art. 10. -/
  litigation : Litigation
  /-- Arts. 12 and 13. -/
  access : Access
  deriving Repr

/-- Arts. 2 to 13: the framework meets the structural standards; Art. 10(4) is triggered when
    binding decisions are among the forms. -/
def Framework.compliant (f : Framework) : Bool :=
  f.system.structureCompliant && f.inquiry.holds && !f.forms.isEmpty &&
    f.litigation.compliant (f.forms.contains .decision) && f.access.compliant

/-- Non-vacuity for Art. 3: a fully independent body (not multi-mandate). -/
def goodIndependence : Independence := ⟨true, true, true, true, true, false, false⟩

/-- Non-vacuity: a single body holding every competence (Arts. 2 to 17). -/
def exampleFramework : Framework :=
  { system :=
      ⟨[⟨"Equality body", requiredCompetences, goodIndependence, ⟨true, true, true⟩⟩],
      false, false⟩
    inquiry := ⟨true, true⟩
    forms := [.opinion]
    litigation := ⟨true, false, true, false, false⟩
    access := ⟨true, true, 0, true, true⟩ }

/-- Non-vacuity for Arts. 2 to 13: the example framework is compliant. -/
theorem exampleFramework_compliant : exampleFramework.compliant = true := by decide

/-- Art. 10(4): adding binding decisions to the example without party rights breaks compliance. -/
theorem decisions_need_party_rights :
    ({ exampleFramework with forms := [.opinion, .decision] } : Framework).compliant = false := by
  decide

end EuLaw.Social.EqualityBodies
