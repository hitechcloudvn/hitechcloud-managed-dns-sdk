// Example: credentials come from HITECHCLOUD_MANAGED_DNS_KEY.
// Run from your own project with the dependency vn.hitechcloud:hitechcloud-managed-dns-kotlin:0.2.0.
package vn.hitechcloud.kotlin.manageddns.examples

import kotlinx.coroutines.runBlocking
import vn.hitechcloud.kotlin.manageddns.ApiException
import vn.hitechcloud.kotlin.manageddns.ManagedDns

object BasicExample {
    @JvmStatic
    fun main(args: Array<String>): Unit = runBlocking {
        val client = ManagedDns()
        try {
            val result = client.zones.listZones()
            println(result)
        } catch (e: ApiException) {
            System.err.println("HTTP ${e.status} ${e.code ?: ""}: ${e.message}")
        }
    }
}
