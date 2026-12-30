<link rel="stylesheet" href="colors.css">

This page provides a mapping from CDA to FHIR. For guidance on how to read the table below, see [Reading the C-CDA ↔ FHIR Mapping Pages](./mappingGuidance.html).

The C-CDA Care Teams Section carries one [Care Team Organizer](https://hl7.org/cda/us/ccda/3.0.0/StructureDefinition-CareTeamOrganizer.html) per team; each maps to one [US Core CareTeam](https://hl7.org/fhir/us/core/STU6.1/StructureDefinition-us-core-careteam.html). Each contained [Care Team Member Act](https://hl7.org/cda/us/ccda/3.0.0/StructureDefinition-CareTeamMemberAct.html) becomes one `.participant`.

### C-CDA Care Team Organizer to FHIR CareTeam

|C-CDA<br/>[Care Team Organizer](https://hl7.org/cda/us/ccda/3.0.0/StructureDefinition-CareTeamOrganizer.html)|FHIR<br/>[CareTeam](https://hl7.org/fhir/us/core/STU6.1/StructureDefinition-us-core-careteam.html)|Transform Steps|
|:----|:----|:----|
|/id|.identifier|[CDA id ↔ FHIR identifier](mappingGuidance.html#cda-id--fhir-identifier)|
|/statusCode|.status|`active` → `active`; `completed` → `inactive`|
|/code|.category|[CDA coding ↔ FHIR CodeableConcept](mappingGuidance.html#cda-coding--fhir-codeableconcept)|
|recordTarget|.subject|The document's patient|
|/effectiveTime|.period|[CDA ↔ FHIR Time/Dates](mappingGuidance.html#cda--fhir-timedates)|

### C-CDA Care Team Member Act to FHIR CareTeam.participant

|C-CDA<br/>[Care Team Member Act](https://hl7.org/cda/us/ccda/3.0.0/StructureDefinition-CareTeamMemberAct.html)|FHIR<br/>CareTeam.participant|Transform Steps|
|:----|:----|:----|
|/performer/assignedEntity|.member|Reference a [PractitionerRole](https://hl7.org/fhir/us/core/STU6.1/StructureDefinition-us-core-practitionerrole.html) that references the [Practitioner](https://hl7.org/fhir/us/core/STU6.1/StructureDefinition-us-core-practitioner.html), per the pattern on [Header (Participations & Relationships)](CF-participations.html#practitioner-vs-practitionerrole)|
|/statusCode|.participant.extension:<br/>[Care Team Member Status](StructureDefinition-careteam-member-status.html)|`CareTeam.participant` has no status element, and an open `.participant.period` is a weaker assertion than the act's statusCode; this guide defines an extension carrying the statusCode as a v3 ActStatus coding.|
|/performer/sdtc:functionCode|.role|The member's function on the team (Care Team Member Function); [CDA coding ↔ FHIR CodeableConcept](mappingGuidance.html#cda-coding--fhir-codeableconcept)|
|/performer/assignedEntity/code|PractitionerRole.code|The member's professional role/taxonomy travels on the PractitionerRole; when no `sdtc:functionCode` is sent, it may also serve as `.role`|
|/performer/assignedEntity/representedOrganization|PractitionerRole.organization|The member's organization travels on the PractitionerRole, not on CareTeam|
|/effectiveTime|.participant.period|[CDA ↔ FHIR Time/Dates](mappingGuidance.html#cda--fhir-timedates)|

The five USCDI Care Team Members elements land as follows (the member pattern is PractitionerRole → Practitioner per [Header (Participations & Relationships)](CF-participations.html#practitioner-vs-practitionerrole); contact details are role-scoped):

|USCDI element|C-CDA|FHIR|
|:----|:----|:----|
|Care Team Member Name|/performer/assignedEntity/assignedPerson/name|Practitioner.name|
|Care Team Member Identifier|/performer/assignedEntity/id|Practitioner.identifier (e.g., NPI)|
|Care Team Member Role|/performer/sdtc:functionCode (fallback: assignedEntity/code)|.participant.role|
|Care Team Member Location|/performer/assignedEntity/addr|PractitionerRole.location (contained Location carrying the work address) — the address belongs to the role, not the person|
|Care Team Member Telecom|/performer/assignedEntity/telecom|PractitionerRole.telecom|

### Example

Generated from the canonical Myra Jones CCD and the published FHIR instances, verified on every build. The member renders as three panes: the CareTeam, the member's PractitionerRole (carrying the role-scoped telecom and the contained work Location), and the Practitioner.

{% include examples/CF-careteam-example.xhtml %}
