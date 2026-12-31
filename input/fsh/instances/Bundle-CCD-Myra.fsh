Instance: Bundle-CCD-Myra
InstanceOf: Bundle
Title: "CCD Document Bundle Example (Myra Jones)"
Usage: #example
Description: "Complete FHIR document for the Myra Jones CCD: Composition-CCD-Myra as the first entry, followed by every resource reachable from it (v9 wave: USCDI v3 instances, personas, and the Encounter Provenance) (SUSHI copies the shared standalone instances in, so the bundle can never drift from them). Conforms to the FHIR Clinical Documents bundle profile; Bundle.identifier carries the ClinicalDocument/id per the header map; timestamp equals Composition.date."
* meta.source = "urn:hl7ii:1.3.6.1.4.1.22812.3.2009316.3:3"
* meta.profile = "http://hl7.org/fhir/uv/fhir-clinical-document/StructureDefinition/clinical-document-bundle"
* identifier
  * system = "urn:ietf:rfc:3986"
  * value = "urn:uuid:973c7e16-05dd-484f-a780-e80904fd8ff0"
* type = #document
* timestamp = "2016-10-03T18:27:10+00:00"
* entry[0]
  * fullUrl = "http://example.org/fhir/Composition/Composition-CCD-Myra"
  * resource = Composition-CCD-Myra
* entry[+]
  * fullUrl = "http://example.org/fhir/Patient/FHIR-Output-Patient"
  * resource = FHIR-Output-Patient
* entry[+]
  * fullUrl = "http://example.org/fhir/Encounter/FHIR-Output-Encounter"
  * resource = FHIR-Output-Encounter
* entry[+]
  * fullUrl = "http://example.org/fhir/Condition/FHIR-Output-Condition-EncounterDx"
  * resource = FHIR-Output-Condition-EncounterDx
* entry[+]
  * fullUrl = "http://example.org/fhir/AllergyIntolerance/FHIR-Output-AllergyIntolerance"
  * resource = FHIR-Output-AllergyIntolerance
* entry[+]
  * fullUrl = "http://example.org/fhir/MedicationRequest/FHIR-Output-MedicationRequest"
  * resource = FHIR-Output-MedicationRequest
* entry[+]
  * fullUrl = "http://example.org/fhir/Medication/FHIR-Output-Medication"
  * resource = FHIR-Output-Medication
* entry[+]
  * fullUrl = "http://example.org/fhir/Practitioner/Myra-Practitioner-Sixer"
  * resource = Myra-Practitioner-Sixer
* entry[+]
  * fullUrl = "http://example.org/fhir/Condition/FHIR-Output-Condition"
  * resource = FHIR-Output-Condition
* entry[+]
  * fullUrl = "http://example.org/fhir/DiagnosticReport/FHIR-Output-DiagnosticReport"
  * resource = FHIR-Output-DiagnosticReport
* entry[+]
  * fullUrl = "http://example.org/fhir/Observation/FHIR-Output-Observation-Lab"
  * resource = FHIR-Output-Observation-Lab
* entry[+]
  * fullUrl = "http://example.org/fhir/Specimen/FHIR-Output-Specimen"
  * resource = FHIR-Output-Specimen
* entry[+]
  * fullUrl = "http://example.org/fhir/Observation/FHIR-Output-Observation-SmokingStatus"
  * resource = FHIR-Output-Observation-SmokingStatus
* entry[+]
  * fullUrl = "http://example.org/fhir/Observation/FHIR-Output-Observation-HeartRate"
  * resource = FHIR-Output-Observation-HeartRate
* entry[+]
  * fullUrl = "http://example.org/fhir/Organization/Document-Organization-1"
  * resource = Document-Organization-1
* entry[+]
  * fullUrl = "http://example.org/fhir/MedicationDispense/FHIR-Output-MedicationDispense"
  * resource = FHIR-Output-MedicationDispense
* entry[+]
  * fullUrl = "http://example.org/fhir/Organization/Myra-Organization-CommunityPharmacy"
  * resource = Myra-Organization-CommunityPharmacy
* entry[+]
  * fullUrl = "http://example.org/fhir/Condition/FHIR-Output-Condition-FoodInsecurity"
  * resource = FHIR-Output-Condition-FoodInsecurity
* entry[+]
  * fullUrl = "http://example.org/fhir/Procedure/FHIR-Output-Procedure"
  * resource = FHIR-Output-Procedure
* entry[+]
  * fullUrl = "http://example.org/fhir/Procedure/FHIR-Output-Procedure-Colonoscopy"
  * resource = FHIR-Output-Procedure-Colonoscopy
* entry[+]
  * fullUrl = "http://example.org/fhir/Procedure/FHIR-Output-Procedure-FoodPantryReferral"
  * resource = FHIR-Output-Procedure-FoodPantryReferral
* entry[+]
  * fullUrl = "http://example.org/fhir/Goal/FHIR-Output-Goal"
  * resource = FHIR-Output-Goal
