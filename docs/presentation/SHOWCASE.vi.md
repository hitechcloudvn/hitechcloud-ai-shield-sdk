<p align="center"><img src="images/banner-vi.png" alt="SDK HiTechCloud AI Shield"></p>

# Showcase: SDK HiTechCloud AI Shield

[English](SHOWCASE.md) · **Tiếng Việt** · [Về README](../../README.vi.md)

Che dữ liệu cá nhân trước khi câu hỏi tới nhà cung cấp mô hình, dùng từ 11 ngôn ngữ.

Tải về: [PowerPoint](hitechcloud-ai-shield-sdk-vi.pptx) · [PDF](hitechcloud-ai-shield-sdk-vi.pdf)

## Không để lộ tên khách trong câu hỏi

| Trước đây | Với dự án này |
| --- | --- |
| Tên và số điện thoại khách được gửi nguyên văn tới nhà cung cấp mô hình | Dữ liệu được che trước khi yêu cầu rời AI Shield |
| Mỗi đội tự viết biểu thức chính quy để làm sạch văn bản | Một proxy lo việc che và khôi phục, code của bạn giữ nguyên định dạng OpenAI |
| Đoạn mã gọi API chép từ wiki rồi mỗi nơi sửa một kiểu | Mỗi ngôn ngữ có client kèm kiểm thử, sinh từ cùng một manifest |
| Gặp mã 429 là cả script dừng | Client chờ theo Retry-After rồi thử lại, tối đa 3 lần |

## Những gì đi qua lớp che

<img src="images/features-vi.png" alt="Che và khôi phục; Chat completions; Embedding; Không lưu nội dung; Cho cả máy chủ và di động; Thử lại có kiểm soát">

## Đường đi của một câu hỏi

<img src="images/flow-vi.png" alt="Ứng dụng gửi văn bản → AI Shield che dữ liệu → Nhà cung cấp trả lời → Khôi phục câu trả lời">

## Bên trong kho mã

| Thành phần | Nhiệm vụ |
| --- | --- |
| 11 thư mục ngôn ngữ | Mã nguồn client, README, ví dụ và unit test cho từng ngôn ngữ |
| sdk-manifest.json | Mô tả API dùng để sinh mọi client: 3 endpoint |
| Nhóm endpoint: 3 | chat, embeddings, models |
| hitechcloud-ai-shield-laravel | Gói Laravel riêng, xây trên client PHP |
| GitHub release | Gói đã build, mã kiểm tra và ghi chú thay đổi của từng phiên bản |

## Cài đặt và gọi lần đầu

1. Tạo khoá API tại ai-shield.hitechcloud.vn
2. Cài gói cho ngôn ngữ của bạn, xem bảng Cài đặt
3. Đặt các biến môi trường như bên dưới
4. Chạy tệp mẫu trong thư mục examples của ngôn ngữ bạn dùng

```bash
# PHP (Packagist) and Rust (crates.io)
composer require hitechcloud/ai-shield-sdk
cargo add hitechcloud-ai-shield

# Python and Go, from the release tag
REPO=github.com/hitechcloudvn/hitechcloud-ai-shield-sdk
pip install "git+https://$REPO@v0.2.0#subdirectory=python"
go get $REPO/go@v0.2.0

export HITECHCLOUD_AI_SHIELD_KEY=...
```

## Nên biết trước

- **Mỗi khoá một nhà cung cấp.** Mỗi khoá gắn với đúng một nhà cung cấp mô hình, chọn khi tạo khoá
- **Giới hạn mặc định.** 60 yêu cầu mỗi phút, 50.000 mỗi tháng và thân yêu cầu tối đa 2 MB
- **Chưa có trên mọi registry.** PHP và Rust có trên registry công khai; npm, PyPI, Maven, NuGet, RubyGems và pub.dev cài từ bản release

## Xem trước bài giới thiệu

[<img src="images/deck-vi.png" alt="Xem trước bài giới thiệu">](hitechcloud-ai-shield-sdk-vi.pdf)
