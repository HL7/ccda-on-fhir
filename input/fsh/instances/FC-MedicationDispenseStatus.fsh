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
    * code = #completed
    * display = "Completed"
    * target
      * code = #completed
      * display = "completed"
      * equivalence = #equivalent
  * element[+]
    * code = #stopped
    * display = "Stopped"
    * target
      * code = #aborted
      * display = "aborted"
      * equivalence = #equivalent
  * element[+]
    * code = #cancelled
    * display = "Cancelled"
    * target
      * code = #aborted
      * display = "aborted"
      * equivalence = #wider
      * comment = "The 2.1 Medication Fill Status binding offers only completed and aborted; aborted covers every will-not-complete reading."
  * element[+]
    * code = #declined
    * display = "Declined"
    * target
      * code = #aborted
      * display = "aborted"
      * equivalence = #wider
      * comment = "The 2.1 Medication Fill Status binding offers only completed and aborted; aborted covers every will-not-complete reading."
  * element[+]
    * code = #preparation
    * display = "Preparation"
    * target
      * equivalence = #unmatched
      * comment = "Not representable in the 2.1 Medication Fill Status binding; an unfinished dispense is not exchanged as a 2.1 Medication Dispense entry."
  * element[+]
    * code = #in-progress
    * display = "In Progress"
    * target
      * equivalence = #unmatched
      * comment = "Not representable in the 2.1 Medication Fill Status binding; an unfinished dispense is not exchanged as a 2.1 Medication Dispense entry."
  * element[+]
    * code = #on-hold
    * display = "On Hold"
    * target
      * equivalence = #unmatched
      * comment = "Not representable in the 2.1 Medication Fill Status binding; an unfinished dispense is not exchanged as a 2.1 Medication Dispense entry."
  * element[+]
    * code = #entered-in-error
    * display = "Entered in Error"
    * target
      * equivalence = #unmatched
      * comment = "Not representable in the 2.1 Medication Fill Status binding; an erroneous dispense record is not exchanged."
  * element[+]
    * code = #unknown
    * display = "Unknown"
    * target
      * equivalence = #unmatched
      * comment = "Not representable in the 2.1 Medication Fill Status binding."