* entry[+]
  * fullUrl = "http://example.org/fhir/CareTeam/FHIR-Output-CareTeam"
  * resource = FHIR-Output-CareTeam
* entry[+]
  * fullUrl = "http://example.org/fhir/PractitionerRole/Myra-PractitionerRole-Khan"
  * resource = Myra-PractitionerRole-Khan
* entry[+]
  * fullUrl = "http://example.org/fhir/Practitioner/Myra-Practitioner-Khan"
  * resource = Myra-Practitioner-Khan
* entry[+]
  * fullUrl = "http://example.org/fhir/Organization/Myra-Organization-UrgentCare"
  * resource = Myra-Organization-UrgentCare
* entry[+]
  * fullUrl = "http://example.org/fhir/Coverage/FHIR-Output-Coverage"
  * resource = FHIR-Output-Coverage
* entry[+]
  * fullUrl = "http://example.org/fhir/Organization/Myra-Organization-CMS"
  * resource = Myra-Organization-CMS
* entry[+]
  * fullUrl = "http://example.org/fhir/DiagnosticReport/FHIR-Output-DiagnosticReport-CXR"
  * resource = FHIR-Output-DiagnosticReport-CXR
* entry[+]
  * fullUrl = "http://example.org/fhir/PractitionerRole/Myra-PractitionerRole-Reader"
  * resource = Myra-PractitionerRole-Reader
* entry[+]
  * fullUrl = "http://example.org/fhir/Practitioner/Myra-Practitioner-Reader"
  * resource = Myra-Practitioner-Reader
* entry[+]
  * fullUrl = "http://example.org/fhir/Organization/Myra-Organization-PortlandImaging"
  * resource = Myra-Organization-PortlandImaging
* entry[+]
  * fullUrl = "http://example.org/fhir/Immunization/FHIR-Output-Immunization"
  * resource = FHIR-Output-Immunization
* entry[+]
  * fullUrl = "http://example.org/fhir/Observation/FHIR-Output-Observation-FallRisk"
  * resource = FHIR-Output-Observation-FallRisk
* entry[+]
  * fullUrl = "http://example.org/fhir/Observation/FHIR-Output-Observation-ADL"
  * resource = FHIR-Output-Observation-ADL
* entry[+]
  * fullUrl = "http://example.org/fhir/Observation/FHIR-Output-Observation-PHQ2"
  * resource = FHIR-Output-Observation-PHQ2
* entry[+]
  * fullUrl = "http://example.org/fhir/Observation/FHIR-Output-Observation-FoodInsecurityRisk"
  * resource = FHIR-Output-Observation-FoodInsecurityRisk
* entry[+]
  * fullUrl = "http://example.org/fhir/Observation/FHIR-Output-Observation-HVS-Q1"
  * resource = FHIR-Output-Observation-HVS-Q1
* entry[+]
  * fullUrl = "http://example.org/fhir/Observation/FHIR-Output-Observation-HVS-Q2"
  * resource = FHIR-Output-Observation-HVS-Q2
* entry[+]
  * fullUrl = "http://example.org/fhir/Observation/FHIR-Output-Observation-Occupation"
  * resource = FHIR-Output-Observation-Occupation
* entry[+]
  * fullUrl = "http://example.org/fhir/Provenance/FHIR-Output-Provenance-Encounter"
  * resource = FHIR-Output-Provenance-Encounter
* entry[+]
  * fullUrl = "http://example.org/fhir/Goal/FHIR-Output-Goal-Weight"
  * resource = FHIR-Output-Goal-Weight
* entry[+]
  * fullUrl = "http://example.org/fhir/Goal/FHIR-Output-Goal-FoodSecurityPlan"
  * resource = FHIR-Output-Goal-FoodSecurityPlan
* entry[+]
  * fullUrl = "http://example.org/fhir/Observation/FHIR-Output-Observation-Prognosis"
  * resource = FHIR-Output-Observation-Prognosis
* entry[+]
  * fullUrl = "http://example.org/fhir/Observation/FHIR-Output-Observation-PriorityPreference"
  * resource = FHIR-Output-Observation-PriorityPreference
* entry[+]
  * fullUrl = "http://example.org/fhir/Observation/FHIR-Output-Observation-AgeAtOnset"
  * resource = FHIR-Output-Observation-AgeAtOnset
* entry[+]
  * fullUrl = "http://example.org/fhir/Basic/Basic-HealthConcern"
  * resource = Basic-HealthConcern
* entry[+]
  * fullUrl = "http://example.org/fhir/Basic/Basic-ReferralReason"
  * resource = Basic-ReferralReason
* entry[+]
  * fullUrl = "http://example.org/fhir/Basic/Basic-DrugMonitoring"
  * resource = Basic-DrugMonitoring
* entry[+]
  * fullUrl = "http://example.org/fhir/Provenance/FHIR-Output-Provenance-Transform"
  * resource = FHIR-Output-Provenance-Transform
* entry[+]
  * fullUrl = "http://example.org/fhir/CarePlan/FHIR-Output-CarePlan"
  * resource = FHIR-Output-CarePlan
