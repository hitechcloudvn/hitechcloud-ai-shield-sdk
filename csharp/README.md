# HiTechCloud AI Shield — .NET SDK

NuGet package: `HiTechCloud.AiShield` (.NET 8).

```csharp
using HiTechCloud.AiShield;

var client = new AiShieldClient(new ClientOptions { ApiKey = Environment.GetEnvironmentVariable("HITECHCLOUD_AI_SHIELD_KEY") });
```

Build and test: `dotnet test tests/HiTechCloud.AiShield.Tests`. See the repository [README](../README.md) for the full guide.
