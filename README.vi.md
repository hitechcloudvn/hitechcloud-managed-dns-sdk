<p align="center"><img src="docs/presentation/images/banner-vi.png" alt="SDK HiTechCloud Managed DNS: Đọc zone và sửa bản ghi HiTechCloud Managed DNS từ 11 ngôn ngữ"></p>

# SDK HiTechCloud Managed DNS

[English](README.md) · **Tiếng Việt**

Bộ thư viện gọi HiTechCloud Managed DNS, dịch vụ DNS có thẩm quyền với token API riêng cho từng khách. Dành cho đội ngũ muốn đổi bản ghi trong script triển khai hoặc tự động xác minh chứng chỉ. Bạn cần token quyền đọc hoặc ghi tạo trong cổng DNS.

**Showcase**: [tính năng, luồng xử lý, thành phần](docs/presentation/SHOWCASE.vi.md) · **Bài giới thiệu**: [PowerPoint](docs/presentation/hitechcloud-managed-dns-sdk-vi.pptx), [PDF](docs/presentation/hitechcloud-managed-dns-sdk-vi.pdf)

<p align="center"><img src="docs/presentation/images/features-vi.png" alt="API nhỏ, làm đúng một việc: Liệt kê zone; Đọc zone; Sửa RRset; Xác minh zone; Một API, 11 ngôn ngữ; Thử lại có kiểm soát"></p>

## Cách hoạt động

<p align="center"><img src="docs/presentation/images/flow-vi.png" alt="Tạo token → Đọc zone → Sửa → Kiểm tra"></p>

## Thông tin nhanh

