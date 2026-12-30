<p align="center"><img src="images/banner-en.png" alt="HiTechCloud Managed DNS SDK"></p>

# HiTechCloud Managed DNS SDK: showcase

**English** · [Tiếng Việt](SHOWCASE.vi.md) · [Back to README](../../README.md)

Read zones and patch DNS record sets of HiTechCloud Managed DNS from 11 languages.

Download: [PowerPoint](hitechcloud-managed-dns-sdk-en.pptx) · [PDF](hitechcloud-managed-dns-sdk-en.pdf)

## DNS changes next to the deployment

| Before | With this project |
| --- | --- |
| A release waits until someone edits the record | The deployment job patches the record set itself |
| Five records are changed one after the other | Up to 50 record sets travel in one call |
| Each language in the company needs its own client code | One manifest generates 11 clients with the same groups and behaviour |
| Timeouts and rate limits are handled differently in every script | 30 s timeout, up to 3 retries and typed errors in every language |

## A small and focused API

<img src="images/features-en.png" alt="List zones; Read a zone; Patch record sets; Verify a zone; One API in 11 languages; Careful retries">

## Changing a record in a pipeline

<img src="images/flow-en.png" alt="Create a token → Read the zone → Patch → Check">

## What the repository contains

| Part | What it does |
| --- | --- |
| 11 language folders | Client source, README, example and unit tests for each language |
| sdk-manifest.json | The API description that all clients are generated from: 4 endpoints |
| Endpoint groups: 1 | zones |
| hitechcloud-managed-dns-laravel | Separate Laravel package built on the PHP client |
| GitHub releases | Built packages, checksums and the changelog of each version |

## First call in a few minutes

1. Create an API key at portal-dns.hitechcloud.vn
2. Install the package for your language, see the Install table
3. Set the environment variables shown below
4. Run the example in the examples folder of your language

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

## Before you go live

- **Replace means replace.** A record set is written as a whole: include the values you want to keep
- **Limit per token.** 120 requests per minute; use one call with many record sets for large changes
- **Not on every registry yet.** PHP and Rust are on public registries; npm, PyPI, Maven, NuGet, RubyGems and pub.dev install from the release

## Deck preview

[<img src="images/deck-en.png" alt="Deck preview">](hitechcloud-managed-dns-sdk-en.pdf)
