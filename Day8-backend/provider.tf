provider "aws" {
  region = "us-west-2"
  profile = "dev"
}

terraform{
    backend "s3" {
        bucket = "state-management-terraform"
        key    = "bucket/terraform.tfstate"
        region = "us-west-2"
        use_lockfile = true
        profile = "dev"
        shared_credentials_files = ["root/.aws/credentials"]
    }
}