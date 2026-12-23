# Lab 2: Ingress with NGINX

Routes `http://echo.lab.local` to an echo server through the NGINX Ingress controller.

| File | Resource |
| --- | --- |
| `tp-ingress/01-namespace.yaml` | `tp-ingress` namespace |
| `tp-ingress/02-deployment.yaml` | `echo-server` Deployment (`registry.k8s.io/echoserver:1.10`, port 8080) with a readiness probe on `/healthz` |
| `tp-ingress/03-service.yaml` | `echo-svc` Service on port 80 |
| `tp-ingress/04-ingress.yaml` | `echo-ingress` routing host `echo.lab.local` to the service |
| `tp-ingress/05-check.sh` | Diagnostic script: namespace, pods, service, ingress and address in one run |

## Run
```bash
minikube start
minikube addons enable ingress
cd tp-ingress
kubectl apply -f 01-namespace.yaml -f 02-deployment.yaml -f 03-service.yaml -f 04-ingress.yaml
minikube tunnel            # in a second terminal, keep it open
```
Map the host name to the tunnel (on Windows, edit `C:\Windows\System32\drivers\etc\hosts` as administrator):
```
127.0.0.1 echo.lab.local
```
Then:
```bash
bash 05-check.sh
curl http://echo.lab.local
kubectl -n tp-ingress logs -l app=echo-server --tail=5
```

## What you see
- The echo server answers with the request details (host, headers, client address)
- The readiness probe keeps traffic away from pods that aren't ready: scale to 0 replicas and the ingress returns 503, scale back to 2 and it answers again
```bash
kubectl -n tp-ingress scale deployment echo-server --replicas=0
kubectl -n tp-ingress scale deployment echo-server --replicas=2
```

## Cleanup
```bash
kubectl delete namespace tp-ingress
```
