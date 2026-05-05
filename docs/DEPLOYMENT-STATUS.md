
# Deployment Status

## Current State

- Single profile is available and stable:
  - `k8s/single/*`
  - `deploy-single.sh`
- Modular profile is available:
  - `k8s/*` module manifests
  - `deploy-modular.sh`

## Recent Fixes

1. Image-Gen crash loop fixed
- Cause: malformed YAML in `k8s/litellm-image-gen-configmap.yaml`
- Fix: corrected `database_url` and `disable_auth_on_health_route` formatting

2. Single gateway stability fixed
- Cause: OOMKilled and overlapping replica sets during rollout
- Fix: `Recreate` strategy + memory limit increase in `k8s/single/litellm-single-deployment.yaml`

3. Single deploy endpoint output fixed
- `deploy-single.sh` now prints the detected Minikube node IP URL instead of hardcoding localhost

## Known Operational Notes

- In this environment, NodePort is reachable on node internal IP.
- `/health` may return `401` when auth is enabled; this still confirms service reachability.
- UI route redirects from `/ui` to `/ui/`.

## Verification Commands

```bash
minikube kubectl -- get pods
minikube kubectl -- get services
```

Single profile:

```bash
bash deploy-single.sh
```

Modular profile:

```bash
bash deploy-modular.sh
```
