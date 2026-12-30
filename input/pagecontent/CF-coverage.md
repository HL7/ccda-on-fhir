<link rel="stylesheet" href="colors.css">

This page provides a mapping from CDA to FHIR. For guidance on how to read the table below, see [Reading the C-CDA ↔ FHIR Mapping Pages](./mappingGuidance.html).

In the C-CDA Payers Section, the [Coverage Activity](https://hl7.org/cda/us/ccda/3.0.0/StructureDefinition-CoverageActivity.html) is a grouping wrapper; each contained [Policy Activity](https://hl7.org/cda/us/ccda/3.0.0/StructureDefinition-PolicyActivity.html) maps to one [US Core Coverage](https://hl7.org/fhir/us/core/STU6.1/StructureDefinition-us-core-coverage.html), with the payer as an [Organization](https://hl7.org/fhir/us/core/STU6.1/StructureDefinition-us-core-organization.html).

### C-CDA Policy Activity to FHIR Coverage

|C-CDA<br/>[Policy Activity](https://hl7.org/cda/us/ccda/3.0.0/StructureDefinition-PolicyActivity.html)|FHIR<br/>[Coverage](https://hl7.org/fhir/us/core/STU6.1/StructureDefinition-us-core-coverage.html)|Transform Steps|
|:----|:----|:----|
|Coverage Activity /id|.identifier and .class|The group or contract number (USCDI Group Identifier). Also populate a `Coverage.class` entry with `.value` = the id; C-CDA cannot distinguish a group id from a plan id, so `class.type` is `unknown` from [data-absent-reason](https://terminology.hl7.org/CodeSystem-data-absent-reason.html) rather than a guessed `group`/`plan` code.|
|Coverage Activity entryRelationship/@sequenceNumber|.order|Payer precedence (primary, secondary, ...) maps to Coverage's native order element.|
|Coverage Activity /effectiveTime|.extension:<br/>[Coverage Verified Date](StructureDefinition-coverage-verified-date.html)|The point in time when coverage was checked; it applies to all policies in the Coverage Activity, so the same value lands on each Coverage resource produced from them. FHIR Coverage has no native element for this; this guide defines an extension.|
|/id|.identifier|[CDA id ↔ FHIR identifier](mappingGuidance.html#cda-id--fhir-identifier)|
|/statusCode|.status|[CDA Policy Activity statusCode → FHIR Coverage status](ConceptMap-CF-CoverageStatus.html). The template fixes statusCode to `completed`, so in conformant documents it carries no coverage-state signal: derive `.status` from the COV participant's time range (open or current → `active`; ended → `cancelled`). The map's other rows cover documents that vary from the template. The Coverage Activity's own statusCode is likewise fixed and is not the source.|
|/code|.type|Both sides use the Source of Payment Typology; [CDA coding ↔ FHIR CodeableConcept](mappingGuidance.html#cda-coding--fhir-codeableconcept)|
|recordTarget|.beneficiary|The document's patient|
|/performer[templateId/@root="2.16.840.1.113883.10.20.22.4.87"]/assignedEntity|.payor|Create the payer [Organization](https://hl7.org/fhir/us/core/STU6.1/StructureDefinition-us-core-organization.html) from the assignedEntity's id, name, address, and telecom|
|/participant[@typeCode="COV"]/time|.period|[CDA ↔ FHIR Time/Dates](mappingGuidance.html#cda--fhir-timedates)|
|/participant[@typeCode="COV"]/participantRole/id|.identifier (type `MB`) and .subscriberId|One CDA id serves two USCDI elements: it populates the US Core `memberid` identifier slice (`Identifier.type` = `MB`) and `.subscriberId`|
|/participant[@typeCode="COV"]/participantRole/code|.relationship|e.g. `SELF` → `self` from [subscriber-relationship](https://terminology.hl7.org/CodeSystem-subscriber-relationship.html)|
|/participant[@typeCode="HLD"]/participantRole|.policyHolder|When the holder is the patient (self coverage), `.subscriber` references the patient as well|
|Authorization Activity (entryRelationship REFR)|not mapped|Prior-authorization content is outside the USCDI Coverage scope; it remains available in the section narrative.|
