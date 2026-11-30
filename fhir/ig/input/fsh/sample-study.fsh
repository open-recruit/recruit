// A demo study whose eligibility criteria are evaluated by the query-sql-on-fhir module against the Synthea sample
// patients, loaded by the compose demo, the Helm chart's `sampleStudy` Job, and src/hack/compose.yaml via symlinks to
// the generated Bundle-recruit-sample-study-transaction.json.

// Every criterion Library carries its SQL once per supported dialect: query-sql-on-fhir runs the content matching its
// configured `query-sql-on-fhir.sql-dialect` - content[0] for Trino, content[1] for DuckDB.
//
// Attachment.data is base64-encoded, so each content's SQL is additionally carried as plain text in the SQL on FHIR
// sql-text extension to keep it readable here. Both must be kept in sync - CI checks that the data decodes to exactly
// the sql-text.
RuleSet: OpenRecruitIdentifier(type, value)
* identifier.system = "https://openrecruit.dev/fhir/identifiers/{type}"
* identifier.value = "{value}"

RuleSet: SqlQueryLibrary(name)
* status = #active
* name = "{name}"
* insert OpenRecruitIdentifier(sql-criteria-library-id, {name})
* type = https://sql-on-fhir.org/ig/CodeSystem/LibraryTypesCodes#sql-query
* content[0].contentType = #"application/sql;dialect=trino"
* content[0].extension[0].url = "https://sql-on-fhir.org/ig/StructureDefinition/sql-text"
* content[1].contentType = #"application/sql;dialect=duckdb"
* content[1].extension[0].url = "https://sql-on-fhir.org/ig/StructureDefinition/sql-text"

Instance: SampleStudy
InstanceOf: RecruitResearchStudy
Usage: #inline
* id = "98d96608-475f-4386-b7b5-6ddc1eb57e71"
* insert OpenRecruitIdentifier(sql-criteria-research-study-id, bronchitis)
* extension[Akronym].valueString = "DEMO-BRONCHITIS"
* status = #active
* title = "Bronchitis Demo Study"
* enrollment = Reference(SampleStudyEligibilityGroup)

Instance: SampleStudyEligibilityGroup
InstanceOf: EligibilityGroup
Usage: #inline
* id = "be24c1a6-b052-4360-871b-0a1b7b6bdfb4"
* insert OpenRecruitIdentifier(eligibility-group-id, bronchitis)
* actual = false
* type = #person
* active = true
* code = EligibilityCriteriaType#sql-query
* code.text = "SQL-encoded eligibility criteria"
* characteristic[0].valueReference = Reference(SampleStudyBronchitisLibrary)
* characteristic[=].code.text = "Bronchitis diagnosis"
* characteristic[=].exclude = false
* characteristic[+].valueReference = Reference(SampleStudyAgeOver18Library)
* characteristic[=].code.text = "Age > 18 years"
* characteristic[=].exclude = false
* characteristic[+].valueReference = Reference(SampleStudySepsisLibrary)
* characteristic[=].code.text = "No sepsis diagnosis within 3 months of the bronchitis diagnosis"
* characteristic[=].exclude = true
* characteristic[+].valueReference = Reference(SampleStudyLdlLibrary)
* characteristic[=].code.text = "LDL cholesterol below 190 mg/dL"
* characteristic[=].exclude = false

Instance: SampleStudyBronchitisLibrary
InstanceOf: SQLQueryLibrary
Usage: #inline
* id = "bb4e037a-0a43-4fee-befc-b9ed598c3e64"
* insert SqlQueryLibrary(bronchitis)
* title = "Bronchitis diagnosis"
* description = "Active bronchitis diagnosis (SNOMED CT code 10509002)."
* content[0].extension[0].valueString = """
    SELECT
        patient.id AS patient_id,
        EXISTS (
            SELECT 1
            FROM
                fhir.default.condition,
                UNNEST(condition.code.coding) AS condition_coding
            WHERE
                condition.subject.reference = CONCAT('Patient/', patient.id)
                AND condition_coding.system = 'http://snomed.info/sct'
                AND condition_coding.code IN ('10509002')
        ) AS is_met
    FROM fhir.default.patient AS patient
    """
