####################################################################
# 1. Bloc « terraform » : configuration MÉTA (pas d'infra ici)
####################################################################
terraform {
  # Le backend DÉCIDE où sera stocké le fichier d'état
  backend "local" {
    path = "../shared-state/terraform.tfstate"
    # Chemin relatif au dossier qui contient ce .tf
  }
}

####################################################################
# 2. Provider « random » : génère des noms aléatoires
#    (sans cloud, zero dépendance)
####################################################################
provider "random" {}

####################################################################
# 3. Resource : un « pet » = nom aléatoire style « valid-puma »
####################################################################
resource "random_pet" "demo" {
  length    = 2      # 2 mots anglais
  separator = "-"    # valid-puma, hot-dog, …
}
