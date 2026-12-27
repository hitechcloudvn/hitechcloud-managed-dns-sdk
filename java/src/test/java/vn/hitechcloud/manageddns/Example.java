// Example (not a test): credentials come from HITECHCLOUD_MANAGED_DNS_KEY.
package vn.hitechcloud.manageddns;

final class Example {
    private Example() {}

    public static void main(String[] args) {
        ManagedDnsClient client = ManagedDnsClient.fromEnvironment();
        try {
            System.out.println(client.zones().listZones());
        } catch (ApiException e) {
            System.err.println("HTTP " + e.getStatus() + " " + e.getCode() + ": " + e.getMessage());
        }
    }
}
