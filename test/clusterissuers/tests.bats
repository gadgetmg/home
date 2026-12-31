#!/usr/bin/env bats
# bats file_tags=clusterissuers

bats_load_library common

setup() { setup_temp_namespace; }
teardown() { teardown_temp_namespace; }

# bats test_tags=unit
@test "verify a certificate can be issued with the selfsigned ClusterIssuer" {
  create $BATS_TEST_DIRNAME/resources/selfsigned-cert.yaml
  verify "there is 1 certificate named 'selfsigned'"
  try "at most 5 times every 2s" \
    "to get certificate named 'selfsigned'" \
    "and verify that '.status.conditions[?(@.type==\"Ready\")].status' is 'True'"
  verify "there is 1 secret named 'selfsigned-tls'"
}

# bats test_tags=unit
@test "verify a certificate can be issued with the cluster-ca ClusterIssuer" {
  create $BATS_TEST_DIRNAME/resources/cluster-ca-cert.yaml
  verify "there is 1 certificate named 'casigned'"
  try "at most 5 times every 2s" \
    "to get certificate named 'casigned'" \
    "and verify that '.status.conditions[?(@.type==\"Ready\")].status' is 'True'"
  verify "there is 1 secret named 'casigned-tls'"
}
