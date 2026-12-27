> [English](README.md) | **Tiếng Việt**

# SDK HiTechCloud Managed DNS

[![CI](https://github.com/hitechcloudvn/hitechcloud-managed-dns-sdk/actions/workflows/ci.yml/badge.svg)](https://github.com/hitechcloudvn/hitechcloud-managed-dns-sdk/actions/workflows/ci.yml)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)

DNS quản trị có thẩm quyền: đọc zone và quản lý RRset bằng token API của khách.

Bộ SDK chính thức cho **HiTechCloud Managed DNS** bằng 11 ngôn ngữ: TypeScript, Python, Go, PHP, Java, C#, Ruby, Rust, Kotlin, Swift, Dart. Gồm 4 endpoint trong 1 nhóm, sinh từ cùng một manifest nên mọi ngôn ngữ hoạt động giống nhau.

| | |
|---|---|
| URL gốc của API | `https://dns-api.hitechcloud.vn/api/v1` |
| Xác thực | `Authorization: Bearer hitechcloud_dns_<43 chars base64url>` |
| Cổng quản lý (tạo khoá, cấu hình) | <https://portal-dns.hitechcloud.vn> |
| Tài liệu | <https://developers.hitechcloud.vn/> |
| Package Laravel | [hitechcloudvn/hitechcloud-managed-dns-laravel](https://github.com/hitechcloudvn/hitechcloud-managed-dns-laravel) |

## Cấu hình

| Biến môi trường | Ý nghĩa |
|---|---|
| `HITECHCLOUD_MANAGED_DNS_URL` | URL gốc (mặc định `https://dns-api.hitechcloud.vn/api/v1`) |
| `HITECHCLOUD_MANAGED_DNS_KEY` | Khoá API (hitechcloud_dns_<43 chars base64url>) |

Mọi tuỳ chọn đều truyền được vào hàm tạo client. Mỗi yêu cầu hết hạn sau 30 giây. SDK thử lại tối đa 3 lần: `429` với mọi phương thức, `502`/`503`/`504` hoặc lỗi mạng chỉ với yêu cầu idempotent (GET hoặc lời gọi được đánh dấu idempotent); tôn trọng `Retry-After`, nếu không có thì backoff mũ kèm jitter; nếu máy chủ yêu cầu chờ quá 30 giây thì trả lỗi ngay.

## Cài đặt

Gói được build và đính kèm trong từng [GitHub release](https://github.com/hitechcloudvn/hitechcloud-managed-dns-sdk/releases); gói PHP có trên Packagist, crate Rust có trên crates.io, gói Kotlin có trên GitHub Packages, gói Swift dùng thẳng qua tag git; việc đăng lên npm, PyPI, Maven Central, NuGet, RubyGems, pub.dev đã chuẩn bị sẵn và sẽ bật khi có tài khoản/token registry.

| Ngôn ngữ | Cài đặt |
|---|---|
| TypeScript / JavaScript (Node.js 18+) | `npm install https://github.com/hitechcloudvn/hitechcloud-managed-dns-sdk/releases/download/v0.2.0/hitechcloud-managed-dns-0.2.0.tgz` |
| Python 3.10+ | `pip install "hitechcloud-managed-dns @ git+https://github.com/hitechcloudvn/hitechcloud-managed-dns-sdk@v0.2.0#subdirectory=python"` |
| Go 1.21+ | `go get github.com/hitechcloudvn/hitechcloud-managed-dns-sdk/go@v0.2.0` |
| PHP 8.1+ | `composer require hitechcloud/managed-dns-sdk` ([Packagist](https://packagist.org/packages/hitechcloud/managed-dns-sdk)) |
| Java 17+ | tải `hitechcloud-managed-dns-0.2.0.jar` trong release (Maven `vn.hitechcloud:hitechcloud-managed-dns:0.2.0` khi đã đăng) |
| C# / .NET 8 | tải `HiTechCloud.ManagedDns.0.2.0.nupkg` trong release (`dotnet add package HiTechCloud.ManagedDns` khi đã đăng) |
| Ruby 3.1+ | `gem "hitechcloud-managed-dns", git: "https://github.com/hitechcloudvn/hitechcloud-managed-dns-sdk", tag: "v0.2.0", glob: "ruby/*.gemspec"` |
| Rust (stable) | `cargo add hitechcloud-managed-dns` ([crates.io](https://crates.io/crates/hitechcloud-managed-dns)) |
| Kotlin (JVM 8+, Android) | `implementation("vn.hitechcloud:hitechcloud-managed-dns-kotlin:0.2.0")` từ GitHub Packages ([cấu hình](kotlin/README.md#install); Maven Central khi đã đăng) |
| Swift 5.9+ (iOS 15+, macOS 12+, Linux) | `.package(url: "https://github.com/hitechcloudvn/hitechcloud-managed-dns-sdk.git", from: "0.2.0")`, product `HiTechCloudManagedDns` |
| Dart 3.3+ / Flutter | `hitechcloud_managed_dns: {git: {url: https://github.com/hitechcloudvn/hitechcloud-managed-dns-sdk.git, path: dart, ref: v0.2.0}}` (`dart pub add hitechcloud_managed_dns` khi đã lên pub.dev) |

Ví dụ nhanh cho từng ngôn ngữ có trong [README.md](README.md#quick-start) và thư mục `examples/` của mỗi ngôn ngữ.

## Danh sách endpoint

| Nhóm | Phương thức | Đường dẫn | Mô tả |
|---|---|---|---|
| `zones` | GET | `/zones` | Danh sách zone của khách mà token được xem (giới hạn theo danh sách zone của token nếu có). |
| `zones` | GET | `/zones/{zone}` | Chi tiết zone theo tên: dịch vụ, nameserver, RRset, số bản ghi, serial, DNSSEC, cấu hình transfer; TXT xác minh nếu đang chờ. |
| `zones` | PATCH | `/zones/{zone}/rrsets` | Tạo/thay/xoá RRset (1–50 mỗi lần); records rỗng = xoá RRset. Trả zone sau khi sửa. Cần token quyền ghi. |
| `zones` | POST | `/zones/{zone}/verify` | Kiểm tra quyền sở hữu zone đang chờ (bản ghi TXT hoặc uỷ quyền NS) và kích hoạt nếu đạt. Cần token quyền ghi. |

Gọi các đường dẫn khác bằng phương thức `request` chung của client.

## Lỗi

Lỗi HTTP được ném thành lỗi có kiểu, mang `status`, mã lỗi `code` trong thân phản hồi, `message`, `body` và header: xác thực (401), không đủ quyền (403), không tìm thấy (404), xung đột (409), dữ liệu không hợp lệ (400/422), vượt giới hạn (429, kèm `retryAfter`), lỗi máy chủ (5xx). Lỗi mạng và hết thời gian chờ là lỗi mạng.

## Giới hạn

300 lượt/phút/IP, 120 lượt/phút/token, 20 lần xác thực sai/phút/IP (429 rate_limited). Body tối đa 256 KiB.

## Phát triển

SDK được sinh bởi `hitechcloud-sdk-generator` từ [`sdk-manifest.json`](sdk-manifest.json); sửa manifest hoặc generator thay vì sửa tệp đã sinh. CI chạy lint, unit test của mọi ngôn ngữ và CodeQL trên từng pull request.

## Liên quan

[SDK HiTechCloud User API](https://github.com/hitechcloudvn/hitechcloud-sdk) · [CLI](https://github.com/hitechcloudvn/hitechcloud-cli) · [Tài liệu developers](https://developers.hitechcloud.vn/sdk) · [MCP khách hàng](https://developers.hitechcloud.vn/mcp-khach-hang)

## Giấy phép

[MIT](LICENSE)
