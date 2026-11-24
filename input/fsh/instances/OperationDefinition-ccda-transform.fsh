Instance: ccda-transform
InstanceOf: OperationDefinition
Usage: #definition
Title: "Transform C-CDA Document"
Description: "Transform a C-CDA document into a FHIR Clinical Document delivery package."
* name = "CCDADocumentTransform"
* title = "Transform C-CDA Document"
* status = #draft
* kind = #operation
* experimental = true
* code = #ccda-transform
* system = true
* type = false
* instance = false
* affectsState = false
* description = "Transforms a C-CDA document into a FHIR Clinical Document, delivered as a single package Bundle whose entries are:

1. a **DocumentReference** for the FHIR document (`relatesTo(transforms)` -> the source CDA's DocumentReference or identifier; `context.related` -> the OperationOutcome; `content.attachment.url` -> the document Bundle entry),
2. the **FHIR Clinical Document Bundle** (Composition first, per the FHIR Clinical Documents Bundle profile), containing the transform **Provenance** (`activity` = iso-21089 `transform`; single agent = the transforming system and/or its responsible organization (ballot question: see the Provenance guidance); `recorded` = transform time; `entity.role=source` with the ClinicalDocument id, and a reference when the source DocumentReference is included; `target` = the Composition and generated resources),
3. an **OperationOutcome** recording the transform's results: `issue.severity` information/warning/error for issues on a successful transform, `issue.expression` (FHIRPath) locating affected output, `issue.diagnostics` carrying the source-side CDA XPath. The OperationOutcome is not attested content and is never an entry of the document Bundle itself,
4. optionally (see `includeSource`) the **source CDA** as a Binary with its own DocumentReference.

Entries carry `urn:uuid` fullUrls; intra-package references resolve within the Bundle. With `bundleType = transaction`, a persisting receiver's reference rewriting makes the pointers durable (`attachment.url` is a plain url and is **not** rewritten - see the delivery-patterns guidance for the recipient's obligations). With `bundleType = collection` (the default) the package is an inert hand-off.

Identifiers follow the header map: ClinicalDocument.id -> `Bundle.identifier` of the document Bundle; setId -> `Composition.identifier` (absent when the source has no setId); versionNumber -> the cross-version Composition.version extension; relatedDocument -> `Composition.relatesTo` with the parent's identifier.

A document that cannot be transformed at all fails the operation (HTTP 4xx) with an OperationOutcome of severity fatal/error; the in-package OperationOutcome (entry 3) describes issues on a *successful* transform.

This operation produces the sealed document-of-record. Disaggregation into queryable per-resource storage is downstream and out of scope: see the FHIR Clinical Documents [convert-to-transaction-bundle](http://hl7.org/fhir/uv/fhir-clinical-document/OperationDefinition/convert-to-transaction-bundle) operation and this IG's guidance on resource-specific provenance derived from the context-conduction rules."
* parameter[0]
  * name = #document
  * use = #in
  * min = 1
  * max = "1"
  * type = #Binary
  * documentation = "The C-CDA document to transform, as a Binary (base64 content; contentType application/cda+xml or application/xml)."
* parameter[+]
  * name = #bundleType
  * use = #in
  * min = 0
  * max = "1"
  * type = #code
  * documentation = "Bundle.type of the returned package: `collection` (default; inert hand-off) or `transaction` (for direct submission to a persisting server)."
* parameter[+]
  * name = #includeSource
  * use = #in
  * min = 0
  * max = "1"
  * type = #boolean
  * documentation = "When true, the package also carries the source CDA as a Binary with its own DocumentReference, and the transform Provenance's source entity gains a resolvable reference in addition to the identifier. Default false (identifier-only lineage)."
* parameter[+]
  * name = #return
  * use = #out
  * min = 1
  * max = "1"
  * type = #Bundle
  * documentation = "The delivery package Bundle (type per `bundleType`) containing the DocumentReference, the FHIR Clinical Document Bundle, the OperationOutcome, and optionally the source CDA entries."
