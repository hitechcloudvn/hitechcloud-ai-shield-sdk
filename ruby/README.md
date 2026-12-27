# hitechcloud-ai-shield (Ruby)

Official Ruby SDK for HiTechCloud AI Shield. Ruby 3.0+, standard library only.

```ruby
# Gemfile
gem "hitechcloud-ai-shield", git: "https://github.com/hitechcloudvn/hitechcloud-ai-shield-sdk", glob: "ruby/*.gemspec"
```

```ruby
require "hitechcloud/ai_shield"

client = HiTechCloudAiShield::Client.new # reads HITECHCLOUD_AI_SHIELD_URL, HITECHCLOUD_AI_SHIELD_KEY
```

Errors inherit from `HiTechCloudAiShield::Error` (`APIError` subclasses carry `status`, `code`, `body`, `retry_after`).
See the repository README and https://developers.hitechcloud.vn/sdk.
