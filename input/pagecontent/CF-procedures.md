<link rel="stylesheet" href="colors.css">

This page provides a mapping from CDA to FHIR. For the FHIR to CDA mapping, please refer to [Procedures FHIR → CDA](./FC-procedures.html). For guidance on how to read the table below, see [Reading the C-CDA ↔ FHIR Mapping Pages](./mappingGuidance.html)
<br/><br/>
### Note on template selection
C-CDA 2.1 describes three templates for Procedures: Procedure Activity Act, Procedure Activity Observation, and Procedure Activity Procedure. Procedure Activity Procedure is the most complete, containing everything the other two contain except Observation.value, and several properties not contained by the others. The [C-CDA 2.1 Companion Guide](https://www.hl7.org/ccdasearch/pdfs/Companion_Guide.pdf) points out that "most vendors successfully and exclusively use the . . . Procedure Activity Procedure," and it then specifies this template for "all interventional, non-interventional, surgical, diagnostic, or therapeutic procedures or treatments pertinent to the patient historically at the time the document is generated." Additionally, the Act and Observation variants have been removed as of C-CDA 3.0. For this reason, we have only provided a mapping from Procedure Activity Procedure. 

Procedure Activity Act can use the same mapping to a FHIR Procedure resource because it contains a subset of the fields available in Procedure Activity Procedure. 

Procedure Activity Observation is a CDA Observation class, and it can best be represented the FHIR Observation resource (see, e.g., maps specified in [Results](CF-results.html)). If necessary, a Procedure can also be instantiated, related by Observation.partOf, but this resource will contain only redundant information. Procedure cannot represent the observation value, so with or without Procedure, Observation will always be necessary, unless the evaluation procedure was not completed, in which case modeling it as a procedure will make it diverge from the pattern used when it has been completed.

<br />
<br />
### C-CDA to FHIR

|C-CDA¹<br/>[Procedure Activity Procedure](https://hl7.org/cda/us/ccda/3.0.0/StructureDefinition-ProcedureActivityProcedure.html)|FHIR<br/>[Procedure](http://hl7.org/fhir/us/core/STU6.1/StructureDefinition-us-core-procedure.html)|Transform Steps|
|:----|:----|:----|
|/@negationInd="true"|set status="not-done"||
|/id|.identifier|[CDA id ↔ FHIR identifier](mappingGuidance.html#cda-id--fhir-identifier)|
|/code|.code|[CDA coding ↔ FHIR CodeableConcept](mappingGuidance.html#cda-coding--fhir-codeableconcept)|
|/statusCode|.status|[CDA statusCode → FHIR status](./ConceptMap-CF-ProcedureStatus.html)|
|/effectiveTime|.performedDateTime|**Constraint**: Use this when effectiveTime@value is populated<br/>[CDA ↔ FHIR Time/Dates](mappingGuidance.html#cda--fhir-timedates) <br/> If no effectiveTime content is provided, put the FHIR [`data-absent-reason`] (https://hl7.org/fhir/R4/extension-data-absent-reason.html) extension on the performedDateTime element.|
|/effectiveTime/low|.performedPeriod.start|**Constraint**: Use this when effectiveTime@value is not populated<br/>[CDA ↔ FHIR Time/Dates](mappingGuidance.html#cda--fhir-timedates)
|/effectiveTime/high|.performedPeriod.end|**Constraint**: Use this when effectiveTime@value is not populated<br/>[CDA ↔ FHIR Time/Dates](mappingGuidance.html#cda--fhir-timedates)
|/targetSiteCode|.bodySite|[CDA coding ↔ FHIR CodeableConcept](mappingGuidance.html#cda-coding--fhir-codeableconcept)|
|/author|.recorder<br/>&<br/>**[Provenance](http://hl7.org/fhir/us/core/STU6.1/StructureDefinition-us-core-provenance.html)**|<br/>[CDA ↔ FHIR Provenance](mappingGuidance.html#cda--fhir-provenance) <br/>If a latest author can be identified, map to .recorder.<br/>Any author with a time can be put in Provenance.|
|/performer/assignedEntity|.performer.actor|May map to Practitioner, PractitionerRole, or Organization<br/>onBehalfOf should not be used when actor is a Practitioner or PractitionerRole |
|**[Service Delivery Location](https://hl7.org/cda/us/ccda/3.0.0/StructureDefinition-ServiceDeliveryLocation.html)**<br/>/participant[@typeCode="LOC"]/participantRole|.location||
|**[Product Instance](https://hl7.org/cda/us/ccda/3.0.0/StructureDefinition-ProductInstance.html)**<br/>/participant[@typeCode="DEV"]/participantRole|.focalDevice.manipulated<br/>or<br/>.usedReference → **Device**|Use `.focalDevice` when the procedure implanted, removed or adjusted the device; otherwise `.usedReference`. Device mapping: see [Participation](CF-participations.html#cda-to-fhir-device).|
|**[Indication](https://hl7.org/cda/us/ccda/3.0.0/StructureDefinition-Indication.html)**<br/>/entryRelationship[@typeCode="RSON"]/observation/value|.reasonCode|[CDA coding ↔ FHIR CodeableConcept](mappingGuidance.html#cda-coding--fhir-codeableconcept)|
|**[Comment Activity](https://hl7.org/cda/us/ccda/3.0.0/StructureDefinition-CommentActivity.html)**<br/>/entryRelationship/act[code/@code="48767-8"]/text|**[Annotation](https://hl7.org/fhir/datatypes.html#Annotation)**<br/>.note|See [Comment → Annotation](mappingGuidance.html#comment--annotation)|

1\. XPath abbrievated for C-CDA Procedure as: <br/> ClinicalDocument/component/structuredBody/component/section[code/@code="47519-4"]/entry/procedure

### Reason

|C-CDA|FHIR<br/>[Procedure](https://hl7.org/fhir/us/core/STU6.1/StructureDefinition-us-core-procedure.html)|Transform Steps|
|:----|:----|:----|
|/entryRelationship[@typeCode="RSON"]/observation<br/>([Indication](https://hl7.org/cda/us/ccda/3.0.0/StructureDefinition-Indication.html))<br/>/value|.reasonCode|[CDA coding ↔ FHIR CodeableConcept](mappingGuidance.html#cda-coding--fhir-codeableconcept)|
|Indication /id matching a problem entry elsewhere in the document|.reasonReference|When the indication's `id` matches a Problem Observation (identifier match), reference the resulting Condition instead of (or in addition to) `.reasonCode`.|

### SDOH Intervention Procedures

When the procedure `/code` is an SDOH intervention (a member of the Gravity Project intervention value sets, e.g. `464031000124101` Referral to food pantry program), add `.category` = `sdoh` from [US Core Category](https://hl7.org/fhir/us/core/CodeSystem-us-core-category.html). `Procedure.category` is 0..1 in FHIR R4, so this is the single category. US Core's category guidance for Procedure is thinner than for Observation and ServiceRequest; this IG applies the category deliberately as the USCDI-fulfillment signal (see DECISIONS D-uscdi-1).

### Example

The example below is generated from the canonical Myra Jones CCD (procedure-history entry with ICD-9/ICD-10/local translations and target site) and the published FHIR example instance, verified on every build. The section also contains colonoscopy, exercise-stress-test, and SDOH education entries for future variety.

{% include examples/CF-procedure-example.xhtml %}

#### Links to example content

The consensus mapping example developed through multiple vendors are available below:
* [CDA Input](./Binary-CDA-Input-Procedure.html)
* [FHIR Output](./Procedure-FHIR-Output-Procedure.html)