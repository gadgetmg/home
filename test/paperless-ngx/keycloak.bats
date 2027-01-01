#!/usr/bin/env bats
# bats file_tags=paperless-ngx

bats_load_library common

DETIK_CLIENT_NAMESPACE=paperless-ngx

# bats test_tags=integration
@test "verify paperless-ngx keycloak client resolves" {
  verify "there is 1 client named 'paperless-ngx'"
  try "at most 60 times every 5s to get client named 'paperless-ngx'" \
    "and verify that '.status.conditions[?(@.type==\"Synced\")].status' is 'True'"
  try "at most 60 times every 5s to get client named 'paperless-ngx'" \
    "and verify that '.status.conditions[?(@.type==\"Ready\")].status' is 'True'"
  verify "there is 1 secret named 'keycloak-client-paperless-ngx'"
}

# bats test_tags=integration
@test "verify policy generates paperless-ngx social account providers config" {
  try "at most 60 times every 5s to get secret named 'paperless-ngx-socialaccount-providers'" \
    "and verify that '.metadata.labels.app\.kubernetes\.io/managed-by' is 'kyverno'"
}
