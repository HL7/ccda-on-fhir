Instance: FHIR-Output-Condition-FoodInsecurity
InstanceOf: Condition
Usage: #example
Description: "FHIR resource produced by the CDA-to-FHIR mapping example for the food-insecurity SDOH problem (Myra Jones v9 Problems section). Carries the sdoh domain classifier alongside problem-list-item, and the condition-assertedDate extension sourced from the entry's Date of Diagnosis act (77975-1)."
* meta.source = "urn:hl7ii:1.3.6.1.4.1.22812.3.2009316.3:3"
* meta.profile = "http://hl7.org/fhir/us/core/StructureDefinition/us-core-condition-problems-health-concerns"
* extension[0]
  * url = "http://hl7.org/fhir/StructureDefinition/condition-assertedDate"
  * valueDateTime = "2010-01-01"
* identifier[0]
  * system = "urn:oid:1.2.840.114350.1.13.6289.1.7.2.768076"
  * value = "68993"
* clinicalStatus = $condition-clinical#active
* category[0] = $condition-category#problem-list-item
* category[+] = http://hl7.org/fhir/us/core/CodeSystem/us-core-category#sdoh
* code
  * coding[0] = $sct#445281000124101 "Nutrition impaired due to limited access to healthful foods (finding)"
  * coding[+] = $icd-10-cm#Z59.48 "Other specified lack of adequate food"
* subject = Reference(FHIR-Output-Patient)
* onsetDateTime = "2010-09-09"
