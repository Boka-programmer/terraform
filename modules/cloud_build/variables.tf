variable "name" {
    description = "The name of the Cloud Build trigger"
    type        = string
}

variable "location" {
    description = "The location of the Cloud Build trigger"
    type        = string
    default     = "europe-west10"
}

variable "project" {
    description = "The GCP project ID"
    type        = string
    default     = "chat-app-b9acb"
}

variable "service_account" {
    description = "The service account email to use for the Cloud Build trigger"
    type        = string
    default     = "projects/chat-app-b9acb/serviceAccounts/chat-app-b9acb@appspot.gserviceaccount.com"
}

variable "repository" {
    description = "The Artifact Registry repository name"
    type        = string
    default     = "europe-west3-docker.pkg.dev/chat-app-b9acb/images"
}

variable "github_repository" {
    description = "The GitHub repository name"
    type        = string
    default     = "microservices-demo"
}

variable "dir" {
  type = string
}