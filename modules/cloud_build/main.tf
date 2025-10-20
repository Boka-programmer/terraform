terraform {
  required_providers {
    google = {
      source = "hashicorp/google"
      version = "7.6.0"
    }
  }
}

resource "google_cloudbuild_trigger" "trigger" {
    description        = null
    disabled           = false
    location           = var.location
    name               = var.name
    project            = var.project
    service_account    = var.service_account
    substitutions      = {}
    tags               = []

    approval_config {
        approval_required = false
    }

    build {
        images        = [
            "${var.repository}/${var.name}:1.0.0",
        ]

        options {
            disk_size_gb            = 0
            dynamic_substitutions   = false
            logging                 = "CLOUD_LOGGING_ONLY"
        }

        step {
            allow_exit_codes = []
            allow_failure    = false
            args             = [
                "build",
                "-t",
                "${var.repository}/${var.name}:1.0.0",
                ".",
            ]
            dir              = var.dir
            name             = "gcr.io/cloud-builders/docker"
        }
        step {
            allow_exit_codes = []
            allow_failure    = false
            args             = [
                "push",
                "${var.repository}/${var.name}:1.0.0"
            ]
            name             = "gcr.io/cloud-builders/docker"
        }
    }

    github {
        name                            = var.github_repository
        owner                           = "Boka-programmer"

        push {
            invert_regex = false
            tag          = "^${var.name}.*"
        }
    }
}