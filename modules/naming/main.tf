terraform {
  required_providers {
    random = {
      source  = "hashicorp/random"
      version = "~> 3.6"
    }
  }
}

variable "prefix" {
  type = string
}

resource "random_pet" "name" {
  length = 2
}

output "full_name" {
  value = "${var.prefix}-${random_pet.name.id}"
}
