module "home" {
  source   = "./modules/static-web"
  filename = "index"
  title    = "Bienvenue dans le module"
}

# Ajout (optionnel) : remonte l'output du module pour l'afficher après apply
output "page_path" {
  value = module.home.filepath
}
