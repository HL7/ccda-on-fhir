<link rel="stylesheet" href="colors.css">

This page provides mappings from the C-CDA `ClinicalDocument` header to FHIR document artifacts (Composition and, in a document Bundle, the Bundle wrapper). For participation elements (author, informant, performer, and others), see [Participation](CF-participations.html); for recordTarget, see [Patient](CF-patient.html); for encompassingEncounter, see [Encounters](CF-encounters.html).

### C-CDA to FHIR (Composition / Bundle)

|C-CDA¹<br>[US Realm Header](https://hl7.org/cda/us/ccda/3.0.0/StructureDefinition-USRealmHeader.html)|FHIR<br>[Composition (US Realm Header profile)](StructureDefinition-US-Realm-Header.html)|Transform Steps|
|:----|:----|:----|
|/id|Bundle.identifier|Version-specific instance id: a new Bundle.identifier per document version. Never placed in Composition.identifier. [CDA id ↔ FHIR identifier](mappingGuidance.html#cda-id--fhir-identifier)|
|/code|.type|[CDA coding ↔ FHIR CodeableConcept](mappingGuidance.html#cda-coding--fhir-codeableconcept)|
|/title|.title||
|/effectiveTime|.date|[CDA ↔ FHIR Time/Dates](mappingGuidance.html#cda--fhir-timedates)|
|/confidentialityCode|.confidentiality||
|/languageCode|.language||
|/setId|.identifier|Version-stable series id, constant across replacements. When setId is absent (common), leave Composition.identifier **absent** — do not substitute the document id (it is version-specific and would break series identity across revisions).|
|/versionNumber|version extension|Cross-version `Composition.version` extension (see profile); omit when versionNumber is absent.|
|/recordTarget|subject → **Patient**|See [Patient](CF-patient.html)|
|/author|.author + **Provenance**|See [Participation](CF-participations.html)|
|/custodian|.custodian → **Organization**||
|/custodian/assignedCustodian/representedCustodianOrganization/id|meta.source (every transformed resource)|The information source is the custodian. Encode the II as `urn:hl7ii:root[:extension]` — the II-as-URI form proposed in HL7 Datatypes R2 Issue 94 (2007) and used by HL7 publication tooling ("Other Identifiers" on template pages); it is not an IANA-registered URN scheme and has no normative definition, so this row is its operative definition for this guide. Stated as this guide's convention: `meta.source` is 0..1 and open-ended in core, so receivers with their own convention may clash — see the decision log.|
|/legalAuthenticator|.attester (mode=legal)||
|/authenticator|.attester (mode=professional)||
|/documentationOf/serviceEvent|.event (code, period)||
|/documentationOf/serviceEvent/performer|.event.detail -> [PractitionerRole](CF-participations.html)|functionCode -> PractitionerRole.code; time -> PractitionerRole.period. The STU1-era PerformerExtension is deprecated.|
|/componentOf/encompassingEncounter|.encounter → **Encounter**|See [Encounters](CF-encounters.html)|
|/relatedDocument|.relatesTo|`relatesTo.code` from @typeCode (RPLC → replaces, APND → appends); `targetIdentifier` = the parent document id (or setId when that is the identifier given). Version relations live here, whether or not setId/versionNumber are populated.|
|/component/structuredBody/section|.section (code, title, text, entry references)|Section content: see the per-domain pages|

1\. In a FHIR document Bundle, the Composition is the first entry and all referenced resources must be contained in the Bundle (see the document profiles).

### Example

The example below is generated from the canonical Myra Jones CCD header and the published Composition example (Continuity of Care Document profile), verified on every build. On both sides the body is elided to keep this a header example: the CDA structuredBody, the Composition’s sections, and the Bundle’s entries are omitted from the rendering (the underlying instances are complete and conformant); section content is shown on the per-domain pages. Myra v9 added setId/versionNumber, legalAuthenticator, and relatedDocument, demonstrated below. dataEnterer and informant are present in the source but await a decided Composition carrier; see the decision log.

{% include examples/CF-header-example.xhtml %}
