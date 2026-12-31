Instance: FHIR-Output-Goal-Weight
InstanceOf: Goal
Usage: #example
Description: "FHIR resource produced by the CDA-to-FHIR mapping example for the weight-loss Goal Observation in the Plan of Treatment section (Myra v9). Demonstrates the template-first rule of the Unmapped Content page: a known template (Goal Observation) routes to its decided map even though the Plan of Treatment domain has no page of its own yet."
* meta.source = "urn:hl7ii:1.3.6.1.4.1.22812.3.2009316.3:3"
* meta.profile = "http://hl7.org/fhir/us/core/StructureDefinition/us-core-goal"
* identifier
  * system = "urn:ietf:rfc:3986"
  * value = "urn:uuid:2a620155-9d11-439e-92b3-5d9815ff4dd4"
* lifecycleStatus = #active
* description.text = "Weight decreased (finding)"
* subject = Reference(FHIR-Output-Patient)
* startDate = "2012-08-15"