* content[0].data = "U0VMRUNUCiAgICBwYXRpZW50LmlkIEFTIHBhdGllbnRfaWQsCiAgICBFWElTVFMgKAogICAgICAgIFNFTEVDVCAxCiAgICAgICAgRlJPTQogICAgICAgICAgICBmaGlyLmRlZmF1bHQuY29uZGl0aW9uLAogICAgICAgICAgICBVTk5FU1QoY29uZGl0aW9uLmNvZGUuY29kaW5nKSBBUyBjb25kaXRpb25fY29kaW5nCiAgICAgICAgV0hFUkUKICAgICAgICAgICAgY29uZGl0aW9uLnN1YmplY3QucmVmZXJlbmNlID0gQ09OQ0FUKCdQYXRpZW50LycsIHBhdGllbnQuaWQpCiAgICAgICAgICAgIEFORCBjb25kaXRpb25fY29kaW5nLnN5c3RlbSA9ICdodHRwOi8vc25vbWVkLmluZm8vc2N0JwogICAgICAgICAgICBBTkQgY29uZGl0aW9uX2NvZGluZy5jb2RlIElOICgnMTA1MDkwMDInKQogICAgKSBBUyBpc19tZXQKRlJPTSBmaGlyLmRlZmF1bHQucGF0aWVudCBBUyBwYXRpZW50"
* content[1].extension[0].valueString = """
    SELECT
        patient.id AS patient_id,
        EXISTS (
            SELECT 1
            FROM
                fhir.default.condition,
                UNNEST(condition.code.coding) AS u(condition_coding)
            WHERE
                condition.subject.reference = CONCAT('Patient/', patient.id)
                AND condition_coding.system = 'http://snomed.info/sct'
                AND condition_coding.code IN ('10509002')
        ) AS is_met
    FROM fhir.default.patient AS patient
    """
* content[1].data = "U0VMRUNUCiAgICBwYXRpZW50LmlkIEFTIHBhdGllbnRfaWQsCiAgICBFWElTVFMgKAogICAgICAgIFNFTEVDVCAxCiAgICAgICAgRlJPTQogICAgICAgICAgICBmaGlyLmRlZmF1bHQuY29uZGl0aW9uLAogICAgICAgICAgICBVTk5FU1QoY29uZGl0aW9uLmNvZGUuY29kaW5nKSBBUyB1KGNvbmRpdGlvbl9jb2RpbmcpCiAgICAgICAgV0hFUkUKICAgICAgICAgICAgY29uZGl0aW9uLnN1YmplY3QucmVmZXJlbmNlID0gQ09OQ0FUKCdQYXRpZW50LycsIHBhdGllbnQuaWQpCiAgICAgICAgICAgIEFORCBjb25kaXRpb25fY29kaW5nLnN5c3RlbSA9ICdodHRwOi8vc25vbWVkLmluZm8vc2N0JwogICAgICAgICAgICBBTkQgY29uZGl0aW9uX2NvZGluZy5jb2RlIElOICgnMTA1MDkwMDInKQogICAgKSBBUyBpc19tZXQKRlJPTSBmaGlyLmRlZmF1bHQucGF0aWVudCBBUyBwYXRpZW50"

Instance: SampleStudyAgeOver18Library
InstanceOf: SQLQueryLibrary
Usage: #inline
* id = "12b09320-2426-43e9-930d-64f151d39e68"
* insert SqlQueryLibrary(age-over-18)
* title = "Age over 18"
* description = "Patient is over 18 years old."
* content[0].extension[0].valueString = """
    SELECT
        patient.id AS patient_id,
        date_diff('year', date(patient.birthdate), current_date) > 18 AS is_met
    FROM fhir.default.patient AS patient
    """
