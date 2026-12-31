Instance: FHIR-Output-Goal-FoodSecurityPlan
InstanceOf: Goal
Usage: #example
Description: "FHIR resource produced by the CDA-to-FHIR mapping example for the food-security Goal Observation in the Plan of Treatment section (Myra v9; distinct from the Goals-section goal). Template-first rule: Goal Observation routes to US Core Goal wherever it appears."
* meta.source = "urn:hl7ii:1.3.6.1.4.1.22812.3.2009316.3:3"
* meta.profile = "http://hl7.org/fhir/us/core/StructureDefinition/us-core-goal"
* identifier
  * system = "urn:ietf:rfc:3986"
  * value = "urn:uuid:66576a9e-ed71-415f-a43e-cfe97b2d39cc"
* lifecycleStatus = #active
* description.text = "Food security"
* subject = Reference(FHIR-Output-Patient)
* startDate = "2012-08-15"
