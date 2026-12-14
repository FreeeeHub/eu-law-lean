import EuLawLean.Time.Calendar

/-!
# Regulation (EC) No 864/2007 (Rome II): law applicable to non-contractual obligations

ELI: <https://eur-lex.europa.eu/eli/reg/2007/864/oj>. Source: original text, CELEX 32007R0864
(OJ L 199, 31.7.2007, p. 40), retrieved from CELLAR on 11 December 2026
(<http://publications.europa.eu/resource/celex/32007R0864>). The Regulation has never been
amended: the only consolidated version listed, 02007R0864-20090111, is dated from the date of
application (Art. 32) and is not served by CELLAR (HTTP 404). It is in force and applies
in every Member State except Denmark (Art. 1(4)).

## Review status (described, not modelled)

* Art. 30 asked for a study on violations of privacy and rights relating to personality
  (by 31 December 2008) and for an application report (by 20 August 2011). No proposal to amend
  the Regulation is pending on 11 December 2026; privacy and defamation stay excluded
  (Art. 1(2)(g)) and are governed by national conflict rules.

## What is modelled

A decision procedure `applicableLaw` returning, for a claim before a court of a Member State,
the country whose law governs the non-contractual obligation:

1. Scope (Art. 1): conflict of laws, civil and commercial matters, the exclusions of
   Art. 1(2)(a) to (g) (family, matrimonial property and succession, negotiable instruments,
   company law, trusts, nuclear damage, privacy and defamation), evidence and procedure
   (Art. 1(3)), Denmark (Art. 1(4)). Damage and obligations likely to arise are included
   (Art. 2).
2. Application in time (Arts. 31 and 32, C-412/10 Homawoo).
3. Freedom of choice (Art. 14), barred for Art. 6 (Art. 6(4)) and Art. 8 (Art. 8(3)).
4. The objective rules: general rule (Art. 4), product liability (Art. 5), unfair competition
   and restriction of competition (Art. 6), environmental damage (Art. 7), intellectual property
   (Arts. 8 and 13), industrial action (Art. 9), unjust enrichment (Art. 10), negotiorum gestio
   (Art. 11), culpa in contrahendo (Art. 12).

Common rules: the issues governed by the applicable law (Art. 15), overriding mandatory
provisions (Art. 16) and the mandatory rules preserved by Art. 14(2) and (3), rules of safety
and conduct (Art. 17), direct action against the insurer (Art. 18), subrogation (Art. 19),
multiple liability (Art. 20), formal validity (Art. 21), burden and mode of proof (Art. 22),
habitual residence (Art. 23), exclusion of renvoi (Art. 24), public policy (Art. 26), and the
dates of Arts. 29, 30 and 32. Universal application (Art. 3): the designated law may be that of
a third country.

States with several legal systems (Art. 25), the relationship with other Union conflict rules
and with international conventions (Arts. 27 and 28, such as the Hague Convention of 4 May 1971
on traffic accidents, which prevails in the Member States party to it) and the publication of
Art. 29(2) are modelled in the last section; which conventions exist is an input.

## Case law

* C-412/10 Homawoo (17 November 2011): the Regulation entered into force on 20 August 2007
  (Art. 297 TFEU, publication on 31 July 2007), but Arts. 31 and 32 make it apply only to events
  giving rise to damage occurring after 11 January 2009; the date of the proceedings and the
  date on which the court determines the applicable law are irrelevant.
* C-350/14 Lazar (10 December 2015): under Art. 4(1) the damage suffered by close relatives,
  residing in another Member State, of a person who died in a road accident is an "indirect
  consequence"; the law of the place of the accident (the direct damage) applies.

## Assumptions

* Places (damage, event, market, protection, act, enrichment) and findings of fact (closer
  connection, close relationship, foreseeability, whether a market is directly and
  substantially affected) are inputs. A finding of a manifestly closer connection is an
  `Option Country`; it is the same for every escape clause (Arts. 4(3), 5(2), 10(4), 11(4),
  12(2)(c)) because only one obligation is classified at a time.
* Habitual residences are inputs at the time each article names (Art. 4(2): when the damage
  occurs; Arts. 10(2), 11(2), 12(2)(b): when the event occurs); `habitualResidence` computes
  them under Art. 23.
* Art. 5(1): when the product was marketed in none of the three countries, the text is silent;
  the general rule of Art. 4(1) (damage country) applies. "Could not reasonably foresee" is an
  input about the country selected under points (a) to (c).
* Art. 6(4) bars a choice under Art. 14 for every obligation under Art. 6, including the
  bilateral unfair competition cases that Art. 6(2) sends to Art. 4 ("the law applicable under
  this Article"). Some authors allow a choice in the Art. 6(2) cases;
  `art62_choice_other_reading` shows what that reading changes.
* Art. 12(2): point (b) (common habitual residence) prevails over point (a), and point (c) over
  both, as in Art. 4.
* Arts. 31 and 32: the Regulation applies to events occurring on or after 11 January 2009, the
  date from which it "shall apply" (Art. 32). Homawoo says "after 11 January 2009";
  `readings_differ_only_on_11_January_2009` proves that the two readings differ on that day only.
* Art. 23(1), second subparagraph (branch) is read as applying to companies and other bodies,
  the subject of paragraph 1.
* A choice under Art. 14 is taken to be expressed or demonstrated with reasonable certainty;
  third parties' rights (Art. 14(1), last sentence) are not modelled.
-/

namespace EuLaw.CivilJustice.RomeII

open EuLaw.Time

/-! ## Countries -/

/-- Countries whose law may be designated: the 27 Member States of the Union and some third
    countries. Any law may be designated, whether or not of a Member State (Art. 3). -/
inductive Country where
  | AT | BE | BG | HR | CY | CZ | DK | EE | FI | FR | DE | EL | HU | IE | IT | LV | LT | LU | MT
  | NL | PL | PT | RO | SK | SI | ES | SE
  | UK | US | CH | NO | CN | JP | TR | other
  deriving DecidableEq, Repr

/-- "Member State" for the purposes of the Regulation: any Member State other than Denmark
    (Art. 1(4)). Third countries are not Member States. -/
def Country.isMS : Country → Bool
  | .DK | .UK | .US | .CH | .NO | .CN | .JP | .TR | .other => false
  | _ => true

/-! ## Scope (Arts. 1 and 2) -/

/-- The nature of the matter (Art. 1(1)): only civil and commercial matters are covered; not
    revenue, customs or administrative matters, nor State liability for acta iure imperii. -/
inductive Matter where
  | civilCommercial | revenue | customs | administrative | actaIureImperii
  deriving DecidableEq, Repr

/-- The exclusions of Art. 1(2)(a) to (g). -/
inductive Exclusion where
  /-- Art. 1(2)(a): family relationships, including maintenance obligations. -/
  | family
  /-- Art. 1(2)(b): matrimonial property regimes, comparable regimes, wills and succession. -/
  | matrimonialPropertySuccession
  /-- Art. 1(2)(c): bills of exchange, cheques, promissory notes, negotiable instruments. -/
  | negotiableInstrument
  /-- Art. 1(2)(d): the law of companies and other bodies (creation, capacity, internal
      organisation, winding-up, liability of officers, members and statutory auditors). -/
  | companyLaw
  /-- Art. 1(2)(e): relations between settlors, trustees and beneficiaries of a voluntary
      trust. -/
  | trust
  /-- Art. 1(2)(f): nuclear damage. -/
  | nuclearDamage
  /-- Art. 1(2)(g): violations of privacy and rights relating to personality, including
      defamation. -/
  | privacyDefamation
  deriving DecidableEq, Repr

/-! ## Kinds of non-contractual obligation (Chapters II and III) -/

/-- Data of a claim for damage caused by a restriction of competition (Art. 6(3)). -/
structure RestrictionClaim where
  /-- The market, affected or likely to be affected, for which damage is claimed
      (Art. 6(3)(a)). -/
  market : Country
  /-- All the countries whose market is, or is likely to be, affected (Art. 6(3)(b)). -/
  affectedMarkets : List Country
  /-- The markets directly and substantially affected (Art. 6(3)(b)). -/
  substantiallyAffected : List Country
  /-- The claimant sues in the court of the domicile of the defendant (Art. 6(3)(b)). -/
  suedAtDefendantDomicile : Bool
  /-- With several defendants: the restriction relied on against each of them directly and
      substantially affects the market of the forum (Art. 6(3)(b), second half). True for a
      single defendant. -/
  eachDefendantAffectsForum : Bool := true
  /-- The claimant chooses to base the claim on the law of the court seised (Art. 6(3)(b)). -/
  optsForLexFori : Bool
  deriving DecidableEq, Repr

/-- The kind of non-contractual obligation, with the connecting facts specific to each rule
    (Arts. 4 to 12). -/
inductive Kind where
  /-- Tort/delict under the general rule (Art. 4). -/
  | tort
  /-- Damage caused by a product (Art. 5): country of acquisition, countries where the product
      was marketed, and whether the person liable could not reasonably foresee the marketing in
      the country selected under Art. 5(1)(a) to (c). -/
  | product (acquisition : Country) (marketedIn : List Country) (unforeseeable : Bool)
  /-- Unfair competition (Art. 6(1) and (2)): country where competitive relations or the
      collective interests of consumers are affected, and whether the act affects exclusively
      the interests of a specific competitor. -/
  | unfairCompetition (affected : Country) (specificCompetitor : Bool)
  /-- Restriction of competition (Art. 6(3)). -/
  | restriction (r : RestrictionClaim)
  /-- Environmental damage, or damage to persons or property resulting from it (Art. 7), and
      whether the person seeking compensation chooses the law of the event. -/
  | environmental (victimChoosesEvent : Bool)
  /-- Infringement of an intellectual property right (Art. 8): country for which protection is
      claimed; for a unitary Community right, the country where the act of infringement was
      committed (Art. 8(2)). -/
  | ip (protection : Country) (unitaryInfringement : Option Country)
  /-- Industrial action, pending or carried out (Art. 9): country where the action is to be,
      or has been, taken. -/
  | industrialAction (actionCountry : Country)
  /-- Unjust enrichment (Art. 10): law of a closely connected relationship between the parties,
      and country where the enrichment took place. -/
  | unjustEnrichment (relationshipLaw : Option Country) (enrichmentCountry : Country)
  /-- Negotiorum gestio (Art. 11): law of a closely connected relationship, and country where
      the act was performed. -/
  | negotiorumGestio (relationshipLaw : Option Country) (actCountry : Country)
  /-- Culpa in contrahendo (Art. 12): law that applies, or would have applied, to the contract,
      when it can be determined (Art. 12(1)). -/
  | culpaInContrahendo (contractLaw : Option Country)
  deriving DecidableEq, Repr

/-! ## Freedom of choice (Art. 14) -/

/-- When the agreement on the applicable law was entered into (Art. 14(1)(a) and (b)). -/
inductive Timing where
  | afterEvent | beforeEvent
  deriving DecidableEq, Repr

/-- An agreement choosing the applicable law (Art. 14(1)). -/
structure Choice where
  /-- The chosen law. -/
  law : Country
  /-- Entered into after or before the event giving rise to the damage. -/
  timing : Timing
  /-- All the parties pursue a commercial activity (Art. 14(1)(b)). -/
  allCommercial : Bool := false
  /-- The agreement was freely negotiated (Art. 14(1)(b)). -/
  freelyNegotiated : Bool := false
  deriving DecidableEq, Repr

/-- Art. 14(1): a choice is valid if made after the event giving rise to the damage (point (a)),
    or before it by an agreement freely negotiated where all the parties pursue a commercial
    activity (point (b)). -/
def Choice.valid (ch : Choice) : Bool :=
  match ch.timing with
  | .afterEvent => true
  | .beforeEvent => ch.allCommercial && ch.freelyNegotiated

/-- Arts. 6(4) and 8(3): the law applicable under Art. 6 or Art. 8 may not be derogated from by
    an agreement under Art. 14. -/
def Kind.choiceBarred : Kind → Bool
  | .unfairCompetition _ _ | .restriction _ | .ip _ _ => true
  | _ => false

/-! ## The claim -/

/-- A claim before a court, with the facts that connect it to countries. Habitual residences
    are those of Art. 23 (see `habitualResidence`). -/
structure Claim where
  /-- The Member State of the court seised. -/
  forum : Country
  /-- Art. 1(1): the situation involves a conflict of laws. -/
  conflictOfLaws : Bool := true
  /-- Art. 1(1): civil and commercial matters. -/
  matter : Matter := .civilCommercial
  /-- Art. 1(2): an excluded matter, if any. -/
  exclusion : Option Exclusion := none
  /-- Arts. 4 to 12: the kind of obligation. -/
  kind : Kind
  /-- Art. 31: date of the event giving rise to the damage. -/
  eventDate : Date
  /-- Date on which proceedings were brought; irrelevant (C-412/10 Homawoo). -/
  proceedingsDate : Date := eventDate
  /-- Art. 2(2) and (3): the obligation, event or damage is only likely to arise. -/
  onlyLikely : Bool := false
  /-- Habitual residence of the person claimed to be liable (Art. 23). -/
  liable : Country
  /-- Habitual residence of the person sustaining damage (Art. 23). -/
  victim : Country
  /-- Art. 4(1): country in which the (direct) damage occurs. -/
  damageCountry : Country
  /-- Art. 4(1): countries of the indirect consequences; irrelevant (C-350/14 Lazar). -/
  indirectConsequences : List Country := []
  /-- Arts. 7 and 17: country in which the event giving rise to the damage occurred. -/
  eventCountry : Country := damageCountry
  /-- Arts. 4(3), 5(2), 10(4), 11(4), 12(2)(c): a country with which the obligation is
      manifestly more closely connected, if the court so finds. -/
  closer : Option Country := none
  /-- Art. 14: an agreement on the applicable law, if any. -/
  choice : Option Choice := none
  deriving Repr

/-- Art. 1: the claim falls within the material scope: a situation involving a conflict of
    laws, a civil or commercial matter (Art. 1(1)), not excluded by Art. 1(2), before a court of
    a Member State bound by the Regulation (Art. 1(4): not Denmark). Obligations that are only
    likely to arise are included (Art. 2(2)). -/
def Claim.inScope (c : Claim) : Bool :=
  c.conflictOfLaws && c.matter == .civilCommercial && c.exclusion.isNone && c.forum.isMS

/-! ## Application in time (Arts. 31 and 32) -/

/-- Entry into force: 20 August 2007, the twentieth day following publication in the Official
    Journal on 31 July 2007 (Art. 297(1) TFEU), as there is no specific provision
    (C-412/10 Homawoo). -/
def entryIntoForce : Date := ⟨2007, 8, 20⟩

/-- Art. 32: the Regulation applies from 11 January 2009. -/
def applicationDate : Date := ⟨2009, 1, 11⟩

/-- Art. 32: Art. 29 applies from 11 July 2008. -/
def art29ApplicationDate : Date := ⟨2008, 7, 11⟩

/-- Arts. 31 and 32 as read in C-412/10 Homawoo: the Regulation applies to events giving rise to
    damage occurring from 11 January 2009 (assumption: that day included). -/
def appliesInTime (event : Date) : Bool := decide (applicationDate ≤ event)

/-- Arts. 31 and 32, other reading (strictly after 11 January 2009, the wording of the Homawoo
    ruling). -/
def appliesInTimeStrict (event : Date) : Bool := decide (applicationDate < event)

/-! ## General rule (Art. 4) -/

/-- Art. 4(1) and (2): the law of the common habitual residence of the person claimed to be
    liable and the person sustaining damage at the time of the damage (Art. 4(2)); otherwise
    the law of the country in which the damage occurs, irrespective of the country of the event
    and of the indirect consequences (Art. 4(1)). -/
def art4Base (damage liable victim : Country) : Country :=
  if liable = victim then liable else damage

/-- Art. 4(3): a manifestly closer connection, found by the court, displaces Art. 4(1) and (2). -/
def escape (closer : Option Country) (base : Country) : Country :=
  closer.getD base

/-- Art. 4: general rule for torts/delicts. -/
def art4 (damage liable victim : Country) (closer : Option Country) : Country :=
  escape closer (art4Base damage liable victim)

/-! ## Product liability (Art. 5) -/

/-- Art. 5(1)(a) to (c): the first of the victim's habitual residence, the country of
    acquisition and the country of the damage in which the product was marketed. `none` if the
    product was marketed in none of them. -/
def art5Cascade (victim acquisition damage : Country) (marketedIn : List Country) :
    Option Country :=
  if victim ∈ marketedIn then some victim
  else if acquisition ∈ marketedIn then some acquisition
  else if damage ∈ marketedIn then some damage
  else none

/-- Art. 5(1), second subparagraph: the law of the habitual residence of the person claimed to
    be liable if he or she could not reasonably foresee the marketing of the product in the
    country selected under points (a) to (c). Assumption: if no country is selected, the
    general rule of Art. 4(1) (country of the damage). -/
def art5Para1 (liable victim acquisition damage : Country) (marketedIn : List Country)
    (unforeseeable : Bool) : Country :=
  match art5Cascade victim acquisition damage marketedIn with
  | some c => if unforeseeable then liable else c
  | none => damage

/-- Art. 5: product liability, without prejudice to Art. 4(2) (common habitual residence
    first), with the escape clause of Art. 5(2). -/
def art5 (liable victim acquisition damage : Country) (marketedIn : List Country)
    (unforeseeable : Bool) (closer : Option Country) : Country :=
  escape closer
    (if liable = victim then liable
     else art5Para1 liable victim acquisition damage marketedIn unforeseeable)

/-! ## Competition (Art. 6) -/

/-- Art. 6(3)(b): the claimant may base the claim on the law of the court seised if the market
    is affected in more than one country, the claimant sues in the court of the defendant's
    domicile, the forum is a Member State whose market is directly and substantially affected,
    and, with several defendants, the restriction relied on against each of them directly and
    substantially affects that market. -/
def RestrictionClaim.lexForiAvailable (r : RestrictionClaim) (forum : Country) : Bool :=
  decide (2 ≤ r.affectedMarkets.eraseDups.length) && r.suedAtDefendantDomicile && forum.isMS
    && r.substantiallyAffected.contains forum && r.eachDefendantAffectsForum

/-- Art. 6(3): the law of the country whose market is affected (point (a)), or the law of the
    court seised if the claimant validly so chooses (point (b)). -/
def art63 (forum : Country) (r : RestrictionClaim) : Country :=
  if r.optsForLexFori && r.lexForiAvailable forum then forum else r.market

/-! ## Environmental damage (Art. 7) -/

/-- Art. 7: the law determined under Art. 4(1) (country of the damage), unless the person
    seeking compensation chooses the law of the country of the event giving rise to the
    damage. Art. 4(2) and (3) are not referred to. -/
def art7 (damage event : Country) (victimChoosesEvent : Bool) : Country :=
  if victimChoosesEvent then event else damage

/-! ## Intellectual property (Art. 8) -/

/-- Art. 8(1) and (2): the law of the country for which protection is claimed; for a unitary
    Community right, for questions not governed by the Union instrument, the law of the
    country in which the act of infringement was committed. -/
def art8 (protection : Country) (unitaryInfringement : Option Country) : Country :=
  unitaryInfringement.getD protection

/-! ## Industrial action (Art. 9) -/

/-- Art. 9: without prejudice to Art. 4(2), the law of the country where the industrial action
    is to be, or has been, taken. There is no escape clause. -/
def art9 (liable victim actionCountry : Country) : Country :=
  if liable = victim then liable else actionCountry

/-! ## Unjust enrichment, negotiorum gestio, culpa in contrahendo (Arts. 10 to 12) -/

/-- Arts. 10(1) to (3) and 11(1) to (3): the law of the closely connected relationship between
    the parties; failing that, the common habitual residence when the event occurs; failing
    that, the country of the enrichment (Art. 10(3)) or of the act (Art. 11(3)). -/
def cascade3 (relationshipLaw : Option Country) (liable victim place : Country) : Country :=
  match relationshipLaw with
  | some l => l
  | none => if liable = victim then liable else place

/-- Art. 10: unjust enrichment, including payment of amounts wrongly received, with the escape
    clause of Art. 10(4). -/
def art10 (relationshipLaw : Option Country) (liable victim enrichment : Country)
    (closer : Option Country) : Country :=
  escape closer (cascade3 relationshipLaw liable victim enrichment)

/-- Art. 11: negotiorum gestio (act performed without due authority in connection with the
    affairs of another person), with the escape clause of Art. 11(4). -/
def art11 (relationshipLaw : Option Country) (liable victim act : Country)
    (closer : Option Country) : Country :=
  escape closer (cascade3 relationshipLaw liable victim act)

/-- Art. 12: culpa in contrahendo. The law that applies, or would have applied, to the contract
    (Art. 12(1)); failing that, the common habitual residence (Art. 12(2)(b)), else the country
    of the damage (Art. 12(2)(a)), displaced by a manifestly closer connection
    (Art. 12(2)(c)). The escape of point (c) only operates under paragraph 2. -/
def art12 (contractLaw : Option Country) (damage liable victim : Country)
    (closer : Option Country) : Country :=
  match contractLaw with
  | some l => l
  | none => escape closer (art4Base damage liable victim)

/-! ## The objective applicable law and the decision procedure -/

/-- The law applicable in the absence of a valid choice: Arts. 4 to 12. An IP infringement is
    always governed by Art. 8, also for the obligations of Chapter III (Art. 13). An act of
    unfair competition affecting exclusively a specific competitor is governed by Art. 4
    (Art. 6(2)). -/
def Claim.objectiveLaw (c : Claim) : Country :=
  match c.kind with
  | .tort => art4 c.damageCountry c.liable c.victim c.closer
  | .product acq mkt unf => art5 c.liable c.victim acq c.damageCountry mkt unf c.closer
  | .unfairCompetition aff spec =>
      if spec then art4 c.damageCountry c.liable c.victim c.closer else aff
  | .restriction r => art63 c.forum r
  | .environmental opt => art7 c.damageCountry c.eventCountry opt
  | .ip prot uni => art8 prot uni
  | .industrialAction a => art9 c.liable c.victim a
  | .unjustEnrichment rel enr => art10 rel c.liable c.victim enr c.closer
  | .negotiorumGestio rel act => art11 rel c.liable c.victim act c.closer
  | .culpaInContrahendo k => art12 k c.damageCountry c.liable c.victim c.closer

/-- Art. 14 with Arts. 6(4) and 8(3): the chosen law if the agreement is valid and choice is
    not barred, otherwise the objective law. -/
def Claim.lawWithChoice (c : Claim) : Country :=
  match c.choice with
  | some ch => if ch.valid && !c.kind.choiceBarred then ch.law else c.objectiveLaw
  | none => c.objectiveLaw

/-- The result of the decision procedure (Arts. 1, 3, 31 and 32). -/
inductive Outcome where
  /-- Outside the material scope (Art. 1). -/
  | outsideScope
  /-- The event giving rise to the damage occurred before 11 January 2009 (Arts. 31 and 32). -/
  | beforeApplication
  /-- The law of this country applies, whether or not it is a Member State (Art. 3), without
      its rules of private international law (Art. 24). -/
  | law (c : Country)
  deriving DecidableEq, Repr

/-- The law applicable to a non-contractual obligation under the Regulation: scope (Art. 1),
    application in time (Arts. 31 and 32), freedom of choice (Art. 14) and Arts. 4 to 13. -/
def applicableLaw (c : Claim) : Outcome :=
  if !c.inScope then .outsideScope
  else if !appliesInTime c.eventDate then .beforeApplication
  else .law c.lawWithChoice

/-! ## Mandatory rules (Arts. 14(2), 14(3) and 16) -/

/-- Mandatory provisions that a choice of law cannot set aside (Arts. 14(2), 14(3) and 16). -/
structure MandatoryRules where
  /-- Art. 14(2): the country whose provisions that cannot be derogated from by agreement still
      apply, if all relevant elements are located there and another law was chosen. -/
  domesticOf : Option Country
  /-- Art. 14(3): Community law provisions that cannot be derogated from by agreement apply
      (all elements in Member States, law of a non-Member State chosen). -/
  unionLaw : Bool
  /-- Art. 16: the overriding mandatory provisions of the forum always apply. -/
  forumOverriding : Bool
  deriving DecidableEq, Repr

/-- Arts. 14(2), 14(3) and 16, given the chosen law and the countries where all the elements
    relevant to the situation at the time of the event are located. -/
def mandatoryRules (chosen : Country) (elements : List Country) : MandatoryRules :=
  { domesticOf :=
      match elements with
      | e :: rest => if rest.all (· == e) && e != chosen then some e else none
      | [] => none
    unionLaw := !elements.isEmpty && elements.all Country.isMS && !chosen.isMS
    forumOverriding := true }

/-! ## Scope of the applicable law, form and proof (Arts. 1(3), 15, 21, 22) -/

/-- Issues arising in a claim (Art. 15(a) to (h), Arts. 1(3), 21 and 22). -/
inductive Issue where
  /-- Art. 15(a): basis and extent of liability, persons who may be held liable. -/
  | basisOfLiability
  /-- Art. 15(b): exemption, limitation and division of liability. -/
  | exemptionLimitation
  /-- Art. 15(c): existence, nature and assessment of damage or remedy. -/
  | damageAssessment
  /-- Art. 15(d): measures to prevent or terminate injury, within the court's procedural
      powers. -/
  | preventiveMeasures
  /-- Art. 15(e): transferability of the right to claim, including by inheritance. -/
  | transferability
  /-- Art. 15(f): persons entitled to compensation for damage sustained personally. -/
  | personsEntitled
  /-- Art. 15(g): liability for the acts of another person. -/
  | vicariousLiability
  /-- Art. 15(h): extinction, prescription and limitation (commencement, interruption,
      suspension). -/
  | prescription
  /-- Art. 22(1): presumptions of law and burden of proof. -/
  | burdenOfProof
  /-- Art. 1(3): evidence and procedure, excluded from the Regulation. -/
  | evidenceProcedure
  /-- Art. 21: formal validity of a unilateral act. -/
  | formalValidity
  deriving DecidableEq, Repr

/-- Which law governs an issue (Arts. 1(3), 15 and 21). -/
inductive Governing where
  /-- The law applicable to the non-contractual obligation. -/
  | lexCausae
  /-- The law of the forum (outside the Regulation). -/
  | lexFori
  /-- The law applicable to the obligation or that of the place where the act is performed,
      alternatively. -/
  | lexCausaeOrPlaceOfAct
  deriving DecidableEq, Repr

/-- Arts. 15, 22(1), 1(3) and 21: the law governing each issue. -/
def Issue.governedBy : Issue → Governing
  | .evidenceProcedure => .lexFori
  | .formalValidity => .lexCausaeOrPlaceOfAct
  | _ => .lexCausae

/-- Art. 21: a unilateral act relating to a non-contractual obligation is formally valid if it
    satisfies the formal requirements of the law governing the obligation or of the law of the
    country in which the act is performed. -/
def formallyValid (underLexCausae underPlaceOfAct : Bool) : Bool :=
  underLexCausae || underPlaceOfAct

/-- Art. 22(2): an act may be proved by any mode of proof recognised by the law of the forum,
    or by a law under Art. 21 under which the act is formally valid, provided the forum can
    administer that mode of proof. -/
def modeOfProofAdmissible (recognisedByForum recognisedByValidatingLaw administrable : Bool) :
    Bool :=
  recognisedByForum || (recognisedByValidatingLaw && administrable)

/-! ## Other common rules (Arts. 17 to 20, 24, 26) -/

/-- Art. 17: in assessing the conduct of the person claimed to be liable, account is taken, as
    a matter of fact, of the rules of safety and conduct in force at the place and time of the
    event giving rise to the liability. -/
def Claim.safetyRules (c : Claim) : Country × Date := (c.eventCountry, c.eventDate)

/-- Art. 18: the person who suffered damage may sue the insurer of the person liable directly
    if the law applicable to the non-contractual obligation or the law applicable to the
    insurance contract so provides. -/
def directActionAvailable (underLexCausae underInsuranceLaw : Bool) : Bool :=
  underLexCausae || underInsuranceLaw

/-- Art. 19: whether, and to what extent, a third person who satisfies the creditor may exercise
    the creditor's rights against the debtor is governed by the law governing the third
    person's duty to satisfy the creditor (not the law of the creditor-debtor relationship). -/
def subrogationLaw (thirdPersonDutyLaw _creditorDebtorLaw : Country) : Country :=
  thirdPersonDutyLaw

/-- Art. 20: the right of a debtor who has satisfied the claim to demand compensation from the
    other debtors is governed by the law applicable to that debtor's non-contractual obligation
    towards the creditor. -/
def recourseLaw (payingDebtorLaw _otherDebtorLaw : Country) : Country :=
  payingDebtorLaw

/-- Art. 24: the rules applied are those of the designated country other than its rules of
    private international law: a referral by those rules (renvoi) is ignored. -/
def substantiveLawApplied (designated _referredToByItsPIL : Country) : Country := designated

/-- Art. 26: a provision of the designated law may be refused only if its application is
    manifestly incompatible with the public policy of the forum. -/
def mayRefuseOnPublicPolicy (manifestlyIncompatible : Bool) : Bool := manifestlyIncompatible

/-! ## Habitual residence (Art. 23) -/

/-- A party, for the purposes of Art. 23. -/
inductive Party where
  /-- A company or other body, corporate or unincorporated: place of central administration,
      and the location of the branch, agency or other establishment in the course of whose
      operation the event occurs or the damage arises, if any (Art. 23(1)). -/
  | body (centralAdministration : Country) (branch : Option Country)
  /-- A natural person: habitual residence as a fact, and principal place of business
      (Art. 23(2)). -/
  | natural (residence : Country) (principalPlaceOfBusiness : Option Country)
  deriving DecidableEq, Repr

/-- Art. 23: habitual residence. A body: its branch if the event or damage arises in the course
    of the branch's operation, else its central administration (Art. 23(1)). A natural person
    acting in the course of business: principal place of business (Art. 23(2)); otherwise the
    factual habitual residence. -/
def habitualResidence (p : Party) (actingInBusiness : Bool) : Country :=
  match p with
  | .body ca br => br.getD ca
  | .natural r ppb => if actingInBusiness then ppb.getD r else r

/-! ## Final provisions (Arts. 29 and 30) -/

/-- Art. 29(1): Member States notify the Commission of the conventions of Art. 28(1) by
    11 July 2008. -/
def conventionNotificationDeadline : Date := ⟨2008, 7, 11⟩

/-- Art. 30(1): the Commission's report on the application of the Regulation is due not later
    than 20 August 2011. -/
def applicationReportDeadline : Date := ⟨2011, 8, 20⟩

/-- Art. 30(2): the study on privacy and rights relating to personality is due not later than
    31 December 2008. -/
def privacyStudyDeadline : Date := ⟨2008, 12, 31⟩

/-! ## Theorems -/

/-- Helper for Art. 14: with no choice, the law is the objective law. -/
theorem lawWithChoice_none (c : Claim) (h : c.choice = none) :
    c.lawWithChoice = c.objectiveLaw := by
  simp [Claim.lawWithChoice, h]

/-- Arts. 6(4), 8(3): for unfair competition, restriction of competition and IP infringement, a
    choice of law, valid or not, never changes the applicable law. -/
theorem choice_irrelevant_of_barred (c : Claim) (h : c.kind.choiceBarred = true) :
    c.lawWithChoice = c.objectiveLaw := by
  unfold Claim.lawWithChoice
  cases c.choice <;> simp [h]

/-- Art. 6(3) and 6(4): for a restriction of competition, the applicable law is the same with
    or without an agreement under Art. 14. -/
theorem art63_choice_never_changes (c : Claim) (r : RestrictionClaim) (h : c.kind = .restriction r)
    (ch : Option Choice) :
    applicableLaw { c with choice := ch } = applicableLaw { c with choice := none } := by
  have hb : c.kind.choiceBarred = true := by simp [h, Kind.choiceBarred]
  simp only [applicableLaw, Claim.inScope]
  rw [choice_irrelevant_of_barred { c with choice := ch } hb,
    choice_irrelevant_of_barred { c with choice := none } hb]
  rfl

/-- Arts. 8(3) and 13: for an IP infringement, the applicable law is the same with or without
    an agreement under Art. 14, and is the law given by Art. 8. -/
theorem art8_choice_never_changes (c : Claim) (prot : Country) (uni : Option Country)
    (h : c.kind = .ip prot uni) (ch : Option Choice) :
    applicableLaw { c with choice := ch } = applicableLaw { c with choice := none } := by
  have hb : c.kind.choiceBarred = true := by simp [h, Kind.choiceBarred]
  simp only [applicableLaw, Claim.inScope]
  rw [choice_irrelevant_of_barred { c with choice := ch } hb,
    choice_irrelevant_of_barred { c with choice := none } hb]
  rfl

/-- Art. 14(1): outside Arts. 6 and 8, a valid choice prevails over the objective rules. -/
theorem valid_choice_prevails (c : Claim) (ch : Choice) (hc : c.choice = some ch)
    (hv : ch.valid = true) (hb : c.kind.choiceBarred = false) :
    c.lawWithChoice = ch.law := by
  simp [Claim.lawWithChoice, hc, hv, hb]

/-- Art. 14(1)(a): an agreement made after the event is always valid. -/
theorem after_event_choice_valid (ch : Choice) (h : ch.timing = .afterEvent) :
    ch.valid = true := by
  simp [Choice.valid, h]

/-- Art. 14(1)(b): an agreement made before the event is invalid unless all the parties pursue
    a commercial activity (for example when one party is a consumer). -/
theorem before_event_choice_needs_commercial (ch : Choice) (h : ch.timing = .beforeEvent)
    (hc : ch.allCommercial = false) : ch.valid = false := by
  simp [Choice.valid, h, hc]

/-- Art. 4(2): a common habitual residence overrides the country of the damage (Art. 4(1)),
    unless the escape clause applies. -/
theorem art4_common_residence_overrides (damage r : Country) :
    art4 damage r r none = r := by
  simp [art4, escape, art4Base]

/-- Art. 4(1): without a common habitual residence or closer connection, the law of the country
    of the damage applies, whatever the country of the event. -/
theorem art4_lex_loci_damni (damage liable victim : Country) (h : liable ≠ victim) :
    art4 damage liable victim none = damage := by
  simp [art4, escape, art4Base, h]

/-- Art. 4(3): a manifestly closer connection prevails over Arts. 4(1) and 4(2). -/
theorem art4_escape (damage liable victim k : Country) :
    art4 damage liable victim (some k) = k := by
  simp [art4, escape]

/-- Art. 4(3) counterexample: both parties habitually resident in Germany, damage in France and
    a pre-existing contract governed by French law: the escape clause displaces the common
    habitual residence of Art. 4(2). -/
theorem art4_escape_displaces_art42 :
    art4 .FR .DE .DE (some .FR) = .FR ∧ art4 .FR .DE .DE none = .DE := by
  decide

/-- Art. 4: the result is one of the damage country, the common habitual residence or the
    closer connection country. -/
theorem art4_mem (damage liable victim : Country) (closer : Option Country) :
    art4 damage liable victim closer = damage ∨ art4 damage liable victim closer = liable ∨
      closer = some (art4 damage liable victim closer) := by
  unfold art4 escape art4Base
  cases closer with
  | some k => simp
  | none => by_cases h : liable = victim <;> simp [h]

/-- Art. 7: the victim's option never yields a law other than the two candidates, the law of
    the country of the damage (Art. 4(1)) and that of the event. -/
theorem art7_mem (damage event : Country) (opt : Bool) :
    art7 damage event opt = damage ∨ art7 damage event opt = event := by
  cases opt <;> simp [art7]

/-- Art. 7 counterexample to the general rule: with a common habitual residence in Austria,
    damage in Germany and the event in the Czech Republic, Art. 4 gives Austrian law but Art. 7
    gives German law or, at the victim's option, Czech law (Art. 4(2) is not referred to). -/
theorem art7_ignores_common_residence :
    art4 .DE .AT .AT none = .AT ∧ art7 .DE .CZ false = .DE ∧ art7 .DE .CZ true = .CZ := by
  decide

/-- Art. 6(3): the law applicable to a restriction of competition is that of the affected
    market or, at the claimant's option, that of the forum. -/
theorem art63_mem (forum : Country) (r : RestrictionClaim) :
    art63 forum r = r.market ∨ art63 forum r = forum := by
  unfold art63
  split <;> simp

/-- Art. 6(3)(b): if the market is affected in only one country, the claimant cannot opt for
    the law of the forum. -/
theorem art63_single_market (forum : Country) (r : RestrictionClaim)
    (h : r.affectedMarkets.eraseDups.length < 2) : art63 forum r = r.market := by
  have : ¬ 2 ≤ r.affectedMarkets.eraseDups.length := by omega
  simp [art63, RestrictionClaim.lexForiAvailable, this]

/-- Art. 9: there is no escape clause: the closer connection finding is irrelevant. -/
theorem art9_no_escape (c : Claim) (a : Country) (h : c.kind = .industrialAction a)
    (k : Option Country) : { c with closer := k }.objectiveLaw = c.objectiveLaw := by
  simp [Claim.objectiveLaw, h]

/-- Art. 9: without a common habitual residence, the law of the country of the industrial
    action applies. -/
theorem art9_action_country (liable victim a : Country) (h : liable ≠ victim) :
    art9 liable victim a = a := by
  simp [art9, h]

/-- Art. 5(1)(a): if the product was marketed in the victim's country of habitual residence and
    that was foreseeable, without common residence or escape, that law applies, even if the
    product was acquired and the damage occurred elsewhere. -/
theorem art5_victim_residence (liable victim acq damage : Country) (mk : List Country)
    (hlv : liable ≠ victim) (hm : victim ∈ mk) :
    art5 liable victim acq damage mk false none = victim := by
  simp [art5, escape, art5Para1, art5Cascade, hlv, hm]

/-- Art. 5(1), second subparagraph: if the marketing in the selected country was not
    reasonably foreseeable, the law of the habitual residence of the person liable applies. -/
theorem art5_unforeseeable (liable victim acq damage : Country) (mk : List Country)
    (hm : victim ∈ mk ∨ acq ∈ mk ∨ damage ∈ mk) :
    art5 liable victim acq damage mk true none = liable := by
  unfold art5 escape art5Para1 art5Cascade
  by_cases hlv : liable = victim
  · simp [hlv]
  · by_cases h1 : victim ∈ mk
    · simp [hlv, h1]
    · by_cases h2 : acq ∈ mk
      · simp [hlv, h1, h2]
      · have h3 : damage ∈ mk := by
          rcases hm with h | h | h
          · exact absurd h h1
          · exact absurd h h2
          · exact h
        simp [hlv, h1, h2, h3]

/-- Art. 5: the result is the closer connection country or one of the four connecting
    countries (person liable, victim, acquisition, damage). -/
theorem art5_mem (liable victim acq damage : Country) (mk : List Country) (unf : Bool)
    (closer : Option Country) :
    let r := art5 liable victim acq damage mk unf closer
    closer = some r ∨ r = liable ∨ r = victim ∨ r = acq ∨ r = damage := by
  simp only
  unfold art5 escape art5Para1 art5Cascade
  cases closer with
  | some k => simp
  | none =>
    by_cases hlv : liable = victim
    · simp [hlv]
    · by_cases h1 : victim ∈ mk <;> by_cases h2 : acq ∈ mk <;> by_cases h3 : damage ∈ mk <;>
        cases unf <;> simp [hlv, h1, h2, h3]

/-- Art. 12: when the law of the (intended) contract can be determined, it governs, and the
    escape clause of Art. 12(2)(c) does not operate. -/
theorem art12_contract_law (l damage liable victim : Country) (closer : Option Country) :
    art12 (some l) damage liable victim closer = l := by
  simp [art12]

/-- Art. 10(1): the law of a closely connected relationship prevails over the common habitual
    residence (Art. 10(2)) and the place of enrichment (Art. 10(3)). -/
theorem art10_relationship (l liable victim enr : Country) :
    art10 (some l) liable victim enr none = l := by
  simp [art10, escape, cascade3]

/-- Arts. 31 and 32 (C-412/10 Homawoo): the Regulation does not apply to an event between its
    entry into force (20 August 2007) and 11 January 2009. -/
theorem not_applicable_between_entry_into_force_and_application (d : Date)
    (h : d.toDays < applicationDate.toDays) : appliesInTime d = false := by
  simp only [appliesInTime, decide_eq_false_iff_not]
  intro hle
  exact absurd (show applicationDate.toDays ≤ d.toDays from hle) (by omega)

/-- Arts. 31 and 32: the reading "from 11 January 2009" and the reading "after 11 January 2009"
    differ only for events on 11 January 2009 itself. -/
theorem readings_differ_only_on_11_January_2009 (d : Date)
    (h : appliesInTime d ≠ appliesInTimeStrict d) : d.toDays = applicationDate.toDays := by
  unfold appliesInTime appliesInTimeStrict at h
  have e1 : (applicationDate ≤ d) = (applicationDate.toDays ≤ d.toDays) := rfl
  have e2 : (applicationDate < d) = (applicationDate.toDays < d.toDays) := rfl
  by_cases h1 : applicationDate.toDays ≤ d.toDays <;>
    by_cases h2 : applicationDate.toDays < d.toDays
  all_goals first
    | omega
    | (exfalso; apply h; simp only [e1, e2, h1, h2])

/-- C-412/10 Homawoo: the date on which proceedings are brought has no bearing on the
    applicable law. -/
theorem proceedings_date_irrelevant (c : Claim) (d : Date) :
    applicableLaw { c with proceedingsDate := d } = applicableLaw c := rfl

/-- C-350/14 Lazar: under Art. 4(1), the countries of indirect consequences (such as the
    residence of relatives of a person killed in an accident) have no bearing. -/
theorem indirect_consequences_irrelevant (c : Claim) (l : List Country) :
    applicableLaw { c with indirectConsequences := l } = applicableLaw c := rfl

/-- Art. 2(2) and (3): the Regulation applies in the same way to obligations, events and damage
    that are only likely to arise. -/
theorem likely_damage_same_law (c : Claim) (b : Bool) :
    applicableLaw { c with onlyLikely := b } = applicableLaw c := rfl

/-- Art. 1(2)(g): violations of privacy and rights relating to personality, including
    defamation, are outside the Regulation. -/
theorem defamation_excluded (c : Claim) (h : c.exclusion = some .privacyDefamation) :
    applicableLaw c = .outsideScope := by
  simp [applicableLaw, Claim.inScope, h]

/-- Art. 1(4): a Danish court does not apply the Regulation. -/
theorem danish_court_outside (c : Claim) (h : c.forum = .DK) :
    applicableLaw c = .outsideScope := by
  simp [applicableLaw, Claim.inScope, h, Country.isMS]

/-- Art. 14(2): if all elements are located in one country other than the chosen one, its
    provisions that cannot be derogated from by agreement still apply. -/
theorem art142_domestic (chosen e : Country) (n : Nat) (h : e ≠ chosen) :
    (mandatoryRules chosen (List.replicate (n + 1) e)).domesticOf = some e := by
  simp [mandatoryRules, List.replicate_succ, h]

/-- Art. 16: the overriding mandatory provisions of the forum are never restricted. -/
theorem art16_forum_overriding (chosen : Country) (elements : List Country) :
    (mandatoryRules chosen elements).forumOverriding = true := rfl

/-- Art. 14(3): if the law of a Member State is chosen, the Union-law safeguard is not
    triggered (Union law applies anyway as part of that law). -/
theorem art143_not_if_ms_chosen (chosen : Country) (h : chosen.isMS = true)
    (elements : List Country) : (mandatoryRules chosen elements).unionLaw = false := by
  simp [mandatoryRules, h]

/-- Art. 18: the direct action is available whenever either law provides for it; adding a
    second source never removes it. -/
theorem direct_action_monotone (a b : Bool) (h : a = true ∨ b = true) :
    directActionAvailable a b = true := by
  rcases h with h | h <;> simp [directActionAvailable, h]

/-- Art. 26: without manifest incompatibility with the public policy of the forum, the
    designated law cannot be refused. -/
theorem no_refusal_without_manifest_incompatibility :
    mayRefuseOnPublicPolicy false = false := rfl

/-- Art. 24: the substantive law applied does not depend on where the designated country's
    conflict rules would refer. -/
theorem no_renvoi (d r r' : Country) :
    substantiveLawApplied d r = substantiveLawApplied d r' := rfl

/-- Art. 15 with Art. 1(3): prescription and limitation are governed by the applicable law,
    evidence and procedure by the law of the forum. -/
theorem prescription_lexCausae :
    Issue.prescription.governedBy = .lexCausae ∧ Issue.evidenceProcedure.governedBy = .lexFori :=
  ⟨rfl, rfl⟩

/-- Art. 21: an act formally valid under either law is valid; validity is monotone. -/
theorem formallyValid_of_either (a b : Bool) (h : a = true ∨ b = true) :
    formallyValid a b = true := by
  rcases h with h | h <;> simp [formallyValid, h]

/-- Art. 23(1): a company acting through a branch is habitually resident where the branch is
    located; otherwise at its central administration. -/
theorem habitualResidence_branch (ca br : Country) (b : Bool) :
    habitualResidence (.body ca (some br)) b = br ∧ habitualResidence (.body ca none) b = ca :=
  ⟨rfl, rfl⟩

/-- Art. 6(4) other reading: if a choice were allowed in the bilateral cases of Art. 6(2), a
    valid choice would change the law for an act affecting exclusively a specific competitor
    (here Swiss law instead of French law); under the reading adopted it does not. -/
theorem art62_choice_other_reading :
    let ch : Choice := { law := .CH, timing := .afterEvent }
    let c : Claim := { forum := .DE, kind := .unfairCompetition .DE true,
                       eventDate := ⟨2024, 3, 1⟩, liable := .DE, victim := .FR,
                       damageCountry := .FR, choice := some ch }
    ch.valid = true ∧ ch.law ≠ c.objectiveLaw ∧ applicableLaw c = .law c.objectiveLaw ∧
      c.objectiveLaw = .FR := by
  decide

/-! ## Non-vacuity witnesses -/

/-- Witness for Art. 3 and `art8_choice_never_changes`: a valid choice of Swiss law in an IP
    case is set aside and US law, the law of the country for which protection is claimed,
    applies. -/
theorem witness_ip_choice_ignored :
    applicableLaw { forum := .FR, kind := .ip .US none, eventDate := ⟨2020, 5, 1⟩,
                    liable := .FR, victim := .DE, damageCountry := .US,
                    choice := some { law := .CH, timing := .afterEvent } } = .law .US := by
  decide

/-- Witness for `valid_choice_prevails` (Arts. 4 and 14): in a tort case a valid choice after the event changes
    the applicable law from French to Swiss law. -/
theorem witness_tort_choice_effective :
    applicableLaw { forum := .FR, kind := .tort, eventDate := ⟨2020, 5, 1⟩,
                    liable := .FR, victim := .DE, damageCountry := .FR,
                    choice := some { law := .CH, timing := .afterEvent } } = .law .CH ∧
    applicableLaw { forum := .FR, kind := .tort, eventDate := ⟨2020, 5, 1⟩,
                    liable := .FR, victim := .DE, damageCountry := .FR } = .law .FR := by
  decide

/-- Witness for `art63_mem` (Art. 6(3)(b)): the claimant validly opts for the law of the forum (Germany) for a
    cartel affecting Germany, France and Italy. -/
theorem witness_art63_lex_fori :
    art63 .DE { market := .FR, affectedMarkets := [.DE, .FR, .IT],
                substantiallyAffected := [.DE, .FR], suedAtDefendantDomicile := true,
                optsForLexFori := true } = .DE := by
  decide

/-- Witness for the temporal theorems (Arts. 31 and 32): an event of 10 January 2009 is outside, one of
    11 January 2009 inside, under the reading adopted. -/
theorem witness_application_dates :
    appliesInTime ⟨2009, 1, 10⟩ = false ∧ appliesInTime ⟨2009, 1, 11⟩ = true ∧
    appliesInTimeStrict ⟨2009, 1, 11⟩ = false := by
  decide

/-! ## Multi-unit States, other Union rules and conventions (Arts. 25, 27, 28 and 29(2)) -/

/-- Art. 25(1): in a State with several territorial units each having its own law of
    non-contractual obligations, each unit counts as a country: the law designated is that of the
    unit, not of the State. -/
def designatedLaw (state : String) (unit : Option String) : String :=
  match unit with
  | some u => u
  | none => state

theorem unit_counts_as_country : designatedLaw "United Kingdom" (some "Scotland") = "Scotland" :=
  rfl

/-- Art. 25(2): a Member State need not apply the Regulation to conflicts solely between its own
    units. -/
def mustApplyInternally (memberState purelyInterUnit : Bool) : Bool :=
  !(memberState && purelyInterUnit)

/-- What governs a conflict of laws, in order of precedence under Arts. 27 and 28. -/
inductive Source where
  /-- Art. 27: a special Union conflict rule for a particular matter. -/
  | specialUnionRule
  /-- Art. 28(2): a convention exclusively between Member States yields to the Regulation. -/
  | intraEUConvention
  /-- Art. 28(1): a convention with third States, in force at adoption (11 July 2007). -/
  | conventionWithThirdStates
  | romeII
  deriving DecidableEq, Repr

/-- Arts. 27 and 28: which source governs, given those available. A special Union rule and a
    convention with third States prevail; a purely intra-EU convention gives way, as between
    Member States, on matters the Regulation governs. -/
def governing (specialRule thirdStateConvention : Bool) : Source :=
  if specialRule then .specialUnionRule
  else if thirdStateConvention then .conventionWithThirdStates
  else .romeII

/-- Art. 28(2): an intra-EU convention never governs. -/
theorem intraEU_never_governs (a b : Bool) : governing a b ≠ .intraEUConvention := by
  cases a <;> cases b <;> decide

/-- Art. 29(2): the Commission publishes the list and the denunciations within six months of
    receipt. -/
def publicationDeadline (received : Date) : Date := received.addMonths 6

end EuLaw.CivilJustice.RomeII
