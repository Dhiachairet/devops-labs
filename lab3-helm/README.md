# Lab 3: Helm

Uses a public chart, then builds a chart from scratch.

| File | Purpose |
| --- | --- |
| `custom-values.yaml` | Overrides for the Bitnami nginx chart: 3 replicas, ClusterIP service, ingress on `nginx.local` |
| `mychart/` | Custom chart: Deployment, Service and a ConfigMap that serves an HTML page |
| `prod-values.yaml` | Production overrides for `mychart`: 5 replicas and `env.name: production` |

## Public chart: install, upgrade, rollback
```bash
helm repo add bitnami https://charts.bitnami.com/bitnami
helm repo update
helm install my-nginx bitnami/nginx --set service.type=ClusterIP
helm upgrade my-nginx bitnami/nginx --set image.tag=1.25
helm history my-nginx
helm rollback my-nginx 1
helm uninstall my-nginx

# Same chart driven by a values file
helm install my-nginx bitnami/nginx -f custom-values.yaml
helm get manifest my-nginx
```

## Custom chart
```bash
helm lint ./mychart
helm install --dry-run --debug my-app ./mychart
helm install my-app ./mychart
kubectl describe configmap my-app-html
helm upgrade my-app ./mychart -f prod-values.yaml   # 5 replicas, production env
helm history my-app
helm rollback my-app 1
```

## What you see
- Each upgrade adds a revision to `helm history`, and `rollback` returns to an earlier one without reinstalling
- `--dry-run --debug` prints the rendered manifests before anything is created
- Upgrading `mychart` with `prod-values.yaml` scales it to 5 pods and changes the rendered environment name
