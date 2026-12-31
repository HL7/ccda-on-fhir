Instance: Composition-CCD-Myra
InstanceOf: ContinuityOfCareDocument
Title: "CCD Composition Example (Myra Jones)"
Usage: #example
Description: "Composition mapped from the Myra Jones (v9) CCD header, demonstrating the C-CDA header -> FHIR Composition maps and seeding the complete document example. v9 header additions demonstrated here: setId -> identifier, versionNumber -> cross-version Composition.version extension, legalAuthenticator -> attester (legal), authenticator -> attester (professional), relatedDocument -> relatesTo (replaces). The document id still maps to Bundle.identifier only. dataEnterer and informant are present in v9 source but await a decided Composition carrier. Section entries reference the shared standalone map-example instances."
// The document id goes to Bundle.identifier only (D-hdr identifier addendum);
// Composition.identifier carries the v9 setId (series identity).
* meta.source = "urn:hl7ii:1.3.6.1.4.1.22812.3.2009316.3:3"
* extension[0]
  * url = "http://hl7.org/fhir/5.0/StructureDefinition/extension-Composition.version"
  * valueString = "2"
* identifier
  * system = "urn:ietf:rfc:3986"
  * value = "urn:uuid:9f0a6f2c-4a2e-4e8e-9d2b-7c1b2f3a4d5e"
* status = #final
* type = $loinc#34133-9 "Summary of episode note"
* subject = Reference(FHIR-Output-Patient)
* encounter = Reference(FHIR-Output-Encounter)
* date = "2016-10-03T18:27:10+00:00"
* author.display = "Provider abc"
* title = "Continuity of Care Document"
* confidentiality = #N
* language = #en-US
* custodian.display = "Primary Care's Partners Test"
* attester[0]
  * mode = #legal
  * time = "2016-10-03T18:27:10+00:00"
  * party.display = "Provider abc"
* attester[+]
  * mode = #professional
  * time = "2016-10-03T18:27:10+00:00"
  * party.display = "Provider abc"
* relatesTo
  * code = #replaces
  * targetIdentifier
    * system = "urn:ietf:rfc:3986"
    * value = "urn:uuid:b7e2a9d4-3c61-47f8-8f0a-d2a4c5e6f7a8"
* event
  * code = http://terminology.hl7.org/CodeSystem/v3-ActClass#PCPR "care provision"
  * period
    * start = "2016-10-03"
    * end = "2016-10-03"
* section[allergies_and_intolerances_section]
  * title = "Allergies and Adverse Reactions"
  * code = $loinc#48765-2
  * text.status = #generated
  * text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\">Aspirin (wheal, severe, high criticality); peanut (food allergy).</div>"
  * entry = Reference(FHIR-Output-AllergyIntolerance)
* section[medications_section]
  * title = "Medications"
  * code = $loinc#10160-0
  * text.status = #generated
  * text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\">Albuterol/ipratropium inhalation spray, 2 puffs every 4-6 hours as needed.</div>"
  * entry[0] = Reference(FHIR-Output-MedicationRequest)
  * entry[+] = Reference(FHIR-Output-MedicationDispense)
  * entry[+] = Reference(Basic-DrugMonitoring)
* section[problem_section]
  * title = "Problems"
  * code = $loinc#11450-4
  * text.status = #generated
  * text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\">Pneumonia (active, onset 2012-08-06); additional problems in source.</div>"
  * entry[0] = Reference(FHIR-Output-Condition)
  * entry[+] = Reference(FHIR-Output-Condition-FoodInsecurity)
  * entry[+] = Reference(FHIR-Output-Observation-Prognosis)
  * entry[+] = Reference(FHIR-Output-Observation-PriorityPreference)
  * entry[+] = Reference(FHIR-Output-Observation-AgeAtOnset)
* section[results_section]
  * title = "Results"
  * code = $loinc#30954-2
  * text.status = #generated
  * text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\">Urinalysis: specific gravity 1.015 (normal).</div>"
  * entry[0] = Reference(FHIR-Output-DiagnosticReport)
  * entry[+] = Reference(FHIR-Output-DiagnosticReport-CXR)
