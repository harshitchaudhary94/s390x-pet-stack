terraform {
  required_providers {
    null = {
      source  = "hashicorp/null"
      version = "~> 3.2"
    }
  }
}

variable "name" {
  type = string
}

resource "null_resource" "marker" {
  triggers = {
    name = var.name
  }
}

output "marker_id" {
  value = null_resource.marker.id
}
