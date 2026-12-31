Instance: FHIR-Output-Procedure-Colonoscopy
InstanceOf: Procedure
Usage: #example
Description: "FHIR resource produced by the CDA-to-FHIR mapping example for the colonoscopy Procedure Activity Procedure (Myra Jones v9), including the reason sourced from its Indication entryRelationship. The indication is not id-matched to a problem entry, so reasonCode is used without reasonReference."
* meta.source = "urn:hl7ii:1.3.6.1.4.1.22812.3.2009316.3:3"
* meta.profile = "http://hl7.org/fhir/us/core/StructureDefinition/us-core-procedure"
* identifier
  * system = "urn:ietf:rfc:3986"
  * value = "urn:uuid:d5b614bd-01ce-410d-8726-e1fd01dcc72a"
* status = #completed
* code = $sct#73761001 "Colonoscopy"
* subject = Reference(FHIR-Output-Patient)
* performedDateTime = "2003-05-12"
* bodySite = $sct#71854001 "Colon structure"
* reasonCode = $sct#111985007 "Chronic abdominal pain"
