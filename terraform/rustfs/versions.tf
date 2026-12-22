terraform {
  required_version = ">= 1.10"

  required_providers {
    rustfs = {
      source  = "caberdo/rustfs"
      version = "~> 0.12"
    }
  }
}
