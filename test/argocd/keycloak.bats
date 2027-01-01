#!/usr/bin/env bats
# bats file_tags=argocd

bats_load_library common

DETIK_CLIENT_NAMESPACE=argocd

# bats test_tags=unit
@test "verify argocd keycloak client exists" {
  verify "there is 1 client named 'argocd'"
}

# bats test_tags=integration
@test "verify argocd keycloak client resolves" {
  try "at most 60 times every 5s to get client named 'argocd'" \
    "and verify that '.status.conditions[?(@.type==\"Synced\")].status' is 'True'"
  try "at most 60 times every 5s to get client named 'argocd'" \
    "and verify that '.status.conditions[?(@.type==\"Ready\")].status' is 'True'"
  verify "there is 1 secret named 'keycloak-client-argocd'"
}
