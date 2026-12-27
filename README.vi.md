> [English](README.md) | **Tiếng Việt**

# SDK HiTechCloud AI Shield

[![CI](https://github.com/hitechcloudvn/hitechcloud-ai-shield-sdk/actions/workflows/ci.yml/badge.svg)](https://github.com/hitechcloudvn/hitechcloud-ai-shield-sdk/actions/workflows/ci.yml)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)

Proxy tương thích OpenAI che dữ liệu cá nhân (tên, số điện thoại, CCCD, email…) trong câu hỏi trước khi gửi tới nhà cung cấp mô hình bạn chọn và khôi phục trong câu trả lời; không lưu nội dung, chỉ lưu số đếm.

Bộ SDK chính thức cho **HiTechCloud AI Shield** bằng 8 ngôn ngữ: TypeScript, Python, Go, PHP, Java, C#, Ruby, Rust. Gồm 3 endpoint trong 3 nhóm, sinh từ cùng một manifest nên mọi ngôn ngữ hoạt động giống nhau.

| | |
|---|---|
| URL gốc của API | `https://ai-shield-api.hitechcloud.vn/v1` |
| Xác thực | `Authorization: Bearer hcs_<8 hex>_<40 hex>` |
| Cổng quản lý (tạo khoá, cấu hình) | <https://ai-shield.hitechcloud.vn> |
| Tài liệu | <https://developers.hitechcloud.vn/sdk> |
| Package Laravel | [hitechcloudvn/hitechcloud-ai-shield-laravel](https://github.com/hitechcloudvn/hitechcloud-ai-shield-laravel) |

## Cấu hình

| Biến môi trường | Ý nghĩa |
|---|---|
| `HITECHCLOUD_AI_SHIELD_URL` | URL gốc (mặc định `https://ai-shield-api.hitechcloud.vn/v1`) |
| `HITECHCLOUD_AI_SHIELD_KEY` | Khoá API (hcs_<8 hex>_<40 hex>) |

Mọi tuỳ chọn đều truyền được vào hàm tạo client. Mỗi yêu cầu hết hạn sau 30 giây. SDK thử lại tối đa 3 lần: `429` với mọi phương thức, `502`/`503`/`504` hoặc lỗi mạng chỉ với yêu cầu idempotent (GET hoặc lời gọi được đánh dấu idempotent); tôn trọng `Retry-After`, nếu không có thì backoff mũ kèm jitter; nếu máy chủ yêu cầu chờ quá 30 giây thì trả lỗi ngay.

## Cài đặt

Gói được build và đính kèm trong từng [GitHub release](https://github.com/hitechcloudvn/hitechcloud-ai-shield-sdk/releases); việc đăng lên npm, PyPI, Packagist, Maven Central, NuGet, RubyGems, crates.io đã chuẩn bị sẵn và sẽ bật khi có token registry.

| Ngôn ngữ | Cài đặt |
|---|---|
| TypeScript / JavaScript (Node.js 18+) | `npm install https://github.com/hitechcloudvn/hitechcloud-ai-shield-sdk/releases/download/v0.1.0/hitechcloud-ai-shield-0.1.0.tgz` |
| Python 3.10+ | `pip install "hitechcloud-ai-shield @ git+https://github.com/hitechcloudvn/hitechcloud-ai-shield-sdk@v0.1.0#subdirectory=python"` |
| Go 1.21+ | `go get github.com/hitechcloudvn/hitechcloud-ai-shield-sdk/go@v0.1.0` |
| PHP 8.1+ | thêm `{"type": "vcs", "url": "https://github.com/hitechcloudvn/hitechcloud-ai-shield-sdk"}` vào `repositories`, rồi `composer require hitechcloud/ai-shield-sdk:^0.1` |
| Java 17+ | tải `hitechcloud-ai-shield-0.1.0.jar` trong release (Maven `vn.hitechcloud:hitechcloud-ai-shield:0.1.0` khi đã đăng) |
| C# / .NET 8 | tải `HiTechCloud.AiShield.0.1.0.nupkg` trong release (`dotnet add package HiTechCloud.AiShield` khi đã đăng) |
| Ruby 3.1+ | `gem "hitechcloud-ai-shield", git: "https://github.com/hitechcloudvn/hitechcloud-ai-shield-sdk", tag: "v0.1.0", glob: "ruby/*.gemspec"` |
| Rust (stable) | `hitechcloud-ai-shield = { git = "https://github.com/hitechcloudvn/hitechcloud-ai-shield-sdk", tag = "v0.1.0" }` |

Ví dụ nhanh cho từng ngôn ngữ có trong [README.md](README.md#quick-start) và thư mục `examples/` của mỗi ngôn ngữ.

## Danh sách endpoint

| Nhóm | Phương thức | Đường dẫn | Mô tả |
|---|---|---|---|
| `chat` | POST | `/chat/completions` | Chat completion tương thích OpenAI; messages được che trước khi chuyển tiếp, câu trả lời được khôi phục. stream=true trả SSE. |
| `embeddings` | POST | `/embeddings` | Embeddings tương thích OpenAI; input được che trước khi chuyển tiếp. |
| `models` | GET | `/models` | Danh sách mô hình của nhà cung cấp gắn với khoá (chuyển tiếp nguyên). |

Gọi các đường dẫn khác bằng phương thức `request` chung của client.

## Lỗi

Lỗi HTTP được ném thành lỗi có kiểu, mang `status`, mã lỗi `code` trong thân phản hồi, `message`, `body` và header: xác thực (401), không đủ quyền (403), không tìm thấy (404), xung đột (409), dữ liệu không hợp lệ (400/422), vượt giới hạn (429, kèm `retryAfter`), lỗi máy chủ (5xx). Lỗi mạng và hết thời gian chờ là lỗi mạng.

## Giới hạn

Theo khoá: rpm của gói (mặc định 60 yêu cầu/phút) và requests_per_month (mặc định 50.000); 20 lần sai khoá/phút/IP. Thân ≤ 2 MB.

## Phát triển

SDK được sinh bởi `hitechcloud-sdk-generator` từ [`sdk-manifest.json`](sdk-manifest.json); sửa manifest hoặc generator thay vì sửa tệp đã sinh. CI chạy lint, unit test của mọi ngôn ngữ và CodeQL trên từng pull request.

## Liên quan

[SDK HiTechCloud User API](https://github.com/hitechcloudvn/hitechcloud-sdk) · [CLI](https://github.com/hitechcloudvn/hitechcloud-cli) · [Tài liệu developers](https://developers.hitechcloud.vn/sdk) · [MCP khách hàng](https://developers.hitechcloud.vn/mcp-khach-hang)

## Giấy phép

[MIT](LICENSE)
