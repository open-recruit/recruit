namespace RecruIT.List.Models;

/// <summary>What the reviewer did with one patient in the review queue.</summary>
public enum ReviewDecision
{
    Eligible,
    Ineligible,
    Skipped,

    /// <summary>
    /// The status was set to something else from the patient's details (e.g. straight to on-study),
    /// taking them out of the queue all the same.
    /// </summary>
    Other,
}

/// <summary>
/// One step of a review session, kept so it can be undone. PreviousStatus is the patient's
/// ResearchSubject.status before the decision - what undoing a decision writes back.
/// </summary>
public sealed record ReviewAction(
    PatientListEntryDto Patient,
    ReviewDecision Decision,
    string PreviousStatus
);

/// <summary>
/// The review queue's session state: the trial's undecided patients, one at a time, each marked
/// eligible, ineligible or skipped, with every step undoable. Pure in-memory bookkeeping - the
/// caller (ReviewQueue.razor) writes the status to the FHIR server first and only then records
/// the step here, so the queue never runs ahead of what was actually saved.
/// </summary>
public sealed class ReviewQueue
{
    /// <summary>The statuses still waiting for an eligibility decision - what the queue is made of.</summary>
    public static readonly IReadOnlyList<string> ReviewableStatuses = ["candidate", "screening"];

    private readonly List<PatientListEntryDto> _pending;
    private readonly List<PatientListEntryDto> _skipped = [];
    private readonly Stack<ReviewAction> _history = new();

    /// <summary>
    /// The undecided patients among <paramref name="patients"/>, longest-waiting first (by when they
    /// were recommended; any without a date last), then by name so the order is stable.
    /// </summary>
    public ReviewQueue(IEnumerable<PatientListEntryDto> patients)
    {
        _pending =
        [
            .. patients
                .Where(IsReviewable)
                .OrderBy(p => p.RecommendedDate is null)
                .ThenBy(p => p.RecommendedDate)
                .ThenBy(p => p.DisplayName, StringComparer.CurrentCultureIgnoreCase),
        ];
        Total = _pending.Count;
    }

    public static bool IsReviewable(PatientListEntryDto patient) =>
        ReviewableStatuses.Contains(patient.Status);

    /// <summary>The patient to decide on now, null once every patient was decided or skipped.</summary>
    public PatientListEntryDto? Current => _pending.Count > 0 ? _pending[0] : null;

    /// <summary>The patients still to look at, in queue order, the current one first.</summary>
    public IReadOnlyList<PatientListEntryDto> Pending => _pending;

    /// <summary>The patient after the current one - shown as the card underneath.</summary>
    public PatientListEntryDto? Next => _pending.Count > 1 ? _pending[1] : null;

    /// <summary>How many patients the queue started with.</summary>
    public int Total { get; }

    /// <summary>Patients still to look at, the current one included (skipped ones excluded).</summary>
    public int Remaining => _pending.Count;

    /// <summary>Patients decided or skipped so far.</summary>
    public int Done => Total - _pending.Count;

    public int SkippedCount => _skipped.Count;

    public int EligibleCount => _history.Count(a => a.Decision == ReviewDecision.Eligible);

    public int IneligibleCount => _history.Count(a => a.Decision == ReviewDecision.Ineligible);

    public bool IsComplete => _pending.Count == 0;

    /// <summary>The step Undo would take back, null when there's nothing to undo.</summary>
    public ReviewAction? LastAction => _history.TryPeek(out var action) ? action : null;

    /// <summary>
    /// Records that the current patient was decided on. The caller has already saved the new status
    /// and passes the one it replaced, so that Undo can put it back.
    /// </summary>
    public ReviewAction Decide(ReviewDecision decision, string previousStatus)
    {
        if (decision == ReviewDecision.Skipped)
        {
            throw new ArgumentException("Use Skip to skip a patient.", nameof(decision));
        }

        var patient = Current ?? throw new InvalidOperationException("The review queue is empty.");
        _pending.RemoveAt(0);
        var action = new ReviewAction(patient, decision, previousStatus);
        _history.Push(action);
        return action;
    }

    /// <summary>Puts the current patient aside without a decision - see RequeueSkipped.</summary>
    public ReviewAction Skip()
    {
        var patient = Current ?? throw new InvalidOperationException("The review queue is empty.");
        _pending.RemoveAt(0);
        _skipped.Add(patient);
        var action = new ReviewAction(patient, ReviewDecision.Skipped, patient.Status);
        _history.Push(action);
        return action;
    }

    /// <summary>
    /// Takes back the last step, making its patient the current one again. For a decision the caller
    /// writes LastAction.PreviousStatus back to the FHIR server before calling this.
    /// </summary>
    public ReviewAction Undo()
    {
        var action = _history.TryPop(out var last)
            ? last
            : throw new InvalidOperationException("There is nothing to undo.");
        if (action.Decision == ReviewDecision.Skipped)
        {
            _skipped.Remove(action.Patient);
        }

        _pending.Insert(0, action.Patient);
        return action;
    }

    /// <summary>
    /// Puts the skipped patients back at the end of the queue, in the order they were skipped, for
    /// another pass. The skips themselves leave the undo history - there's nothing left to undo.
    /// </summary>
    public void RequeueSkipped()
    {
        _pending.AddRange(_skipped);
        _skipped.Clear();
        var decisions = _history
            .Where(a => a.Decision != ReviewDecision.Skipped)
            .Reverse()
            .ToList();
        _history.Clear();
        foreach (var action in decisions)
        {
            _history.Push(action);
        }
    }
}
