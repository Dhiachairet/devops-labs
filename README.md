# DevOps labs

Hands-on Kubernetes, Helm and Terraform labs from the DevOps course at TEK-UP, all run locally (minikube, kind and Docker Desktop, no cloud account needed).

| Lab | Topic | What it shows |
| --- | --- | --- |
| [lab1-service](lab1-service) | Kubernetes Services | An nginx Deployment with 2 replicas, self-healing, a ClusterIP Service tested from inside the cluster and a NodePort Service on port 30080 |
| [lab2-ingress](lab2-ingress) | Ingress | An echo server in its own namespace behind the NGINX Ingress controller on `echo.lab.local`, with a readiness probe and a diagnostic script |
| [lab3-helm](lab3-helm) | Helm | Repos, install, upgrade, history and rollback of a public chart, values overrides, and a custom chart built from scratch |
| [lab4-configmaps-secrets](lab4-configmaps-secrets) | ConfigMaps and Secrets | A Helm chart that injects configuration three ways: environment variables, a mounted volume and container arguments |
| [lab5-terraform](lab5-terraform) | Terraform | Five steps from a local file to Docker containers, a kind Kubernetes cluster, reusable modules and a shared state backend |

## Tools
`minikube`, `kubectl`, `helm`, `terraform`, `kind`, Docker Desktop. Tested on Windows with Git Bash and PowerShell.

Each lab folder has a README with the commands to run it and what to expect.
