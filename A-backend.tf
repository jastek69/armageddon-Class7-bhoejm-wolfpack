terraform {
  backend "s3" {
    bucket = "jasopsoregon-s3-logs"
    key    = "armageddon01312026.tfstate"
    region = "us-west-2"
  }
}