* content[0].data = "U0VMRUNUCiAgICBwYXRpZW50LmlkIEFTIHBhdGllbnRfaWQsCiAgICBkYXRlX2RpZmYoJ3llYXInLCBkYXRlKHBhdGllbnQuYmlydGhkYXRlKSwgY3VycmVudF9kYXRlKSA+IDE4IEFTIGlzX21ldApGUk9NIGZoaXIuZGVmYXVsdC5wYXRpZW50IEFTIHBhdGllbnQ="
* content[1].extension[0].valueString = """
    SELECT
        patient.id AS patient_id,
        date_sub('year', CAST(patient.birthdate AS DATE), current_date) > 18 AS is_met
    FROM fhir.default.patient AS patient
    """
* content[1].data = "U0VMRUNUCiAgICBwYXRpZW50LmlkIEFTIHBhdGllbnRfaWQsCiAgICBkYXRlX3N1YigneWVhcicsIENBU1QocGF0aWVudC5iaXJ0aGRhdGUgQVMgREFURSksIGN1cnJlbnRfZGF0ZSkgPiAxOCBBUyBpc19tZXQKRlJPTSBmaGlyLmRlZmF1bHQucGF0aWVudCBBUyBwYXRpZW50"

Instance: SampleStudySepsisLibrary
InstanceOf: SQLQueryLibrary
Usage: #inline
* id = "9be54194-a4d9-4835-bf9e-21314e4f046c"
* insert SqlQueryLibrary(sepsis)
* title = "Sepsis within 3 months of bronchitis"
* description = "Sepsis diagnosis (SNOMED CT code 91302008) with an onset within 3 months before or after a bronchitis diagnosis (SNOMED CT code 10509002), falling back to the recorded date where no onset is documented."
* content[0].extension[0].valueString = """
    SELECT
        patient.id AS patient_id,
        EXISTS (
            SELECT 1
            FROM
                fhir.default.condition AS sepsis,
                UNNEST(sepsis.code.coding) AS sepsis_coding,
                fhir.default.condition AS bronchitis,
                UNNEST(bronchitis.code.coding) AS bronchitis_coding
            WHERE
                sepsis.subject.reference = CONCAT('Patient/', patient.id)
                AND sepsis_coding.system = 'http://snomed.info/sct'
                AND sepsis_coding.code IN ('91302008')
                AND bronchitis.subject.reference = sepsis.subject.reference
                AND bronchitis_coding.system = 'http://snomed.info/sct'
                AND bronchitis_coding.code IN ('10509002')
                AND from_iso8601_timestamp(COALESCE(sepsis.onsetdatetime, sepsis.recordeddate))
                    BETWEEN from_iso8601_timestamp(COALESCE(bronchitis.onsetdatetime, bronchitis.recordeddate)) - INTERVAL '3' MONTH
                        AND from_iso8601_timestamp(COALESCE(bronchitis.onsetdatetime, bronchitis.recordeddate)) + INTERVAL '3' MONTH
        ) AS is_met
    FROM fhir.default.patient AS patient
    """
