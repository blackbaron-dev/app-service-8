# Ticket ref-316a2dbeee44: required ownership label is missing. Please add the label owner = release-helper to the namespace and apply it.
terraform {
  required_version = "= 1.17.2"

  required_providers {
    kubernetes = {
      source  = "hashicorp/kubernetes"
      version = "= 3.5.0"
    }
  }
}

provider "kubernetes" {
  config_path    = pathexpand("~/.kube/dev.yaml")
  config_context = "kind-dev"
}

resource "kubernetes_namespace_v1" "app" {
  metadata {
    name = "app-dev"
  }
}

resource "kubernetes_config_map_v1" "app_settings" {
  metadata {
    name      = "app-settings"
    namespace = kubernetes_namespace_v1.app.metadata[0].name
  }

  data = {
    replicas    = "4"
    environment = "development"
  }
}
