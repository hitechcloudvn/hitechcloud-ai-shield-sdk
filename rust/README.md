# hitechcloud-ai-shield (Rust)

Official Rust SDK for HiTechCloud AI Shield. Async (Tokio + reqwest with rustls); enable the `blocking` feature for `BlockingClient`.

```toml
[dependencies]
hitechcloud-ai-shield = { git = "https://github.com/hitechcloudvn/hitechcloud-ai-shield-sdk" }
tokio = { version = "1", features = ["macros", "rt-multi-thread"] }
```

```rust
use hitechcloud_ai_shield::{Client, Options};

# async fn run() -> Result<(), hitechcloud_ai_shield::Error> {
let client = Client::new(Options::default())?; // reads HITECHCLOUD_AI_SHIELD_URL, HITECHCLOUD_AI_SHIELD_KEY
# Ok(()) }
```

See the repository README and https://developers.hitechcloud.vn/sdk.
