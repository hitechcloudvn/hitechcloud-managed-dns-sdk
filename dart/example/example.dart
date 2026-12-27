// Example: credentials come from HITECHCLOUD_MANAGED_DNS_KEY.
// Run: dart run example/example.dart
import 'package:hitechcloud_managed_dns/hitechcloud_managed_dns.dart';

Future<void> main() async {
  final client = ManagedDns();
  try {
    final result = await client.zones.listZones();
    print(result);
  } on ApiException catch (e) {
    print('HTTP ${e.status} ${e.code ?? ''}: ${e.message}');
  } finally {
    client.close();
  }
}
