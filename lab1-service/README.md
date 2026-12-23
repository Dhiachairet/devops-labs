# Lab 1: Deployment and Services (ClusterIP, NodePort)

Deploys nginx on minikube and exposes it two ways.

| File | Resource |
| --- | --- |
| `nginx-deployment.yaml` | Deployment with 2 nginx replicas |
| `nginx-clusterip.yaml` | ClusterIP Service: reachable only inside the cluster |
| `nginx-nodeport.yaml` | NodePort Service on port 30080: reachable from outside the cluster |

## Run
```bash
minikube start
kubectl apply -f nginx-deployment.yaml
kubectl get pods -o wide

# Self-healing: delete a pod and watch the ReplicaSet recreate it
kubectl delete pod <pod-name>
kubectl get pods

# ClusterIP: works from a pod inside the cluster, not from the host
kubectl apply -f nginx-clusterip.yaml
kubectl get endpoints nginx-clusterip
kubectl run test-pod --rm -it --image=busybox --restart=Never -- wget -qO- http://nginx-clusterip

# NodePort: open it from the host
kubectl apply -f nginx-nodeport.yaml
minikube service nginx-nodeport
```

## What you see
- 2 pods running; a deleted pod is replaced within seconds
- The ClusterIP endpoints list the pod IPs, and the busybox pod gets the nginx welcome page
- `minikube service` opens the nginx page in the browser through the NodePort (on Windows with the Docker driver it creates a tunnel, because the node IP isn't reachable directly)

## Cleanup
```bash
kubectl delete -f .
```
