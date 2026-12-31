Instance: FHIR-Output-Observation-FoodInsecurityRisk
InstanceOf: Observation
Usage: #example
Description: "FHIR resource produced by the CDA-to-FHIR mapping example for the SDOH screening result (Myra Jones v9 Hunger Vital Sign risk, an Assessment Scale Observation supporting the food-insecurity problem). Categories: survey plus the sdoh domain classifier. The two HVS question observations are referenced as members."
* meta.source = "urn:hl7ii:1.3.6.1.4.1.22812.3.2009316.3:3"
* meta.profile = "http://hl7.org/fhir/us/core/StructureDefinition/us-core-observation-screening-assessment"
* identifier
  * system = "urn:ietf:rfc:3986"
  * value = "urn:uuid:0e9c5b7c-9def-11ee-8c90-0242ac120002"
* status = #final
* category[0] = $observation-category#survey
* category[+] = http://hl7.org/fhir/us/core/CodeSystem/us-core-category#sdoh
* code = $loinc#88124-3 "Food insecurity risk [HVS]"
* subject = Reference(FHIR-Output-Patient)
* effectiveDateTime = "2010-09-09"
* valueCodeableConcept = $loinc#LA19952-3 "At risk"
* hasMember[0] = Reference(FHIR-Output-Observation-HVS-Q1)
* hasMember[+] = Reference(FHIR-Output-Observation-HVS-Q2)
