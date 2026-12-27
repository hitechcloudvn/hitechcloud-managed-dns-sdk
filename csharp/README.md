# HiTechCloud Managed DNS — .NET SDK

NuGet package: `HiTechCloud.ManagedDns` (.NET 8).

```csharp
using HiTechCloud.ManagedDns;

var client = new ManagedDnsClient(new ClientOptions { ApiKey = Environment.GetEnvironmentVariable("HITECHCLOUD_MANAGED_DNS_KEY") });
```

Build and test: `dotnet test tests/HiTechCloud.ManagedDns.Tests`. See the repository [README](../README.md) for the full guide.
