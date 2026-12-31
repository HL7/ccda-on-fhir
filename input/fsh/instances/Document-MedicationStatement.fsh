Instance: Document-MedicationStatement
InstanceOf: MedicationStatement
Usage: #example
Description: "Supporting example instance (MedicationStatement) referenced by the document profile examples."
* meta
  * versionId = "7"
  * lastUpdated = "2020-08-13T00:27:42.879+00:00"
  * source = "urn:hl7ii:2.16.840.1.113883.4.6:1144221847"
* status = #active
* medicationCodeableConcept = $rxnorm#206765 "Prinivil 10 MG Oral Tablet"
  * text = "lisinopril oral 10 mg"
* subject = Reference(Document-Patient) "Amy Shaw"
* effectivePeriod.start = "2010-05-01"
* dateAsserted = "2016-05-01T16:13:03Z"
