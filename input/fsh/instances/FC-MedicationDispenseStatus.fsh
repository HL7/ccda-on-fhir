Instance: FC-MedicationDispenseStatus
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
* url = "http://hl7.org/fhir/us/ccda/ConceptMap/FC-MedicationDispenseStatus"
* name = "FHIRtoCCDAMedicationDispenseStatus"
* title = "FHIR MedicationDispense status to C-CDA Medication Dispense statusCode"
* description = "FHIR MedicationDispense status to C-CDA Medication Dispense (supply, EVN) statusCode, targeting the C-CDA 2.1 binding (Medication Fill Status). When writing C-CDA 3.0, instead fix statusCode to completed and carry the FHIR status verbatim in supply.code (identity map). The unknown status has no ActStatus code and is sent as statusCode nullFlavor=UNK (unmatched row). Row comments carry the semantic reasoning where the vocabularies diverge."
* sourceUri = "http://hl7.org/fhir/ValueSet/medicationdispense-status"
* targetUri = "http://cts.nlm.nih.gov/fhir/ValueSet/2.16.840.1.113883.3.88.12.80.64"
* group
  * source = "http://terminology.hl7.org/CodeSystem/medicationdispense-status"
  * target = "http://terminology.hl7.org/CodeSystem/v3-ActStatus|4.0.0"
  * element[0]
    * code = #preparation
    * display = "Preparation"
    * target
      * code = #new
      * display = "new"
      * equivalence = #equivalent
  * element[+]
    * code = #in-progress
    * display = "In Progress"
    * target
      * code = #active
      * display = "active"
      * equivalence = #equivalent
  * element[+]
    * code = #cancelled
    * display = "Cancelled"
    * target
      * code = #cancelled
      * display = "cancelled"
      * equivalence = #inexact
      * comment = "FHIR cancelled absorbs v3 obsolete on the way in. No containment direction is claimed."
  * element[+]
    * code = #on-hold
    * display = "On Hold"
    * target
      * code = #suspended
      * display = "suspended"
      * equivalence = #inexact
      * comment = "on-hold absorbs v3 held and suspended; suspended is chosen as the active-then-paused reading. No containment direction is claimed."
  * element[+]
    * code = #completed
    * display = "Completed"
    * target
      * code = #completed
      * display = "completed"
      * equivalence = #equivalent
  * element[+]
    * code = #entered-in-error
    * display = "Entered in Error"
    * target
      * code = #nullified
      * display = "nullified"
      * equivalence = #equivalent
  * element[+]
    * code = #stopped
    * display = "Stopped"
    * target
      * code = #aborted
      * display = "aborted"
      * equivalence = #equivalent
  * element[+]
    * code = #declined
    * display = "Declined"
    * target
      * code = #cancelled
      * display = "cancelled"
      * equivalence = #inexact
      * comment = "v3 ActStatus has no refusal / not-picked-up state; cancelled is the closest reading. No containment direction is claimed."
  * element[+]
    * code = #unknown
    * display = "Unknown"
    * target
      * equivalence = #unmatched
      * comment = "ActStatus has no unknown code; send statusCode nullFlavor=UNK, which a ConceptMap target cannot carry."
