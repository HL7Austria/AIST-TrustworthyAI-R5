Profile: Trust_AIConsent
Parent: Consent
Id: trust-ai-consent
Title: "Trust AI Consent"
Description: """
A Consent profile documenting a patient's situational preference on the processing of their electronic health data by or for AI systems, in particular the opt-out from secondary use under the European Health Data Space (for example, no training of AI systems with their data).

`decision` states the default for the scope given in `regulatoryBasis`; each `provision` states an exception to that default for a purpose, a period or specific data.

In primary use, consent is not the legal basis for processing health data (GDPR Art. 9(2)(h)), and an opt-out exists only where national law provides it. Documenting a preference for primary use is therefore optional.
"""

// =======================================================
// IDENTIFICATION
// =======================================================
* status ^requirements = "Traceability chain | 1..1 (as in base FHIR): shows whether the preference is in force (active) or was withdrawn (inactive)"

// =======================================================
// PATIENT AND DATE
// =======================================================
* subject 1..1 MS
* subject only Reference(Patient)
* subject ^short = "The patient who declared the preference"
* subject ^requirements = "EHDS Art. 71 | Patient Opt-Out Flag (LAW-05) | 1..1, only Patient: the opt-out is a right of the individual patient"

* date 1..1 MS
* date ^short = "When the patient declared the preference"
* date ^requirements = "Traceability chain | 1..1: shows which preference was in force when an AI output was generated"

// =======================================================
// SCOPE AND DEFAULT (LAW-05 (EHDS Art. 71 | Patient Opt-Out Flag))
// =======================================================
* regulatoryBasis 1..* MS
* regulatoryBasis from TrustAIConsentRegulatoryBasisVS (extensible)
* regulatoryBasis ^binding.description = "Extensible: the codes are defined by this IG for primary and secondary use under the EHDS; other legal provisions, for example of national law, can be stated where no code fits."
* regulatoryBasis ^short = "Regulatory scope of the preference: EHDS primary or secondary use"
* regulatoryBasis ^requirements = "EHDS Art. 71 | Patient Opt-Out Flag (LAW-05) | 1..*: states whether the preference concerns primary or secondary use, which sets the scope of the default in decision; it does not state whether the patient has opted out"

* decision 1..1 MS
* decision ^short = "Default for the scope: deny (opted out) | permit (not opted out)"
* decision ^requirements = "EHDS Art. 71 | Patient Opt-Out Flag (LAW-05) | 1..1: the opt-out itself, as the default for the scope; provisions state exceptions"

// =======================================================
// SITUATIONAL EXCEPTIONS
// =======================================================
* provision MS
* provision ^short = "Exception to the default, for a purpose, a period or specific data"
* provision ^requirements = "EHDS Art. 71 | Patient Opt-Out Flag (LAW-05) | 0..* (as in base FHIR), Must Support: situational exceptions, for example 'everything allowed except training AI with my data'"

* provision.purpose MS
* provision.purpose from TrustAIConsentPurposeVS (extensible)
* provision.purpose ^binding.description = "Extensible: primary or secondary use and the purposes of secondary use as defined by this IG; the base binding (PurposeOfUse) has no code for the training of AI systems."
* provision.purpose ^short = "Purpose the exception applies to"
* provision.purpose ^requirements = "EHDS Art. 71 | Patient Opt-Out Flag (LAW-05) | 0..* (as in base FHIR), Must Support: the purpose the patient allows or forbids, for example algorithm-training-testing"

* provision.period MS
* provision.period ^short = "Period the exception applies to"
* provision.period ^requirements = "Traceability chain | 0..1 (as in base FHIR), Must Support: limits the exception in time, for example to one hospital stay"

* provision.data MS
* provision.data ^short = "Data the exception applies to"
* provision.data ^requirements = "Traceability chain | 0..* (as in base FHIR), Must Support: limits the exception to specific data, for example the data of one encounter"
