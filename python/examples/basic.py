"""Example: credentials come from HITECHCLOUD_MANAGED_DNS_KEY."""

from hitechcloud_managed_dns import ApiError, ManagedDns


def main() -> None:
    client = ManagedDns()
    try:
        print(client.zones.list_zones())
    except ApiError as exc:
        print(f"HTTP {exc.status} {exc.code or ''}: {exc.message}")


if __name__ == "__main__":
    main()
