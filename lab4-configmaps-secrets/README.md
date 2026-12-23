# Lab 4: ConfigMaps and Secrets

A Helm chart (`tp-config/`) that creates a ConfigMap and a Secret, then consumes them three different ways.

| Template | What it does |
| --- | --- |
| `templates/configmap.yaml` | ConfigMap built from `values.yaml` |
| `templates/secret.yaml` | Secret with `username` / `password`, base64-encoded with `b64enc` |
| `templates/deployment-env.yaml` | Injects the values as **environment variables** (`valueFrom.configMapKeyRef` / `secretKeyRef`) |
| `templates/deployment-volume.yaml` | Mounts the ConfigMap as **files** under `/config` |
| `templates/deployment-args.yaml` | Mounts both the Secret (`/secret`) and the ConfigMap (`/config`) and reads them in the **container arguments** (`sh -c` command line) |

## Run
```bash
helm template tp-config ./tp-config --show-only templates/secret.yaml   # preview
helm install tp-config ./tp-config
kubectl logs -l app=env-demo
kubectl logs -l app=volume-demo
kubectl exec deploy/tp-config-volume -- ls /config
kubectl logs -l app=args-demo
```

## Reading the Secret back
```bash
kubectl get secret tp-config-secret -o yaml
kubectl get secret tp-config-secret -o jsonpath='{.data.username}' | base64 --decode
```

## Notes
- Base64 is an encoding, not encryption: anyone who can read the Secret can decode it.
- `values.yaml` uses a demo password (`supersecret`) so the lab runs out of the box. In a real chart the value would come from `--set`, a sealed secret or an external secrets manager, never from a committed file.

## Cleanup
```bash
helm uninstall tp-config
```
