Profile: USRealmHeader
Parent: $clinical-document-composition
Id: US-Realm-Header
Title: "US Realm Header"
Description: "US Realm header for clinical documents produced by a C-CDA to FHIR transform. Derives from the FHIR Clinical Document Composition profile and asserts only what that profile cannot express: the serviceEvent (event) guidance, the author-time extension, and the personal attester. All other expectations for transform output - element population the C-CDA source guarantees, US Core actor conformance, and the identifier regime - are carried by the mapping pages, not enforced here."
* ^status = #active
* ^contact.name = "Rick Geimer"
* ^contact.telecom[0].system = #phone
* ^contact.telecom[=].value = "206-592-2443"
* ^contact.telecom[=].use = #work
* ^contact.telecom[+].system = #email
* ^contact.telecom[=].value = "rick.geimer@lantanagroup.com"
* ^contact.telecom[=].use = #work
* ^jurisdiction = urn:iso:std:iso:3166#US
* ^abstract = true
// The three assertions below are the complete US delta; everything else inherits.
// documentationOf/serviceEvent maps to Composition.event; serviceEvent performers map to
// event.detail references to PractitionerRole (code = functionCode, period = time; see
// the participations page). PerformerExtension is deprecated (see its definition).
* event MS
  * ^short = "serviceEvent; performers via event.detail -> PractitionerRole"
// Header author/time has no Composition slot; each author reference carries its own time.
* author.extension contains AuthorTime named author-time 0..1 MS
* author.extension[author-time] ^short = "Time of the author's participation (CDA author/time)"
// FCD defines only legal and professional attesters; the personal attester supports
// patient (or related person) attestation, e.g., patient-authored documents.
* attester contains personal_attester 0..* MS
* attester[personal_attester] ^short = "personal attester (e.g., the patient)"
  * mode = #personal (exactly)
