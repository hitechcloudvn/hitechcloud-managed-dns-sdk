# frozen_string_literal: true

# Credentials come from HITECHCLOUD_MANAGED_DNS_KEY.
# Run: ruby -Ilib examples/basic.rb

require "hitechcloud/managed_dns"

client = HiTechCloudManagedDns::Client.new
begin
  puts client.zones.list_zones.inspect
rescue HiTechCloudManagedDns::Error => e
  warn "#{e.class}: #{e.message}"
end
