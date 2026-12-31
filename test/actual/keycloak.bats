#!/usr/bin/env bats
# bats file_tags=actual

bats_load_library common

DETIK_CLIENT_NAMESPACE=actual

# bats test_tags=unit
@test "verify actual keycloak client exists" {
  verify "there is 1 client named 'actual'"
}

# bats test_tags=integration
@test "verify actual keycloak client resolves" {
  try "at most 60 times every 5s to get client named 'actual'" \
    "and verify that '.status.conditions[?(@.type==\"Synced\")].status' is 'True'"
  try "at most 60 times every 5s to get client named 'actual'" \
    "and verify that '.status.conditions[?(@.type==\"Ready\")].status' is 'True'"
  verify "there is 1 secret named 'keycloak-client-actual'"
}