* content[0].data = "U0VMRUNUCiAgICBwYXRpZW50LmlkIEFTIHBhdGllbnRfaWQsCiAgICBFWElTVFMgKAogICAgICAgIFNFTEVDVCAxCiAgICAgICAgRlJPTQogICAgICAgICAgICBmaGlyLmRlZmF1bHQuY29uZGl0aW9uIEFTIHNlcHNpcywKICAgICAgICAgICAgVU5ORVNUKHNlcHNpcy5jb2RlLmNvZGluZykgQVMgc2Vwc2lzX2NvZGluZywKICAgICAgICAgICAgZmhpci5kZWZhdWx0LmNvbmRpdGlvbiBBUyBicm9uY2hpdGlzLAogICAgICAgICAgICBVTk5FU1QoYnJvbmNoaXRpcy5jb2RlLmNvZGluZykgQVMgYnJvbmNoaXRpc19jb2RpbmcKICAgICAgICBXSEVSRQogICAgICAgICAgICBzZXBzaXMuc3ViamVjdC5yZWZlcmVuY2UgPSBDT05DQVQoJ1BhdGllbnQvJywgcGF0aWVudC5pZCkKICAgICAgICAgICAgQU5EIHNlcHNpc19jb2Rpbmcuc3lzdGVtID0gJ2h0dHA6Ly9zbm9tZWQuaW5mby9zY3QnCiAgICAgICAgICAgIEFORCBzZXBzaXNfY29kaW5nLmNvZGUgSU4gKCc5MTMwMjAwOCcpCiAgICAgICAgICAgIEFORCBicm9uY2hpdGlzLnN1YmplY3QucmVmZXJlbmNlID0gc2Vwc2lzLnN1YmplY3QucmVmZXJlbmNlCiAgICAgICAgICAgIEFORCBicm9uY2hpdGlzX2NvZGluZy5zeXN0ZW0gPSAnaHR0cDovL3Nub21lZC5pbmZvL3NjdCcKICAgICAgICAgICAgQU5EIGJyb25jaGl0aXNfY29kaW5nLmNvZGUgSU4gKCcxMDUwOTAwMicpCiAgICAgICAgICAgIEFORCBmcm9tX2lzbzg2MDFfdGltZXN0YW1wKENPQUxFU0NFKHNlcHNpcy5vbnNldGRhdGV0aW1lLCBzZXBzaXMucmVjb3JkZWRkYXRlKSkKICAgICAgICAgICAgICAgIEJFVFdFRU4gZnJvbV9pc284NjAxX3RpbWVzdGFtcChDT0FMRVNDRShicm9uY2hpdGlzLm9uc2V0ZGF0ZXRpbWUsIGJyb25jaGl0aXMucmVjb3JkZWRkYXRlKSkgLSBJTlRFUlZBTCAnMycgTU9OVEgKICAgICAgICAgICAgICAgICAgICBBTkQgZnJvbV9pc284NjAxX3RpbWVzdGFtcChDT0FMRVNDRShicm9uY2hpdGlzLm9uc2V0ZGF0ZXRpbWUsIGJyb25jaGl0aXMucmVjb3JkZWRkYXRlKSkgKyBJTlRFUlZBTCAnMycgTU9OVEgKICAgICkgQVMgaXNfbWV0CkZST00gZmhpci5kZWZhdWx0LnBhdGllbnQgQVMgcGF0aWVudA=="
* content[1].extension[0].valueString = """
    SELECT
        patient.id AS patient_id,
        EXISTS (
            SELECT 1
            FROM
                (
                    SELECT
                        sepsis.subject.reference AS subject_reference,
                        CAST(COALESCE(sepsis.onsetdatetime, sepsis.recordeddate) AS TIMESTAMPTZ) AS onset
                    FROM
                        fhir.default.condition AS sepsis,
                        UNNEST(sepsis.code.coding) AS u(sepsis_coding)
                    WHERE
                        sepsis_coding.system = 'http://snomed.info/sct'
                        AND sepsis_coding.code IN ('91302008')
                ) AS sepsis
                JOIN (
                    SELECT
                        bronchitis.subject.reference AS subject_reference,
                        CAST(COALESCE(bronchitis.onsetdatetime, bronchitis.recordeddate) AS TIMESTAMPTZ) AS onset
                    FROM
                        fhir.default.condition AS bronchitis,
                        UNNEST(bronchitis.code.coding) AS v(bronchitis_coding)
                    WHERE
                        bronchitis_coding.system = 'http://snomed.info/sct'
                        AND bronchitis_coding.code IN ('10509002')
                ) AS bronchitis ON bronchitis.subject_reference = sepsis.subject_reference
            WHERE
                sepsis.subject_reference = CONCAT('Patient/', patient.id)
                AND sepsis.onset
                    BETWEEN bronchitis.onset - INTERVAL 3 MONTH
                        AND bronchitis.onset + INTERVAL 3 MONTH
        ) AS is_met
    FROM fhir.default.patient AS patient
    """
