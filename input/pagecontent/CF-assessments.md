<link rel="stylesheet" href="colors.css">

This page provides a mapping from CDA to FHIR. For guidance on how to read the table below, see [Reading the C-CDA ↔ FHIR Mapping Pages](./mappingGuidance.html).

Health Status Assessments (a USCDI v3 data class) cover a patient's functional status, disability status, and mental/cognitive status, along with SDOH screenings. In C-CDA these are typically instrument-derived [Assessment Scale Observations](https://hl7.org/cda/us/ccda/3.0.0/StructureDefinition-AssessmentScaleObservation.html) hosted in the Functional Status Section (`47420-5`), the Mental Status Section (`10190-7`), or — for SDOH screening instruments — the Social History Section or as supporting observations beneath a problem. In FHIR they map to the [US Core Screening Assessment Observation](https://hl7.org/fhir/us/core/STU6.1/StructureDefinition-us-core-observation-screening-assessment.html).

Note that USCDI groups these assessment observations with the "Assessment and Plan of Treatment", usually interpreted as a sections of a Note. That requirement is mapped to the CarePlan resource.

### Categories

Every Screening Assessment Observation carries the required category `survey` from [Observation Category Codes](https://terminology.hl7.org/CodeSystem-observation-category.html). A second, domain classifier category from [US Core Category](https://hl7.org/fhir/us/core/CodeSystem-us-core-category.html) (`http://hl7.org/fhir/us/core/CodeSystem/us-core-category`) identifies which USCDI element the assessment serves:

|Assessment domain (usual hosting section)|Additional category|
|:----|:----|
|Functional assessments, e.g. fall risk (Functional Status Section)|`functional-status`|
|Disability / ADL instruments (Functional Status Section)|`disability-status`|
|Mental and cognitive instruments, e.g. PHQ-2 (Mental Status Section)|`cognitive-status`|
|SDOH screening instruments, e.g. Hunger Vital Sign (Social History Section, or supporting a problem)|`sdoh` (and `social-history` when hosted in Social History)|

The classifier follows the instrument's domain; the hosting section is the usual signal but not the only one.

### C-CDA Assessment Scale Observation to FHIR Screening Assessment Observation

|C-CDA<br/>[Assessment Scale Observation](https://hl7.org/cda/us/ccda/3.0.0/StructureDefinition-AssessmentScaleObservation.html)|FHIR<br/>[Screening Assessment Observation](https://hl7.org/fhir/us/core/STU6.1/StructureDefinition-us-core-observation-screening-assessment.html)|Transform Steps|
|:----|:----|:----|
|/id|.identifier|[CDA id ↔ FHIR identifier](mappingGuidance.html#cda-id--fhir-identifier)|
||.category|`survey`, plus a domain classifier per the table above|
|/code|.code|[CDA coding ↔ FHIR CodeableConcept](mappingGuidance.html#cda-coding--fhir-codeableconcept)|
|/statusCode|.status|`final` (C-CDA is fixed to `completed`)|
|/effectiveTime|.effectiveDateTime|[CDA ↔ FHIR Time/Dates](mappingGuidance.html#cda--fhir-timedates)|
|/value[xsi:type=INT]|.valueInteger|Instrument total scores are typically integers|
|/value (other types)|.value[x]|Identical to the value mapping for [Simple Observation](./CF-social.html#c-cda-social-history-observation-to-fhir-observation)|
|/interpretationCode|.interpretation|[CDA coding ↔ FHIR CodeableConcept](mappingGuidance.html#cda-coding--fhir-codeableconcept)|
|/entryRelationship[@typeCode="COMP"]/observation<br/>([Assessment Scale Supporting Observation](https://hl7.org/cda/us/ccda/3.0.0/StructureDefinition-AssessmentScaleSupportingObservation.html))|.hasMember|Multi-question instruments: each question observation becomes its own Screening Assessment Observation, referenced from the panel/total observation. When only a total score is exchanged, no members are needed.|
|/author/time|.issued|Observation carries author time natively in `.issued`; no Provenance resource is created. See [author guidance](CF-participations.html#author-time-native-elements-first).|
|/author/assignedAuthor|.performer|When the agent is usable (a person or organization), map per [Header (Participations & Relationships)](CF-participations.html); a null-flavored agent leaves `.performer` absent while the time still maps to `.issued`.|

Assessment Scale Observations can also appear as supporting observations (`entryRelationship[@typeCode="SPRT"]`) beneath a Problem Observation — for example, Hunger Vital Sign questions supporting a food-insecurity problem. They map to Screening Assessment Observations all the same; the problem itself maps per [Problems](./CF-problems.html).

### Examples

Generated from the canonical Myra Jones CCD and the published FHIR instances, verified on every build. The Hunger Vital Sign example's source entry is nested beneath the food-insecurity problem in the Problems section (see [Social History](CF-social.html) for the narrative context); its two question observations are referenced via `hasMember`.

{% include examples/CF-assessment-fallrisk-example.xhtml %}

{% include examples/CF-assessment-adl-example.xhtml %}

{% include examples/CF-assessment-phq2-example.xhtml %}

{% include examples/CF-assessment-hvs-example.xhtml %}
