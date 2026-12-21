terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "6.75.0"
    }
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "5.16.0"
    }
  }
  backend "s3" {
        bucket="thanmaibucketone"
        key="path/to/my/terraform.tfstate"
        region="us-west-2"
    }
}

/*provider "aws" {
    access_key = local.access_key
    secret_key = local.secret_key
    region=local.region
  # Configuration options
}*/
#provider "azurerm" {
  # Configuration options
#}


/*terraform{
    required_providers{
        local={
            source="hashicorp/local"
            version="1.4.0"
        }

    }
}
resource "local_file" "example" {
    content=var.content
    filename="$(path.module)/hello.txt"
    file_permission = "0664"
  
}
resource "local_file" "example2" {
    content=local_file.example.content
    filename="$(path.module)/test.txt"
    file_permission = "0664"
  
}*/
resource "aws_s3_bucket" "example" {
  bucket = "thanmaibucket1234"

  tags = {
    Name        = "My bucket"
    Environment = "Dev"
  }
}

resource "aws_secretsmanager_secret" "exam" {
  name = "thanmai"
}
resource "aws_s3_bucket" "existing" {
  bucket="thanmaibucket1234"
}
locals{
  content = "devops class"
access_key=var.access_key
secret_key=var.secret_key
region="eu-west-2"
}
resource "aws_instance" "thanmainewinstance" {
  instance_type="t3.micro"
}