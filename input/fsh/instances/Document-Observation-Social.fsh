Instance: Document-Observation-Social
InstanceOf: Observation
Usage: #example
Description: "Supporting example instance (Observation Social) referenced by the document profile examples."
* meta
  * versionId = "6"
  * lastUpdated = "2020-08-12T21:30:13.468+00:00"
  * source = "urn:hl7ii:2.16.840.1.113883.4.6:1144221847"
  * profile = "http://hl7.org/fhir/us/core/StructureDefinition/us-core-smokingstatus"
* status = #final
* category = $observation-category#social-history "Social History"
  * text = "Social History"
* code = $loinc#72166-2 "Tobacco smoking status"
  * text = "Tobacco smoking status"
* subject = Reference(Document-Patient) "Amy Shaw"
* effectiveDateTime = "2016-03-18T05:27:04Z"
* valueCodeableConcept = $sct#428041000124106
  * text = "Current some day smoker"
