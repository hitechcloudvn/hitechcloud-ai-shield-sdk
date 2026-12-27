// Example: credentials come from HITECHCLOUD_AI_SHIELD_KEY.
import { AiShield, ApiError } from "../src";

export async function main(): Promise<void> {
  const client = new AiShield();
  const result = await client.models.listModels();
  console.log(JSON.stringify(result, null, 2));
}

if (require.main === module) {
  main().catch((error: unknown) => {
    if (error instanceof ApiError) console.error(`HTTP ${error.status} ${error.code ?? ""}: ${error.message}`);
    else console.error(error);
    process.exitCode = 1;
  });
}
