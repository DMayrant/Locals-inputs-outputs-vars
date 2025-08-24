locals {
  project       = "locals-input-vars"
  project_owner = "terraform"
  cost_center   = "1234"
  managed_by    = "terraform"
  sensitive_tag = var.my_sensitive_value
}
# the second locals block is taking values from the first locals block
locals {
  common_tags = {
    project       = local.project
    project_owner = local.project_owner
    cost_center   = local.cost_center
    managed_by    = local.managed_by
  }
}
data "aws_ami" "ubuntu" {
  most_recent = true
  owners      = ["099720109477"] # Owners is Canonical 
  # place Region you're fetching AMI data from here

  filter {
    name   = "name"
    values = ["ubuntu/images/hvm-ssd/ubuntu-*-22.04-amd64-server-*"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }

}

output "ubuntu_ami_data" {
  value = data.aws_ami.ubuntu.id
}

resource "aws_instance" "web" {
  ami                         = data.aws_ami.ubuntu.id # add data line here format it as .id
  associate_public_ip_address = true
  instance_type               = "t2.micro"
  root_block_device {
    delete_on_termination = true
    volume_size           = var.ec2_volume_config.size
    volume_type           = var.ec2_volume_config.type
  }
  tags = merge(local.common_tags, var.additional_tags)

}










