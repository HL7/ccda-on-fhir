Instance: FHIR-Output-Goal
InstanceOf: Goal
Usage: #example
Description: "FHIR resource produced by the CDA-to-FHIR mapping example for the Goal Observation (Myra Jones v9 Goals section). description.text composes the display of the goal code and value; the same two fields populate target.measure and target.detail; addresses resolves the Entry Reference to the food-insecurity Condition; lifecycleStatus per ConceptMap CF-GoalLifecycleStatus (active -> active)."
* meta.source = "urn:hl7ii:1.3.6.1.4.1.22812.3.2009316.3:3"
* meta.profile = "http://hl7.org/fhir/us/core/StructureDefinition/us-core-goal"
* identifier
  * system = "urn:ietf:rfc:3986"
  * value = "urn:uuid:2e5f7a9c-4d6b-4e8f-a0b2-3c4d5e6f7081"
* lifecycleStatus = #active
* description.text = "Food insecurity risk [HVS]: No risk"
* subject = Reference(FHIR-Output-Patient)
* startDate = "2016-10-03"
* addresses = Reference(FHIR-Output-Condition-FoodInsecurity)
* target
  * measure = $loinc#88124-3 "Food insecurity risk [HVS]"
  * detailCodeableConcept = $loinc#LA19983-8 "No risk"
