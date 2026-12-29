Instance: FHIR-Output-Observation-HVS-Q2
InstanceOf: Observation
Usage: #example
Description: "FHIR resource produced by the CDA-to-FHIR mapping example for the second Hunger Vital Sign question (Myra Jones v9)."
* meta.profile = "http://hl7.org/fhir/us/core/StructureDefinition/us-core-observation-screening-assessment"
* identifier
  * system = "urn:ietf:rfc:3986"
  * value = "urn:uuid:1798df5c-9def-11ee-8c90-0242ac120002"
* status = #final
* category[0] = $observation-category#survey
* category[+] = http://hl7.org/fhir/us/core/CodeSystem/us-core-category#sdoh
* code = $loinc#88123-5 "Within the past 12 months the food we bought just didn't last and we didn't have money to get more [U.S. FSS]"
* subject = Reference(FHIR-Output-Patient)
* effectiveDateTime = "2010-09-09"
* valueCodeableConcept = $loinc#LA28397-0 "Often true"
