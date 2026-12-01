using System.Text.RegularExpressions;
using Microsoft.Playwright;
using Microsoft.Playwright.Xunit.v3;

namespace RecruIT.List.E2ETests;

/// <summary>
/// The review queue: a decision made with the keyboard saves and moves on to the next patient,
/// and Ctrl+Z takes it back. Undoes everything it did, so the seeded patients stay candidates for
/// the other tests.
/// </summary>
[Collection(AppCollection.Name)]
public sealed class ReviewQueueTests(AppFixture app) : PageTest
{
    public override BrowserNewContextOptions ContextOptions() => new() { Locale = "en-US" };

    [Fact]
    public async Task Arrow_key_marks_the_patient_eligible_and_ctrl_z_undoes_it()
    {
        await Page.GotoAsync(app.BaseUrl);
        // Followed rather than clicked: a click can land while the prerendered dashboard is being
        // swapped for the interactive one and get lost, leaving the test on the dashboard.
        var trialHref = await Page.Locator(".trial-card-link").First.GetAttributeAsync("href");
        await Page.GotoAsync($"{app.BaseUrl.TrimEnd('/')}{trialHref}");
        await Page.GetByRole(AriaRole.Link, new() { NameRegex = new("^Quick Review") })
            .ClickAsync();
        var card = Page.Locator(".review-card-current");
        await Expect(card).ToBeVisibleAsync();

        var name = Page.Locator("#review-patient-name");
        var first = await name.TextContentAsync();
        await Expect(Page.GetByText(new Regex(@"^0 of \d+ reviewed$"))).ToBeVisibleAsync();

        // The shortcuts are wired up after the first interactive render.
        await Expect(Page.Locator(".review-layout[data-gestures-ready='true']"))
            .ToBeAttachedAsync();
        await Page.Keyboard.PressAsync("ArrowRight");

        await Expect(Page.Locator(".review-last-action"))
            .ToContainTextAsync($"{first} marked Eligible");
        await Expect(Page.GetByText(new Regex(@"^1 of \d+ reviewed$"))).ToBeVisibleAsync();

        await Page.Keyboard.PressAsync("Control+z");

        await Expect(name).ToHaveTextAsync(first!);
        await Expect(Page.GetByText(new Regex(@"^0 of \d+ reviewed$"))).ToBeVisibleAsync();
        await Expect(card).ToContainTextAsync("Candidate");
    }
}
