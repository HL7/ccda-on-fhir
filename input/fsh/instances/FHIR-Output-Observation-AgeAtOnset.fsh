Instance: FHIR-Output-Observation-AgeAtOnset
InstanceOf: Observation
Usage: #example
Description: "Generic conversion (D-doc-7) of the age-at-onset observation nested under the pneumonia problem (Myra v9). Condition has no slot for an age observation, so the sub-entry converts standalone and the flattened containment is recorded in the transform OperationOutcome (Q-7 incidental)."
* meta.source = "urn:hl7ii:1.3.6.1.4.1.22812.3.2009316.3:3"
* status = #final
* code = $sct#445518008 "Age at onset of clinical finding"
* subject = Reference(FHIR-Output-Patient)
* valueQuantity
  * value = 65
  * unit = "a"
  * system = "http://unitsofmeasure.org"
  * code = #a
