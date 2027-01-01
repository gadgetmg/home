#!/usr/bin/env bash

bats_load_library bats-detik/detik.bash

: "${DETIK_CLIENT_NAME:=kubectl}"

setup_temp_namespace() {
  DETIK_CLIENT_NAMESPACE="test-$RANDOM"
  eval $DETIK_CLIENT_NAME create namespace $DETIK_CLIENT_NAMESPACE
}

teardown_temp_namespace() {
  eval $DETIK_CLIENT_NAME delete namespace $DETIK_CLIENT_NAMESPACE
}

create() {
  for i in {1..10}; do
    eval $DETIK_CLIENT_NAME create -n $DETIK_CLIENT_NAMESPACE -f $1 && break
    sleep 30
  done
}

delete() {
  eval $DETIK_CLIENT_NAME delete -n $DETIK_CLIENT_NAMESPACE -f $1
}
