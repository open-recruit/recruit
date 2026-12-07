// This is a simple example of a FSH file.
// This file can be renamed, and additional FSH files can be added.
// SUSHI will look for definitions in any file using the .fsh ending.
Profile: ScreeningList
Id: screening-list
Parent: List
Description: "A profile for the List resource used to represent a list of identified study candidates."
* mode = #working (exactly)
* code 1..1
* code = ScreeningListType#screening-recommendations
* date 1..1
* entry.date 1..1
* extension contains BelongsToStudy named belongsToStudy 1..1

Extension: BelongsToStudy
Id: belongs-to-study
Title: "Clinical study reference"
Description: "A reference to the clinical study that a resource concerns - a List's screened candidates, or a MeasureReport's eligibility attrition funnel"
Context: List, MeasureReport
* value[x] only Reference(RecruitResearchStudy)

CodeSystem: ScreeningListType
Id: screening-list-type
Title: "recruIT screening list type"
* #screening-recommendations "Screening recommendations"

Instance: ScreeningListIdentifierSystem
InstanceOf: NamingSystem
Usage: #definition
Description: "The identifier system for a screening List's business identifier, which is the study's own identifier - used as the conditional-update key for a study's screening List."
* id = "screening-list-id"
* name = "ScreeningListIdentifier"
* status = #active
* kind = #identifier
* date = "2026-08-14"
* uniqueId.type = #uri
* uniqueId.value = "https://openrecruit.dev/fhir/identifiers/screening-list-id"
* uniqueId.preferred = true

Instance: DeviceIdentifierSystem
InstanceOf: NamingSystem
Usage: #definition
Description: "The identifier system for a recruIT module's Device, e.g. the query module's Device that a screening List's source references."
* id = "device-id"
* name = "DeviceIdentifier"
* status = #active
* kind = #identifier
* date = "2026-12-07"
* uniqueId.type = #uri
* uniqueId.value = "https://openrecruit.dev/fhir/identifiers/device-id"
* uniqueId.preferred = true

Instance: ScreeningListExample
InstanceOf: ScreeningList
Description: "An example of a screening list."
* id = "screening-list-example"
* status = http://hl7.org/fhir/list-status#current
* title = "Test"
* date = "2026-12-07T10:00:00+01:00"
* code.coding = ScreeningListType#screening-recommendations
* extension[BelongsToStudy].valueReference = Reference(RecruitResearchStudyExample) "SAMPLE STUDY"
* entry[0].item = Reference(ScreeningListExampleResearchSubject1)
* entry[0].date = "2026-11-02T08:15:00+01:00"
* entry[1].item = Reference(ScreeningListExampleResearchSubject2)
* entry[1].date = "2026-11-20T08:15:00+01:00"
* entry[2].item = Reference(ScreeningListExampleResearchSubject3)
* entry[2].date = "2026-12-07T08:15:00+01:00"

RuleSet: ScreeningListExampleCandidate(index, status)
* id = "screening-list-example-research-subject-{index}"
* identifier.system = "https://openrecruit.dev/fhir/identifiers/research-subject-id"
* identifier.value = "screening-list-example-research-subject-{index}"
* status = {status}
* study = Reference(RecruitResearchStudyExample)
* individual = Reference(ScreeningListExamplePatient{index})

Instance: ScreeningListExamplePatient1
InstanceOf: Patient
Usage: #example
Description: "A patient identified as a candidate on the example screening list."
* id = "screening-list-example-patient-1"

Instance: ScreeningListExamplePatient2
InstanceOf: Patient
Usage: #example
Description: "A patient identified as a candidate on the example screening list."
* id = "screening-list-example-patient-2"

Instance: ScreeningListExamplePatient3
InstanceOf: Patient
Usage: #example
Description: "A patient identified as a candidate on the example screening list."
* id = "screening-list-example-patient-3"

Instance: ScreeningListExampleResearchSubject1
InstanceOf: ResearchSubject
Usage: #example
Description: "A not yet triaged candidate on the example screening list."
* insert ScreeningListExampleCandidate(1, #candidate)

Instance: ScreeningListExampleResearchSubject2
InstanceOf: ResearchSubject
Usage: #example
Description: "A candidate on the example screening list that has been confirmed eligible."
* insert ScreeningListExampleCandidate(2, #eligible)

Instance: ScreeningListExampleResearchSubject3
InstanceOf: ResearchSubject
Usage: #example
Description: "A candidate on the example screening list that has been enrolled in the study."
* insert ScreeningListExampleCandidate(3, #on-study)
