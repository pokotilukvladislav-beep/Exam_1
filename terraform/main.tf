terraform {
  backend "gcs" {}

  required_providers {
    google = {
      source  = "hashicorp/google"
      version = "~> 6.0"
    }
  }
}

provider "google" {
  project = var.project_id
  region  = var.region
}

variable "project_id" {
  type        = string
  description = "ID вашого проєкту в Google Cloud (наприклад, my-exam-project-123456)"
}

variable "region" {
  type    = string
  default = "europe-central2" # Варшава
}

variable "docker_image" {
  type        = string
  description = "Назва образу на Docker Hub (наприклад, username/progression-app:latest)"
}

# Проксі-репозиторій Artifact Registry для завантаження образів із Docker Hub
resource "google_artifact_registry_repository" "dockerhub_proxy" {
  location      = var.region
  repository_id = "dockerhub-proxy"
  description   = "Docker Hub remote repository for Cloud Run"
  format        = "DOCKER"
  mode          = "REMOTE_REPOSITORY"

  remote_repository_config {
    description = "Docker Hub"
    docker_repository {
      public_repository = "DOCKER_HUB"
    }
  }
}

# Сервіс Google Cloud Run
resource "google_cloud_run_v2_service" "app_service" {
  name                = "progression-app"
  location            = var.region
  ingress             = "INGRESS_TRAFFIC_ALL"
  deletion_protection = false # Дозволяє видалити сервіс командою terraform destroy

  template {
    containers {
      image = "${var.region}-docker.pkg.dev/${var.project_id}/${google_artifact_registry_repository.dockerhub_proxy.repository_id}/${var.docker_image}"

      ports {
        container_port = 8000
      }
    }
  }
}

# Дозвіл на публічний доступ до вебзастосунку без IAM-автентифікації
resource "google_cloud_run_v2_service_iam_member" "public_access" {
  project  = google_cloud_run_v2_service.app_service.project
  location = google_cloud_run_v2_service.app_service.location
  name     = google_cloud_run_v2_service.app_service.name
  role     = "roles/run.invoker"
  member   = "allUsers"
}

output "app_url" {
  description = "Публічне HTTPS-посилання для перевірки роботи API"
  value       = "${google_cloud_run_v2_service.app_service.uri}/sum?n=3"
}