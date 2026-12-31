Instance: FHIR-Output-Observation-PriorityPreference
InstanceOf: Observation
Usage: #example
Description: "Generic conversion (D-doc-7) of the Patient Priority Preference observation (4.143) nested under the pneumonia problem (Myra v9). Unmapped entry carried per the Unmapped Content rules; recorded in the transform OperationOutcome (Q-7 incidental)."
* meta.source = "urn:hl7ii:1.3.6.1.4.1.22812.3.2009316.3:3"
* identifier
  * system = "urn:ietf:rfc:3986"
  * value = "urn:uuid:7d66f448-ba82-4291-a9da-9e5db5e58803"
* status = #final
* code = $sct#225773000 "Preferences"
* subject = Reference(FHIR-Output-Patient)
* valueCodeableConcept = $sct#394849002 "High priority"
