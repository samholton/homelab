data "rustfs_users" "existing" {}

locals {
  cnpg_backup_users = {
    for key, cluster in var.cnpg_clusters : key => "cnpg-${key}"
  }
}

resource "rustfs_bucket" "cnpg_backups" {
  name = var.cnpg_backup_bucket
}

resource "rustfs_policy" "cnpg_backup" {
  for_each = var.cnpg_clusters

  name = "cnpg-${each.key}-backup"

  statement = [
    {
      sid      = "ListBackupPrefix"
      effect   = "Allow"
      action   = ["s3:ListBucket"]
      resource = ["arn:aws:s3:::${rustfs_bucket.cnpg_backups.name}"]
      condition = {
        StringLike = {
          "s3:prefix" = ["${each.value.prefix}/", "${each.value.prefix}/*"]
        }
      }
    },
    {
      sid      = "BucketLocation"
      effect   = "Allow"
      action   = ["s3:GetBucketLocation"]
      resource = ["arn:aws:s3:::${rustfs_bucket.cnpg_backups.name}"]
    },
    {
      sid    = "ReadWriteBackups"
      effect = "Allow"
      action = [
        "s3:GetObject",
        "s3:PutObject",
        "s3:DeleteObject",
        "s3:AbortMultipartUpload",
        "s3:ListMultipartUploadParts",
      ]
      resource = ["arn:aws:s3:::${rustfs_bucket.cnpg_backups.name}/${each.value.prefix}/*"]
    },
  ]
}

resource "rustfs_user_policy_attachment" "cnpg_backup" {
  for_each = var.cnpg_clusters

  user   = local.cnpg_backup_users[each.key]
  policy = rustfs_policy.cnpg_backup[each.key].name

  lifecycle {
    precondition {
      condition     = contains(data.rustfs_users.existing.access_keys, local.cnpg_backup_users[each.key])
      error_message = "RustFS IAM user ${local.cnpg_backup_users[each.key]} is missing. Create it manually in the RustFS Console, then re-run."
    }
  }
}
