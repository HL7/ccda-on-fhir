Instance: FHIR-Output-CareTeam
InstanceOf: CareTeam
Usage: #example
Description: "FHIR resource produced by the CDA-to-FHIR mapping example for the Care Team Organizer (Myra Jones v9). The member act's performer becomes a participant whose member is a PractitionerRole referencing the Practitioner (D-hdr-3); participant.role is sourced from the performer's sdtc:functionCode; the member act's statusCode rides the careteam-member-status extension (D-ct-1)."
* meta.source = "urn:hl7ii:1.3.6.1.4.1.22812.3.2009316.3:3"
* meta.profile = "http://hl7.org/fhir/us/core/StructureDefinition/us-core-careteam"
* identifier
  * system = "urn:ietf:rfc:3986"
  * value = "urn:uuid:d7507566-df7a-44cf-a185-7e329104fdd4"
* status = #active
* category = $loinc#86744-0 "Care Team"
* subject = Reference(FHIR-Output-Patient)
* period.start = "2012-08-15"
* participant
  * extension
    * url = "http://hl7.org/fhir/us/ccda/StructureDefinition/careteam-member-status"
    * valueCodeableConcept = http://terminology.hl7.org/CodeSystem/v3-ActStatus#active "active"
  * role = $sct#446050000 "Primary care physician"
  * member = Reference(Myra-PractitionerRole-Khan) "Dr. Samir Khan"
  * period.start = "2012-08-15"
