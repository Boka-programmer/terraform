# google_container_cluster.cluster:
resource "google_container_cluster" "cluster" {
    datapath_provider                        = "ADVANCED_DATAPATH"
    deletion_protection                      = true
    description                              = null
    disable_l4_lb_firewall_reconciliation    = false
    enable_autopilot                         = true
    enable_cilium_clusterwide_network_policy = false
    enable_fqdn_network_policy               = false
    enable_kubernetes_alpha                  = false
    enable_l4_ilb_subsetting                 = false
    enable_legacy_abac                       = false
    enable_multi_networking                  = false
    enable_tpu                               = false
    in_transit_encryption_config             = "IN_TRANSIT_ENCRYPTION_DISABLED"
    initial_node_count                       = 0
    location                                 = "europe-west1"
    logging_service                          = "logging.googleapis.com/kubernetes"
    monitoring_service                       = "monitoring.googleapis.com/kubernetes"
    name                                     = "autopilot-cluster-1"
    network                                  = "projects/chat-app-b9acb/global/networks/default"
    networking_mode                          = "VPC_NATIVE"
    node_locations                           = [
        "europe-west1-b",
        "europe-west1-c",
        "europe-west1-d",
    ]
    node_version                             = "1.33.4-gke.1172000"
    private_ipv6_google_access               = null
    project                                  = "chat-app-b9acb"
    resource_labels                          = {}
    subnetwork                               = "projects/chat-app-b9acb/regions/europe-west1/subnetworks/default"
    tpu_ipv4_cidr_block                      = null

    anonymous_authentication_config {
        mode = "ENABLED"
    }

    control_plane_endpoints_config {
        dns_endpoint_config {
            allow_external_traffic = false
            endpoint               = "gke-c3e962c55bab4b2cbddd4e987054654af484-14789256485.europe-west1.gke.goog"
        }
        ip_endpoints_config {
            enabled = true
        }
    }

    database_encryption {
        key_name = null
        state    = "DECRYPTED"
    }

    default_snat_status {
        disabled = false
    }

    dns_config {
        additive_vpc_scope_dns_domain = null
        cluster_dns                   = "CLOUD_DNS"
        cluster_dns_domain            = "cluster.local"
        cluster_dns_scope             = "CLUSTER_SCOPE"
    }

    gateway_api_config {
        channel = "CHANNEL_STANDARD"
    }

    logging_config {
        enable_components = [
            "SYSTEM_COMPONENTS",
            "WORKLOADS",
        ]
    }

    monitoring_config {
        enable_components = [
            "SYSTEM_COMPONENTS",
            "STORAGE",
            "POD",
            "DEPLOYMENT",
            "STATEFULSET",
            "DAEMONSET",
            "HPA",
            "JOBSET",
            "CADVISOR",
            "KUBELET",
            "DCGM",
        ]

        advanced_datapath_observability_config {
            enable_metrics = true
            enable_relay   = false
        }

        managed_prometheus {
            enabled = true
        }
    }

    node_config {
        boot_disk_kms_key           = null
        disk_size_gb                = 100
        disk_type                   = "pd-balanced"
        enable_confidential_storage = false
        flex_start                  = false
        image_type                  = "COS_CONTAINERD"
        labels                      = {}
        local_ssd_count             = 0
        local_ssd_encryption_mode   = null
        logging_variant             = "DEFAULT"
        machine_type                = "ek-standard-8"
        max_run_duration            = null
        metadata                    = {
            "disable-legacy-endpoints" = "true"
        }
        min_cpu_platform            = null
        node_group                  = null
        oauth_scopes                = [
            "https://www.googleapis.com/auth/devstorage.read_only",
            "https://www.googleapis.com/auth/logging.write",
            "https://www.googleapis.com/auth/monitoring",
            "https://www.googleapis.com/auth/service.management.readonly",
            "https://www.googleapis.com/auth/servicecontrol",
            "https://www.googleapis.com/auth/trace.append",
        ]
        preemptible                 = false
        resource_labels             = {
            "goog-gke-node-pool-provisioning-model" = "on-demand"
        }
        resource_manager_tags       = {}
        service_account             = "default"
        spot                        = false
        storage_pools               = []
        tags                        = []

        boot_disk {
            disk_type              = "pd-balanced"
            provisioned_iops       = 0
            provisioned_throughput = 0
            size_gb                = 100
        }

        gvnic {
            enabled = true
        }

        kubelet_config {
            allowed_unsafe_sysctls                 = []
            container_log_max_files                = 0
            container_log_max_size                 = null
            cpu_cfs_quota                          = false
            cpu_cfs_quota_period                   = null
            cpu_manager_policy                     = null
            eviction_max_pod_grace_period_seconds  = 0
            image_gc_high_threshold_percent        = 0
            image_gc_low_threshold_percent         = 0
            image_maximum_gc_age                   = null
            image_minimum_gc_age                   = null
            insecure_kubelet_readonly_port_enabled = "FALSE"
            max_parallel_image_pulls               = 2
            pod_pids_limit                         = 0
            single_process_oom_kill                = false
        }

        reservation_affinity {
            consume_reservation_type = "NO_RESERVATION"
            key                      = null
            values                   = []
        }

        shielded_instance_config {
            enable_integrity_monitoring = true
            enable_secure_boot          = true
        }

        windows_node_config {
            osversion = null
        }

        workload_metadata_config {
            mode = "GKE_METADATA"
        }
    }

    node_pool_auto_config {
        resource_manager_tags = {}

        node_kubelet_config {
            insecure_kubelet_readonly_port_enabled = "FALSE"
        }
    }

    node_pool_defaults {
        node_config_defaults {
            insecure_kubelet_readonly_port_enabled = "FALSE"
            logging_variant                        = "DEFAULT"

            gcfs_config {
                enabled = true
            }
        }
    }

    notification_config {
        pubsub {
            enabled = false
            topic   = null
        }
    }

    pod_autoscaling {
        hpa_profile = "PERFORMANCE"
    }

    private_cluster_config {
        enable_private_endpoint     = false
        enable_private_nodes        = false
        master_ipv4_cidr_block      = null
        peering_name                = null
        private_endpoint_subnetwork = null

        master_global_access_config {
            enabled = false
        }
    }

    rbac_binding_config {
        enable_insecure_binding_system_authenticated   = false
        enable_insecure_binding_system_unauthenticated = false
    }

    release_channel {
        channel = "REGULAR"
    }

    secret_manager_config {
        enabled = false
    }

    security_posture_config {
        mode               = "BASIC"
        vulnerability_mode = "VULNERABILITY_DISABLED"
    }

    service_external_ips_config {
        enabled = false
    }

    vertical_pod_autoscaling {
        enabled = true
    }

    workload_identity_config {
        workload_pool = "chat-app-b9acb.svc.id.goog"
    }
}
