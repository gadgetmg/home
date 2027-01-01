#!/usr/bin/env bats
# bats file_tags=trust-manager

bats_load_library common

setup() { setup_temp_namespace; }
teardown() {
  teardown_temp_namespace
  delete $BATS_TEST_DIRNAME/resources/bundle.yaml
}

# bats test_tags=unit
@test "verify a bundle creates a configmap with the CA certificate" {
  env $DETIK_CLIENT_NAME create -f $BATS_TEST_DIRNAME/resources/test-ca-secret.yaml
  create $BATS_TEST_DIRNAME/resources/test-ca.yaml
  create $BATS_TEST_DIRNAME/resources/bundle.yaml
  kubectl label namespace $DETIK_CLIENT_NAMESPACE tests/name=trust-manager
  verify "there is 1 bundle named 'test'"
  try "at most 60 times every 5s" \
    "to get bundle named 'test'" \
    "and verify that '.status.conditions[?(@.type==\"Synced\")].status' is 'True'"
  verify "there is 1 configmap named 'test'"
}
