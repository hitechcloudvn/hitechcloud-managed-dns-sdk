// Example (not a test): credentials come from HITECHCLOUD_MANAGED_DNS_KEY.
using System;
using System.Threading.Tasks;
using HiTechCloud.ManagedDns;

namespace HiTechCloud.ManagedDns.Tests
{
    internal static class Example
    {
        public static async Task RunAsync()
        {
            var client = new ManagedDnsClient();
            try
            {
                Console.WriteLine(await client.Zones.ListZonesAsync());
            }
            catch (ApiException e)
            {
                Console.Error.WriteLine($"HTTP {e.Status} {e.Code}: {e.Message}");
            }
        }
    }
}