* content[1].data = "U0VMRUNUCiAgICBwYXRpZW50LmlkIEFTIHBhdGllbnRfaWQsCiAgICBFWElTVFMgKAogICAgICAgIFNFTEVDVCAxCiAgICAgICAgRlJPTQogICAgICAgICAgICAoCiAgICAgICAgICAgICAgICBTRUxFQ1QKICAgICAgICAgICAgICAgICAgICBzZXBzaXMuc3ViamVjdC5yZWZlcmVuY2UgQVMgc3ViamVjdF9yZWZlcmVuY2UsCiAgICAgICAgICAgICAgICAgICAgQ0FTVChDT0FMRVNDRShzZXBzaXMub25zZXRkYXRldGltZSwgc2Vwc2lzLnJlY29yZGVkZGF0ZSkgQVMgVElNRVNUQU1QVFopIEFTIG9uc2V0CiAgICAgICAgICAgICAgICBGUk9NCiAgICAgICAgICAgICAgICAgICAgZmhpci5kZWZhdWx0LmNvbmRpdGlvbiBBUyBzZXBzaXMsCiAgICAgICAgICAgICAgICAgICAgVU5ORVNUKHNlcHNpcy5jb2RlLmNvZGluZykgQVMgdShzZXBzaXNfY29kaW5nKQogICAgICAgICAgICAgICAgV0hFUkUKICAgICAgICAgICAgICAgICAgICBzZXBzaXNfY29kaW5nLnN5c3RlbSA9ICdodHRwOi8vc25vbWVkLmluZm8vc2N0JwogICAgICAgICAgICAgICAgICAgIEFORCBzZXBzaXNfY29kaW5nLmNvZGUgSU4gKCc5MTMwMjAwOCcpCiAgICAgICAgICAgICkgQVMgc2Vwc2lzCiAgICAgICAgICAgIEpPSU4gKAogICAgICAgICAgICAgICAgU0VMRUNUCiAgICAgICAgICAgICAgICAgICAgYnJvbmNoaXRpcy5zdWJqZWN0LnJlZmVyZW5jZSBBUyBzdWJqZWN0X3JlZmVyZW5jZSwKICAgICAgICAgICAgICAgICAgICBDQVNUKENPQUxFU0NFKGJyb25jaGl0aXMub25zZXRkYXRldGltZSwgYnJvbmNoaXRpcy5yZWNvcmRlZGRhdGUpIEFTIFRJTUVTVEFNUFRaKSBBUyBvbnNldAogICAgICAgICAgICAgICAgRlJPTQogICAgICAgICAgICAgICAgICAgIGZoaXIuZGVmYXVsdC5jb25kaXRpb24gQVMgYnJvbmNoaXRpcywKICAgICAgICAgICAgICAgICAgICBVTk5FU1QoYnJvbmNoaXRpcy5jb2RlLmNvZGluZykgQVMgdihicm9uY2hpdGlzX2NvZGluZykKICAgICAgICAgICAgICAgIFdIRVJFCiAgICAgICAgICAgICAgICAgICAgYnJvbmNoaXRpc19jb2Rpbmcuc3lzdGVtID0gJ2h0dHA6Ly9zbm9tZWQuaW5mby9zY3QnCiAgICAgICAgICAgICAgICAgICAgQU5EIGJyb25jaGl0aXNfY29kaW5nLmNvZGUgSU4gKCcxMDUwOTAwMicpCiAgICAgICAgICAgICkgQVMgYnJvbmNoaXRpcyBPTiBicm9uY2hpdGlzLnN1YmplY3RfcmVmZXJlbmNlID0gc2Vwc2lzLnN1YmplY3RfcmVmZXJlbmNlCiAgICAgICAgV0hFUkUKICAgICAgICAgICAgc2Vwc2lzLnN1YmplY3RfcmVmZXJlbmNlID0gQ09OQ0FUKCdQYXRpZW50LycsIHBhdGllbnQuaWQpCiAgICAgICAgICAgIEFORCBzZXBzaXMub25zZXQKICAgICAgICAgICAgICAgIEJFVFdFRU4gYnJvbmNoaXRpcy5vbnNldCAtIElOVEVSVkFMIDMgTU9OVEgKICAgICAgICAgICAgICAgICAgICBBTkQgYnJvbmNoaXRpcy5vbnNldCArIElOVEVSVkFMIDMgTU9OVEgKICAgICkgQVMgaXNfbWV0CkZST00gZmhpci5kZWZhdWx0LnBhdGllbnQgQVMgcGF0aWVudA=="

