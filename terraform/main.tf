tterraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "~> 3.0"
    }
  }
}

provider "docker" {}

resource "docker_image" "progression_img" {
  name = "progression-cli:latest"
  build {
    context = "${path.module}/.."
  }
}

resource "docker_container" "progression_cli" {
  name       = "progression-terraform-cli"
  image      = docker_image.progression_img.image_id
  stdin_open = true
  tty        = true
}