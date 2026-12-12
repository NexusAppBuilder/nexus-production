// Command seed inserts deterministic fixtures for local, test, and staging
// databases. Phase 1 only guards the safety rails; the fixture set lands with
// the identity schema (Phase 2).
package main

import (
	"flag"
	"fmt"
	"os"
)

func main() {
	profile := flag.String("profile", "local", "fixture profile: local|test|staging")
	reset := flag.Bool("reset", false, "truncate app schemas before seeding (never allowed in production)")
	flag.Parse()

	switch *profile {
	case "local", "test", "staging":
	default:
		fmt.Fprintf(os.Stderr, "seed: unknown profile %q (want local|test|staging)\n", *profile)
		os.Exit(2)
	}

	if *reset && os.Getenv("NEXUS_ENV") == "production" {
		fmt.Fprintln(os.Stderr, "seed: refusing --reset with NEXUS_ENV=production")
		os.Exit(1)
	}

	fmt.Printf("seed: profile=%s reset=%t — fixtures arrive with the identity schema (Phase 2)\n", *profile, *reset)
}
