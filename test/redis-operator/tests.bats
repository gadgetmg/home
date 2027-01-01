#!/usr/bin/env bats
# bats file_tags=redis-operator

bats_load_library common

setup() { setup_temp_namespace; }
teardown() { teardown_temp_namespace; }

# bats test_tags=unit
@test "verify a RedisFailover resource creates a replication StatefulSet and sentinel Deployment" {
  create $BATS_TEST_DIRNAME/resources/secret.yaml
  create $BATS_TEST_DIRNAME/resources/redisfailover.yaml
  verify "there is 1 redisfailover named 'test-redis'"
  try "at most 24 times every 5s" \
    "to get statefulset named 'rfr-test-redis'" \
    "and verify that '.status.readyReplicas' is '3'"
  try "at most 24 times every 5s" \
    "to get deployment named 'rfs-test-redis'" \
    "and verify that '.status.readyReplicas' is '3'"
}
