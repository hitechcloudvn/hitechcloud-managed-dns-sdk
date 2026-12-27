// Example: credentials come from HITECHCLOUD_MANAGED_DNS_KEY.
// Run: swift run HiTechCloudManagedDnsExample
import Foundation
import HiTechCloudManagedDns

@main
struct BasicExample {
    static func main() async {
        do {
            let client = try ManagedDns()
            let result = try await client.zones.listZones()
            print(result)
        } catch let error as APIError {
            print("HTTP \(error.status) \(error.code ?? ""): \(error.message)")
        } catch {
            print(error)
        }
    }
}
