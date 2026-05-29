provider "vault" {
  address          = "http://localhost:8200"
  skip_tls_verify  = true
  skip_child_token = true
}

data "vault_kv_secret_v2" "creds" {
  mount = "shared"
  name  = "kv/creds"
}

output "username" {
  value = data.vault_kv_secret_v2.creds.data["username"]
}
