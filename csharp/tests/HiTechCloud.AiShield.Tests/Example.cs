// Example (not a test): credentials come from HITECHCLOUD_AI_SHIELD_KEY.
using System;
using System.Threading.Tasks;
using HiTechCloud.AiShield;

namespace HiTechCloud.AiShield.Tests
{
    internal static class Example
    {
        public static async Task RunAsync()
        {
            var client = new AiShieldClient();
            try
            {
                Console.WriteLine(await client.Models.ListModelsAsync());
            }
            catch (ApiException e)
            {
                Console.Error.WriteLine($"HTTP {e.Status} {e.Code}: {e.Message}");
            }
        }
    }
}
