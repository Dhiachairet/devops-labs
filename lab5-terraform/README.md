# Lab 5: Terraform without a cloud

Five small Terraform projects, each adding one concept. Everything runs locally with Docker Desktop and kind.

| Folder | Concept | Resources |
| --- | --- | --- |
| `01-hello-world` | init / plan / apply / destroy | `local_file` that writes `hello.txt` |
| `02-docker-nginx` | Providers | `docker_image` + `docker_container`: nginx on `http://localhost:8080` |
| `03-kind-k8s` | Kubernetes provider | `kubernetes_deployment` on a kind cluster (reads `~/.kube/config`) |
| `04-modules` | Modules, variables, outputs | `static-web` module called from the root, exposing `page_path` |
| `05-state-backend` | State backends | `random_pet` with a `local` backend that stores state in `../shared-state/` |

## Run any step
```bash
cd terraform-local-tp/01-hello-world
terraform init
terraform plan
terraform apply -auto-approve
terraform destroy -auto-approve
```

Step 3 needs a kind cluster first:
```bash
kind create cluster --name tf-lab
kubectl cluster-info --context kind-tf-lab
# ... terraform apply, then:
kind delete cluster --name tf-lab
```

## What you see
- `plan` lists exactly what will change before `apply` touches anything
- Step 2's container shows up in `docker ps` and serves nginx on port 8080
- Step 5 writes its state outside the project folder, the way a team shares state through a backend

State files (`*.tfstate`) and provider caches (`.terraform/`) are not committed; the `.terraform.lock.hcl` files are, to pin provider versions.
