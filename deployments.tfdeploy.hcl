deployment "dev" {
  inputs = {
    prefix = "s390x-dev"
  }
}

deployment "prod" {
  inputs = {
    prefix = "s390x-prod"
  }
}
