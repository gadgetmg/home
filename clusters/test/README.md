# Test

## Important differences from production

- Piraeus Operator / LINSTOR is not deployed in test, due to it running in
  containers. Instead, Rancher's local-path-provisioner is used and the normal
  storage classes point to it.