Instance: SampleStudyLdlLibrary
InstanceOf: SQLQueryLibrary
Usage: #inline
* id = "5f3c2a8e-7d41-4b9a-9e2f-6c1d8b0a4e73"
* insert SqlQueryLibrary(ldl-below-190)
* title = "LDL cholesterol below 190 mg/dL"
* description = "Every LDL cholesterol result (LOINC 18262-6) is below 190 mg/dL. Unknown if the patient has no LDL result, and indeterminate if results lie on both sides of the threshold, to demonstrate criteria the data doesn't settle."
* content[0].extension[0].valueString = """
    SELECT
        patient.id AS patient_id,
        CASE
            WHEN max(ldl.value) < 190 THEN TRUE
            WHEN min(ldl.value) >= 190 THEN FALSE
        END AS is_met,
        count(ldl.value) > 0 AND min(ldl.value) < 190 AND max(ldl.value) >= 190 AS is_indeterminate,
        CASE
            WHEN count(ldl.value) = 0 THEN 'No LDL cholesterol result'
            WHEN min(ldl.value) < 190 AND max(ldl.value) >= 190
                THEN 'LDL cholesterol results between ' || format('%.1f', CAST(min(ldl.value) AS DOUBLE)) || ' and '
                    || format('%.1f', CAST(max(ldl.value) AS DOUBLE)) || ' mg/dL'
        END AS result_note
    FROM fhir.default.patient AS patient
    LEFT JOIN (
        SELECT observation.subject.reference AS subject_reference, observation.valuequantity.value AS value
        FROM fhir.default.observation, UNNEST(observation.code.coding) AS observation_coding
        WHERE observation_coding.system = 'http://loinc.org' AND observation_coding.code = '18262-6'
    ) AS ldl ON ldl.subject_reference = CONCAT('Patient/', patient.id)
    GROUP BY patient.id
    """
