Instance: FHIR-Output-Procedure-FoodPantryReferral
InstanceOf: Procedure
Usage: #example
Description: "FHIR resource produced by the CDA-to-FHIR mapping example for the SDOH intervention procedure (Myra Jones v9, completed food-pantry referral). Procedure.category carries the single sdoh code from the US Core Category code system as the USCDI-fulfillment signal (D-uscdi-1); the indication id-matches the food-insecurity problem, so both reasonCode and reasonReference are populated."
* meta.source = "urn:hl7ii:1.3.6.1.4.1.22812.3.2009316.3:3"
* meta.profile = "http://hl7.org/fhir/us/core/StructureDefinition/us-core-procedure"
* identifier
  * system = "urn:ietf:rfc:3986"
  * value = "urn:uuid:7c2f0a9e-6d4b-4f1a-8c3e-9b5d7e1f2a30"
* status = #completed
* category = http://hl7.org/fhir/us/core/CodeSystem/us-core-category#sdoh
* code = http://snomed.info/sct|http://snomed.info/sct/731000124108#464031000124101 "Referral to food pantry program"
* subject = Reference(FHIR-Output-Patient)
* performedDateTime = "2016-10-03"
* reasonCode = $sct#445281000124101 "Nutrition impaired due to limited access to healthful foods (finding)"
* reasonReference = Reference(FHIR-Output-Condition-FoodInsecurity)
