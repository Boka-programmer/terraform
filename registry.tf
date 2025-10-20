
resource "google_artifact_registry_repository" "images" {
    cleanup_policy_dry_run = true

    format                 = "DOCKER"
    labels                 = {}
    location               = "europe-west3"
    mode                   = "STANDARD_REPOSITORY"
    project                = "chat-app-b9acb"
    repository_id          = "images"


    docker_config {
        immutable_tags = false
    }
}
