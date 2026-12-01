using Hl7.Fhir.Model;
using RecruIT.List.Services.Fhir;

namespace RecruIT.List.Tests;

public sealed class CurrentCityTests
{
    private static readonly DateTimeOffset Now = new(2026, 12, 1, 12, 0, 0, TimeSpan.Zero);

    [Fact]
    public void PrefersTheHomeAddress()
    {
        var patient = With(
            new Address { Use = Address.AddressUse.Work, City = "Nürnberg" },
            new Address { Use = Address.AddressUse.Home, City = " Erlangen " }
        );

        Assert.Equal("Erlangen", ScreeningListMapping.CurrentCity(patient, Now));
    }

    [Fact]
    public void SkipsOldAndEndedAddresses()
    {
        var patient = With(
            new Address { Use = Address.AddressUse.Old, City = "Bamberg" },
            new Address
            {
                Use = Address.AddressUse.Home,
                City = "Fürth",
                Period = new Period { End = "2025-06-30" },
            },
            new Address { Use = Address.AddressUse.Temp, City = "Forchheim" }
        );

        Assert.Equal("Forchheim", ScreeningListMapping.CurrentCity(patient, Now));
    }

    [Fact]
    public void KeepsAnAddressWhosePeriodEndsLater()
    {
        var patient = With(
            new Address
            {
                City = "Erlangen",
                Period = new Period { End = "2027-01-31" },
            }
        );

        Assert.Equal("Erlangen", ScreeningListMapping.CurrentCity(patient, Now));
    }

    [Fact]
    public void IsNullWithoutACity()
    {
        Assert.Null(ScreeningListMapping.CurrentCity(null, Now));
        Assert.Null(ScreeningListMapping.CurrentCity(new Patient(), Now));
        Assert.Null(
            ScreeningListMapping.CurrentCity(With(new Address { PostalCode = "91054" }), Now)
        );
    }

    private static Patient With(params Address[] addresses) => new() { Address = [.. addresses] };
}
