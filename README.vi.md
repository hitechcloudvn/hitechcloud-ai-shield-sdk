<p align="center"><img src="docs/presentation/images/banner-vi.png" alt="SDK HiTechCloud AI Shield: Che dữ liệu cá nhân trước khi câu hỏi tới nhà cung cấp mô hình, dùng từ 11 ngôn ngữ"></p>

# SDK HiTechCloud AI Shield

[English](README.md) · **Tiếng Việt**

Bộ thư viện gọi HiTechCloud AI Shield, proxy tương thích OpenAI có nhiệm vụ che tên, số điện thoại, CCCD, email trong câu hỏi rồi khôi phục trong câu trả lời. Dành cho đội ngũ dùng mô hình bên ngoài với văn bản có dữ liệu khách hàng. Bạn cần khoá AI Shield đã gắn với một nhà cung cấp.

**Showcase**: [tính năng, luồng xử lý, thành phần](docs/presentation/SHOWCASE.vi.md) · **Bài giới thiệu**: [PowerPoint](docs/presentation/hitechcloud-ai-shield-sdk-vi.pptx), [PDF](docs/presentation/hitechcloud-ai-shield-sdk-vi.pdf)

<p align="center"><img src="docs/presentation/images/features-vi.png" alt="Những gì đi qua lớp che: Che và khôi phục; Chat completions; Embedding; Không lưu nội dung; Cho cả máy chủ và di động; Thử lại có kiểm soát"></p>

## Cách hoạt động

<p align="center"><img src="docs/presentation/images/flow-vi.png" alt="Ứng dụng gửi văn bản → AI Shield che dữ liệu → Nhà cung cấp trả lời → Khôi phục câu trả lời"></p>

## Thông tin nhanh

