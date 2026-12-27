# hitechcloud-managed-dns (Rust)

Official Rust SDK for HiTechCloud Managed DNS. Async (Tokio + reqwest with rustls); enable the `blocking` feature for `BlockingClient`.

```toml
[dependencies]
hitechcloud-managed-dns = { git = "https://github.com/hitechcloudvn/hitechcloud-managed-dns-sdk" }
tokio = { version = "1", features = ["macros", "rt-multi-thread"] }
```

```rust
use hitechcloud_managed_dns::{Client, Options};

# async fn run() -> Result<(), hitechcloud_managed_dns::Error> {
let client = Client::new(Options::default())?; // reads HITECHCLOUD_MANAGED_DNS_URL, HITECHCLOUD_MANAGED_DNS_KEY
# Ok(()) }
```

See the repository README and https://developers.hitechcloud.vn/sdk.
