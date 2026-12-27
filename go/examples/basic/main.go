// Example: credentials come from HITECHCLOUD_AI_SHIELD_KEY.
package main

import (
	"context"
	"fmt"
	"log"

	aishield "github.com/hitechcloudvn/hitechcloud-ai-shield-sdk/go"
)

func main() {
	client, err := aishield.NewClient(aishield.Options{})
	if err != nil {
		log.Fatal(err)
	}
	result, err := client.Models.ListModels(context.Background())
	if err != nil {
		log.Fatal(err)
	}
	fmt.Println(result)
}
