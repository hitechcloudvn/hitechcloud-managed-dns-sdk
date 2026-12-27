//! Example: credentials come from `HITECHCLOUD_MANAGED_DNS_KEY`.
//! Run with `cargo run --example basic`.

use hitechcloud_managed_dns::{Client, Options};

#[tokio::main(flavor = "current_thread")]
async fn main() -> Result<(), Box<dyn std::error::Error>> {
    let client = Client::new(Options::default())?;
    let result = client.zones().list_zones().await?;
    println!("{result}");
    Ok(())
}
