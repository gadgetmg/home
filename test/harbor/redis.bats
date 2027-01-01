#!/usr/bin/env bats
# bats file_tags=harbor

bats_load_library common

DETIK_CLIENT_NAMESPACE=harbor

# bats test_tags=integration
@test "verify correct strategy on harbor redis sentinel deployment" {
  try "at most 60 times every 5s to get deployment named 'rfs-harbor'" \
    "and verify that '.metadata.labels.app\.kubernetes\.io/managed-by' is 'redis-operator'"
  try "at most 60 times every 5s to get deployment named 'rfs-harbor'" \
    "and verify that '.spec.strategy.rollingUpdate.maxUnavailable' is '50%'"
}
