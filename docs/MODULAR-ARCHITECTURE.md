# LiteLLM Modular Gateway Architecture

## Overview

The modular profile deploys independent LiteLLM gateways per capability while sharing Postgres and Prometheus.

Modules:

- LLM (`30100`)
- Vision (`30200`)
- Audio (`30300`)
- Image Generation (`30400`)
- Embeddings (`30500`)

Shared services:

- Postgres (`5432`)
- Prometheus (`30550` NodePort)

## Deploy

```bash
bash deploy-modular.sh
```

Equivalent command:

```bash
minikube kubectl -- apply -k k8s/
```

## Verify

```bash
minikube kubectl -- get pods
minikube kubectl -- get services
```

Health checks:

```bash
curl http://127.0.0.1:30100/health
curl http://127.0.0.1:30200/health
curl http://127.0.0.1:30300/health
curl http://127.0.0.1:30400/health
curl http://127.0.0.1:30500/health
```

## Configuration

Per-module config files:

- `k8s/litellm-llm-configmap.yaml`
- `k8s/litellm-vision-configmap.yaml`
- `k8s/litellm-audio-configmap.yaml`
- `k8s/litellm-image-gen-configmap.yaml`
- `k8s/litellm-embeddings-configmap.yaml`

Each module supports separate model lists, backend endpoints, and master keys.

Default backend pattern in this repo uses host-based providers via `host.minikube.internal`.

## Scale

```bash
minikube kubectl -- scale deploy/litellm-llm-gateway --replicas=4
minikube kubectl -- scale deploy/litellm-vision-gateway --replicas=2
```

## Troubleshooting

```bash
minikube kubectl -- logs -l module=llm --tail=100
minikube kubectl -- rollout restart deploy/litellm-llm-gateway
```

For cluster-level networking and known issues, see `docs/DEPLOYMENT-STATUS.md`.
