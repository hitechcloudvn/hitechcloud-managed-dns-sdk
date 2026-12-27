# hitechcloud-managed-dns (Ruby)

Official Ruby SDK for HiTechCloud Managed DNS. Ruby 3.0+, standard library only.

```ruby
# Gemfile
gem "hitechcloud-managed-dns", git: "https://github.com/hitechcloudvn/hitechcloud-managed-dns-sdk", glob: "ruby/*.gemspec"
```

```ruby
require "hitechcloud/managed_dns"

client = HiTechCloudManagedDns::Client.new # reads HITECHCLOUD_MANAGED_DNS_URL, HITECHCLOUD_MANAGED_DNS_KEY
```

Errors inherit from `HiTechCloudManagedDns::Error` (`APIError` subclasses carry `status`, `code`, `body`, `retry_after`).
See the repository README and https://developers.hitechcloud.vn/sdk.