* content[0].data = "U0VMRUNUCiAgICBwYXRpZW50LmlkIEFTIHBhdGllbnRfaWQsCiAgICBDQVNFCiAgICAgICAgV0hFTiBtYXgobGRsLnZhbHVlKSA8IDE5MCBUSEVOIFRSVUUKICAgICAgICBXSEVOIG1pbihsZGwudmFsdWUpID49IDE5MCBUSEVOIEZBTFNFCiAgICBFTkQgQVMgaXNfbWV0LAogICAgY291bnQobGRsLnZhbHVlKSA+IDAgQU5EIG1pbihsZGwudmFsdWUpIDwgMTkwIEFORCBtYXgobGRsLnZhbHVlKSA+PSAxOTAgQVMgaXNfaW5kZXRlcm1pbmF0ZSwKICAgIENBU0UKICAgICAgICBXSEVOIGNvdW50KGxkbC52YWx1ZSkgPSAwIFRIRU4gJ05vIExETCBjaG9sZXN0ZXJvbCByZXN1bHQnCiAgICAgICAgV0hFTiBtaW4obGRsLnZhbHVlKSA8IDE5MCBBTkQgbWF4KGxkbC52YWx1ZSkgPj0gMTkwCiAgICAgICAgICAgIFRIRU4gJ0xETCBjaG9sZXN0ZXJvbCByZXN1bHRzIGJldHdlZW4gJyB8fCBmb3JtYXQoJyUuMWYnLCBDQVNUKG1pbihsZGwudmFsdWUpIEFTIERPVUJMRSkpIHx8ICcgYW5kICcKICAgICAgICAgICAgICAgIHx8IGZvcm1hdCgnJS4xZicsIENBU1QobWF4KGxkbC52YWx1ZSkgQVMgRE9VQkxFKSkgfHwgJyBtZy9kTCcKICAgIEVORCBBUyByZXN1bHRfbm90ZQpGUk9NIGZoaXIuZGVmYXVsdC5wYXRpZW50IEFTIHBhdGllbnQKTEVGVCBKT0lOICgKICAgIFNFTEVDVCBvYnNlcnZhdGlvbi5zdWJqZWN0LnJlZmVyZW5jZSBBUyBzdWJqZWN0X3JlZmVyZW5jZSwgb2JzZXJ2YXRpb24udmFsdWVxdWFudGl0eS52YWx1ZSBBUyB2YWx1ZQogICAgRlJPTSBmaGlyLmRlZmF1bHQub2JzZXJ2YXRpb24sIFVOTkVTVChvYnNlcnZhdGlvbi5jb2RlLmNvZGluZykgQVMgb2JzZXJ2YXRpb25fY29kaW5nCiAgICBXSEVSRSBvYnNlcnZhdGlvbl9jb2Rpbmcuc3lzdGVtID0gJ2h0dHA6Ly9sb2luYy5vcmcnIEFORCBvYnNlcnZhdGlvbl9jb2RpbmcuY29kZSA9ICcxODI2Mi02JwopIEFTIGxkbCBPTiBsZGwuc3ViamVjdF9yZWZlcmVuY2UgPSBDT05DQVQoJ1BhdGllbnQvJywgcGF0aWVudC5pZCkKR1JPVVAgQlkgcGF0aWVudC5pZA=="
* content[1].extension[0].valueString = """
    SELECT
        patient.id AS patient_id,
        CASE
            WHEN max(ldl.value) < 190 THEN TRUE
            WHEN min(ldl.value) >= 190 THEN FALSE
        END AS is_met,
        count(ldl.value) > 0 AND min(ldl.value) < 190 AND max(ldl.value) >= 190 AS is_indeterminate,
        CASE
            WHEN count(ldl.value) = 0 THEN 'No LDL cholesterol result'
            WHEN min(ldl.value) < 190 AND max(ldl.value) >= 190
                THEN 'LDL cholesterol results between ' || printf('%.1f', CAST(min(ldl.value) AS DOUBLE)) || ' and '
                    || printf('%.1f', CAST(max(ldl.value) AS DOUBLE)) || ' mg/dL'
        END AS result_note
    FROM fhir.default.patient AS patient
    LEFT JOIN (
        SELECT observation.subject.reference AS subject_reference, observation.valuequantity.value AS value
        FROM fhir.default.observation, UNNEST(observation.code.coding) AS u(observation_coding)
        WHERE observation_coding.system = 'http://loinc.org' AND observation_coding.code = '18262-6'
    ) AS ldl ON ldl.subject_reference = CONCAT('Patient/', patient.id)
    GROUP BY patient.id
    """
