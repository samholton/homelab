variable "rustfs_endpoint" {
  description = "RustFS admin API endpoint (host:port, without scheme)"
  type        = string
  default     = "rustfs.samholton.com:443"
}

variable "cnpg_backup_bucket" {
  description = "Shared RustFS bucket for CNPG Barman backups"
  type        = string
  default     = "cnpg-backups"
}

variable "cnpg_clusters" {
  description = "CNPG clusters that write backups to RustFS; map key is used for IAM/policy names. Create the matching cnpg-<key> IAM user manually in RustFS first."
  type = map(object({
    prefix = string
  }))
  default = {
    immich = {
      prefix = "immich-pg"
    }
    authentik = {
      prefix = "authentik-pg"
    }
    "home-assistant" = {
      prefix = "home-assistant-pg"
    }
    nextcloud = {
      prefix = "nextcloud-pg"
    }
    openwebui = {
      prefix = "openwebui-pg"
    }
    paperless = {
      prefix = "paperless-pg"
    }
    "mfp-immich" = {
      prefix = "mfp-immich-pg"
    }
  }
}
