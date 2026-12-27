# HiTechCloud Managed DNS — Java SDK

Maven coordinates: `vn.hitechcloud:hitechcloud-managed-dns:0.1.0` (Java 17+).

```java
ManagedDnsClient client = ClientOptions.builder()
    .apiKey(System.getenv("HITECHCLOUD_MANAGED_DNS_KEY"))
    .build();
```

Build and test: `mvn -B test`. See the repository [README](../README.md) for the full guide.