[![CI](https://github.com/hitechcloudvn/hitechcloud-managed-dns-sdk/actions/workflows/ci.yml/badge.svg)](https://github.com/hitechcloudvn/hitechcloud-managed-dns-sdk/actions/workflows/ci.yml)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)

| Mục | Giá trị |
| --- | --- |
| URL gốc của API | `https://dns-api.hitechcloud.vn/api/v1` |
| Xác thực | Bearer token: `hitechcloud_dns_…` |
| Cổng quản lý (tạo khoá, cấu hình) | <https://portal-dns.hitechcloud.vn> |
| Tài liệu | <https://developers.hitechcloud.vn/> |
| Package Laravel | [hitechcloudvn/hitechcloud-managed-dns-laravel](https://github.com/hitechcloudvn/hitechcloud-managed-dns-laravel) |

## Cài đặt

Gói được build và đính kèm trong từng [GitHub release](https://github.com/hitechcloudvn/hitechcloud-managed-dns-sdk/releases); gói PHP có trên Packagist, crate Rust có trên crates.io, gói Kotlin có trên GitHub Packages, gói Swift dùng thẳng qua tag git; việc đăng lên npm, PyPI, Maven Central, NuGet, RubyGems, pub.dev đã chuẩn bị sẵn và sẽ bật khi có tài khoản/token registry.

| Ngôn ngữ | Cài đặt |
|---|---|
| TypeScript / JavaScript (Node.js 18+) | `npm install https://github.com/hitechcloudvn/hitechcloud-managed-dns-sdk/releases/download/v0.2.1/hitechcloud-managed-dns-0.2.1.tgz` |
| Python 3.10+ | `pip install "hitechcloud-managed-dns @ git+https://github.com/hitechcloudvn/hitechcloud-managed-dns-sdk@v0.2.1#subdirectory=python"` |
| Go 1.21+ | `go get github.com/hitechcloudvn/hitechcloud-managed-dns-sdk/go@v0.2.1` |
| PHP 8.1+ | `composer require hitechcloud/managed-dns-sdk` ([Packagist](https://packagist.org/packages/hitechcloud/managed-dns-sdk)) |
| Java 17+ | tải `hitechcloud-managed-dns-0.2.1.jar` trong release (Maven `vn.hitechcloud:hitechcloud-managed-dns:0.2.1` khi đã đăng) |
| C# / .NET 8 | tải `HiTechCloud.ManagedDns.0.2.1.nupkg` trong release (`dotnet add package HiTechCloud.ManagedDns` khi đã đăng) |
| Ruby 3.1+ | `gem "hitechcloud-managed-dns", git: "https://github.com/hitechcloudvn/hitechcloud-managed-dns-sdk", tag: "v0.2.1", glob: "ruby/*.gemspec"` |
| Rust (stable) | `cargo add hitechcloud-managed-dns` ([crates.io](https://crates.io/crates/hitechcloud-managed-dns)) |
| Kotlin (JVM 8+, Android) | `implementation("vn.hitechcloud:hitechcloud-managed-dns-kotlin:0.2.1")` từ GitHub Packages ([cấu hình](kotlin/README.md#install); Maven Central khi đã đăng) |
| Swift 5.9+ (iOS 15+, macOS 12+, Linux) | `.package(url: "https://github.com/hitechcloudvn/hitechcloud-managed-dns-sdk.git", from: "0.2.1")`, product `HiTechCloudManagedDns` |
| Dart 3.3+ / Flutter | `hitechcloud_managed_dns: {git: {url: https://github.com/hitechcloudvn/hitechcloud-managed-dns-sdk.git, path: dart, ref: v0.2.1}}` (`dart pub add hitechcloud_managed_dns` khi đã lên pub.dev) |

## Bắt đầu nhanh

**TypeScript**

```ts
import { ManagedDns } from "hitechcloud-managed-dns";

const client = new ManagedDns({ apiKey: process.env.HITECHCLOUD_MANAGED_DNS_KEY });
const result = await client.zones.listZones();
```

**Python**

```python
from hitechcloud_managed_dns import ManagedDns

client = ManagedDns()  # đọc HITECHCLOUD_MANAGED_DNS_* từ biến môi trường
result = client.zones.list_zones()
```

**Go**

```go
client, err := manageddns.NewClient(manageddns.Options{}) // đọc HITECHCLOUD_MANAGED_DNS_*
result, err := client.Zones.ListZones(ctx)
```

**Kotlin**

```kotlin
val client = ManagedDns() // đọc HITECHCLOUD_MANAGED_DNS_*
val result = client.zones.listZones() // suspend
```

**Swift**

```swift
let client = try ManagedDns() // đọc HITECHCLOUD_MANAGED_DNS_*
let result = try await client.zones.listZones()
```

**Dart / Flutter**

```dart
final client = ManagedDns(); // đọc HITECHCLOUD_MANAGED_DNS_*
final result = await client.zones.listZones();
```

Mỗi thư mục ngôn ngữ ([`typescript/`](typescript/), [`python/`](python/), [`go/`](go/), [`php/`](php/), [`java/`](java/), [`csharp/`](csharp/), [`ruby/`](ruby/), [`rust/`](rust/), [`kotlin/`](kotlin/), [`swift/`](swift/), [`dart/`](dart/)) có README riêng, một ví dụ và bộ kiểm thử.

## Cấu hình

| Biến môi trường | Ý nghĩa |
|---|---|
| `HITECHCLOUD_MANAGED_DNS_URL` | URL gốc (mặc định `https://dns-api.hitechcloud.vn/api/v1`) |
| `HITECHCLOUD_MANAGED_DNS_KEY` | Khoá API: `hitechcloud_dns_…` |

Mọi tuỳ chọn đều truyền được vào hàm tạo client. Mỗi yêu cầu hết hạn sau 30 giây. SDK thử lại tối đa 3 lần: `429` với mọi phương thức, `502`/`503`/`504` hoặc lỗi mạng chỉ với yêu cầu idempotent (GET hoặc lời gọi được đánh dấu idempotent); tôn trọng `Retry-After`, nếu không có thì backoff mũ kèm jitter; nếu máy chủ yêu cầu chờ quá 30 giây thì trả lỗi ngay.

> Token tạo trong cổng và chỉ hiện một lần. Mỗi token có quyền đọc hoặc ghi, có thể giới hạn theo zone, theo IP cụ thể và hạn dùng. Gói dịch vụ phải cho phép dùng API. Token sai, hết hạn hoặc sai IP trả `401 invalid_token`; token chỉ đọc gọi lệnh ghi trả `403 token_read_only`.

## Danh sách endpoint

| Nhóm | Phương thức | Đường dẫn | Mô tả |
|---|---|---|---|
| `zones` | GET | `/zones` | Danh sách zone của khách mà token được xem (giới hạn theo danh sách zone của token nếu có). |
| `zones` | GET | `/zones/{zone}` | Chi tiết zone theo tên: dịch vụ, nameserver, RRset, số bản ghi, serial, DNSSEC, cấu hình transfer; TXT xác minh nếu đang chờ. |
| `zones` | PATCH | `/zones/{zone}/rrsets` | Tạo/thay/xoá RRset (1–50 mỗi lần); records rỗng = xoá RRset. Trả zone sau khi sửa. Cần token quyền ghi. |
| `zones` | POST | `/zones/{zone}/verify` | Kiểm tra quyền sở hữu zone đang chờ (bản ghi TXT hoặc uỷ quyền NS) và kích hoạt nếu đạt. Cần token quyền ghi. |

Gọi các đường dẫn khác bằng phương thức `request` chung của client.

## Lỗi

Lỗi HTTP được ném thành lỗi có kiểu, mang `status`, mã lỗi `code` trong thân phản hồi, `message`, `body` và header: xác thực (401), không đủ quyền (403), không tìm thấy (404), xung đột (409), dữ liệu không hợp lệ (400/422), vượt giới hạn (429, kèm `retryAfter`), lỗi máy chủ (5xx). Lỗi mạng và hết thời gian chờ là lỗi mạng. Dịch vụ trả lỗi ở dạng `{"ok":false,"error":"<code>"} (422 input errors add "field"; DNS rejections: {"ok":false,"error":"dns_rejected","detail":"…"}). Success: {"ok":true,"data":…}`.

## Giới hạn

300 lượt/phút/IP, 120 lượt/phút/token, 20 lần xác thực sai/phút/IP (429 rate_limited). Body tối đa 256 KiB.

## Phát triển

SDK được sinh bởi `hitechcloud-sdk-generator` từ [`sdk-manifest.json`](sdk-manifest.json); sửa manifest hoặc generator thay vì sửa tệp đã sinh. CI chạy lint, unit test của mọi ngôn ngữ và CodeQL trên từng pull request.

## Liên quan

[SDK HiTechCloud User API](https://github.com/hitechcloudvn/hitechcloud-sdk) · [CLI](https://github.com/hitechcloudvn/hitechcloud-cli) · [Tài liệu developers](https://developers.hitechcloud.vn/sdk) · [MCP khách hàng](https://developers.hitechcloud.vn/mcp-khach-hang)

## Giấy phép

[MIT](LICENSE)

## Tài liệu dự án

[Giấy phép](LICENSE) · [Chính sách bảo mật](SECURITY.md) · [Đóng góp](CONTRIBUTING.md) · [Quy tắc ứng xử](CODE_OF_CONDUCT.md) · [Hỗ trợ](SUPPORT.md) · [Nhật ký thay đổi](CHANGELOG.md)
