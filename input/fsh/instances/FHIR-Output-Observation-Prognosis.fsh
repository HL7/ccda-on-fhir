Instance: FHIR-Output-Observation-Prognosis
InstanceOf: Observation
Usage: #example
Description: "Generic conversion (D-doc-7 class table: observation -> Observation) of the prognosis observation nested under the pneumonia problem (Myra v9). Unmapped entry carried per the Unmapped Content rules; recorded in the transform OperationOutcome; a ballot question (Q-7) asks whether such incidentals should be mapped or removed."
* meta.source = "urn:hl7ii:1.3.6.1.4.1.22812.3.2009316.3:3"
* identifier
  * system = "urn:ietf:rfc:3986"
  * value = "urn:uuid:2097c709-291b-4a0f-bef9-ad9b23b3bb43"
* status = #final
* code = $loinc#75328-5 "Prognosis"
* subject = Reference(FHIR-Output-Patient)
* effectivePeriod.start = "2012-09-01"
* valueCodeableConcept = $sct#67334001 "Guarded prognosis"
