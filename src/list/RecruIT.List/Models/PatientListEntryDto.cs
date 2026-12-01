using RecruIT.List.Services.Fhir;

namespace RecruIT.List.Models;

public sealed class PatientListEntryDto
{
    public required string ResearchSubjectId { get; init; }

    /// <summary>
    /// ResearchSubject's business identifier as "system|value" (see
    /// RecruIT.List.Services.Fhir.FhirVocabulary.UrlResearchSubjectIdentifier), null if the subject predates that identifier
    /// being set. Screening notes are keyed on this, not ResearchSubjectId - see
    /// ScreeningNoteService.
    /// </summary>
    public string? ResearchSubjectIdentifier { get; init; }

    public required string PatientId { get; init; }

    /// <summary>See FhirBundleHelpers.GetPatientDisplayName - the one label used for a patient everywhere.</summary>
    public required string DisplayName { get; init; }

    /// <summary>Patient.identifier value with type MR (medical record number) - kept for search, since DisplayName only falls back to it when there's no name.</summary>
    public string? MedicalRecordNumber { get; init; }

    public DateTimeOffset? BirthDate { get; init; }

    public int? Age => BirthDate is null ? null : AgeCalculator.Calculate(BirthDate.Value);

    public string? Gender { get; init; }

    public string? Phone { get; init; }

    public string? Email { get; init; }

    /// <summary>The city of the patient's current address - see ScreeningListMapping.CurrentCity.</summary>
    public string? City { get; init; }

    /// <summary>ResearchSubject.status: candidate, screening, eligible, ineligible, on-study, withdrawn.</summary>
    public required string Status { get; set; }

    /// <summary>List.entry.date - when the patient was first recommended for this trial.</summary>
    public DateTimeOffset? RecommendedDate { get; init; }

    /// <summary>
    /// ResearchSubject.meta.lastUpdated - bumped by every PATCH to this subject's status, so this
    /// doubles as "when was this suggestion's status last touched". Screening notes live in
    /// Postgres now and no longer bump this.
    /// </summary>
    public DateTimeOffset? LastUpdated { get; set; }

    /// <summary>Set when List.entry.flag indicates the query module determined the patient is no longer eligible.</summary>
    public bool SystemDeterminedIneligible { get; init; }

    /// <summary>Populated lazily/on-demand from the patient's most recent Encounter.</summary>
    public string? LastKnownLocation { get; set; }

    public bool LastKnownLocationLoaded { get; set; }

    /// <summary>
    /// Populated lazily for the whole list at once (PatientRecordService.GetEligibilityCriteriaStatusByPatientAsync):
    /// empty when the patient has no assessed criteria, null when they couldn't be loaded.
    /// </summary>
    public IReadOnlyList<CriterionStatusDto>? CriteriaStatuses { get; set; }

    public bool CriteriaStatusesLoaded { get; set; }

    /// <summary>
    /// How many criteria the team still has to look at - not met, indeterminate or unknown - so
    /// sorting the screening list by it brings the patients whose eligibility is least settled up
    /// (or down) together. Null until loaded, or when loading failed.
    /// </summary>
    public int? OpenCriteriaCount => CriteriaStatuses?.Count(c => c.Met != true);

    /// <summary>Populated only in cross-trial views (e.g. the patient-centric Patients page) where a single patient can appear under several lists.</summary>
    public string? ListId { get; init; }

    /// <summary>Populated only in cross-trial views (e.g. the patient-centric Patients page) where a single patient can appear under several lists.</summary>
    public string? StudyAcronym { get; init; }

    /// <summary>Populated only in cross-trial views (e.g. the patient-centric Patients page) where a single patient can appear under several lists.</summary>
    public string? StudyTitle { get; init; }

    /// <summary>Populated only in cross-trial views. The trial's stable business identity - see TrialIdentifier.</summary>
    public TrialIdentifier? TrialIdentifier { get; init; }
}
