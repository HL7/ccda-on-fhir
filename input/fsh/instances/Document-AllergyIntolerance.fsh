Instance: Document-AllergyIntolerance
InstanceOf: AllergyIntolerance
Usage: #example
Description: "Supporting example instance (AllergyIntolerance) referenced by the document profile examples."
* meta
  * versionId = "7"
  * lastUpdated = "2020-08-12T21:30:13.331+00:00"
  * source = "urn:hl7ii:2.16.840.1.113883.4.6:1144221847"
* clinicalStatus = $allergyintolerance-clinical#active
* category = #medication
* criticality = #high
* code = $sct#387406002 "Sulfonamide (substance)"
  * text = "sulfonamide antibacterial"
* patient = Reference(Document-Patient) "Amy V. Shaw"
* reaction
  * manifestation = $sct#271807003 "skin rash"
    * text = "skin rash"
  * severity = #mild
