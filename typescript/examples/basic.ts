// Example: credentials come from HITECHCLOUD_MANAGED_DNS_KEY.
import { ManagedDns, ApiError } from "../src";

export async function main(): Promise<void> {
  const client = new ManagedDns();
  const result = await client.zones.listZones();
  console.log(JSON.stringify(result, null, 2));
}

if (require.main === module) {
  main().catch((error: unknown) => {
    if (error instanceof ApiError) console.error(`HTTP ${error.status} ${error.code ?? ""}: ${error.message}`);
    else console.error(error);
    process.exitCode = 1;
  });
}
