Instance: CF-MedicationDispenseStatus
InstanceOf: ConceptMap
Usage: #definition
* extension
  * url = "http://hl7.org/fhir/StructureDefinition/structuredefinition-wg"
  * valueCode = #cgp
* version = "4.0.1"
* status = #active
* experimental = false
* publisher = "HL7 International"
* contact
  * name = "HL7 International"
  * telecom[0]
    * system = #phone
    * value = "+1 734 677 7777"
  * telecom[+]
    * system = #fax
    * value = "+1 734 677 6622"
  * telecom[+]
    * system = #email
    * value = "info@hl7.org"
* url = "http://hl7.org/fhir/us/ccda/ConceptMap/CF-MedicationDispenseStatus"
* name = "CCDAtoFHIRMedicationDispenseStatus"
* title = "C-CDA Medication Dispense statusCode to FHIR MedicationDispense status"
* description = "C-CDA Medication Dispense (supply, EVN) statusCode to FHIR MedicationDispense status, scoped to the C-CDA 2.1 binding (Medication Fill Status, a HITSP-limited ActStatus of completed and aborted; the other rows cover documents that vary from it). C-CDA 3.0 moved the dispense status out of statusCode (fixed completed) into supply.code, bound to the FHIR MedicationDispense status value set itself — for 3.0-style content, code maps to status identically and this map does not apply. Row comments carry the semantic reasoning where the vocabularies diverge."
* sourceUri = "http://cts.nlm.nih.gov/fhir/ValueSet/2.16.840.1.113883.3.88.12.80.64"
* targetUri = "http://hl7.org/fhir/ValueSet/medicationdispense-status"
* group
  * source = "http://terminology.hl7.org/CodeSystem/v3-ActStatus|4.0.0"
  * target = "http://terminology.hl7.org/CodeSystem/medicationdispense-status"
  * element[0]
    * code = #aborted
    * display = "aborted"
    * target
      * code = #stopped
      * display = "Stopped"
      * equivalence = #equivalent
      * comment = "Both represent an activity halted after it began."
  * element[+]
    * code = #active
    * display = "active"
    * target
      * code = #in-progress
      * display = "In Progress"
      * equivalence = #equivalent
  * element[+]
    * code = #cancelled
    * display = "cancelled"
    * target
      * code = #cancelled
      * display = "Cancelled"
      * equivalence = #wider
      * comment = "FHIR cancelled also receives v3 obsolete."
  * element[+]
    * code = #completed
    * display = "completed"
    * target
      * code = #completed
      * display = "Completed"
      * equivalence = #equivalent
  * element[+]
    * code = #held
    * display = "held"
    * target
      * code = #on-hold
      * display = "On Hold"
      * equivalence = #wider
      * comment = "on-hold also receives v3 suspended."
  * element[+]
    * code = #new
    * display = "new"
    * target
      * code = #preparation
      * display = "Preparation"
      * equivalence = #inexact
      * comment = "Preparation implies staging has begun (e.g., initial compounding); v3 new asserts only a preliminary, not-yet-active state. No containment direction is claimed."
  * element[+]
    * code = #nullified
    * display = "nullified"
    * target
      * code = #entered-in-error
      * display = "Entered in Error"
      * equivalence = #equivalent
  * element[+]
    * code = #obsolete
    * display = "obsolete"
    * target
      * code = #cancelled
      * display = "Cancelled"
      * equivalence = #wider
      * comment = "Obsolete (superseded by a newer instance) has no dispense-status equivalent; semantically a flavor of cancellation (consistent with the Goal and Coverage status maps)."
  * element[+]
    * code = #suspended
    * display = "suspended"
    * target
      * code = #on-hold
      * display = "On Hold"
      * equivalence = #wider
      * comment = "on-hold also receives v3 held."
