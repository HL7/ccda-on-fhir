Extension: CoverageVerifiedDate
Id: coverage-verified-date
Title: "Coverage Verified Date"
Description: "The point in time when the patient's coverage was checked, as asserted by the source (C-CDA Coverage Activity effectiveTime, CONF:4537-33064: 'Records the point in time when the coverage was checked for a patient, and applies for all policies within the coverage activity'). One Coverage Activity timestamp therefore applies to each Coverage resource produced from its contained Policy Activities. FHIR Coverage has no verification-date element — Coverage.period is coverage validity and meta.lastUpdated is record maintenance — and no standard extension exists (Da Vinci HRex/PDex, CARIN, and core extensions searched 2026-12); the concept's native FHIR home, CoverageEligibilityResponse, is a workflow resource this guide does not fabricate from a document. So this guide defines the extension."
Context: Coverage
* ^status = #active
* ^jurisdiction = urn:iso:std:iso:3166#US
* value[x] only dateTime
* value[x] 1..1