* section[social_history_section]
  * title = "Social History"
  * code = $loinc#29762-2
  * text.status = #generated
  * text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\">Current every day smoker (recorded 2014-06-06).</div>"
  * entry[0] = Reference(FHIR-Output-Observation-SmokingStatus)
  * entry[+] = Reference(FHIR-Output-Observation-Occupation)
  * entry[+] = Reference(FHIR-Output-Observation-FoodInsecurityRisk)
* section[vital_signs_section]
  * title = "Vital Signs"
  * code = $loinc#8716-3
  * text.status = #generated
  * text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\">2014-05-20: HR 80/min, BP 128/78 mmHg.</div>"
  * entry = Reference(FHIR-Output-Observation-HeartRate)
* section[procedures_section]
  * title = "Procedures"
  * code = $loinc#47519-4
  * text.status = #generated
  * text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\">History-of-procedure entry; colonoscopy (2003, chronic abdominal pain); food-pantry referral (2016, SDOH).</div>"
  * entry[0] = Reference(FHIR-Output-Procedure)
  * entry[+] = Reference(FHIR-Output-Procedure-Colonoscopy)
  * entry[+] = Reference(FHIR-Output-Procedure-FoodPantryReferral)
* section[encounters_section]
  * title = "Encounters"
  * code = $loinc#46240-8
  * text.status = #generated
  * text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\">Office outpatient visit, 2012-08-15, Community Urgent Care (costal chondritis).</div>"
  * entry = Reference(FHIR-Output-Encounter)
* section[immunizations_section]
  * title = "Immunizations"
  * code = $loinc#11369-6
  * text.status = #generated
  * text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\">Influenza vaccine 2010-08-15 (completed); hepatitis B refused (patient objection).</div>"
  * entry = Reference(FHIR-Output-Immunization)
* section[functional_status_section]
  * title = "Functional Status"
  * code = $loinc#47420-5
  * text.status = #generated
  * text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\">Fall risk (Morse) 25, low risk; ADL (Barthel) 95, independent.</div>"
  * entry[0] = Reference(FHIR-Output-Observation-FallRisk)
  * entry[+] = Reference(FHIR-Output-Observation-ADL)
* section[mental_status_section]
  * title = "Health Status/Assessments"
  * code = $loinc#10190-7
  * text.status = #generated
  * text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\">PHQ-2 total 1; alert and oriented.</div>"
  * entry = Reference(FHIR-Output-Observation-PHQ2)
* section[goals_section]
  * title = "Goals"
  * code = $loinc#61146-7
  * text.status = #generated
  * text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\">Achieve food security (addresses food-insecurity concern).</div>"
  * entry = Reference(FHIR-Output-Goal)
* section[payers_section]
  * title = "Health Insurance Information"
  * code = $loinc#48768-6
  * text.status = #generated
  * text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\">Medicare Part A, member 1EG4-TE5-MK72, group GRP-98765, active since 2010.</div>"
  * entry = Reference(FHIR-Output-Coverage)
* section[+]
  * title = "Care Team Members"
  * code = $loinc#85847-2
  * text.status = #generated
  * text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\">Dr. Samir Khan, primary care physician, Community Urgent Care, since 2012.</div>"
  * entry = Reference(FHIR-Output-CareTeam)
* section[+]
  * title = "Assessment"
  * code = $loinc#51848-0
  * text.status = #generated
  * text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\">Clinician assessment and plan narrative; see the CarePlan resource.</div>"
  * entry = Reference(FHIR-Output-CarePlan)
* section[plan_of_treatment_section]
  * title = "Plan of Care"
  * code = $loinc#18776-5
  * text.status = #generated
  * text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\">Goals: weight loss; food security.</div>"
  * entry[0] = Reference(FHIR-Output-Goal-Weight)
  * entry[+] = Reference(FHIR-Output-Goal-FoodSecurityPlan)
* section[health_concerns_section]
  * title = "Health Concerns"
  * code = $loinc#75310-3
  * text.status = #generated
  * text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\">Ongoing asthma management; obesity; food insecurity; smoking cessation.</div>"
  * entry = Reference(Basic-HealthConcern)
* section[+]
  * title = "Reason for Referral"
  * code = $loinc#42349-1
  * text.status = #generated
  * text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\">Referred to gastroenterology for chronic abdominal symptoms and follow-up of hepatic lesion.</div>"
  * entry = Reference(Basic-ReferralReason)