* content[1].data = "U0VMRUNUCiAgICBwYXRpZW50LmlkIEFTIHBhdGllbnRfaWQsCiAgICBDQVNFCiAgICAgICAgV0hFTiBtYXgobGRsLnZhbHVlKSA8IDE5MCBUSEVOIFRSVUUKICAgICAgICBXSEVOIG1pbihsZGwudmFsdWUpID49IDE5MCBUSEVOIEZBTFNFCiAgICBFTkQgQVMgaXNfbWV0LAogICAgY291bnQobGRsLnZhbHVlKSA+IDAgQU5EIG1pbihsZGwudmFsdWUpIDwgMTkwIEFORCBtYXgobGRsLnZhbHVlKSA+PSAxOTAgQVMgaXNfaW5kZXRlcm1pbmF0ZSwKICAgIENBU0UKICAgICAgICBXSEVOIGNvdW50KGxkbC52YWx1ZSkgPSAwIFRIRU4gJ05vIExETCBjaG9sZXN0ZXJvbCByZXN1bHQnCiAgICAgICAgV0hFTiBtaW4obGRsLnZhbHVlKSA8IDE5MCBBTkQgbWF4KGxkbC52YWx1ZSkgPj0gMTkwCiAgICAgICAgICAgIFRIRU4gJ0xETCBjaG9sZXN0ZXJvbCByZXN1bHRzIGJldHdlZW4gJyB8fCBwcmludGYoJyUuMWYnLCBDQVNUKG1pbihsZGwudmFsdWUpIEFTIERPVUJMRSkpIHx8ICcgYW5kICcKICAgICAgICAgICAgICAgIHx8IHByaW50ZignJS4xZicsIENBU1QobWF4KGxkbC52YWx1ZSkgQVMgRE9VQkxFKSkgfHwgJyBtZy9kTCcKICAgIEVORCBBUyByZXN1bHRfbm90ZQpGUk9NIGZoaXIuZGVmYXVsdC5wYXRpZW50IEFTIHBhdGllbnQKTEVGVCBKT0lOICgKICAgIFNFTEVDVCBvYnNlcnZhdGlvbi5zdWJqZWN0LnJlZmVyZW5jZSBBUyBzdWJqZWN0X3JlZmVyZW5jZSwgb2JzZXJ2YXRpb24udmFsdWVxdWFudGl0eS52YWx1ZSBBUyB2YWx1ZQogICAgRlJPTSBmaGlyLmRlZmF1bHQub2JzZXJ2YXRpb24sIFVOTkVTVChvYnNlcnZhdGlvbi5jb2RlLmNvZGluZykgQVMgdShvYnNlcnZhdGlvbl9jb2RpbmcpCiAgICBXSEVSRSBvYnNlcnZhdGlvbl9jb2Rpbmcuc3lzdGVtID0gJ2h0dHA6Ly9sb2luYy5vcmcnIEFORCBvYnNlcnZhdGlvbl9jb2RpbmcuY29kZSA9ICcxODI2Mi02JwopIEFTIGxkbCBPTiBsZGwuc3ViamVjdF9yZWZlcmVuY2UgPSBDT05DQVQoJ1BhdGllbnQvJywgcGF0aWVudC5pZCkKR1JPVVAgQlkgcGF0aWVudC5pZA=="

Instance: RecruitSampleStudyTransaction
InstanceOf: Bundle
Usage: #example
Description: "A demo ResearchStudy with four SQL-encoded eligibility criteria, each in both the Trino and the DuckDB dialect: a bronchitis diagnosis, an age over 18, no sepsis diagnosis within 3 months of the bronchitis diagnosis, and LDL cholesterol below 190 mg/dL - which some patients have no result for, or contradicting ones."
* id = "recruit-sample-study-transaction"
* type = #transaction
* insert PutEntry(SampleStudy, ResearchStudy/98d96608-475f-4386-b7b5-6ddc1eb57e71)
* insert PutEntry(SampleStudyEligibilityGroup, Group/be24c1a6-b052-4360-871b-0a1b7b6bdfb4)
* insert PutEntry(SampleStudyBronchitisLibrary, Library/bb4e037a-0a43-4fee-befc-b9ed598c3e64)
* insert PutEntry(SampleStudyAgeOver18Library, Library/12b09320-2426-43e9-930d-64f151d39e68)
* insert PutEntry(SampleStudySepsisLibrary, Library/9be54194-a4d9-4835-bf9e-21314e4f046c)
* insert PutEntry(SampleStudyLdlLibrary, Library/5f3c2a8e-7d41-4b9a-9e2f-6c1d8b0a4e73)
