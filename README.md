
# LiteLLM Minikube Deployment

This repository supports two deployment modes:

- Single gateway mode (recommended for enterprise feature research)
- Modular mode (LLM, Vision, Audio, Image-Gen, Embeddings split by service)

## Quick Start

### Single Gateway (recommended)

```bash
bash deploy-single.sh
```

After deploy, the script prints the correct node IP URL, for example:

- `http://<node-ip>:30080/ui/`
- `http://<node-ip>:30080/health`

Default API key:

- `sk-single-gateway-key`

Default UI credentials configured in LiteLLM YAML environment variables:

- username: `admin`
- password: `notsecure`

Config location:

- `k8s/single/litellm-single-configmap.yaml`

### Modular Gateway

```bash
bash deploy-modular.sh
```

Modular NodePorts:

- LLM: `30100`
- Vision: `30200`
- Audio: `30300`
- Image-Gen: `30400`
- Embeddings: `30500`

## Repository Structure

- `k8s/`: Modular manifests + shared infra
- `k8s/single/`: Single gateway profile + shared Postgres
- `deploy-single.sh`: Single profile deploy helper
- `deploy-modular.sh`: Modular profile deploy helper
- `docs/MODULAR-ARCHITECTURE.md`: Detailed modular design and commands
- `docs/DEPLOYMENT-STATUS.md`: Current operational status and known issues
- `docs/SECURITY.md`: Security hardening guidance

## Configuration Notes

- Single gateway config: `k8s/single/litellm-single-configmap.yaml`
- Local compose config: `config.yaml`
- For Minikube backends, use `host.minikube.internal`
- For Docker Compose backends, use `host.docker.internal`

## Security Notice

This repository contains placeholder credentials for local testing.

Before production:

1. Replace all default keys and passwords.
2. Move sensitive values to Kubernetes Secrets.
3. Follow `docs/SECURITY.md` hardening steps.


