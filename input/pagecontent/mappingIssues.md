### Issues

We solicit feedback from balloters on several complex and pervasive issues.

#### Mapping vs. Profiling
This IG provides maps to support conversion of C-CDA documents to FHIR US Core resources. 

The first release of this IG was intended to provide profiles for FHIR documents that are equivalent to the C-CDA documents. Subsequent releases added increasing levels of mapping content to support the C-CDA ↔ FHIR US Core mapping project, and the document profiles were removed. They are reinstated in this release in case they are useful. Since they are not full profiles, it is possible that they are not useful and should be removed until stakeholders fund their full development. 

#### Missing elements

After spending too much time debating specific element inclusion criteria, we adopted USCDI as our scoping tool, since the source specifications are effectivley unbounded. We are aware that there may be commonly used and important elements outside that scope, and we invite suggestions for inclusion.

#### Medication & US Core guidance
CDA specification of the use of SubstanceAdministration is not well aligned with usage. The class definition implies an actual administration, and the mood code supports a distinction between administrations (EVN) and distinct acts of ordering or instructing (INT). The same status vocabulary applies in both moods, with mood-dependent meaning. However, for ambulatory prescriptions, administration is almost never recorded: the medication record documents a state of presumed use, and its status refers to the intent (which can be completed or aborted), not to individual administrations, any of which may be completed or missed. CDA does not address the case of an active medication, with probable administrations in the past (EVN) and future (INT).

This implicit context informs the C-CDA instructions for the "medications" section ("current medications and pertinent medication history"), which don't prohibit "INT", but which strongly suggest that an active medication be recorded as EVN. The C-CDA guidance further defines a separate "medications administered" section, strengthening an expectation that the entries in "Medications" are records of presumed or intended use, not definitive records of administration.

Accordingly, we map Medication Activity entries in the Medications section (as well as the Admission Medications and Discharge Medications sections, in their respective wrappers) and Planned Medication Activity entries in the Plan of Treatment section, irrespective of mood, to US Core MedicationRequest with <code>intent = plan</code> — the deliberately noncommittal representation. 

Some team members suggest that there are circumstances under which the MedicationAdministration resource would be appropriate; most felt that a completed MedicationAdministration resource is more definitive than we can support, and that the less definitive design is preferable. 

In addition, we map the negated SubstanceAdministration to "doNotPerform". It's not clear that this is distinguishable from "not taken", or whether such a fact would ever be provided in a C-CDA document. 

We solicit feedback on both questions.

#### [Null flavors](mappingGuidance.html#missing-data-in-c-cda-vs-fhir)
We follow the FHIR principle of not sending nulls without reason; presence of a value in the source is a reason.

US Core specifies that "unknown" is the generic null flavor. CDA has an "unknown" value, but it is a child of "No Information", which is the most generic. We map both CDA UNK and NI to FHIR UNK, but FHIR UNK to NI.


#### Provenance
FHIR documents do not provide context conduction, so all FHIR resources in a FHIR document should have explicit Provenance. It is permitted to also capture provenance data in resource properties, such as AllergyIntolerance.reporter. However, this property does not provide a date, so a Provenance resource seems to be required, thereby making the reporter property redundant. It may be populated for convenience, but doing so introduces opportunities for data inconsistency.

All CDA entries have authors, whether directly or via context conduction.

When generating FHIR documents from CDA, use Author participations (whether directly or via context conduction) to populate Provenance (e.g. [Problem/author](CF-problems.html)).

When generating FHIR documents from FHIR, we propose that all resources be assigned Provenance resources. When translating these to CDA, use Provenance to populate Author participations. Application logic may be desirable to slot these authors in at the appropriate levels in cases where context conduction can reduce duplication.

We solicit feedback on the advisability of also populating resource provenance elements in either case.

While general guidance is to map Author participations to Provenance; at this time, we have no implementations to test that proposal.

Most identified instances of provenance use a small number of roles, but many roles are permitted. See the project page [https://confluence.hl7.org/display/CGP/Provenance+Domain](https://confluence.hl7.org/display/CGP/Provenance+Domain) for current thinking on how these roles should be mapped. 

#### Document-specificity of status codes
The CDA MedicationActivity template uses [status values](ConceptMap-CF-MedicationStatus.html) from the Medication Status value set. This set is constrained to values likely to be represented in documents; e.g., it does not contain a "new" or "held" value appropriate to a draft order, which would typically not be provided in a document. (Note that the inclusion of "nullified" on the CCDA side seems inconsistent.) Since we are mapping document to document, we can make a similar call on the [FHIR side](ConceptMap-FC-MedicationStatus.html), even though the US Core profile supports the value "draft." We solicit perspectives on these options.

* Provide maps where possible (include "entered in error"; exclude "draft").
* Provide all maps. This means including a map for "draft" not provided in the C-CDA value set. Lobby SD for inclusion. 

* Only provide maps suitable for documents: exclude "draft" and "entered in error."

#### Absent Allergies

We solicit feedback on the use of CDA allergy value codes other than those we have mapped. We [mapped](ConceptMap-CF-NoKnownAllergies.html) the codes asserting "allergy" to the corresponding SNOMED codes for "no known allergy," and we left codes for "intolerance" and "propensity to adverse reaction" unmapped. The option would be to map those as well (e.g., negated "235719002	Intolerance to food (finding)" to "429625007 - No known food allergy (situation)").

We are aware that there are widely divergent perceptions and understandings of the distinctions among "allergy," "intolerance," and "propensity to adverse reaction." However, we also believe that the Allergy/Intolerance artifacts are not designed for clinical specificity, but rather as a safety tool to prevent administration of harmful substances. As a result, we believe that the physiological mechanism of the reaction is virtually irrelevant. 

Mechanism is sometimes used as a proxy for criticality, with "allergy" (and potential anaphylaxis) being the primary concern, so we would not want to generalize away from that term. Generalizing toward it (translating "intolerance" concepts as "allergy" concepts) may artificially inflate criticality assumptions, but not if the criticality element were assigned.

Finally, we believe that, as a safety mechanism, having accurate coded representations of present allergies is critically important to prevent administration of contraindicated substances, but the case for semantic specificity of negatives is less clear. Negatives don't play a part in order checks, and textual representations are easily understood by caregivers - notwithstanding the constraint that the question must be asked at every encounter anyway.

So it appears that neither not mapping (using only text) nor mapping (representing all absence values as "allergies") is especially problematic.
