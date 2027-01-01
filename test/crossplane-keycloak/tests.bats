#!/usr/bin/env bats
# bats file_tags=crossplane-keycloak

bats_load_library common

# bats test_tags=unit
@test "verify configured keycloak provider is healthy" {
  try "at most 20 times every 5s" \
    "to get providers named 'provider-keycloak'" \
    "and verify that '.status.conditions[?(@.type==\"Healthy\")].status' is 'True'"
}
