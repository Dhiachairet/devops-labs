# Block « terraform » : métadonnés du projet
terraform {
  required_version = ">= 1.5"
  required_providers {
    local = {
      source  = "hashicorp/local"   # emplacement du plugin
      version = "~> 2.5"            # ~> = « compatible 2.x »
    }
  }
}

# « resource » : un objet géré par Terraform
resource "local_file" "hello" {
  filename = "${path.module}/hello.txt"  # path.module = dossier du .tf
  content  = "Bonjour depuis Terraform !"
}
