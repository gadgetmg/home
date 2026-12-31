#!/usr/bin/env bats
# bats file_tags=external-secrets

bats_load_library common

setup() { setup_temp_namespace; }
teardown() { teardown_temp_namespace; }

# bats test_tags=unit
@test "verify an externalsecret can be created from a generator" {
  create $BATS_TEST_DIRNAME/resources/password-generator.yaml
  verify "there is 1 password named 'test'"
  create $BATS_TEST_DIRNAME/resources/external-secret.yaml
  verify "there is 1 externalsecret named 'test'"
  try "at most 5 times every 2s" \
    "to get externalsecret named 'test'" \
    "and verify that '.status.conditions[?(@.type==\"Ready\")].status' is 'True'"
  verify "there is 1 secret named 'test'"
}
