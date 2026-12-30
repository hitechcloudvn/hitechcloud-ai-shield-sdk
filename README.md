<p align="center"><img src="docs/presentation/images/banner-en.png" alt="HiTechCloud AI Shield SDK: Mask personal data before a prompt reaches your model provider, from 11 languages"></p>

# HiTechCloud AI Shield SDK

**English** · [Tiếng Việt](README.vi.md)

Client libraries for HiTechCloud AI Shield, an OpenAI-compatible proxy that masks names, phone numbers, citizen IDs and emails in prompts and restores them in the answer. For teams that use an outside model provider with customer data in the text. You need an AI Shield key bound to one provider.

**Showcase**: [features, flow, components](docs/presentation/SHOWCASE.md) · **Overview deck**: [PowerPoint](docs/presentation/hitechcloud-ai-shield-sdk-en.pptx), [PDF](docs/presentation/hitechcloud-ai-shield-sdk-en.pdf)

<p align="center"><img src="docs/presentation/images/features-en.png" alt="What passes through the shield: Masking and restoring; Chat completions; Embeddings; Content is not stored; Server and mobile languages; Careful retries"></p>

## How it works

<p align="center"><img src="docs/presentation/images/flow-en.png" alt="Your app sends text → Shield masks it → Provider answers → Answer is restored"></p>

## At a glance

[![CI](https://github.com/hitechcloudvn/hitechcloud-ai-shield-sdk/actions/workflows/ci.yml/badge.svg)](https://github.com/hitechcloudvn/hitechcloud-ai-shield-sdk/actions/workflows/ci.yml)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)

| Item | Value |
| --- | --- |
| API base URL | `https://ai-shield-api.hitechcloud.vn/v1` |
| Authentication | Bearer token: `hcs_…` |
| Portal (keys, settings) | <https://ai-shield.hitechcloud.vn> |
| Documentation | <https://developers.hitechcloud.vn/sdk> |
| Laravel package | [hitechcloudvn/hitechcloud-ai-shield-laravel](https://github.com/hitechcloudvn/hitechcloud-ai-shield-laravel) |

## Install

Packages are built and attached to every [GitHub release](https://github.com/hitechcloudvn/hitechcloud-ai-shield-sdk/releases); PHP packages are on Packagist, Rust crates on crates.io, Kotlin artifacts on GitHub Packages, and the Swift package is used straight from the git tag; publishing to npm, PyPI, Maven Central, NuGet, RubyGems and pub.dev is prepared and switches on once those registry accounts are configured.

| Language | Install |
|---|---|
| TypeScript / JavaScript (Node.js 18+) | `npm install https://github.com/hitechcloudvn/hitechcloud-ai-shield-sdk/releases/download/v0.2.0/hitechcloud-ai-shield-0.2.0.tgz` |
| Python 3.10+ | `pip install "hitechcloud-ai-shield @ git+https://github.com/hitechcloudvn/hitechcloud-ai-shield-sdk@v0.2.0#subdirectory=python"` |
| Go 1.21+ | `go get github.com/hitechcloudvn/hitechcloud-ai-shield-sdk/go@v0.2.0` |
| PHP 8.1+ | `composer require hitechcloud/ai-shield-sdk` ([Packagist](https://packagist.org/packages/hitechcloud/ai-shield-sdk)) |
| Java 17+ | download `hitechcloud-ai-shield-0.2.0.jar` from the release (Maven `vn.hitechcloud:hitechcloud-ai-shield:0.2.0` once published) |
| C# / .NET 8 | download `HiTechCloud.AiShield.0.2.0.nupkg` from the release (`dotnet add package HiTechCloud.AiShield` once published) |
| Ruby 3.1+ | `gem "hitechcloud-ai-shield", git: "https://github.com/hitechcloudvn/hitechcloud-ai-shield-sdk", tag: "v0.2.0", glob: "ruby/*.gemspec"` |
| Rust (stable) | `cargo add hitechcloud-ai-shield` ([crates.io](https://crates.io/crates/hitechcloud-ai-shield)) |
| Kotlin (JVM 8+, Android) | `implementation("vn.hitechcloud:hitechcloud-ai-shield-kotlin:0.2.0")` from GitHub Packages ([setup](kotlin/README.md#install); Maven Central once published) |
| Swift 5.9+ (iOS 15+, macOS 12+, Linux) | `.package(url: "https://github.com/hitechcloudvn/hitechcloud-ai-shield-sdk.git", from: "0.2.0")`, product `HiTechCloudAiShield` |
| Dart 3.3+ / Flutter | `hitechcloud_ai_shield: {git: {url: https://github.com/hitechcloudvn/hitechcloud-ai-shield-sdk.git, path: dart, ref: v0.2.0}}` (`dart pub add hitechcloud_ai_shield` once on pub.dev) |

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

**Kotlin**

```kotlin
val client = AiShield() // reads HITECHCLOUD_AI_SHIELD_*
val result = client.models.listModels() // suspend
```

**Swift**

```swift
let client = try AiShield() // reads HITECHCLOUD_AI_SHIELD_*
let result = try await client.models.listModels()
```

**Dart / Flutter**

```dart
final client = AiShield(); // reads HITECHCLOUD_AI_SHIELD_*
final result = await client.models.listModels();
```

Every language folder ([`typescript/`](typescript/), [`python/`](python/), [`go/`](go/), [`php/`](php/), [`java/`](java/), [`csharp/`](csharp/), [`ruby/`](ruby/), [`rust/`](rust/), [`kotlin/`](kotlin/), [`swift/`](swift/), [`dart/`](dart/)) has its own README, an example and tests.

## Configuration

| Environment variable | Meaning |
|---|---|
| `HITECHCLOUD_AI_SHIELD_URL` | Base URL (default `https://ai-shield-api.hitechcloud.vn/v1`) |
| `HITECHCLOUD_AI_SHIELD_KEY` | API key: `hcs_…` |

Every option can also be passed to the client constructor. Requests time out after 30 s. `429` responses are retried for every method and `502`/`503`/`504` or network errors only for idempotent requests (GET, or calls marked idempotent), up to 3 times, honouring `Retry-After` and otherwise using exponential backoff with jitter; a requested wait longer than 30 s is returned as an error instead.

> Each key is bound to one upstream provider configured in the portal (base URL and provider key, stored sealed). The API also works with any OpenAI SDK when you set its base URL. Errors use the OpenAI error shape; messages are Vietnamese by default and English with `Accept-Language: en`.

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

## Project documents

[License](LICENSE) · [Security policy](SECURITY.md) · [Contributing](CONTRIBUTING.md) · [Code of conduct](CODE_OF_CONDUCT.md) · [Support](SUPPORT.md) · [Changelog](CHANGELOG.md)
