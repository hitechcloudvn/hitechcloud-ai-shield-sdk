//! Example: credentials come from `HITECHCLOUD_AI_SHIELD_KEY`.
//! Run with `cargo run --example basic`.

use hitechcloud_ai_shield::{Client, Options};

#[tokio::main(flavor = "current_thread")]
async fn main() -> Result<(), Box<dyn std::error::Error>> {
    let client = Client::new(Options::default())?;
    let result = client.models().list_models().await?;
    println!("{result}");
    Ok(())
}
