#!/usr/bin/env bats
# bats file_tags=monitoring

bats_load_library common

DETIK_CLIENT_NAMESPACE=monitoring

# bats test_tags=unit
@test "verify grafana keycloak client exists" {
  verify "there is 1 client named 'grafana'"
}

# bats test_tags=integration
@test "verify grafana keycloak client resolves" {
  try "at most 60 times every 5s to get client named 'grafana'" \
    "and verify that '.status.conditions[?(@.type==\"Synced\")].status' is 'True'"
  try "at most 60 times every 5s to get client named 'grafana'" \
    "and verify that '.status.conditions[?(@.type==\"Ready\")].status' is 'True'"
  verify "there is 1 secret named 'keycloak-client-grafana'"
}
