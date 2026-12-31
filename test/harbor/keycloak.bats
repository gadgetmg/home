#!/usr/bin/env bats
# bats file_tags=harbor

bats_load_library common

DETIK_CLIENT_NAMESPACE=harbor

# bats test_tags=unit
@test "verify harbor keycloak client exists" {
  verify "there is 1 client named 'harbor'"
}

# bats test_tags=integration
@test "verify harbor keycloak client resolves" {
  try "at most 60 times every 5s to get client named 'harbor'" \
    "and verify that '.status.conditions[?(@.type==\"Synced\")].status' is 'True'"
  try "at most 60 times every 5s to get client named 'harbor'" \
    "and verify that '.status.conditions[?(@.type==\"Ready\")].status' is 'True'"
  verify "there is 1 secret named 'keycloak-client-harbor'"
}

# bats test_tags=integration
@test "verify policy generates harbor config override" {
  try "at most 60 times every 5s to get secret named 'harbor-config-override'" \
    "and verify that '.metadata.labels.app\.kubernetes\.io/managed-by' is 'kyverno'"
}
