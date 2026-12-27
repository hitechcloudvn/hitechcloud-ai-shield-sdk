# frozen_string_literal: true

# Credentials come from HITECHCLOUD_AI_SHIELD_KEY.
# Run: ruby -Ilib examples/basic.rb

require "hitechcloud/ai_shield"

client = HiTechCloudAiShield::Client.new
begin
  puts client.models.list_models.inspect
rescue HiTechCloudAiShield::Error => e
  warn "#{e.class}: #{e.message}"
end
