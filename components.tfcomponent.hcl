required_providers {
  random = {
    source  = "hashicorp/random"
    version = "~> 3.6"
  }
  null = {
    source  = "hashicorp/null"
    version = "~> 3.2"
  }
}

provider "random" "this" {}
provider "null" "this" {}

variable "prefix" {
  type = string
}

component "naming" {
  source = "./modules/naming"

  inputs = {
    prefix = var.prefix
  }

  providers = {
    random = provider.random.this
  }
}

component "marker" {
  source = "./modules/marker"

  inputs = {
    name = component.naming.full_name
  }

  providers = {
    null = provider.null.this
  }
}

output "full_name" {
  type  = string
  value = component.naming.full_name
}

output "marker_id" {
  type  = string
  value = component.marker.marker_id
}
