# Ballot Question Log — January 2027 cycle

Questions to put to the ballot audience (or resolve in team review before ballot).
Working document, versioned with the repo. Cross-references: DECISIONS.md.

## Q-1 — Condition.recordedDate: "earliest author time" rule (from D-problem-1)

The CF-problems map says `.recordedDate` takes the **earliest** author time when
multiple authors exist. The previously published example used the latest (concern
act author, 2014-01-04) rather than the earliest (problem observation author,
2010-08-15). The regenerated example now follows the written rule. **Question:**
is "earliest" the intended rule, or should recordedDate reflect the concern act's
(wrapper's) author time? Consider aligning with the guidance for allergy concern
acts, which currently takes the act author without an earliest/latest rule.

## Q-2 — condition-assertedDate sourcing (from D-problem-1)

The map derives `condition-assertedDate` only from a Date of Diagnosis act
(77975-1). The previously published example asserted a date with no source. The
canonical pneumonia entry has no 77975-1 act, so the extension was removed from
the example. **Question:** should the map admit other sources for assertedDate
(e.g., problem observation effectiveTime/low as fallback)? **Option:** add a
77975-1 act to the pneumonia entry in a future Myra amendment so the map row is
demonstrated either way. *(2026-12: the 77975-1 act is now in the Myra v9
addition-candidates queue alongside the USCDI-wave changes.)*

## Q-3 — Medication mood ↔ intent (from D-med-2) — **RESOLVED 2026-12-07 (D-med-3)**

ConceptMap CF-MedActivityMood says EVN→plan, INT→order; the prior baked example
showed INT→plan and the vendor consensus mapped EVN→order. Placeholder values in
the current example follow the ConceptMap. Expected to be resolved by MedMaps
before ballot; listed here as a backstop.

> **Resolution:** the MedMaps apparatus was retired; the section decides representation.
> moodCode is **not used in mapping** (CF-medications now carries an explicit
> "moodCode → not mapped" row); intent is fixed to `plan` for all Medication Activity
> entries in scope. The CF-MedActivityMood ConceptMap is therefore a retirement
> candidate. See D-med-3 and Known Issues § Medications.

## Q-4 — CF-medications STU note scope (from D-med-2) — **RESOLVED 2026-12-07 (D-med-3)**

The STU note claims maps cover moodCode=INT only, while the ConceptMap covers EVN.
Note text needs updating to whatever MedMaps decides.

> **Resolution:** the STU note was rewritten and then reduced to a pointer at
> Known Issues § Medications, which carries the decided rationale (uniform
> MedicationRequest intent = plan, irrespective of mood).

## Q-5 — AllergyIntolerance.type for drug-propensity codes (from D-allergy-2)

CF-AllergyIntoleranceType deliberately maps 419511003 (and several peers) to no
type. Confirmed as intended 2026-07-20 (example carries no type). Listed for
ballot visibility since implementers may expect type=allergy.

## Q-6 — Per-type document Composition profiles: retain or remove (from D-doc-4)

Twelve document-type Composition profiles derive from the US Realm Header and assert
only the LOINC type code. They were restored at stakeholder request; the IG's scope
note states they add no constraints beyond the type. **Question:** should the per-type
profiles be retained, or removed in favor of the single transform-document profile
(with document types distinguished by Composition.type alone)?

## Q-7 — Unmapped incidental sub-entries in the canonical example (from D-scope-1; designated by Jay 2026-12-14)

The Myra pneumonia entry carries sub-entries with no mapping rows: prognosis
observation (75328-5), patient preference (4.143), and age at onset (445518008).
Per the amended D-scope-1 policy they remain visible in the CDA panes, excluded
from the FHIR side, with map suggestions recorded (age-at-onset → Condition.onsetAge;
prognosis → no clean Condition target, possibly ClinicalImpression). **Question:**
should such incidental content be (a) retained in the canonical example as honest
unmapped source, (b) given maps, or (c) removed from the source?

## Q-8 — Transform Provenance agent: system, organization, or both (from the 2026-11-24 addendum)

The transform Provenance carries a single agent — the transformer. **Question:**
should `Provenance.agent.who` identify the transforming **system** (Device/software),
its **responsible organization**, or **both** (who = Device with onBehalfOf =
Organization)? Related: `agent.type` is `assembler` (nearest participant-type
concept) with `performer` as the flagged alternative.

## Q-9 — Negated medication entries: "do not take" vs "not taken" (from D-med-3 / Known Issues § Medications)

The maps render a negated SubstanceAdministration as MedicationRequest with
doNotPerform = true ("do not take"). **Question:** is "not taken" distinguishable
from "do not take" in C-CDA at all, would it ever be sent, and are there
circumstances in which the FHIR MedicationAdministration resource is the
appropriate target for Medications-section content?

## Q-10 — Delivery-package attachment URLs: who repairs them (from D-doc-5, OPEN)

`DocumentReference.content.attachment.url` is not rewritten by FHIR transaction
processing, so intra-package urn:uuid attachment links dangle after persistence.
**Question:** should the IG (a) impose an MHD-style recipient obligation to repair
attachment URLs on storage, (b) require client-assigned resource ids (PUT) so URLs
are predictable at authoring time, or (c) require attachment.url to reference
already-persisted locations only?
