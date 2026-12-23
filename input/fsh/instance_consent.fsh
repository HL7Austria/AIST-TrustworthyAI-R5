// =======================================================
// Examples: patient health data use preferences (LAW-05)
// Not part of the PoC. Uses the patient of the generalized
// AI output scenario (instance_2.fsh).
// =======================================================

Instance: consent-ai-training-optout
InstanceOf: Trust_AIConsent
Usage: #example
Title: "Consent: Opt-Out from AI Training"
Description: "The patient allows the secondary use of their electronic health data in general, but opts out of its use for training, testing and evaluating algorithms."
* status = #active
* subject = Reference(dr-patient)
* date = "2026-02-10"
* regulatoryBasis[0] = TrustAIConsentRegulatoryBasisCodeSystem#ehds-secondary-use "EHDS Secondary Use"
// Default for secondary use: permitted (no general opt-out)
* decision = #permit
// Exception: no training of algorithms with the patient's data
* provision[0].purpose[0] = SecondaryUsePurposeCodeSystem#algorithm-training-testing "Training, Testing and Evaluation of Algorithms"

Instance: consent-ai-primary-use-optout
InstanceOf: Trust_AIConsent
Usage: #example
Title: "Consent: Situational Opt-Out from AI in Primary Use"
Description: "The patient allows AI-supported processing in their care in general, but opts out of it for the period of one hospital stay. This is possible only where national law provides an opt-out in primary use."
* status = #active
* subject = Reference(dr-patient)
* date = "2026-03-30"
* regulatoryBasis[0] = TrustAIConsentRegulatoryBasisCodeSystem#ehds-primary-use "EHDS Primary Use"
// Default for primary use: permitted
* decision = #permit
// Exception: no AI processing during this hospital stay
* provision[0].purpose[0] = UsageCategoryCodeSystem#primary-use "Primary Use"
* provision[0].period.start = "2026-04-01"
* provision[0].period.end = "2026-04-14"
