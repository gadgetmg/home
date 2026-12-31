#!/usr/bin/env bats
# bats file_tags=mariadb-operator

bats_load_library common

setup() { setup_temp_namespace; }
teardown() { teardown_temp_namespace; }

# bats test_tags=unit
@test "verify a mariadb cluster can be created" {
  create $BATS_TEST_DIRNAME/resources/mariadb-cluster.yaml
  verify "there is 1 mariadb named 'test'"
  try "at most 60 times every 5s" \
    "to get mariadb named 'test'" \
    "and verify that '.status.conditions[?(@.type==\"Ready\")].status' is 'True'"
}
