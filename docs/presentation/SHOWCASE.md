<p align="center"><img src="images/banner-en.png" alt="HiTechCloud AI Shield SDK"></p>

# HiTechCloud AI Shield SDK: showcase

**English** · [Tiếng Việt](SHOWCASE.vi.md) · [Back to README](../../README.md)

Mask personal data before a prompt reaches your model provider, from 11 languages.

Download: [PowerPoint](hitechcloud-ai-shield-sdk-en.pptx) · [PDF](hitechcloud-ai-shield-sdk-en.pdf)

## Keep names out of the prompt

| Before | With this project |
| --- | --- |
| Customer names and phone numbers go to the model provider as typed | They are masked before the request leaves AI Shield |
| Each team writes its own regular expressions to clean text | One proxy masks and restores, your code keeps the OpenAI format |
| Request code is copied from a wiki page and slowly diverges | A tested client per language, all generated from the same manifest |
| A 429 answer stops the whole script | The client waits for Retry-After and tries again, up to 3 times |

## What passes through the shield

<img src="images/features-en.png" alt="Masking and restoring; Chat completions; Embeddings; Content is not stored; Server and mobile languages; Careful retries">

## The path of one prompt

<img src="images/flow-en.png" alt="Your app sends text → Shield masks it → Provider answers → Answer is restored">

## Inside this repository

| Part | What it does |
| --- | --- |
| 11 language folders | Client source, README, example and unit tests for each language |
| sdk-manifest.json | The API description that all clients are generated from: 3 endpoints |
| Endpoint groups: 3 | chat, embeddings, models |
| hitechcloud-ai-shield-laravel | Separate Laravel package built on the PHP client |
| GitHub releases | Built packages, checksums and the changelog of each version |

## Set up and make the first call

1. Create an API key at ai-shield.hitechcloud.vn
2. Install the package for your language, see the Install table
3. Set the environment variables shown below
4. Run the example in the examples folder of your language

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

## Know this first

- **One key, one provider.** Each key is bound to a single upstream provider, chosen when the key is created
- **Default limits.** 60 requests per minute, 50,000 per month and request bodies up to 2 MB
- **Not on every registry yet.** PHP and Rust are on public registries; npm, PyPI, Maven, NuGet, RubyGems and pub.dev install from the release

## Deck preview

[<img src="images/deck-en.png" alt="Deck preview">](hitechcloud-ai-shield-sdk-en.pdf)
