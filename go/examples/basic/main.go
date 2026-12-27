// Example: credentials come from HITECHCLOUD_MANAGED_DNS_KEY.
package main

import (
	"context"
	"fmt"
	"log"

	manageddns "github.com/hitechcloudvn/hitechcloud-managed-dns-sdk/go"
)

func main() {
	client, err := manageddns.NewClient(manageddns.Options{})
	if err != nil {
		log.Fatal(err)
	}
	result, err := client.Zones.ListZones(context.Background())
	if err != nil {
		log.Fatal(err)
	}
	fmt.Println(result)
}
