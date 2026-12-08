module "vpc" {
    source = "git::https://github.com/PMahendra-MS/terraform-aws-vpc.git?ref=main"
    project = "roboshop"
    environment = var.environment
}