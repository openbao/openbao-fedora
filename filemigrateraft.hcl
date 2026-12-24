storage_source "file" {
    path = "/var/lib/openbao/data"
}

storage_destination "raft" {
    path = "/var/lib/openbao"
}

cluster_addr = "http://127.0.0.1:8201"
