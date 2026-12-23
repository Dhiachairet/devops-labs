terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "~> 3.0"
    }
  }
}

# Correction Windows : le document utilise provider "docker" {} (socket Unix Linux).
# Sous Windows, Docker Desktop écoute sur un "named pipe".
provider "docker" {
  host = "npipe:////./pipe/docker_engine"
}

resource "docker_image" "nginx" {
  name = "nginx:latest"   # image à télécharger
}

resource "docker_container" "nginx" {
  image = docker_image.nginx.image_id   # référence l'image ci-dessus
  name  = "nginx-terraform"
  ports {
    internal = 80
    external = 8080
  }
}
