> **English** | [Tiếng Việt](README.vi.md)

# HiTechCloud AI Shield SDK

[![CI](https://github.com/hitechcloudvn/hitechcloud-ai-shield-sdk/actions/workflows/ci.yml/badge.svg)](https://github.com/hitechcloudvn/hitechcloud-ai-shield-sdk/actions/workflows/ci.yml)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)

OpenAI-compatible proxy that masks personal data (names, phone numbers, IDs, emails…) in prompts before they reach your chosen model provider and unmasks the answer; content is not stored, only counts.

Official SDKs for **HiTechCloud AI Shield** in 8 languages: TypeScript, Python, Go, PHP, Java, C#, Ruby, Rust. 3 endpoints in 3 groups, all generated from one manifest so every language behaves the same.

| | |
|---|---|
| API base URL | `https://ai-shield-api.hitechcloud.vn/v1` |
| Authentication | `Authorization: Bearer hcs_<8 hex>_<40 hex>` |
| Portal (keys, settings) | <https://ai-shield.hitechcloud.vn> |
| Documentation | <https://developers.hitechcloud.vn/sdk> |
| Laravel package | [hitechcloudvn/hitechcloud-ai-shield-laravel](https://github.com/hitechcloudvn/hitechcloud-ai-shield-laravel) |

## Configuration

| Environment variable | Meaning |
|---|---|
| `HITECHCLOUD_AI_SHIELD_URL` | Base URL (default `https://ai-shield-api.hitechcloud.vn/v1`) |
| `HITECHCLOUD_AI_SHIELD_KEY` | API key (hcs_<8 hex>_<40 hex>) |

Every option can also be passed to the client constructor. Requests time out after 30 s. `429` responses are retried for every method and `502`/`503`/`504` or network errors only for idempotent requests (GET, or calls marked idempotent), up to 3 times, honouring `Retry-After` and otherwise using exponential backoff with jitter; a requested wait longer than 30 s is returned as an error instead.

> Each key is bound to one upstream provider configured in the portal (base URL + provider key, sealed). Works with any OpenAI SDK by setting base_url. Errors use the OpenAI error shape; Vietnamese messages by default, English with Accept-Language: en.

## Install

Packages are built and attached to every [GitHub release](https://github.com/hitechcloudvn/hitechcloud-ai-shield-sdk/releases); registry publishing (npm, PyPI, Packagist, Maven Central, NuGet, RubyGems, crates.io) is prepared and switched on once the registry tokens are configured.

| Language | Install |
|---|---|
| TypeScript / JavaScript (Node.js 18+) | `npm install https://github.com/hitechcloudvn/hitechcloud-ai-shield-sdk/releases/download/v0.1.0/hitechcloud-ai-shield-0.1.0.tgz` |
| Python 3.10+ | `pip install "hitechcloud-ai-shield @ git+https://github.com/hitechcloudvn/hitechcloud-ai-shield-sdk@v0.1.0#subdirectory=python"` |
| Go 1.21+ | `go get github.com/hitechcloudvn/hitechcloud-ai-shield-sdk/go@v0.1.0` |
| PHP 8.1+ | add `{"type": "vcs", "url": "https://github.com/hitechcloudvn/hitechcloud-ai-shield-sdk"}` to `repositories`, then `composer require hitechcloud/ai-shield-sdk:^0.1` |
| Java 17+ | download `hitechcloud-ai-shield-0.1.0.jar` from the release (Maven `vn.hitechcloud:hitechcloud-ai-shield:0.1.0` once published) |
| C# / .NET 8 | download `HiTechCloud.AiShield.0.1.0.nupkg` from the release (`dotnet add package HiTechCloud.AiShield` once published) |
| Ruby 3.1+ | `gem "hitechcloud-ai-shield", git: "https://github.com/hitechcloudvn/hitechcloud-ai-shield-sdk", tag: "v0.1.0", glob: "ruby/*.gemspec"` |
| Rust (stable) | `hitechcloud-ai-shield = { git = "https://github.com/hitechcloudvn/hitechcloud-ai-shield-sdk", tag = "v0.1.0" }` |

## Quick start

**TypeScript**

```ts
import { AiShield } from "hitechcloud-ai-shield";

const client = new AiShield({ apiKey: process.env.HITECHCLOUD_AI_SHIELD_KEY });
const result = await client.models.listModels();
```

**Python**

```python
from hitechcloud_ai_shield import AiShield

client = AiShield()  # reads HITECHCLOUD_AI_SHIELD_* from the environment
result = client.models.list_models()
```

**Go**

```go
client, err := aishield.NewClient(aishield.Options{}) // reads HITECHCLOUD_AI_SHIELD_*
result, err := client.Models.ListModels(ctx)
```

Every language folder ([`typescript/`](typescript/), [`python/`](python/), [`go/`](go/), [`php/`](php/), [`java/`](java/), [`csharp/`](csharp/), [`ruby/`](ruby/), [`rust/`](rust/)) has its own README, an example and tests.

## Endpoints

| Group | Method | Path | Description |
|---|---|---|---|
| `chat` | POST | `/chat/completions` | OpenAI-compatible chat completion; messages (content, tool calls, reasoning) are masked before forwarding, the answer is unmasked. stream=true returns SSE. |
| `embeddings` | POST | `/embeddings` | OpenAI-compatible embeddings; input text is masked before forwarding. |
| `models` | GET | `/models` | Model list of the upstream provider bound to the key (passed through). |

Call any other path with the generic `request` method of each client.

## Errors

HTTP errors raise typed errors carrying `status`, the machine-readable `code` from the response body, `message`, `body` and headers: authentication (401), permission denied (403), not found (404), conflict (409), validation (400/422), rate limit (429, with `retryAfter`) and server errors (5xx). Network failures and timeouts raise a network error. The service returns errors as `{"error":{"message":"<text>","type":"ai_shield_error","code":"<code>"}}  (invalid_api_key 401, service_suspended 403, upstream_disabled 409, too_large 413, bad_json/messages_required/bad_message/input_must_be_text 400, rate_limited/quota_exceeded 429, upstream_* 502). Upstream 4xx/5xx bodies are passed through as-is.`.
## Limits

Per key: plan rpm (default 60 requests/min) and requests_per_month (default 50,000); 20 failed auth attempts/min per IP. Body ≤2 MB.

## Development

The SDKs are generated by `hitechcloud-sdk-generator` from [`sdk-manifest.json`](sdk-manifest.json); fix the manifest or the generator rather than editing generated files. CI runs the linters and unit tests of every language plus CodeQL on each pull request.

## Related

[HiTechCloud User API SDK](https://github.com/hitechcloudvn/hitechcloud-sdk) · [CLI](https://github.com/hitechcloudvn/hitechcloud-cli) · [Developer docs](https://developers.hitechcloud.vn/sdk) · [Customer MCP](https://developers.hitechcloud.vn/mcp-khach-hang)

## License

[MIT](LICENSE)