[![CI](https://github.com/hitechcloudvn/hitechcloud-ai-shield-sdk/actions/workflows/ci.yml/badge.svg)](https://github.com/hitechcloudvn/hitechcloud-ai-shield-sdk/actions/workflows/ci.yml)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)

| Mục | Giá trị |
| --- | --- |
| URL gốc của API | `https://ai-shield-api.hitechcloud.vn/v1` |
| Xác thực | Bearer token: `hcs_…` |
| Cổng quản lý (tạo khoá, cấu hình) | <https://ai-shield.hitechcloud.vn> |
| Tài liệu | <https://developers.hitechcloud.vn/sdk> |
| Package Laravel | [hitechcloudvn/hitechcloud-ai-shield-laravel](https://github.com/hitechcloudvn/hitechcloud-ai-shield-laravel) |

## Cài đặt

Gói được build và đính kèm trong từng [GitHub release](https://github.com/hitechcloudvn/hitechcloud-ai-shield-sdk/releases); gói PHP có trên Packagist, crate Rust có trên crates.io, gói Kotlin có trên GitHub Packages, gói Swift dùng thẳng qua tag git; việc đăng lên npm, PyPI, Maven Central, NuGet, RubyGems, pub.dev đã chuẩn bị sẵn và sẽ bật khi có tài khoản/token registry.

| Ngôn ngữ | Cài đặt |
|---|---|
| TypeScript / JavaScript (Node.js 18+) | `npm install https://github.com/hitechcloudvn/hitechcloud-ai-shield-sdk/releases/download/v0.2.0/hitechcloud-ai-shield-0.2.0.tgz` |
| Python 3.10+ | `pip install "hitechcloud-ai-shield @ git+https://github.com/hitechcloudvn/hitechcloud-ai-shield-sdk@v0.2.0#subdirectory=python"` |
| Go 1.21+ | `go get github.com/hitechcloudvn/hitechcloud-ai-shield-sdk/go@v0.2.0` |
| PHP 8.1+ | `composer require hitechcloud/ai-shield-sdk` ([Packagist](https://packagist.org/packages/hitechcloud/ai-shield-sdk)) |
| Java 17+ | tải `hitechcloud-ai-shield-0.2.0.jar` trong release (Maven `vn.hitechcloud:hitechcloud-ai-shield:0.2.0` khi đã đăng) |
| C# / .NET 8 | tải `HiTechCloud.AiShield.0.2.0.nupkg` trong release (`dotnet add package HiTechCloud.AiShield` khi đã đăng) |
| Ruby 3.1+ | `gem "hitechcloud-ai-shield", git: "https://github.com/hitechcloudvn/hitechcloud-ai-shield-sdk", tag: "v0.2.0", glob: "ruby/*.gemspec"` |
| Rust (stable) | `cargo add hitechcloud-ai-shield` ([crates.io](https://crates.io/crates/hitechcloud-ai-shield)) |
| Kotlin (JVM 8+, Android) | `implementation("vn.hitechcloud:hitechcloud-ai-shield-kotlin:0.2.0")` từ GitHub Packages ([cấu hình](kotlin/README.md#install); Maven Central khi đã đăng) |
| Swift 5.9+ (iOS 15+, macOS 12+, Linux) | `.package(url: "https://github.com/hitechcloudvn/hitechcloud-ai-shield-sdk.git", from: "0.2.0")`, product `HiTechCloudAiShield` |
| Dart 3.3+ / Flutter | `hitechcloud_ai_shield: {git: {url: https://github.com/hitechcloudvn/hitechcloud-ai-shield-sdk.git, path: dart, ref: v0.2.0}}` (`dart pub add hitechcloud_ai_shield` khi đã lên pub.dev) |

## Bắt đầu nhanh

**TypeScript**

```ts
import { AiShield } from "hitechcloud-ai-shield";

const client = new AiShield({ apiKey: process.env.HITECHCLOUD_AI_SHIELD_KEY });
const result = await client.models.listModels();
```

**Python**

```python
from hitechcloud_ai_shield import AiShield

client = AiShield()  # đọc HITECHCLOUD_AI_SHIELD_* từ biến môi trường
result = client.models.list_models()
```

**Go**

```go
client, err := aishield.NewClient(aishield.Options{}) // đọc HITECHCLOUD_AI_SHIELD_*
result, err := client.Models.ListModels(ctx)
```

**Kotlin**

```kotlin
val client = AiShield() // đọc HITECHCLOUD_AI_SHIELD_*
val result = client.models.listModels() // suspend
```

**Swift**

```swift
let client = try AiShield() // đọc HITECHCLOUD_AI_SHIELD_*
let result = try await client.models.listModels()
```

**Dart / Flutter**

```dart
final client = AiShield(); // đọc HITECHCLOUD_AI_SHIELD_*
final result = await client.models.listModels();
```

Mỗi thư mục ngôn ngữ ([`typescript/`](typescript/), [`python/`](python/), [`go/`](go/), [`php/`](php/), [`java/`](java/), [`csharp/`](csharp/), [`ruby/`](ruby/), [`rust/`](rust/), [`kotlin/`](kotlin/), [`swift/`](swift/), [`dart/`](dart/)) có README riêng, một ví dụ và bộ kiểm thử.

## Cấu hình

| Biến môi trường | Ý nghĩa |
|---|---|
| `HITECHCLOUD_AI_SHIELD_URL` | URL gốc (mặc định `https://ai-shield-api.hitechcloud.vn/v1`) |
| `HITECHCLOUD_AI_SHIELD_KEY` | Khoá API: `hcs_…` |

Mọi tuỳ chọn đều truyền được vào hàm tạo client. Mỗi yêu cầu hết hạn sau 30 giây. SDK thử lại tối đa 3 lần: `429` với mọi phương thức, `502`/`503`/`504` hoặc lỗi mạng chỉ với yêu cầu idempotent (GET hoặc lời gọi được đánh dấu idempotent); tôn trọng `Retry-After`, nếu không có thì backoff mũ kèm jitter; nếu máy chủ yêu cầu chờ quá 30 giây thì trả lỗi ngay.

> Mỗi khoá gắn với một nhà cung cấp cấu hình trong cổng (địa chỉ API và khoá của nhà cung cấp, lưu ở dạng niêm phong). API cũng dùng được với mọi SDK OpenAI khi đổi base URL. Lỗi theo cấu trúc của OpenAI; thông báo mặc định tiếng Việt, tiếng Anh khi gửi `Accept-Language: en`.

## Danh sách endpoint

| Nhóm | Phương thức | Đường dẫn | Mô tả |
|---|---|---|---|
| `chat` | POST | `/chat/completions` | Chat completion tương thích OpenAI; messages được che trước khi chuyển tiếp, câu trả lời được khôi phục. stream=true trả SSE. |
| `embeddings` | POST | `/embeddings` | Embeddings tương thích OpenAI; input được che trước khi chuyển tiếp. |
| `models` | GET | `/models` | Danh sách mô hình của nhà cung cấp gắn với khoá (chuyển tiếp nguyên). |

Gọi các đường dẫn khác bằng phương thức `request` chung của client.

## Lỗi

Lỗi HTTP được ném thành lỗi có kiểu, mang `status`, mã lỗi `code` trong thân phản hồi, `message`, `body` và header: xác thực (401), không đủ quyền (403), không tìm thấy (404), xung đột (409), dữ liệu không hợp lệ (400/422), vượt giới hạn (429, kèm `retryAfter`), lỗi máy chủ (5xx). Lỗi mạng và hết thời gian chờ là lỗi mạng. Dịch vụ trả lỗi ở dạng `{"error":{"message":"<text>","type":"ai_shield_error","code":"<code>"}}  (invalid_api_key 401, service_suspended 403, upstream_disabled 409, too_large 413, bad_json/messages_required/bad_message/input_must_be_text 400, rate_limited/quota_exceeded 429, upstream_* 502). Upstream 4xx/5xx bodies are passed through as-is.`.

## Giới hạn

Theo khoá: rpm của gói (mặc định 60 yêu cầu/phút) và requests_per_month (mặc định 50.000); 20 lần sai khoá/phút/IP. Thân ≤ 2 MB.

## Phát triển

SDK được sinh bởi `hitechcloud-sdk-generator` từ [`sdk-manifest.json`](sdk-manifest.json); sửa manifest hoặc generator thay vì sửa tệp đã sinh. CI chạy lint, unit test của mọi ngôn ngữ và CodeQL trên từng pull request.

## Liên quan

[SDK HiTechCloud User API](https://github.com/hitechcloudvn/hitechcloud-sdk) · [CLI](https://github.com/hitechcloudvn/hitechcloud-cli) · [Tài liệu developers](https://developers.hitechcloud.vn/sdk) · [MCP khách hàng](https://developers.hitechcloud.vn/mcp-khach-hang)

## Giấy phép

[MIT](LICENSE)

## Tài liệu dự án

[Giấy phép](LICENSE) · [Chính sách bảo mật](SECURITY.md) · [Đóng góp](CONTRIBUTING.md) · [Quy tắc ứng xử](CODE_OF_CONDUCT.md) · [Hỗ trợ](SUPPORT.md) · [Nhật ký thay đổi](CHANGELOG.md)
