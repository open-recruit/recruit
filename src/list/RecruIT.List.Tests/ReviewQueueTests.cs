using RecruIT.List.Models;

namespace RecruIT.List.Tests;

public sealed class ReviewQueueTests
{
    private static readonly DateTimeOffset Day = new(2026, 11, 1, 8, 0, 0, TimeSpan.Zero);

    [Fact]
    public void Constructor_KeepsOnlyUndecidedPatients_LongestWaitingFirst()
    {
        var queue = new ReviewQueue([
            Patient("on-study", "candidate", Day),
            Patient("newer", "candidate", Day.AddDays(2)),
            Patient("eligible", "eligible", Day),
            Patient("no-date", "screening", null),
            Patient("older", "screening", Day.AddDays(1)),
            Patient("oldest", "candidate", Day),
            Patient("ineligible", "ineligible", Day),
            Patient("withdrawn", "withdrawn", Day),
        ]);

        Assert.Equal(["oldest", "on-study", "older", "newer", "no-date"], Drain(queue));
        Assert.Equal(5, queue.Total);
    }

    [Fact]
    public void Constructor_OnSameDate_OrdersByName()
    {
        var queue = new ReviewQueue([
            Patient("b", "candidate", Day),
            Patient("A", "candidate", Day),
        ]);

        Assert.Equal(["A", "b"], Drain(queue));
    }

    [Fact]
    public void EmptyQueue_IsComplete()
    {
        var queue = new ReviewQueue([Patient("x", "on-study", Day)]);

        Assert.True(queue.IsComplete);
        Assert.Null(queue.Current);
        Assert.Null(queue.LastAction);
        Assert.Throws<InvalidOperationException>(() => queue.Skip());
        Assert.Throws<InvalidOperationException>(() =>
            queue.Decide(ReviewDecision.Eligible, "candidate")
        );
        Assert.Throws<InvalidOperationException>(() => queue.Undo());
    }

    [Fact]
    public void Decide_AdvancesAndCounts()
    {
        var queue = new ReviewQueue([
            Patient("a", "candidate", Day),
            Patient("b", "screening", Day.AddDays(1)),
        ]);

        Assert.Equal("b", queue.Next?.DisplayName);
        var action = queue.Decide(ReviewDecision.Eligible, "candidate");

        Assert.Equal("a", action.Patient.DisplayName);
        Assert.Equal("candidate", action.PreviousStatus);
        Assert.Equal("b", queue.Current?.DisplayName);
        Assert.Null(queue.Next);
        Assert.Equal(1, queue.EligibleCount);
        Assert.Equal(1, queue.Done);
        Assert.Equal(1, queue.Remaining);

        queue.Decide(ReviewDecision.Ineligible, "screening");

        Assert.True(queue.IsComplete);
        Assert.Equal(1, queue.IneligibleCount);
        Assert.Equal(2, queue.Done);
    }

    [Fact]
    public void Decide_RejectsSkipped()
    {
        var queue = new ReviewQueue([Patient("a", "candidate", Day)]);

        Assert.Throws<ArgumentException>(() => queue.Decide(ReviewDecision.Skipped, "candidate"));
        Assert.Equal("a", queue.Current?.DisplayName);
    }

    [Fact]
    public void Undo_ReturnsTheLastPatientToTheFront_WithItsPreviousStatus()
    {
        var queue = new ReviewQueue([
            Patient("a", "candidate", Day),
            Patient("b", "candidate", Day.AddDays(1)),
        ]);
        queue.Decide(ReviewDecision.Ineligible, "candidate");

        Assert.Equal(ReviewDecision.Ineligible, queue.LastAction?.Decision);
        var undone = queue.Undo();

        Assert.Equal("a", undone.Patient.DisplayName);
        Assert.Equal("candidate", undone.PreviousStatus);
        Assert.Equal("a", queue.Current?.DisplayName);
        Assert.Equal(0, queue.IneligibleCount);
        Assert.Null(queue.LastAction);
    }

    [Fact]
    public void Undo_OfASkip_TakesThePatientOutOfTheSkippedPile()
    {
        var queue = new ReviewQueue([
            Patient("a", "candidate", Day),
            Patient("b", "candidate", Day.AddDays(1)),
        ]);
        queue.Skip();
        Assert.Equal(1, queue.SkippedCount);

        queue.Undo();

        Assert.Equal(0, queue.SkippedCount);
        Assert.Equal(["a", "b"], Drain(queue));
    }

    [Fact]
    public void Undo_StepsBackInReverseOrder()
    {
        var queue = new ReviewQueue([
            Patient("a", "candidate", Day),
            Patient("b", "candidate", Day.AddDays(1)),
            Patient("c", "candidate", Day.AddDays(2)),
        ]);
        queue.Decide(ReviewDecision.Eligible, "candidate");
        queue.Skip();
        queue.Decide(ReviewDecision.Ineligible, "candidate");

        Assert.Equal("c", queue.Undo().Patient.DisplayName);
        Assert.Equal("b", queue.Undo().Patient.DisplayName);
        Assert.Equal("a", queue.Undo().Patient.DisplayName);
        Assert.Equal(["a", "b", "c"], Drain(queue));
    }

    [Fact]
    public void RequeueSkipped_PutsSkippedPatientsBackInSkipOrder_AndKeepsDecisionsUndoable()
    {
        var queue = new ReviewQueue([
            Patient("a", "candidate", Day),
            Patient("b", "candidate", Day.AddDays(1)),
            Patient("c", "candidate", Day.AddDays(2)),
        ]);
        queue.Skip();
        queue.Decide(ReviewDecision.Eligible, "candidate");
        queue.Skip();
        Assert.True(queue.IsComplete);

        queue.RequeueSkipped();

        Assert.Equal(0, queue.SkippedCount);
        Assert.Equal("a", queue.Current?.DisplayName);
        Assert.Equal("c", queue.Next?.DisplayName);
        Assert.Equal(ReviewDecision.Eligible, queue.LastAction?.Decision);
        Assert.Equal("b", queue.LastAction?.Patient.DisplayName);
        Assert.Equal(1, queue.EligibleCount);
    }

    [Fact]
    public void Decide_Other_LeavesTheQueueButNotTheCounts_AndIsUndoable()
    {
        var queue = new ReviewQueue([Patient("a", "candidate", Day)]);

        queue.Decide(ReviewDecision.Other, "candidate");

        Assert.True(queue.IsComplete);
        Assert.Equal(0, queue.EligibleCount);
        Assert.Equal(0, queue.IneligibleCount);
        Assert.Equal("candidate", queue.Undo().PreviousStatus);
        Assert.Equal("a", queue.Current?.DisplayName);
    }

    /// <summary>The queue's order, by skipping every patient in turn.</summary>
    private static List<string> Drain(ReviewQueue queue)
    {
        List<string> names = [];
        while (queue.Current is { } patient)
        {
            names.Add(patient.DisplayName);
            queue.Skip();
        }

        return names;
    }

    private static PatientListEntryDto Patient(
        string name,
        string status,
        DateTimeOffset? recommended
    ) =>
        new()
        {
            ResearchSubjectId = $"rs-{name}",
            PatientId = $"p-{name}",
            DisplayName = name,
            Status = status,
            RecommendedDate = recommended,
        };
}
