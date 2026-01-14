terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "6.27.0"
    }
  }
}

provider "aws" {
  region = "ap-south-1"
}

locals {
  project = "project_multi_resources"
}

# VPC
resource "aws_vpc" "my_demo_vpc" {
  cidr_block = "10.0.0.0/16"

  tags = {
    Name       = local.project
    Owner_name = "JAYESH_REWATKAR"
  }
}

# counting Subnets
resource "aws_subnet" "subnet" {
  count                   = 2
  vpc_id                  = aws_vpc.my_demo_vpc.id
  cidr_block              = cidrsubnet("10.0.0.0/16", 8, count.index)
  map_public_ip_on_launch = true

  tags = {
    Name       = "${local.project}-subnet-${count.index}"
    Owner_name = "JAYESH_REWATKAR"
  }
}

#creating ec2 instances using subnets with count comment
/* resource "aws_instance" "myserver" {
   #ami = var.ec2_config[count.index].ami
   #instance_type = var.ec2_config[count.index].instance_type
 #count = length(var.ec2_config)

#creating ec2 instances using subnets with for_each comment
   for_each = var.ec2_map
   # by this we will get each.keys and each.values
   ami = each.value.ami
   instance_type = each.value.instance_type
 }  */

#differentiating the instance with different subnets  like making it dynamic for 0 and 1
#subnet_id = element(aws_subnet.Subnet[*].id , count.index % length(aws_subnet.Subnet)) --- with count comment


resource "aws_instance" "myserver" {
  for_each = var.ec2_map

  ami           = each.value.ami
  instance_type = each.value.instance_type

  # distribute instances across subnets
  subnet_id = element(
    aws_subnet.subnet[*].id,
    index(keys(var.ec2_map), each.key) % length(aws_subnet.subnet)
  )

  tags = {
    Name       = "${local.project}-instance-${each.key}"
    Owner_name = "JAYESH_REWATKAR"
  }
}
