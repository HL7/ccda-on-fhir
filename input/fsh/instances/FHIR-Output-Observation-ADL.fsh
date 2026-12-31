Instance: FHIR-Output-Observation-ADL
InstanceOf: Observation
Usage: #example
Description: "FHIR resource produced by the CDA-to-FHIR mapping example for a disability assessment (Myra Jones v9 Functional Status Section, Barthel Index total). Categories: survey plus the disability-status domain classifier."
* meta.source = "urn:hl7ii:1.3.6.1.4.1.22812.3.2009316.3:3"
* meta.profile = "http://hl7.org/fhir/us/core/StructureDefinition/us-core-observation-screening-assessment"
* identifier
  * system = "urn:ietf:rfc:3986"
  * value = "urn:uuid:1d4e6f8a-3b5c-4d7e-9f0a-2b3c4d5e6f70"
* status = #final
* category[0] = $observation-category#survey
* category[+] = http://hl7.org/fhir/us/core/CodeSystem/us-core-category#disability-status
* code = $loinc#96761-2 "Total score Barthel Index"
* subject = Reference(FHIR-Output-Patient)
* effectiveDateTime = "2016-10-03"
* valueInteger = 95
