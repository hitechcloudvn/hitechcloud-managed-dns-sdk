<p align="center"><img src="images/banner-vi.png" alt="SDK HiTechCloud Managed DNS"></p>

# Showcase: SDK HiTechCloud Managed DNS

[English](SHOWCASE.md) · **Tiếng Việt** · [Về README](../../README.vi.md)

Đọc zone và sửa bản ghi HiTechCloud Managed DNS từ 11 ngôn ngữ.

Tải về: [PowerPoint](hitechcloud-managed-dns-sdk-vi.pptx) · [PDF](hitechcloud-managed-dns-sdk-vi.pdf)

## Đổi DNS cùng lúc với triển khai

| Trước đây | Với dự án này |
| --- | --- |
| Bản phát hành phải chờ người sửa bản ghi | Job triển khai tự sửa bản ghi |
| Năm bản ghi phải sửa lần lượt | Một lời gọi sửa được tới 50 RRset |
| Mỗi ngôn ngữ trong công ty lại phải viết một client riêng | Một manifest sinh ra 11 client cùng nhóm hàm, cùng cách hoạt động |
| Mỗi script xử lý hết giờ và giới hạn tần suất một kiểu | Hết giờ sau 30 giây, thử lại tối đa 3 lần, lỗi có kiểu ở mọi ngôn ngữ |

## API nhỏ, làm đúng một việc

<img src="images/features-vi.png" alt="Liệt kê zone; Đọc zone; Sửa RRset; Xác minh zone; Một API, 11 ngôn ngữ; Thử lại có kiểm soát">

## Đổi bản ghi trong pipeline

<img src="images/flow-vi.png" alt="Tạo token → Đọc zone → Sửa → Kiểm tra">

## Kho mã gồm những gì

| Thành phần | Nhiệm vụ |
| --- | --- |
| 11 thư mục ngôn ngữ | Mã nguồn client, README, ví dụ và unit test cho từng ngôn ngữ |
| sdk-manifest.json | Mô tả API dùng để sinh mọi client: 4 endpoint |
| Nhóm endpoint: 1 | zones |
| hitechcloud-managed-dns-laravel | Gói Laravel riêng, xây trên client PHP |
| GitHub release | Gói đã build, mã kiểm tra và ghi chú thay đổi của từng phiên bản |

## Gọi API lần đầu trong vài phút

1. Tạo khoá API tại portal-dns.hitechcloud.vn
2. Cài gói cho ngôn ngữ của bạn, xem bảng Cài đặt
3. Đặt các biến môi trường như bên dưới
4. Chạy tệp mẫu trong thư mục examples của ngôn ngữ bạn dùng

```bash
# PHP (Packagist) and Rust (crates.io)
composer require hitechcloud/managed-dns-sdk
cargo add hitechcloud-managed-dns

# Python and Go, from the release tag
REPO=github.com/hitechcloudvn/hitechcloud-managed-dns-sdk
pip install "git+https://$REPO@v0.2.1#subdirectory=python"
go get $REPO/go@v0.2.1

export HITECHCLOUD_MANAGED_DNS_KEY=...
```

## Trước khi chạy thật

- **Thay là thay toàn bộ.** RRset được ghi nguyên cả bộ: hãy gửi kèm các giá trị muốn giữ
- **Giới hạn theo token.** 120 yêu cầu mỗi phút; thay đổi lớn nên gộp nhiều RRset vào một lời gọi
- **Chưa có trên mọi registry.** PHP và Rust có trên registry công khai; npm, PyPI, Maven, NuGet, RubyGems và pub.dev cài từ bản release

## Xem trước bài giới thiệu

[<img src="images/deck-vi.png" alt="Xem trước bài giới thiệu">](hitechcloud-managed-dns-sdk-vi.pdf)
