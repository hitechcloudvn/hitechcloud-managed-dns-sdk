> **English** | [Tiếng Việt](README.vi.md)

# HiTechCloud Managed DNS SDK

[![CI](https://github.com/hitechcloudvn/hitechcloud-managed-dns-sdk/actions/workflows/ci.yml/badge.svg)](https://github.com/hitechcloudvn/hitechcloud-managed-dns-sdk/actions/workflows/ci.yml)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)

Authoritative managed DNS: read zones and manage RRsets programmatically with a per-customer API token.

Official SDKs for **HiTechCloud Managed DNS** in 8 languages: TypeScript, Python, Go, PHP, Java, C#, Ruby, Rust. 4 endpoints in 1 groups, all generated from one manifest so every language behaves the same.

| | |
|---|---|
| API base URL | `https://dns-api.hitechcloud.vn/api/v1` |
| Authentication | `Authorization: Bearer hitechcloud_dns_<43 chars base64url>` |
| Portal (keys, settings) | <https://portal-dns.hitechcloud.vn> |
| Documentation | <https://developers.hitechcloud.vn/> |
| Laravel package | [hitechcloudvn/hitechcloud-managed-dns-laravel](https://github.com/hitechcloudvn/hitechcloud-managed-dns-laravel) |

## Configuration

| Environment variable | Meaning |
|---|---|
| `HITECHCLOUD_MANAGED_DNS_URL` | Base URL (default `https://dns-api.hitechcloud.vn/api/v1`) |
| `HITECHCLOUD_MANAGED_DNS_KEY` | API key (hitechcloud_dns_<43 chars base64url>) |

Every option can also be passed to the client constructor. Requests time out after 30 s. `429` responses are retried for every method and `502`/`503`/`504` or network errors only for idempotent requests (GET, or calls marked idempotent), up to 3 times, honouring `Retry-After` and otherwise using exponential backoff with jitter; a requested wait longer than 30 s is returned as an error instead.

> Authorization: Bearer hitechcloud_dns_…. Tokens are created by the customer in the portal (shown once), access read or write, optional zone list, optional IP allow-list (exact IPs, comma-separated), optional expiry. The service plan must allow API access. Invalid/expired/IP-mismatch tokens all return 401 invalid_token; read-only tokens on write calls return 403 token_read_only.

## Install

Packages are built and attached to every [GitHub release](https://github.com/hitechcloudvn/hitechcloud-managed-dns-sdk/releases); registry publishing (npm, PyPI, Packagist, Maven Central, NuGet, RubyGems, crates.io) is prepared and switched on once the registry tokens are configured.

| Language | Install |
|---|---|
| TypeScript / JavaScript (Node.js 18+) | `npm install https://github.com/hitechcloudvn/hitechcloud-managed-dns-sdk/releases/download/v0.1.0/hitechcloud-managed-dns-0.1.0.tgz` |
| Python 3.10+ | `pip install "hitechcloud-managed-dns @ git+https://github.com/hitechcloudvn/hitechcloud-managed-dns-sdk@v0.1.0#subdirectory=python"` |
| Go 1.21+ | `go get github.com/hitechcloudvn/hitechcloud-managed-dns-sdk/go@v0.1.0` |
| PHP 8.1+ | add `{"type": "vcs", "url": "https://github.com/hitechcloudvn/hitechcloud-managed-dns-sdk"}` to `repositories`, then `composer require hitechcloud/managed-dns-sdk:^0.1` |
| Java 17+ | download `hitechcloud-managed-dns-0.1.0.jar` from the release (Maven `vn.hitechcloud:hitechcloud-managed-dns:0.1.0` once published) |
| C# / .NET 8 | download `HiTechCloud.ManagedDns.0.1.0.nupkg` from the release (`dotnet add package HiTechCloud.ManagedDns` once published) |
| Ruby 3.1+ | `gem "hitechcloud-managed-dns", git: "https://github.com/hitechcloudvn/hitechcloud-managed-dns-sdk", tag: "v0.1.0", glob: "ruby/*.gemspec"` |
| Rust (stable) | `hitechcloud-managed-dns = { git = "https://github.com/hitechcloudvn/hitechcloud-managed-dns-sdk", tag = "v0.1.0" }` |

## Quick start

**TypeScript**

```ts
import { ManagedDns } from "hitechcloud-managed-dns";

const client = new ManagedDns({ apiKey: process.env.HITECHCLOUD_MANAGED_DNS_KEY });
const result = await client.zones.listZones();
```

**Python**

```python
from hitechcloud_managed_dns import ManagedDns

client = ManagedDns()  # reads HITECHCLOUD_MANAGED_DNS_* from the environment
result = client.zones.list_zones()
```

**Go**

```go
client, err := manageddns.NewClient(manageddns.Options{}) // reads HITECHCLOUD_MANAGED_DNS_*
result, err := client.Zones.ListZones(ctx)
```

Every language folder ([`typescript/`](typescript/), [`python/`](python/), [`go/`](go/), [`php/`](php/), [`java/`](java/), [`csharp/`](csharp/), [`ruby/`](ruby/), [`rust/`](rust/)) has its own README, an example and tests.

## Endpoints

| Group | Method | Path | Description |
|---|---|---|---|
| `zones` | GET | `/zones` | List the customer's zones visible to the token (limited to the token's zone list if set). |
| `zones` | GET | `/zones/{zone}` | Zone detail by name: service, nameservers, RRsets, record count, serial, DNSSEC, transfer settings; verification TXT if pending. |
| `zones` | PATCH | `/zones/{zone}/rrsets` | Create/replace/delete RRsets (1-50 per call); an empty records array deletes the RRset. Returns the updated zone. Requires a write token. |
| `zones` | POST | `/zones/{zone}/verify` | Check ownership of a pending zone (TXT record or NS delegation) and activate it on success. Requires a write token. |

Call any other path with the generic `request` method of each client.

## Errors

HTTP errors raise typed errors carrying `status`, the machine-readable `code` from the response body, `message`, `body` and headers: authentication (401), permission denied (403), not found (404), conflict (409), validation (400/422), rate limit (429, with `retryAfter`) and server errors (5xx). Network failures and timeouts raise a network error. The service returns errors as `{"ok":false,"error":"<code>"} (422 input errors add "field"; DNS rejections: {"ok":false,"error":"dns_rejected","detail":"…"}). Success: {"ok":true,"data":…}`.
## Limits

300 requests/min per IP, 120 requests/min per token, 20 failed authentications/min per IP (429 rate_limited). Body max 256 KiB.

## Development

The SDKs are generated by `hitechcloud-sdk-generator` from [`sdk-manifest.json`](sdk-manifest.json); fix the manifest or the generator rather than editing generated files. CI runs the linters and unit tests of every language plus CodeQL on each pull request.

## Related

[HiTechCloud User API SDK](https://github.com/hitechcloudvn/hitechcloud-sdk) · [CLI](https://github.com/hitechcloudvn/hitechcloud-cli) · [Developer docs](https://developers.hitechcloud.vn/sdk) · [Customer MCP](https://developers.hitechcloud.vn/mcp-khach-hang)

## License

[MIT](LICENSE)
