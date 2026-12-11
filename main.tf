provider "aws" {

  region = "us-east-1"

}

module "ec2_servers" {

  source = "./modules/ec2"

  for_each = {

    dev = "t3.micro"

    test = "t3.micro"

    prod = "t3.small"

  }

  instance_name = each.key

  instance_type = each.value

  ami_id = var.ami_id

}
